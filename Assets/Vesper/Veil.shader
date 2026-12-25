Shader "Vesper/Veil" {
Properties { _Mode("Mode",Float)=0 }
SubShader { Tags {"RenderPipeline"="UniversalPipeline" "Queue"="Transparent" "RenderType"="Transparent"}
Pass {
Cull Off ZWrite Off Blend SrcAlpha OneMinusSrcAlpha
HLSLPROGRAM
#pragma vertex vert
#pragma fragment frag
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
float _Mode, _AwakeGate, _EndLight, _VTime;
struct a {float4 p:POSITION;float2 uv:TEXCOORD0;float4 c:COLOR;};
struct b {float4 p:SV_POSITION;float2 uv:TEXCOORD0;float4 c:COLOR;float3 w:TEXCOORD1;};
b vert(a v){b o;o.w=TransformObjectToWorld(v.p.xyz);o.p=TransformWorldToHClip(o.w);if(_Mode>3.5)o.p.xy=(v.uv*2-1)*o.p.w*1.01;o.uv=v.uv;o.c=v.c;return o;}
float hash(float2 p){float3 q=frac(p.xyx*.1031);q+=dot(q,q.yzx+33.33);return frac((q.x+q.y)*q.z);}
float n(float2 p){float2 i=floor(p),f=frac(p);f=f*f*(3-2*f);return lerp(lerp(hash(i),hash(i+float2(1,0)),f.x),lerp(hash(i+float2(0,1)),hash(i+1),f.x),f.y);}
float fb(float2 p){return .5*n(p)+.25*n(p*2.13)+.15*n(p*4.4)+.1*n(p*9);}
float4 frag(b i):SV_Target{
float2 p=i.uv*2-1;float r=length(p),t=_VTime;
if(_Mode>3.5){float k=smoothstep(16.55,17.1,t);float a=1-smoothstep(0,1.3,t)+k;float x=abs(p.x)*_ScreenParams.x/_ScreenParams.y,y=abs(p.y);float mark=min(abs(x+y-.145),abs(x+y-.106));float m=(1-smoothstep(.002,.006,mark))*smoothstep(17.7,18.55,t)*(1-smoothstep(19.2,20,t));return float4(lerp(float3(2,3,3),float3(.002,.004,.009),smoothstep(17.15,17.95,t))+m*float3(.95,.57,.23),saturate(a));}
if(_Mode<.5){
float3 d=normalize(i.w-_WorldSpaceCameraPos);
float s=length(d-normalize(float3(-.32,.315,1)));
float f=fb(d.xz/max(.06,d.y)*float2(1.1,3)+t*.017);
float3 sky=lerp(float3(1,.46,.24),float3(.045,.15,.23),smoothstep(.01,.52,d.y));
sky+=float3(1,.49,.18)*(.1/(s+.05)+5*(1-smoothstep(.04,.043,s)));
sky=lerp(sky,float3(.34,.21,.23)+.14*f+float3(.6,.25,.13)*exp(-s*4),smoothstep(.48,.74,f)*.86);
return float4(lerp(float3(.45,.32,.27),sky,smoothstep(.005,.135,d.y)),1);}
if(_Mode<1.5){
float g=_AwakeGate;clip(g-.001);p/=max(.001,g);r=length(p);clip(1-r);
float h=atan2(p.y,p.x)+r*5-t*1.6;
float2 q=float2(cos(h),sin(h))*r;
float f=fb(q*5+t*.34);
float v=pow(abs(sin(13*r-3*t+f*10)),8)*.6+f*f*2;
float edge=pow(r,12)*4+.03/(r+.008);
return float4(float3(.018,.58,.7)*(v+edge)+float3(.5,1,1)*pow(f,6)*6,1);}
if(_Mode<2.5)return float4(i.c.rgb*4,i.c.a*pow(saturate(1-r),2));
return float4(i.c.rgb,i.c.a*saturate(1-r*r)*.22);
}
ENDHLSL
}}}


