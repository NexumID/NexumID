package cl.nexumid;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.*;
import android.util.Log;
import android.view.*;
import android.widget.FrameLayout;
import com.nexumid.iptv.ui.LiveActivity;
import java.util.ArrayList;
import org.videolan.libvlc.LibVLC;
import org.videolan.libvlc.Media;
import org.videolan.libvlc.MediaPlayer;

/**
 * Segundo motor para TV en vivo (2.5.3). Entra solo cuando el normal no puede con un canal
 * (MPEG-2 sin decodificador, audio desconocido o canal que no parte) y se carga recién ahí.
 */
public final class Vlc implements MediaPlayer.EventListener, View.OnLayoutChangeListener {
 static final int VIEW=0x7f0a00e2; // playerView
 static final Handler ui=new Handler(Looper.getMainLooper());
 static LibVLC lib;
 static Vlc now;
 static boolean broken;

 final LiveActivity a; final P1.m c; final boolean remember;
 MediaPlayer mp; TextureView view; String format; int fails; boolean played;
 long changed=SystemClock.elapsedRealtime();
 final Runnable open=new Runnable(){public void run(){if(now==Vlc.this)open();}};

 Vlc(LiveActivity a,P1.m c,boolean remember){this.a=a;this.c=c;this.remember=remember;format="ts".equals(a.j0)?"ts":"m3u8";}

 static boolean on(){return now!=null;}
 static String key(P1.m c){return "vlc_ch:"+(P1.H.h().k+"|"+c.a).hashCode();}

 /** Llamado antes de abrir un canal en el motor normal: true si ya se sabe que necesita este. */
 public static boolean direct(LiveActivity a,P1.m c){
  try{
   if(broken||D2.e.a==null||!D2.e.a.getBoolean(key(c),false))return false;
   if(now==null||now.c.a!=c.a)start(a,c,true);
   return now!=null;
  }catch(Throwable t){return false;}
 }

 static void start(LiveActivity a,P1.m c,boolean remember){
  if(broken)return;
  stop();
  Log.i("NexumWatch","motor VLC canal "+c.a);
  a.o0.removeCallbacks(a.t0);
  d0.D d=a.W;
  d.d0();d.B.c(1,d.F());d.Y(null);
  now=new Vlc(a,c,remember);
  now.status("Adaptando el canal a tu equipo…");
  // El servicio puede permitir una sola conexión: espera a que se cierre la anterior.
  ui.postDelayed(now.open,1200);
 }

 /** Se llama al cambiar de canal o salir. La parada va en otro hilo porque puede esperar a la red. */
 public static void stop(){
  Vlc v=now;now=null;
  if(v!=null){ui.removeCallbacks(v.open);v.close(true);}
 }

 void status(String s){
  if(a.L!=null){if(s==null)a.L.setVisibility(View.GONE);else{a.L.setText(s);a.L.setVisibility(View.VISIBLE);}}
  if(a.K!=null)a.K.setVisibility(s==null||fails>=6?View.GONE:View.VISIBLE);
 }

 void open(){
  try{
   if(lib==null){
    ArrayList<String> o=new ArrayList<String>();
    o.add("--no-stats");o.add("--no-sub-autodetect-file");o.add("--http-reconnect");
    lib=new LibVLC(a.getApplicationContext(),o);
    String ua=D2.e.a.getString("ua",null);
    if(ua==null||ua.trim().isEmpty())ua="Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36 (KHTML, like Gecko) NexumIDIPTV/1.0";
    lib.setUserAgent("NexumID IPTV",ua);
   }
   B.g s=P1.H.h();
   String url=s.k+"/live/"+B.g.l((String)s.i)+"/"+B.g.l((String)s.j)+"/"+c.a+"."+format;
   ViewGroup box=(ViewGroup)a.findViewById(VIEW);
   view=new TextureView(a);view.setKeepScreenOn(true);
   box.addView(view,new FrameLayout.LayoutParams(-1,-1,Gravity.CENTER));
   view.addOnLayoutChangeListener(this);
   mp=new MediaPlayer(lib);
   mp.setEventListener(this);
   mp.getVLCVout().setVideoView(view);
   mp.getVLCVout().setWindowSize(Math.max(1,box.getWidth()),Math.max(1,box.getHeight()));
   mp.getVLCVout().attachViews();
   Media m=new Media(lib,Uri.parse(url));
   m.setHWDecoderEnabled(true,false);
   m.addOption(":network-caching="+(P1.H.d?2500:3000));
   mp.setMedia(m);m.release();
   changed=SystemClock.elapsedRealtime();
   mp.play();
  }catch(Throwable t){
   Log.w("NexumWatch","VLC no disponible",t);
   broken=true;stop();
   a.x(c,a.j0);
  }
 }

 public void onLayoutChange(View v,int l,int t,int r,int b,int ol,int ot,int or,int ob){
  if(mp!=null&&r>l&&b>t)mp.getVLCVout().setWindowSize(r-l,b-t);
 }

 public void onEvent(MediaPlayer.Event e){
  if(now!=this)return;
  switch(e.type){
   case MediaPlayer.Event.Buffering:
    if(e.getBuffering()>=100f&&played)status(null);
    break;
   case MediaPlayer.Event.TimeChanged:
    changed=SystemClock.elapsedRealtime();
    if(!played){
     played=true;fails=0;status(null);
     Log.i("NexumWatch","VLC reproduce "+format);
     if(remember)D2.e.a.edit().putBoolean(key(c),true).apply();
    }
    break;
   case MediaPlayer.Event.EncounteredError:
   case MediaPlayer.Event.EndReached:
    ui.post(new Runnable(){public void run(){if(now==Vlc.this)retry();}});
    break;
  }
 }

 void retry(){
  Log.i("NexumWatch","VLC reintenta "+fails);
  fails++;close(false);
  if(!played)format="ts".equals(format)?"m3u8":"ts";
  played=false;changed=SystemClock.elapsedRealtime()+5000;
  if(fails==4&&remember)D2.e.a.edit().remove(key(c)).apply();
  boolean lost=fails>=6;
  status(lost?"Canal sin señal en este momento"+(Watch.code.isEmpty()?"":" (código "+Watch.code+")")+". Prueba otro":"Reconectando…");
  ui.removeCallbacks(open);
  ui.postDelayed(open,lost?45000:2000);
  if(lost)changed+=45000;
 }

 /** Una vez por segundo, desde Watch. */
 static void tick(LiveActivity a,P1.m c){
  Vlc v=now;
  if(v.c.a!=c.a||v.a!=a){stop();return;}
  if(v.mp!=null&&SystemClock.elapsedRealtime()-v.changed>(v.played?18000:40000))v.retry();
 }

 void close(boolean last){
  final MediaPlayer p=mp;mp=null;
  if(view!=null){view.removeOnLayoutChangeListener(this);}
  if(p!=null){
   p.setEventListener(null);
   try{p.getVLCVout().detachViews();}catch(Throwable ignored){}
   new Thread("vlc-stop"){public void run(){try{p.stop();}catch(Throwable ignored){}try{p.release();}catch(Throwable ignored){}}}.start();
  }
  if(view!=null){ViewGroup g=(ViewGroup)view.getParent();if(g!=null)g.removeView(view);view=null;}
 }
}
