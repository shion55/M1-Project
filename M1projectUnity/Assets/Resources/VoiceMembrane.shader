Shader "M1/VoiceMembrane"
{
    Properties
    {
        [PerRendererData] _MainTex ("UI", 2D) = "white" {}
        _Mist ("Mist", 2D) = "gray" {}
        [HideInInspector] _ButtonLight ("Button light", Vector) = (1,1,1,1)
        [HideInInspector] _ButtonMid ("Button midtone", Vector) = (1,1,1,1)
        [HideInInspector] _ButtonShade ("Button shade", Vector) = (1,1,1,1)
        [HideInInspector] _Radius ("Resting radius", Float) = 0.861244
        [HideInInspector] _Pressed ("Pressed", Vector) = (1,1,1,1)
        [HideInInspector] _Light ("Light", Vector) = (1,1,1,1)
        [HideInInspector] _Middle ("Middle", Vector) = (1,1,1,1)
        [HideInInspector] _Shadow ("Shadow", Vector) = (1,1,1,1)
        _Form ("Breath", Range(0,1)) = 1
        _Touch ("Touch", Range(0,1)) = 0
    }
    SubShader
    {
        Tags { "Queue"="Transparent" "RenderType"="Transparent" "IgnoreProjector"="True" }
        Cull Off Lighting Off ZWrite Off ZTest [unity_GUIZTestMode]
        Blend SrcAlpha OneMinusSrcAlpha
        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma target 2.0
            #include "UnityCG.cginc"
            sampler2D _Mist;
            half _Form, _Touch, _Radius;
            half4 _ButtonLight, _ButtonMid, _ButtonShade, _Pressed;
            half4 _Light, _Middle, _Shadow;
            struct Varyings
            {
                float4 vertex : SV_POSITION;
                float2 p : TEXCOORD0;
                float4 drift : TEXCOORD1;
                half2 opacity : TEXCOORD2;
            };

            Varyings vert(appdata_full v)
            {
                Varyings o;
                o.vertex = UnityObjectToClipPos(v.vertex);
                o.p = v.texcoord.xy * 2 - 1;
                // Vertex red encodes a phase so every instance can share the material.
                float phase = v.color.r * 13;
                float t = _Time.y * (.24 + .011 * phase);
                o.drift = sin(t * float4(1, .73, -.87, 1.17) + phase + float4(0, 2, 4, 1));
                o.opacity = half2(v.color.a, v.color.r);
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                // A small compression, stronger vertically. The input area stays fixed.
                float2 p = i.p * (1 + _Touch * float2(.027,.044));
                half radius = length(p);
                half warp = 0;
                half cloud = .5;
                half a = 0;
                if (_Form > 0)
                {
                    a = tex2D(_Mist, .5 + p*.29 + i.drift.xy*.155).r - .5;
                    half b = tex2D(_Mist, .5 + float2(-p.y,p.x)*.38 + i.drift.zw*.105).r - .5;
                    warp = a*.071 + b*.034
                        + .016 * dot(float2(p.x*p.x-p.y*p.y,2*p.x*p.y),i.drift.yz);
                    cloud = smoothstep(-.37,.42,a + b*.72 + .14*p.y - .11*p.x);
                }
                half distanceIn = _Radius - radius + _Form * (.014 + .016*i.drift.w - warp);
                half softness = lerp(.006,.043,_Form);
                half edge = smoothstep(-softness,softness,distanceIn);

                // Broad diffuse light, with a soft inner shadow along the underside.
                // Use the moving contour for the shade so it follows the membrane.
                half2 q = p / _Radius;
                half2 offset = q - half2(-.34,.49);
                half diffuse = 1 - smoothstep(0,1.35,dot(offset,offset));
                half falloff = 1 - smoothstep(0,.34,distanceIn/_Radius);
                half shade = falloff * (.16 - .105*q.y + .04*q.x);
                half tone = .465 + .30*q.y - .12*q.x + .235*diffuse - shade;
                half veil = 1 - smoothstep(.012,.24,abs(distanceIn-.047+a*.036));
                tone += _Form * (.55*(cloud-.5) - .19*veil + .045*i.opacity.y);
                half3 low = lerp(_ButtonShade.rgb,_Shadow.rgb,_Form);
                half3 mid = lerp(_ButtonMid.rgb,_Middle.rgb,_Form);
                half3 high = lerp(_ButtonLight.rgb,_Light.rgb,_Form);
                half3 rgb = lerp(low,mid,smoothstep(0,.54,tone));
                rgb = lerp(rgb,high,smoothstep(.48,.99,tone));
                rgb = lerp(rgb,_Pressed.rgb,.34*_Touch*(1-_Form));
                #ifndef UNITY_COLORSPACE_GAMMA
                rgb = GammaToLinearSpace(rgb);
                #endif
                half alpha = edge * lerp(1,.76 + .14*veil + .07*cloud,_Form);
                return half4(rgb, alpha*i.opacity.x);
            }
            ENDCG
        }
    }
}
