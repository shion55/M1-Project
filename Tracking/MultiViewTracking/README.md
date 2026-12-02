# MultiViewTracking — two-camera v14 recovery

二台のUSB Webカメラから3D骨格・腕のazimuth/elevationを推定し、MaxへOSC送信するシステム。2026-11-19に動作していたStage4 v14を基に復元したものです。**Windows実機・展示用ハードウェアでは未検証の再構成版**です。既存のMax/Unityファイルは一切変更しません。

## 起動は2つだけ

初期導入（Windows、Python 3.13、USBカメラ2台、CUDAを使う場合はNVIDIA GPU）：

```powershell
cd Tracking\MultiViewTracking
py -3.13 -m venv .venv
.\.venv\Scripts\python.exe -m pip install --upgrade pip
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
```

必要なら `config.json` の `cameras`（デバイス名、解像度）と、`runtime.circle_radius_m`（スピーカー円の**実測半径**、単位m）を編集。別PCのMaxに送る場合は `runtime.osc_targets` に `"受信PCのIP:9010"` を追加。`runtime.osc_host` / `osc_port` はローカル送信先。UnityのOSC `9000` とは別。

**初回：** カメラ固有の内部パラメータと、二台の位置関係をキャリブレーション。

```powershell
.\.venv\Scripts\python.exe setup.py --preview
.\.venv\Scripts\python.exe setup.py --full
.\.venv\Scripts\python.exe run.py
```

**カメラを設置し直すたび：** レンズのズーム・フォーカス・撮影解像度が変化していなければ、内部パラメータを再利用してステレオ位置関係だけ校正。

```powershell
.\.venv\Scripts\python.exe setup.py
.\.venv\Scripts\python.exe run.py
```

`setup.py` は保存済みの `data/camera_intrinsics.json` を検出して自動で「ステレオのみ」に切り替える。レンズの焦点距離、オートフォーカス状態、ズーム、画像クロップ、解像度、カメラ本体が変わった場合は `--full` で再校正が必要。

## カメラと校正

以前の構成：Camera A = `HD Pro Webcam C920`、Camera B = `Q8 HD Webcam`。Windows/DirectShow、1920×1080、30fps、MJPG、デバイス名解決。カメラを差し直してインデックスが変わってもモデル名で再発見する。名前の重複する機器には `device_name` でなく `index` を利用し、実機で正しく選択されていることを確認する。

`setup.py` は従来の改良版 `stage3_fresh_diagnostic.py` を使用する。ボードは **4×5マス、1マス130mm、マーカー91mm、DICT_4X4_50**（実物と一致している必要あり）。各カメラの初回単独撮影は多様な位置/向き/距離で行う。ステレオ撮影では両カメラに同じボードが同時に映る位置で持ち、撮影中は静止させる。プレビューで `Q` を押して撮影終了・計算。枚数だけでは品質保証にならない。実測基線長と3D腕角度で検証すること。

| ファイル | 内容 |
| --- | --- |
| `setup.py` | カメラ映像確認、初回フル校正、再設置時ステレオ校正 |
| `run.py` | Stage4 v14起動、デバイス・OSC設定の読み込み |
| `config.json` | 機材名、画質、OSC宛先、半径 |
| `engine/` | 従来のv12 + v14、Stage3検出器、2D姿勢推定、カメラ取得 |
| `data/camera_intrinsics.json` | カメラ固有の内部パラメータ。再設置時に再利用 |
| `data/current/calibration_result.json` | 最後に成功したステレオ校正 |
| `data/current/room_reference.json` | 空間方向（Cキーで記録） |
| `data/current/participant_zone.json` | 操作中心P |
| `data/current/circle_space.json` | スピーカー円中心O |
| `data/sessions/` | 設置ごとの撮影データと結果（ローカルのみ） |

`data/` と `.venv/` はGitに含めない。`setup.py` の校正が失敗した場合は古い有効な校正を維持し、撮影データを `data/sessions/` に残す。新たに成功した場合は `data/current/` を更新し、旧C/P/Oは安全のため再登録する。

## 空間登録と本番確認

`run.py` の表示画面で、以下を順に登録する。

1. **C**：正面の基準方向・空間の上下を登録。身体を傾けず、0°方向を向いて立つ（コード内10秒カウントダウン）。
2. **P**：体験者の操作位置の中心。カウントダウン後、中心で静止。
3. **O**：スピーカー円の中心。カウントダウン後、中心で静止。半径は `config.json` の実測値を使用。

キー操作：`R` 人物追跡リセット（C/P/Oは残る）、`S` 診断保存、`Q` 終了、`Z` P消去、`X` O消去。`C` を再実行した場合はOを再登録する。v14の人物ID復帰処理とO/Pの人数による操作権ルールを維持。

環境・送信の疎通確認のみ（カメラは使用しない）：

```powershell
.\.venv\Scripts\python.exe run.py --status
.\.venv\Scripts\python.exe run.py --osc-test --osc-test-seconds 8
```

カメラでの検証では、1人で腕を水平に保持、上下させる、左右に回す、歩く、片側遮蔽、2人で交差する、エリア退出・再入場などを試す。角度の急変・ID衝突・欠損復帰がないか `S` の診断データとMaxのOSCを突き合わせる。

## Maxとの通信

既存の [`Docs/OSC.md`](../../Docs/OSC.md) に合わせ、**UDP 9010** へOSC送信（Unity側は別のUDP 9000）。`/tracking/session`、`/tracking/frame`、`/tracking/active_count`、`/tracking/active_ids`、`/tracking/person/<id>/{right,left}/{room_az,room_up,az_valid,up_valid}`、`/tracking/person/<id>/frame`、`/tracking/v13/frame_end` を保持。既存の `Max/v13_arms_step1.js` は変更していない。

## 再構成の前提・限界

- エンジンは従来アップロードされたv12/v14ソースとカメラ関連モジュールから復元。Stage3の斜め撮影向けの改良検出器を使用。
- 環境構築時にRTMPoseモデルが初回ダウンロードされる場合がある。GPUでは`onnxruntime-gpu`とCUDA/cuDNNの整合が必要。問題切り分けは `run.py --device cpu`。
- **今回の`setup.py`による内部パラメータ再利用+ステレオのみ再校正は新規実装。** 実機・実際のカメラ・ボードでの精度検証は未実施。
- 時計の絶対同期やハードウェアシャッター同期はない。各カメラの`read()`復帰時刻を使うため、動くボードを用いたステレオ校正は不適切。
- 校正結果は実環境に結びつくローカルデータであり、Gitのソースだけでは復元できない。
