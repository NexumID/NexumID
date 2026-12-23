package cl.nexumid;
import android.app.*;
import android.content.SharedPreferences;
import android.os.*;
import android.view.View;
import android.widget.Toast;
import com.nexumid.iptv.ui.LiveActivity;
import com.nexumid.iptv.ui.PlayerActivity;
import java.util.*;

/**
 * Vigilante del reproductor (2.5.1). Una revisión por segundo mientras hay video en pantalla:
 * detecta la señal detenida, reconecta sin perder el minuto y cambia de formato si el canal se corta.
 * Los nombres cortos son las clases ofuscadas de la base 2.4.7; ver stubs/.
 */
public final class Watch implements Application.ActivityLifecycleCallbacks, Runnable {
 static final int BUFFERING=2, READY=3;
 static final Handler ui=new Handler(Looper.getMainLooper());
 /** Prefiere decodificadores por software después de un fallo del decodificador del equipo. */
 static volatile boolean soft;
 static v2.r http;

 Activity cur;
 int prev, channel, tries, stalls;
 long buffered, position, since, entered, trialSince, lastRetry, readySince;
 boolean played, swapped, trial;
 String original;
 final ArrayDeque<Long> cuts=new ArrayDeque<Long>();

 public static void install(Application app){app.registerActivityLifecycleCallbacks(new Watch());}

 // ---- Configuración del reproductor ----

 /** Cliente de red del reproductor: corta una conexión muda a los 12 s (el de las listas espera 60 s). */
 public static synchronized v2.r client(){
  if(http==null){
   v2.q b=new v2.q();
   b.r=10000;b.s=12000;b.f=true;b.h=true;b.i=true;
   b.c.addAll(P1.o.a().j);
   http=new v2.r(b);
  }
  return http;
 }

 /** Reserva de video según el ajuste del cliente, con tope de memoria según el equipo. */
 public static d0.k control(){
  SharedPreferences sp=D2.e.a;
  int level=sp==null?0:sp.getInt("buffer",0);
  int min,max,start,again;
  if(level==2){min=45000;max=120000;start=8000;again=12000;}
  else if(level==1){min=30000;max=90000;start=5000;again=8000;}
  else{min=20000;max=50000;start=3000;again=6000;}
  long cap;
  if(P1.H.d)cap=32L<<20;
  else cap=Math.max(64L<<20,Math.min(160L<<20,Runtime.getRuntime().maxMemory()/4));
  return new d0.k(new r0.e(),min,max,start,again,(int)cap,false);
 }

 public static void error(V.H e){
  if(e!=null&&e.h>=4000&&e.h<5000)soft=true;
 }

 public static List order(List in){
  if(!soft||in==null||in.size()<2)return in;
  ArrayList<Object> first=new ArrayList<Object>(), rest=new ArrayList<Object>();
  for(Object o:in){
   String n=((k0.p)o).a.toLowerCase(Locale.ROOT);
   if(n.startsWith("omx.google.")||n.startsWith("c2.android.")||n.startsWith("c2.google.")||n.contains("ffmpeg"))first.add(o);
   else rest.add(o);
  }
  first.addAll(rest);
  return first;
 }

 // ---- Vigilancia ----

 void reset(){
  prev=0;channel=-1;tries=0;stalls=0;buffered=position=0;
  since=entered=readySince=SystemClock.elapsedRealtime();lastRetry=0;
  played=swapped=trial=false;original=null;cuts.clear();soft=false;
 }
 public void onActivityResumed(Activity a){
  if(!(a instanceof LiveActivity||a instanceof PlayerActivity))return;
  cur=a;reset();ui.removeCallbacks(this);ui.postDelayed(this,1000);
 }
 public void onActivityPaused(Activity a){if(a==cur){cur=null;ui.removeCallbacks(this);}}
 public void onActivityCreated(Activity a,Bundle b){}
 public void onActivityStarted(Activity a){}
 public void onActivityStopped(Activity a){}
 public void onActivitySaveInstanceState(Activity a,Bundle b){}
 public void onActivityDestroyed(Activity a){}

 public void run(){
  Activity a=cur;
  if(a==null||a.isFinishing())return;
  try{
   if(a instanceof LiveActivity)live((LiveActivity)a);else movie((PlayerActivity)a);
  }catch(Throwable t){android.util.Log.w("NexumWatch",t);}
  ui.postDelayed(this,1000);
 }

 /** Actualiza las marcas de avance y devuelve los milisegundos que lleva detenida la carga. */
 long idle(d0.D d,int state,long now){
  long b=d.g0.q, p=d.g0.s;
  if(state!=prev){since=now;if(state==BUFFERING)entered=now;if(state==READY)readySince=now;}
  if(b!=buffered||p!=position){buffered=b;position=p;since=now;}
  if(state!=BUFFERING||!d.F())since=now;
  return now-since;
 }

 void live(LiveActivity a){
  d0.D d=a.W;P1.m c=a.d0;
  if(d==null||c==null)return;
  long now=SystemClock.elapsedRealtime();
  if(c.a!=channel){reset();channel=c.a;}
  int st=d.G();
  long idle=idle(d,st,now);
  if(st==READY){played=true;trial=false;}
  if(prev==READY&&st!=READY&&d.F()){
   cuts.addLast(now);
   android.util.Log.i("NexumWatch","corte "+cuts.size());
  }
  while(!cuts.isEmpty()&&now-cuts.peekFirst()>120000)cuts.removeFirst();
  prev=st;

  if(trial&&now-trialSince>20000){
   trial=false;format(a,c,original,"Volviendo a la señal anterior…");since=now;return;
  }
  if(!swapped&&played&&cuts.size()>=3){
   swapped=trial=true;trialSince=now;original=a.j0;cuts.clear();
   format(a,c,"m3u8".equals(original)?"ts":"m3u8","Buscando la señal más estable…");
   since=now;return;
  }
  if(a.i0>=8&&st!=READY){
   if(lastRetry==0)lastRetry=now;
   if(now-lastRetry>45000){lastRetry=now;since=now;a.x(c,a.j0);}
   return;
  }
  lastRetry=0;
  if(!trial&&idle>12000){
   android.util.Log.i("NexumWatch","canal detenido, reconecta");
   since=now;
   if(!a.l0&&!a.k0)a.i0=Math.max(a.i0,2);
   LiveActivity.o(a);
  }
 }

 /** Repite el canal en otro formato. La app guarda el formato por canal en cuanto reproduce. */
 void format(LiveActivity a,P1.m c,String f,String text){
  android.util.Log.i("NexumWatch","formato "+f);
  a.o0.removeCallbacks(a.t0);
  a.j0=f;a.m0=null;a.k0=true;a.l0=false;a.i0=0;
  if(a.L!=null){a.L.setText(text);a.L.setVisibility(View.VISIBLE);}
  a.x(c,f);
 }

 void movie(PlayerActivity a){
  d0.D d=a.I;
  if(d==null)return;
  long now=SystemClock.elapsedRealtime();
  int st=d.G();
  long idle=idle(d,st,now);
  prev=st;
  if(st==READY){played=true;if(now-readySince>30000)tries=stalls=0;}
  // Si ya estaba reproduciendo, no se rinde al tercer error seguido.
  if(played&&a.L>=2&&tries<10){tries++;a.L=1;}
  if(idle>(played?14000:25000)&&stalls<10){
   stalls++;since=now;
   android.util.Log.i("NexumWatch","pelicula detenida, reconecta");
   Toast.makeText(a,"Reconectando…",Toast.LENGTH_SHORT).show();
   // stop + prepare: conserva la posición y abre una conexión nueva.
   d.d0();d.B.c(1,d.F());d.Y(null);
   d.N();d.j();
  }
 }
}
