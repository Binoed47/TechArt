Shader "Vesper/Wild" {
SubShader {Tags {"RenderPipeline"="UniversalPipeline"}
Pass {Cull Off
HLSLPROGRAM
#pragma vertex vert
#pragma fragment frag
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
float _VTime;
struct a{float4 p:POSITION;float4 c:COLOR;float3 n:NORMAL;};
struct b{float4 p:SV_POSITION;float3 c:COLOR;};
b vert(a i){b o;float3 p=i.p.xyz;
p.x+=sin(_VTime*2+p.x*.72+p.z*.42)*.08*saturate(p.y);
o.p=TransformWorldToHClip(p);
float l=saturate(dot(i.n,normalize(float3(-.5,.4,.7))));
float d=distance(p,_WorldSpaceCameraPos);
o.c=lerp(pow(abs(i.c.rgb),2.2)*(.36+l*float3(1.6,1,.6)),float3(.45,.32,.27),1-exp(-.015*d));
return o;}
float4 frag(b i):SV_Target{return float4(i.c,1);}
ENDHLSL
}}}
