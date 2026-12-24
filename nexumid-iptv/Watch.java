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
 * Vigilante del reproductor (2.5.3). Una revisión por segundo mientras hay video en pantalla:
 * detecta la señal detenida, reconecta sin perder el minuto y cambia de formato si el canal se corta.
 * Los nombres cortos son las clases ofuscadas de la base 2.4.7; ver stubs/.
 */
public final class Watch implements Application.ActivityLifecycleCallbacks, Runnable {
 static final int BUFFERING=2, READY=3;
 static final Handler ui=new Handler(Looper.getMainLooper());
 static v2.r http;

 Activity cur;
 int prev, channel, tries, stalls;
 long buffered, position, since, entered, trialSince, lastRetry, readySince, played0;
 boolean played, swapped, trial;
 String original;
 final ArrayDeque<Long> cuts=new ArrayDeque<Long>();

 public static void install(Application app){app.registerActivityLifecycleCallbacks(new Watch());}

 // ---- Configuración del reproductor ----

 /** Los canales usan el cliente de siempre: muchos parten lento y no hay que cortarlos.
  *  Las películas cortan una conexión muda a los 25 s en vez de 60. */
 public static synchronized v2.r client(Activity a){
  if(!(a instanceof PlayerActivity))return P1.o.a();
  if(http==null){
   v2.q b=new v2.q();
   b.r=15000;b.s=25000;b.f=true;b.h=true;b.i=true;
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
  // En Normal parte igual que la 2.5.0; solo Alto y Máximo juntan más antes de partir.
  if(level==2){min=45000;max=120000;start=5000;again=8000;}
  else if(level==1){min=30000;max=90000;start=3500;again=6000;}
  else{min=15000;max=P1.H.d?30000:50000;start=P1.H.d?2500:2000;again=P1.H.d?5000:4000;}
  long cap;
  if(P1.H.d)cap=32L<<20;
  else cap=Math.max(64L<<20,Math.min(160L<<20,Runtime.getRuntime().maxMemory()/4));
  return new d0.k(new r0.e(),min,max,start,again,(int)cap,false);
 }

 /** Último código HTTP de un canal que no abrió, para mostrarlo. */
 static String code="";
 public static void error(V.H e){
  code="";
  int n=0;
  for(Throwable t=e;t!=null&&n<8;t=t.getCause(),n++){
   java.util.regex.Matcher m=java.util.regex.Pattern.compile("Response code: (\\d{3})").matcher(String.valueOf(t.getMessage()));
   if(m.find()){code=m.group(1);return;}
  }
 }

 /** El canal trae audio que el motor normal no sabe leer, o ninguno que reconozca. */
 static boolean mute(d0.D d){
  for(Object o:(List)(Object)d.C().a){
   V.Z g=(V.Z)o;
   if(g.b.c==1)for(int i=0;i<g.a;i++)if(g.c(i))return false;
  }
  return true;
 }

 // ---- Vigilancia ----

 void reset(){
  prev=0;channel=-1;tries=0;stalls=0;buffered=position=0;
  since=entered=readySince=SystemClock.elapsedRealtime();lastRetry=0;
  played=swapped=trial=false;original=null;cuts.clear();
 }
 public void onActivityResumed(Activity a){
  if(!(a instanceof LiveActivity||a instanceof PlayerActivity))return;
  if(a instanceof PlayerActivity)Pistas.bind((PlayerActivity)a);
  cur=a;reset();ui.removeCallbacks(this);ui.postDelayed(this,1000);
 }
 public void onActivityPaused(Activity a){if(a==cur){cur=null;ui.removeCallbacks(this);Vlc.stop();}}
 /** Una sola vez: olvida los formatos por canal que la 2.5.1 pudo guardar mal. */
 public void onActivityCreated(Activity a,Bundle b){
  SharedPreferences sp=D2.e.a;
  if(sp==null||sp.getBoolean("fmt_252",false))return;
  SharedPreferences.Editor e=sp.edit();
  for(String k:new ArrayList<String>(sp.getAll().keySet()))if(k.startsWith("live_fmt_ch:"))e.remove(k);
  e.putBoolean("fmt_252",true).apply();
 }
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
  if(Vlc.on()){Vlc.tick(a,c);prev=0;return;}
  int st=d.G(), before=prev;
  if(st==READY&&before!=READY)played0=now;
  long idle=idle(d,st,now);
  if(st==READY){played=true;trial=false;}
  // Un corte cuenta solo si el canal ya llevaba un rato reproduciendo.
  if(prev==READY&&st!=READY&&d.F()&&now-played0>8000){
   cuts.addLast(now);
   android.util.Log.i("NexumWatch","corte "+cuts.size());
  }
  while(!cuts.isEmpty()&&now-cuts.peekFirst()>180000)cuts.removeFirst();
  prev=st;

  // El motor normal no puede con este canal: sin imagen, sin audio, o no partió en ningún formato.
  if(st==READY&&(a.m0!=null||now-readySince>5000&&now-readySince<9000&&mute(d))){Vlc.start(a,c,true);return;}
  if(!a.l0&&a.k0&&!trial&&a.i0>=2&&st!=READY){Vlc.start(a,c,false);return;}

  if(trial&&now-trialSince>45000){
   trial=false;format(a,c,original,"Volviendo a la señal anterior…");since=now;return;
  }
  if(!swapped&&played&&cuts.size()>=5){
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
  // Mientras el canal no haya partido, manda la lógica original de la app.
  if(!trial&&a.l0&&idle>18000){
   android.util.Log.i("NexumWatch","canal detenido, reconecta");
   // Un congelamiento largo pesa el doble que un corte breve.
   cuts.addLast(now);cuts.addLast(now);
   since=now;a.i0++;
   if(a.L!=null){a.L.setText("Reconectando…");a.L.setVisibility(View.VISIBLE);}
   // No sirve el reintento de la app: solo hace prepare(), que no actúa si el reproductor sigue cargando.
   a.o0.removeCallbacks(a.t0);
   a.x(c,a.j0);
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
  Pistas.tick(a,d);
  long now=SystemClock.elapsedRealtime();
  int st=d.G();
  long idle=idle(d,st,now);
  prev=st;
  if(st==READY){played=true;if(now-readySince>30000)tries=stalls=0;}
  // Si ya estaba reproduciendo, no se rinde al tercer error seguido.
  if(played&&a.L>=2&&tries<10){tries++;a.L=1;}
  if(idle>(played?28000:60000)&&stalls<10){
   stalls++;since=now;
   android.util.Log.i("NexumWatch","pelicula detenida, reconecta");
   Toast.makeText(a,"Reconectando…",Toast.LENGTH_SHORT).show();
   // stop + prepare: conserva la posición y abre una conexión nueva.
   d.d0();d.B.c(1,d.F());d.Y(null);
   d.N();d.j();
  }
 }
}
