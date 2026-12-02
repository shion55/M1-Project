"""Stage 4 v14: resilient identity recovery, full-quality multi-person arms, O/P participation policy.
Place this file NEXT TO the unmodified stage4_3d_v12_camera_watchdog.py.
Existing Stage3, camera configuration and room/P/O files are reused.
Keeps v12 pose estimator, geometric matching, and structural fit. Adds recovery around ID and position tracking.
"""
from __future__ import annotations
import argparse
import importlib
import logging
import math
import struct
import time
import secrets
from dataclasses import dataclass, field
from pathlib import Path


@dataclass
class Gate:
    inside: bool = False
    pending: bool | None = None
    since: float = 0.0
    last_valid: float | None = None
    samples: int = 0

    def update(self, distance, radius, now, enter_s, exit_s, lost_s, margin,
               measured_at=None, gap_s=.5):
        # Repeated render ticks and predicted positions are NOT new evidence.
        valid = distance is not None and math.isfinite(distance) and measured_at is not None
        if self.last_valid is None or now-self.last_valid >= lost_s:
            self.inside=False; self.pending=None; self.samples=0
        if self.last_valid is not None and now-self.last_valid > gap_s:
            self.pending=None; self.samples=0
        if not valid or (self.last_valid is not None and measured_at<=self.last_valid):
            return self.inside
        self.last_valid=measured_at
        want=distance <= radius+(margin if self.inside else 0.)
        if want==self.inside:
            self.pending=None; self.samples=0
            return self.inside
        if self.pending!=want:
            self.pending=want; self.since=measured_at; self.samples=1
        else:
            self.samples+=1
        delay=enter_s if want else exit_s
        if delay==0 or (self.samples>=2 and measured_at-self.since>=delay):
            self.inside=want; self.pending=None; self.samples=0
        return self.inside


@dataclass
class ParticipantPolicy:
    enter_s: float = .3
    exit_s: float = .5
    lost_s: float = 1.4
    margin_m: float = .15
    gap_s: float = .5
    outer: dict = field(default_factory=dict)
    inner: dict = field(default_factory=dict)

    def reset(self):
        self.outer.clear(); self.inner.clear()

    def forget(self,pids):
        for pid in pids:
            self.outer.pop(pid,None); self.inner.pop(pid,None)

    def update(self, observations, now, outer_radius, inner_radius):
        # ID -> (O distance, P distance, accepted measurement timestamp), or None.
        if outer_radius is None:
            self.reset(); return set(),set()
        if inner_radius is None: self.inner.clear()
        ids=set(observations)|set(self.outer)|set(self.inner)
        for pid in ids:
            d=observations.get(pid)
            stamp=d[2] if d is not None else None
            outer=self.outer.setdefault(pid,Gate())
            outer.update(d[0] if d is not None else None,outer_radius,now,
                         self.enter_s,self.exit_s,self.lost_s,self.margin_m,stamp,self.gap_s)
            if inner_radius is not None:
                inner=self.inner.setdefault(pid,Gate())
                inner.update(d[1] if d is not None else None,inner_radius,now,
                             self.enter_s,self.exit_s,self.lost_s,self.margin_m,stamp,self.gap_s)
            if pid not in observations and not outer.inside and not (self.inner.get(pid) or Gate()).inside:
                self.forget((pid,))
        inside={p for p,g in self.outer.items() if g.inside}
        active=inside.copy() if len(inside)<=1 else {p for p in inside if p in self.inner and self.inner[p].inside}
        return inside,active


@dataclass
class StereoEvidence:
    # Confirmation requires fresh frames from BOTH cameras, the same local IDs,
    # and consistent triangulated positions. Repeated render ticks cannot vote.
    key: tuple | None = None
    sequences: tuple | None = None
    center: object = None
    seen_ns: int = 0
    count: int = 0

    def observe(self,key,sequences,xyz,now_ns,max_gap_s=.8,max_step_m=.5):
        import numpy as np
        if self.key!=key or now_ns-self.seen_ns>max_gap_s*1e9:
            self.key=key; self.sequences=sequences; self.center=xyz.copy()
            self.seen_ns=now_ns; self.count=1; return self.count
        if any(a<=b for a,b in zip(sequences,self.sequences)):
            return self.count
        if float(np.linalg.norm(xyz-self.center))>max_step_m:
            self.count=0
        self.count+=1; self.sequences=sequences; self.center=xyz.copy(); self.seen_ns=now_ns
        return self.count


def recovery_matcher_class(v):
    import numpy as np
    class RecoveryMatcher(v.V12MultiPersonMatcher):
        """Keep v12 geometry/2D matching. Expire stale stereo ownership and
        repair unique, repeatedly geometry-verified solo associations."""
        def __init__(self,cal,confidence,max_people,stereo_lost_s=3.,confirm_frames=3):
            super().__init__(cal,confidence,max_people)
            self.stereo_lost_ns=int(stereo_lost_s*1e9)
            self.confirm_frames=confirm_frames
            self.evidence=StereoEvidence()
            self.retired_ids=set(); self.recovery_count=0; self.recovery_note='--'

        def update(self,views,now_ns,stereo_ok=False):
            old=set(self.tracks)
            # Absolute stereo TTL, independent of monocular last_2d_ns.
            expired={gid for gid,t in self.tracks.items() if now_ns-t.last_stereo_ns>=self.stereo_lost_ns}
            for gid in expired: self.tracks.pop(gid,None)
            if expired:
                self.recovery_note='EXPIRE '+','.join(map(str,sorted(expired)))
                logging.info('ID stereo timeout: %s',sorted(expired))
            pairs=super().update(views,now_ns,stereo_ok)
            self.retired_ids=old-set(self.tracks)
            # Original v12 handles normal multi-person matching. Never force
            # a merge in a scene containing multiple detected people.
            solo=(self.pair_stereo_ok and all(x is not None and len(x.keypoints)==1 for x in views)
                  and all(len(t.observed)==1 for t in self.views))
            if pairs or not solo:
                self.evidence=StereoEvidence()
                return pairs
            la,oa=next(iter(self.views[0].observed.items())); lb,ob=next(iter(self.views[1].observed.items()))
            if any(not 0<=now_ns-o.seen_ns<300_000_000 for o in (oa,ob)):
                self.evidence=StereoEvidence(); return pairs
            c=v.pair_people_in_3d(self.cal,oa.pose,oa.index,ob.pose,ob.index,self.confidence)
            if c is None:
                self.evidence=StereoEvidence(); return pairs
            # Do not override the geometric gate. Only remedy blocked ownership.
            owners={gid for gid,t in self.tracks.items() if t.view_ids.get(0)==la or t.view_ids.get(1)==lb}
            if not owners or not (self.reject_stats.get('cross_id_conflict') or self.reject_stats.get('jump')):
                self.evidence=StereoEvidence(); return pairs
            n=self.evidence.observe((la,lb,tuple(sorted(owners))),
                (oa.pose.packet.sequence,ob.pose.packet.sequence),c.center_a_m,now_ns)
            self.recovery_note=f'SOLO CONFIRM {n}/{self.confirm_frames}'
            if n<self.confirm_frames: return pairs
            # Only one person is visible in either view; ambiguous old IDs are
            # retired (NOT merged into an arbitrary person's existing ID).
            # New monotonic ID means old position/arm histories cannot leak.
            for gid in owners: self.tracks.pop(gid,None)
            self.retired_ids.update(owners)
            gid=self.next_track_id; self.next_track_id+=1
            self.tracks[gid]=v.V12GlobalTrack(gid,c.center_a_m.copy(),np.zeros(3),now_ns,now_ns,{0:la,1:lb})
            c.track_id=gid; pairs=[c]
            self.last_candidates=pairs
            self.active_observations={i:self.get_observations(i,now_ns) for i in self.tracks}
            self.last_stats.update(matched=1,track_count=len(self.tracks),
                mono_or_partial=sum(bool(o) for o in self.active_observations.values())-1)
            self.evidence=StereoEvidence(); self.recovery_count+=1
            self.recovery_note=f'SOLO {sorted(owners)} -> {gid}'
            logging.warning('ID RECOVERY %s',self.recovery_note)
            return pairs
    return RecoveryMatcher


class PositionRecovery:
    """Re-seed a stuck Kalman filter only after repeated valid stereo anchors."""
    def __init__(self,confirm_frames=3):
        self.confirm_frames=confirm_frames; self.evidence={}; self.count=0

    def reset(self): self.evidence.clear()

    def update(self,v,tracker,matcher,candidates,views,now_ns):
        recovered=set()
        self.evidence={p:e for p,e in self.evidence.items() if p in matcher.tracks}
        for c in candidates:
            pid=c.track_id; f=tracker.filters.get(pid)
            if f is None or (f.last_measure_ns==now_ns and f.last_mode=='STEREO'):
                self.evidence.pop(pid,None); continue
            xyz=v.torso_anchor(c)
            if xyz is None or any(p is None for p in views):
                self.evidence.pop(pid,None); continue
            e=self.evidence.setdefault(pid,StereoEvidence())
            seq=tuple(p.packet.sequence for p in views)
            if e.observe((pid,),seq,xyz,now_ns)<self.confirm_frames: continue
            f=v.V12PositionFilter(xyz,now_ns)
            for cam,ob in matcher.get_observations(pid,now_ns).items():
                f.consumed_view_ns[cam]=ob.seen_ns
            tracker.filters[pid]=f; tracker.last_mode_by_id[pid]='STEREO'
            tracker.last_rejects.pop(pid,None); self.evidence.pop(pid,None)
            recovered.add(pid); self.count+=1
            logging.warning('POSITION RESEED ID %s',pid)
        return recovered


def select_primary(active, old):
    return old if old in active else min(active, default=None)


def horizontal_distance(xyz, center, axes):
    import numpy as np
    d = np.asarray(xyz) - np.asarray(center)
    return math.hypot(float(d @ axes[0]), float(d @ axes[2]))


def make_parser(v12):
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('--calibration',default='data/calibration_20261119/calibration_result.json')
    p.add_argument('--config',default='config/cameras_stage3.json')
    p.add_argument('--device',choices=('cuda','cpu'),default='cuda')
    p.add_argument('--mode',choices=('lightweight','balanced','performance'),default='lightweight')
    p.add_argument('--threshold',type=float,default=.40)
    p.add_argument('--max-age-ms',type=float,default=850.)
    p.add_argument('--max-skew-ms',type=float,default=90.)
    p.add_argument('--max-reprojection-px',type=float,default=14.)
    p.add_argument('--pose-width',type=int,default=1280)
    p.add_argument('--room-calibration-frames',type=int,default=14)
    p.add_argument('--room-reference-file',default=None)
    p.add_argument('--reset-room-reference',action='store_true')
    p.add_argument('--axis-hold-s',type=float,default=1.)
    p.add_argument('--arm-hold-s',type=float,default=.45)
    p.add_argument('--prediction-horizon-s',type=float,default=.24)
    p.add_argument('--max-nfev',type=int,default=18)
    p.add_argument('--disable-motion-alignment',action='store_true',help='Accepted for v12 CLI compatibility; v12 main does not use this flag.')
    p.add_argument('--arm-smooth-s',type=float,default=.12)
    p.add_argument('--osc-host',default='127.0.0.1')
    p.add_argument('--osc-port',type=int,default=9010)
    p.add_argument('--osc-hz',type=float,default=25.)
    p.add_argument('--osc-target',action='append',type=v12.parse_osc_target,default=[],metavar='HOST:PORT')
    p.add_argument('--no-osc',action='store_true')
    p.add_argument('--osc-test',action='store_true')
    p.add_argument('--osc-test-seconds',type=float,default=24.)
    p.add_argument('--zone-file',default=None)
    p.add_argument('--zone-countdown-s',type=float,default=10.)
    p.add_argument('--zone-still-s',type=float,default=1.)
    p.add_argument('--reset-zone',action='store_true')
    p.add_argument('--zone-radius-m',type=float,default=None,help='Override saved P radius; default saved radius or 1.25m.')
    p.add_argument('--circle-file',default=None)
    p.add_argument('--circle-radius-m',type=float,default=2.0)
    p.add_argument('--circle-countdown-s',type=float,default=10.)
    p.add_argument('--circle-still-s',type=float,default=1.)
    p.add_argument('--reset-circle',action='store_true')
    p.add_argument('--person-acquire-frames',type=int,default=4,help='v12 compatibility only; v13 uses area-enter-s.')
    p.add_argument('--person-lost-s',type=float,default=1.4)
    p.add_argument('--max-people',type=int,default=6)
    p.add_argument('--position-predict-s',type=float,default=.65)
    p.add_argument('--mono-reprojection-gate-px',type=float,default=135.)
    p.add_argument('--disable-camera-auto-recovery',action='store_true')
    p.add_argument('--camera-disable-blackout-check',action='store_true')
    p.add_argument('--camera-blackout-seconds',type=float,default=3.)
    p.add_argument('--camera-stall-seconds',type=float,default=5.)
    p.add_argument('--camera-startup-grace-seconds',type=float,default=12.)
    p.add_argument('--camera-recovery-cooldown-seconds',type=float,default=10.)
    p.add_argument('--area-enter-s',type=float,default=.3)
    p.add_argument('--area-exit-s',type=float,default=.5)
    p.add_argument('--area-hysteresis-m',type=float,default=.15)
    p.add_argument('--id-stereo-lost-s',type=float,default=3.,help='Absolute ID expiry without valid stereo, regardless of mono observation.')
    p.add_argument('--recovery-confirm-frames',type=int,default=3,help='Independent stereo pairs required for recovery.')
    p.add_argument('--area-gap-s',type=float,default=.5,help='Maximum tolerated gap between accepted area measurements.')
    p.add_argument('--room-countdown-s',type=float,default=10.,help='Hands-free delay after C; 0 disables delay.')
    return p


def check_args(p,a):
    for name,lo,hi in [('zone_radius_m',.2,5.),('circle_radius_m',.2,20.),('zone_countdown_s',1.,120.),('circle_countdown_s',1.,120.),('zone_still_s',.3,5.),('circle_still_s',.3,5.),('max_people',1,16),('position_predict_s',.15,2.),('person_lost_s',.1,10.),('area_enter_s',0.,5.),('area_exit_s',0.,5.),('area_hysteresis_m',0.,1.),('room_countdown_s',0.,120.),('threshold',0.,1.),('osc_hz',1.,120.)]:
        val=getattr(a,name)
        if val is not None and not lo <= val <= hi: p.error(f'--{name.replace("_","-")} must be {lo}..{hi}')
    if a.camera_blackout_seconds<=0 or a.camera_stall_seconds<=0 or a.camera_startup_grace_seconds<0 or a.camera_recovery_cooldown_seconds<0:
        p.error('Camera watchdog time must be positive (grace/cooldown may be zero)')
    if not .5<=a.id_stereo_lost_s<=30 or not 2<=a.recovery_confirm_frames<=12 or not .15<=a.area_gap_s<=2.: p.error('Invalid ID/area recovery settings')
    if a.max_nfev<1 or a.room_calibration_frames<1: p.error('Fit and calibration iteration limits must be positive')


def osc_int_list(address, values):
    def pad(s):
        raw=s.encode('ascii')+b'\0'
        return raw+b'\0'*((-len(raw))%4)
    values=list(values)
    return pad(address)+pad(','+'i'*len(values))+b''.join(struct.pack('>i',int(i)) for i in values)


def finite_number(x, default=0.):
    return float(x) if x is not None and math.isfinite(float(x)) else default


def sender_class(v):
    class V13Sender(v.V12OSCSender):
        """v12 primary stream + ID-addressed streams + authoritative active set."""
        def __init__(self,*a,**kw):
            super().__init__(*a,**kw)
            self.session=secrets.randbelow(2**30-1)+1
            self.previous=set(); self.retired={}; self.tx_times=[]

        def _list(self, addr, vals):
            packet=osc_int_list(addr,vals)
            for dest in self.destinations:
                try: self.sock.sendto(packet,dest)
                except OSError: pass  # scalar heartbeat reports errors via v12 sender

        def _arms(self,prefix,arms,locked):
            for side in ('LEFT','RIGHT'):
                addr=prefix+'/'+side.lower(); m=arms.get(side) or {}
                state=m.get('tracking_state','LOST')
                if state not in v.OSC_STATE: state='LOST'
                fresh=state in v.OSC_FRESH
                az=m.get('azimuth_room_deg'); up=m.get('elevation_room_deg')
                av=bool(locked and fresh and az is not None and math.isfinite(float(az)))
                uv=bool(locked and fresh and up is not None and math.isfinite(float(up)))
                self._send(addr+'/state',v.OSC_STATE[state]); self._send(addr+'/az_valid',int(av)); self._send(addr+'/up_valid',int(uv))
                if av: self._send(addr+'/room_az',float(az)%360.)
                if uv: self._send(addr+'/room_up',float(up))
                if fresh:
                    for key,field in [('body_az','azimuth_body_deg'),('body_up','elevation_body_deg'),('extension','extension'),('age_ms','measurement_age_s')]:
                        q=m.get(field)
                        if q is not None and math.isfinite(float(q)):
                            self._send(addr+'/'+key,float(q)*(1000. if key=='age_ms' else 1.))

        def _record(self,pid,record,locked):
            prefix=f'/tracking/person/{pid}'
            a=bool(record.get('active')); pos=record.get('position') if a else None
            state=record.get('position_state','LOST') if pos is not None else 'LOST'
            valid=bool(pos is not None and state!='LOST')
            for k,val in [('active',int(a)),('present',int(a and record.get('present',False))),('inside',int(a and record.get('inside',False))),('in_zone',int(a and record.get('in_zone',False))),('camera_count',int(record.get('camera_count',0)) if a else 0),('stereo_matched',int(a and record.get('stereo_matched',False))),('pos_valid',int(valid)),('position_state',v.POSITION_STATE.get(state,0) if valid else 0),('theta_valid',int(valid and pos.get('theta_valid',False)))]:
                self._send(prefix+'/'+k,val)
            self._send(prefix+'/position_age_ms',min(60000.,max(0.,finite_number(record.get('age_s'),60.)*1000.)))
            self._send(prefix+'/position_uncertainty_m',min(99.,max(0.,finite_number(record.get('uncertainty_m'),99.))))
            if valid:
                for k in ('x','y','r','x_m','y_m'):
                    self._send(prefix+'/'+k,float(pos[k]))
                if pos['theta_valid']: self._send(prefix+'/theta',float(pos['theta']))
            self._arms(prefix,record.get('arms',{}) if a else {},locked and a)
            self._send(prefix+'/frame',self.frame)  # end-marker; UDP not atomic

        def tick(self,inside,records,primary,locked,ready,zone_ready,matched_count,track_count,now_ns=None,force=False):
            now_ns=time.perf_counter_ns() if now_ns is None else now_ns
            if not force and now_ns-self.last_send_ns<self.interval_ns: return
            self.last_send_ns=now_ns
            active=set(records)
            for pid in self.previous-active: self.retired[pid]=now_ns+1_000_000_000
            for pid in active: self.retired.pop(pid,None)
            self.retired={pid:until for pid,until in self.retired.items() if until>=now_ns}
            self.previous=active
            primary_rec=records.get(primary,{})
            self.set_person(primary,primary_rec.get('present',False),matched_count,track_count,primary_rec.get('camera_count',0),primary_rec.get('stereo_matched',False))
            self.set_circle_position(primary_rec.get('position'),ready,primary_rec.get('position_state','LOST'),primary_rec.get('age_s',float('inf')),primary_rec.get('uncertainty_m',float('inf')))
            self._send('/tracking/session',self.session)
            super().send_frame(primary_rec.get('arms',{}),locked)
            self._send('/tracking/inside_count',len(inside)); self._send('/tracking/active_count',len(active))
            self._send('/tracking/mode',min(2,len(inside))); self._send('/tracking/zone_ready',int(zone_ready))
            self._list('/tracking/inside_ids',sorted(inside)); self._list('/tracking/active_ids',sorted(active))
            for pid in sorted(active): self._record(pid,records[pid],locked)
            for pid in sorted(self.retired): self._record(pid,{},False)
            self._send('/tracking/v13/frame_end',self.frame)
            self.tx_times.append(now_ns); self.tx_times=[t for t in self.tx_times if t>=now_ns-1_000_000_000]

        def clear(self):
            self.tick(set(),{},None,False,False,False,0,0,force=True)

        def close(self):
            try: self.clear()
            finally: self.sock.close()
    return V13Sender


@dataclass
class Fit:
    tracker: object
    torso: object
    filter: object
    points: dict=field(default_factory=dict)
    errors: dict=field(default_factory=dict)
    details: dict=field(default_factory=dict)
    meta: dict=field(default_factory=dict)
    axis_status: str='NOT READY'
    axis_age: float|None=None
    status: str='NOT FITTING'
    last_pair_ns: int=-1
    last_pair_sequences: tuple|None=None
    ms: float=0.

    def run(self,v,views,candidate,now_ns,room_frame,calibrate=False):
        start=time.perf_counter_ns()
        single=(v.select_pose_person(views[0],candidate.camera_a_index),v.select_pose_person(views[1],candidate.camera_b_index))
        self.points,self.errors,self.details,self.meta,self.status=self.tracker.update(single,now_ns)
        observed={j:x for j,x in self.points.items() if self.meta.get(j,{}).get('state') in ('STEREO','MONO')}
        axes,self.axis_status,self.axis_age=self.torso.update(observed,now_ns)
        if calibrate: room_frame.update(observed,self.meta)
        room_axes=room_frame.axes
        fresh=v.arm_metrics_flexible(self.points,axes,room_axes)
        labels={}
        for side,(sh,_el,wr) in v.ARMS.items():
            if side not in fresh: continue
            source=(self.meta[sh]['state'],self.meta[wr]['state'])
            if source==('STEREO','STEREO') and (room_axes is not None or self.axis_status=='LIVE'): labels[side]='FUSED'
            elif 'PRED' in source or (room_axes is None and self.axis_status=='HELD'): labels[side]='ESTIMATED'
            else: labels[side]='MONO'
        self.filter.update(fresh,labels,now_ns)
        self.last_pair_ns=min(p.packet.received_ns for p in views)
        self.last_pair_sequences=tuple(p.packet.sequence for p in views)
        self.ms=(time.perf_counter_ns()-start)/1e6


def demo(v,args):
    sender=sender_class(v)(args.osc_host,args.osc_port,args.osc_hz,args.osc_target)
    start=time.perf_counter()
    try:
        while time.perf_counter()-start<max(.1,args.osc_test_seconds):
            t=time.perf_counter()-start
            phase=int(t/4)%6
            inside,active=[(set(),set()),({1},{1}),({1,2},{1,2}),({1,2,3},{1,2}),({1,2},{2}),({3},{3})][phase]
            rec={}
            for pid in active:
                angle=(t*40+pid*90)%360; norm=.8 if phase==1 else .35
                x=norm*math.sin(math.radians(angle)); y=norm*math.cos(math.radians(angle))
                arms={s:{'tracking_state':'FUSED','azimuth_room_deg':(angle+off)%360,'elevation_room_deg':15*math.sin(t),'extension':.85,'measurement_age_s':0.} for s,off in [('LEFT',180),('RIGHT',0)]}
                rec[pid]={'active':True,'present':True,'inside':True,'in_zone':phase!=1,'camera_count':2,'stereo_matched':True,'position':{'x':x,'y':y,'r':norm,'x_m':2*x,'y_m':2*y,'theta':angle,'theta_valid':True,'inside':int(norm<=1.)},'position_state':'STEREO','age_s':.01,'uncertainty_m':.03,'arms':arms}
            sender.tick(inside,rec,min(active,default=None),True,True,True,len(inside),len(inside))
            time.sleep(.005)
    except KeyboardInterrupt: pass
    finally: sender.close()


def main():
    try: v=importlib.import_module('stage4_3d_v12_camera_watchdog')
    except ModuleNotFoundError as e:
        raise SystemExit(f'Cannot import v12 or a dependency: {e}. Put v13 next to the original v12 and use the existing venv.') from e
    p=make_parser(v); a=p.parse_args(); check_args(p,a)
    if a.osc_test: demo(v,a); return
    logging.basicConfig(level=logging.INFO,format='%(asctime)s %(levelname)s %(message)s')
    cal=v.load_calibration(Path(a.calibration)); backend,configs=v.load_settings(Path(a.config))
    if tuple(c.name for c in configs)!=cal.names: raise ValueError('Camera order differs from Stage3')
    for i,c in enumerate(configs):
        if (c.width,c.height)!=cal.sizes[i]: raise ValueError(f'{c.name}: resolution differs from Stage3')
    estimator=v.init_model(a.device,a.mode)
    def create_subsystem():
        m=v.CameraManager(configs,backend)
        return m,v.HistoryPoseWorker(m,v.FastPoseProcessor(estimator,a.pose_width))
    manager,worker=create_subsystem()
    watchdog=None if a.disable_camera_auto_recovery else v.CameraWatchdog(cal.names,a.camera_blackout_seconds,a.camera_stall_seconds,a.camera_startup_grace_seconds,not a.camera_disable_blackout_check)
    if watchdog:
        log_path=Path('data/stage4_diagnostics/camera_recovery.log')
        try:
            log_path.parent.mkdir(parents=True,exist_ok=True)
            h=logging.FileHandler(log_path,encoding='utf-8');h.setFormatter(logging.Formatter('%(asctime)s %(levelname)s %(message)s'));logging.getLogger().addHandler(h)
        except OSError as e: logging.warning('Cannot write recovery log: %s',e)
    room=v.PersistentRoomFrame(required=a.room_calibration_frames,calibration_file=a.calibration,reference_file=a.room_reference_file,force_new=a.reset_room_reference)
    Matcher=recovery_matcher_class(v)
    matcher=Matcher(cal,a.threshold,a.max_people,a.id_stereo_lost_s,a.recovery_confirm_frames)
    selector=v.V12OperatorSelector(a.calibration,a.zone_file,a.zone_radius_m if a.zone_radius_m is not None else 1.25,a.person_acquire_frames,a.person_lost_s,a.reset_zone)
    if a.zone_radius_m is not None: selector.radius=a.zone_radius_m  # explicit override, P saves it
    zone_cap=v.DelayedZoneCapture(a.zone_countdown_s,a.zone_still_s)
    circle=v.CircularSpace(a.calibration,room.reference_path,a.circle_file,a.circle_radius_m,a.reset_circle)
    circle_cap=v.DelayedCircleCapture(a.circle_countdown_s,a.circle_still_s)
    pos_tracker=v.V12MultiPersonPositionTracker(cal,a.mono_reprojection_gate_px,a.position_predict_s)
    policy=ParticipantPolicy(a.area_enter_s,a.area_exit_s,a.person_lost_s,a.area_hysteresis_m,a.area_gap_s)
    position_recovery=PositionRecovery(a.recovery_confirm_frames)
    sender=None if a.no_osc else sender_class(v)(a.osc_host,a.osc_port,a.osc_hz,a.osc_target)
    def make_fit():
        return Fit(v.StructuralStereoTracker(cal,a.threshold,a.max_reprojection_px,a.prediction_horizon_s,a.max_nfev),v.TemporalBodyAxes(hold_s=a.axis_hold_s),v.StableArmOutputs(hold_s=a.arm_hold_s,smooth_s=a.arm_smooth_s))
    fits={}; primary=None; reference_id=None; reference_deadline=0.; last_sequences=(None,None); candidates=[]; stereo_ids=set(); last_recovery=-1e30; recovery_count=0
    loop_times=[]; fit_total=0.; fit_ms={}; last_log_state=None
    title='MultiViewTracking | Stage 4 v14 - resilient multi-person'
    print('V14: O count -> 0:none / 1:whole O / 2+: O AND P; full structural fit per active ID',flush=True)
    print(circle.status(room.axes),flush=True)
    if sender: print('OSC TARGETS:',sender.destinations,flush=True)
    manager.start()
    try:
        worker.start(); v.cv2.namedWindow(title,v.cv2.WINDOW_NORMAL); v.cv2.resizeWindow(title,v.W,v.H)
        while True:
            snaps=manager.snapshots(); now_ns=time.perf_counter_ns(); now=now_ns/1e9
            failure=watchdog.check(snaps) if watchdog else None
            if failure and now-last_recovery>=a.camera_recovery_cooldown_seconds:
                recovery_count+=1; last_recovery=now
                logging.warning('CAMERA AUTO-RECOVERY #%d: %s',recovery_count,failure)
                if sender: sender.clear()
                worker.stop(); manager.stop(); manager,worker=create_subsystem(); manager.start(); worker.start(); watchdog.reset()
                next_id=matcher.next_track_id; matcher=Matcher(cal,a.threshold,a.max_people,a.id_stereo_lost_s,a.recovery_confirm_frames); matcher.next_track_id=next_id
                pos_tracker=v.V12MultiPersonPositionTracker(cal,a.mono_reprojection_gate_px,a.position_predict_s)
                position_recovery.reset(); fits.clear(); policy.reset(); primary=None; selector.active_id=None; reference_id=None; room.samples.clear(); zone_cap.cancel() if zone_cap.active else None; circle_cap.cancel() if circle_cap.active else None
                last_sequences=(None,None); candidates=[]; stereo_ids=set(); continue
            results,rates,_worker_state,worker_error=worker.snapshot(); history=worker.history_snapshot()
            views,stereo_ok,status=v.choose_views_v12(history,cal,a.max_age_ms,a.max_skew_ms)
            now_ns=time.perf_counter_ns(); now=now_ns/1e9
            seq=tuple(x.packet.sequence if x is not None else None for x in views); new=seq!=last_sequences
            if new:
                candidates=matcher.update(views,now_ns,stereo_ok)
                # Retired IDs must not count as another participant during the hold period.
                policy.forget(matcher.retired_ids)
                for pid in matcher.retired_ids:
                    fits.pop(pid,None); pos_tracker.filters.pop(pid,None)
                    pos_tracker.last_mode_by_id.pop(pid,None); position_recovery.evidence.pop(pid,None)
                pos_tracker.update(matcher,candidates,now_ns,room.axes)
                reseeded=position_recovery.update(v,pos_tracker,matcher,candidates,views,now_ns)
                policy.forget(reseeded)
                for pid in reseeded: fits.pop(pid,None)
                stereo_ids={c.track_id for c in candidates}; last_sequences=seq
                registration=zone_cap.update(candidates,now_ns)
                if registration is not None:
                    c,median=registration
                    if selector.save_from_candidate(c,median): policy.reset()
                registration=circle_cap.update(candidates,now_ns)
                if registration is not None:
                    _c,median=registration
                    if circle.save_origin(median,room.axes): policy.reset()
                if room.axes is None and now>=reference_deadline and candidates and stereo_ok:
                    c=next((c for c in candidates if c.track_id==reference_id),None)
                    if c is None:
                        c=min(candidates,key=lambda c:(c.image_centrality,c.match_cost)); room.samples.clear(); reference_id=c.track_id
                    if c.track_id not in fits: fits[c.track_id]=make_fit()
                    fits[c.track_id].run(v,views,c,now_ns,room,calibrate=True)
            ready=circle.ready(room.axes); zone_ready=selector.zone is not None
            estimates={}; projections={}; obs={}; camera_counts={}
            for pid in list(matcher.tracks):
                cams=len(matcher.get_observations(pid,now_ns)); camera_counts[pid]=cams
                est=pos_tracker.estimate(pid,now_ns,cams); estimates[pid]=est
                pos=circle.project(est.xyz_camera_a_m,room.axes) if ready and est.xyz_camera_a_m is not None else None
                projections[pid]=pos
                if pos is not None and est.state in ('STEREO','MONO') and cams:
                    d_p=horizontal_distance(est.xyz_camera_a_m,selector.zone,room.axes) if zone_ready else None
                    obs[pid]=(float(pos['r']*circle.radius),d_p,pos_tracker.filters[pid].last_measure_ns/1e9)
                else: obs[pid]=None
            inside,active=policy.update(obs,now,circle.radius if ready else None,selector.radius if ready and zone_ready else None)
            primary=select_primary(active,primary); selector.active_id=primary; selector.state=f'V14 inside={len(inside)} active={len(active)} primary={primary}'
            if new:
                fit_ms={}; fit_start=time.perf_counter_ns()
                if stereo_ok and all(x is not None for x in views):
                    for c in candidates:
                        pid=c.track_id
                        if pid not in active: continue
                        if pid not in fits: fits[pid]=make_fit()
                        fit=fits[pid]
                        # Avoid fitting the same pair twice if it was just used for ROOM bootstrap.
                        if fit.last_pair_sequences!=seq: fit.run(v,views,c,now_ns,room)
                        fit_ms[pid]=fit.ms
                fit_total=(time.perf_counter_ns()-fit_start)/1e6
                fits={pid:f for pid,f in fits.items() if pid in matcher.tracks}
            # Evaluate freshness at send time, not the timestamp before expensive fitting.
            out_ns=time.perf_counter_ns(); records={}
            for pid in active:
                cams=len(matcher.get_observations(pid,out_ns)); est=pos_tracker.estimate(pid,out_ns,cams)
                pos=circle.project(est.xyz_camera_a_m,room.axes) if ready and est.xyz_camera_a_m is not None else None
                f=fits.get(pid); paired=bool(f and pid in stereo_ids and f.last_pair_sequences==seq and 0<=out_ns-f.last_pair_ns<260_000_000)
                arms=f.filter.snapshot(out_ns) if paired else {}
                records[pid]={'active':True,'inside':True,'in_zone':bool(policy.inner.get(pid) and policy.inner[pid].inside),'present':cams>=1,'camera_count':cams,'stereo_matched':paired,'position':pos,'position_state':est.state,'age_s':est.age_s,'uncertainty_m':est.uncertainty_m,'arms':arms}
            if sender: sender.tick(inside,records,primary,room.axes is not None,ready,zone_ready,len(candidates),len(matcher.tracks),out_ns)
            current=(tuple(sorted(inside)),tuple(sorted(active)))
            if current!=last_log_state:
                print(f'V14 INSIDE {list(current[0])} ACTIVE {list(current[1])}',flush=True); last_log_state=current
            f=fits.get(primary); rec=records.get(primary,{}); display_est=estimates.get(primary); display_pos=rec.get('position')
            display_cams=rec.get('camera_count',0); arms=rec.get('arms',{}); points=f.points if f else {}; errors=f.errors if f else {}; details=f.details if f else {}; meta=f.meta if f else {}; axis=f.axis_status if f else 'NOT READY'; age=f.axis_age if f else None
            state=f'{status} | {selector.state}' if not worker_error else 'POSE ERROR: '+worker_error[:110]
            draw_pair=views if all(x is not None for x in views) else None
            view=v.draw_multi_screen(snaps,results,rates,points,errors,arms,state,cal,a.threshold,details,a.pose_width,axis,age,{j for j,m in meta.items() if m['state']!='STEREO'},room.status,draw_pair,candidates,selector,matcher,zone_cap)
            v._circle_overlay(view,circle,room.axes,display_pos,circle_cap,out_ns)
            v.draw_v12_tracking_overlay(view,matcher,selector,display_est,display_cams,display_pos,out_ns)
            v.draw_v12_view_ids(view,matcher,primary,out_ns)
            # Show all active IDs, not just the legacy primary, on both views.
            for cam,local_tracker in enumerate(matcher.views):
                x_offset=12+640*cam
                for local_id,ob in local_tracker.observed.items():
                    if not 0<=out_ns-ob.seen_ns<400_000_000: continue
                    pid=next((t.track_id for t in matcher.tracks.values() if t.view_ids.get(cam)==local_id),None)
                    if pid not in active: continue
                    h,w=ob.pose.packet.image.shape[:2]; scale=min(610./w,350./h)
                    cx=int(x_offset+(610-round(w*scale))//2+float(ob.uv[0])*scale); cy=int(110+float(ob.uv[1])*scale)
                    if x_offset<=cx<x_offset+610 and 110<=cy<=460:
                        v.cv2.circle(view,(cx,cy),10,v.GOOD,2,v.cv2.LINE_AA)
            v.cv2.rectangle(view,(10,695),(790,732),(35,39,46),-1)
            fit_line='FULL FIT ms / ID: '+(' | '.join(f'{pid}: {ms:.1f}' for pid,ms in sorted(fit_ms.items())) or '--')
            v.put(view,fit_line[:105],20,712,.43,v.FG)
            v.put(view,f'RECOVERY: {matcher.recovery_note} | position reseeds {position_recovery.count}'[:105],20,728,.40,v.FG)
            loop_times.append(out_ns);loop_times=[t for t in loop_times if t>=out_ns-1_000_000_000]
            # Keep the original detailed primary diagnostics; show all active IDs in a new banner.
            v.cv2.rectangle(view,(10,465),(1270,496),(35,39,46),-1)
            msg=f'V14 O:{len(inside)} P-active:{len(active)} IDs:{",".join(map(str,sorted(active))) or "-"} | 3D {fit_total:.1f}ms | loop {len(loop_times)}Hz | OSC {len(sender.tx_times) if sender else 0}Hz'
            if room.axes is None and now<reference_deadline: msg=f'ROOM CAPTURE in {math.ceil(reference_deadline-now)}s | Move to centre and face 0 deg'
            elif zone_cap.active: msg=zone_cap.display(out_ns)
            elif circle_cap.active: msg=circle_cap.display(out_ns)
            v.put(view,msg[:175],20,485,.50,v.GOOD if ready else v.WARN,1)
            v.cv2.imshow(title,view); key=v.cv2.waitKey(14)&255
            if key in (27,ord('q'),ord('Q')): break
            if key in (ord('p'),ord('P')):
                if circle_cap.active: circle_cap.cancel()
                if zone_cap.active: zone_cap.cancel()
                else: zone_cap.start(time.perf_counter_ns())
            if key in (ord('o'),ord('O')):
                if room.axes is None: print('O requires ROOM LOCKED first.',flush=True)
                else:
                    if zone_cap.active: zone_cap.cancel()
                    if circle_cap.active: circle_cap.cancel()
                    else: circle_cap.start(time.perf_counter_ns())
            if key in (ord('z'),ord('Z')):
                if zone_cap.active: zone_cap.cancel()
                selector.clear_zone(); policy.reset()
            if key in (ord('x'),ord('X')):
                if circle_cap.active: circle_cap.cancel()
                circle.clear_origin(); policy.reset()
                if sender: sender.clear()
            if key in (ord('r'),ord('R')):
                next_id=matcher.next_track_id
                matcher=Matcher(cal,a.threshold,a.max_people,a.id_stereo_lost_s,a.recovery_confirm_frames)
                matcher.next_track_id=next_id  # OSC IDs never reused within session.
                pos_tracker=v.V12MultiPersonPositionTracker(cal,a.mono_reprojection_gate_px,a.position_predict_s)
                position_recovery.reset(); policy.reset(); fits.clear(); primary=None; selector.active_id=None
                candidates=[]; stereo_ids=set(); last_sequences=(None,None); reference_id=None
                room.samples.clear()
                if zone_cap.active: zone_cap.cancel()
                if circle_cap.active: circle_cap.cancel()
                if sender: sender.clear()
                print('R: full person ID/position/arm reset; ROOM/P/O retained.',flush=True)
            if key in (ord('n'),ord('N')) and active:
                ids=sorted(active); primary=ids[(ids.index(primary)+1)%len(ids)] if primary in active else ids[0]
            if key in (ord('c'),ord('C')):
                if zone_cap.active: zone_cap.cancel()
                if circle_cap.active: circle_cap.cancel()
                room.reset(); circle.room_hash=None; reference_id=None; reference_deadline=time.perf_counter()+a.room_countdown_s
                fits.clear(); policy.reset(); primary=None
                if sender: sender.clear()
                print('ROOM RESET: stand facing reference after countdown; register O again.',flush=True)
            if key in (ord('s'),ord('S')):
                context={'version':14,'detected':matcher.last_stats,'stereo_ok':stereo_ok,'view_age_ms':[None if p is None else (out_ns-p.packet.received_ns)/1e6 for p in views],'recovery_note':matcher.recovery_note,'recovery_count':matcher.recovery_count,'position_reseeds':position_recovery.count,'position_rejects':pos_tracker.last_rejects,'area_gates':{str(pid):{'inside':g.inside,'pending':g.pending,'samples':g.samples,'last_valid_age_s':None if g.last_valid is None else now-g.last_valid} for pid,g in policy.outer.items()},'inside_ids':sorted(inside),'active_ids':sorted(active),'primary_id':primary,'fit_ms_per_id':fit_ms,'total_fit_ms':fit_total,'people':{str(pid):{'state':e.state,'camera_count':e.cameras,'position':projections[pid],'xyz_camera_A_m':e.xyz_camera_a_m.tolist() if e.xyz_camera_a_m is not None else None,'active':pid in active,'arms':records.get(pid,{}).get('arms',{})} for pid,e in estimates.items()}}
                v.save_diagnostic(view,points,errors,arms,state,details,axis,age,meta,room,context)
    except KeyboardInterrupt: pass
    finally:
        if sender: sender.close()
        worker.stop(); manager.stop(); v.cv2.destroyAllWindows()
    print('Stage 4 v14 stopped.',flush=True)


if __name__=='__main__': main()
