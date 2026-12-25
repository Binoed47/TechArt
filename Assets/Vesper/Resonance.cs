using UnityEngine;
using UnityEngine.Playables;
[ExecuteAlways]
public class Resonance : MonoBehaviour {
 public PlayableDirector sequence;
 public Light halo;
 public ParticleSystem burst;
 public void Ignite(){ if(Application.isPlaying) burst.Play(); }
 void LateUpdate(){if(sequence) Sample((float)sequence.time);}
 public void Sample(float t){
 float g=Mathf.SmoothStep(0,1,Mathf.InverseLerp(9,14,t));
 Shader.SetGlobalFloat("_AwakeGate",g);
 Shader.SetGlobalFloat("_VTime",t);
 if(halo) halo.intensity=g*(24+3*Mathf.Sin(7*t)+150*Mathf.InverseLerp(15.7f,17,t));
 }
}
