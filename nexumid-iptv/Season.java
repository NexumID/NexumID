package cl.nexumid;
import android.app.*;
import android.content.Context;
import android.content.res.Configuration;
import android.os.*;
import android.util.DisplayMetrics;
import android.view.*;
import android.widget.ImageView;
import android.graphics.*;
import android.graphics.drawable.Drawable;
import java.io.*;
import java.net.*;
import java.util.*;
import java.util.concurrent.*;
import org.json.JSONObject;

/**
 * Fondo remoto de temporada. Desde 2.4.9 solo el menú principal (TV en vivo, Películas y Series)
 * lleva la etiqueta nxSeason. La imagen se decodifica en ARGB_8888 al tamaño de la pantalla,
 * se guarda en caché local y se conserva ante fallos de red.
 */
public final class Season implements Application.ActivityLifecycleCallbacks {
 static final String BASE="https://raw.githubusercontent.com/NexumID/NexumID/main/";
 static final int MAX=3145728, TINT=0x68020a18;
 static final long EVERY=300000L;
 static final ExecutorService pool=Executors.newSingleThreadExecutor();
 static final Handler ui=new Handler(Looper.getMainLooper());
 static final Bitmap[] cache=new Bitmap[2];
 /** Ruta en pantalla por orientación: null sin dato todavía, "" fondo original. */
 static final String[] current=new String[2];
 static final long[] checked=new long[2];
 static final boolean[] busy=new boolean[2];
 static File dir;
 static int longSide=1920, shortSide=1080;
 final Map<ImageView,Drawable> defaults=new WeakHashMap<>();

 public static void install(Application app){
  dir=new File(app.getCacheDir(),"nx_fondo");
  DisplayMetrics m=app.getResources().getDisplayMetrics();
  int a=Math.max(m.widthPixels,m.heightPixels), b=Math.min(m.widthPixels,m.heightPixels);
  ActivityManager am=(ActivityManager)app.getSystemService(Context.ACTIVITY_SERVICE);
  boolean low=am==null||am.getMemoryClass()<96;
  int cap=low?1280:1920;
  if(a>0&&b>0){
   float s=Math.min(1f,(float)cap/a);
   longSide=Math.max(640,Math.round(a*s));
   shortSide=Math.max(360,Math.round(b*s));
  }
  app.registerActivityLifecycleCallbacks(new Season());
  Watch.install(app);
  Descargas.install(app);
  Cartel.install(app);
 }
 public void onActivityCreated(Activity a, Bundle b){}
 public void onActivityStarted(Activity a){}
 public void onActivityPaused(Activity a){}
 public void onActivityStopped(Activity a){}
 public void onActivitySaveInstanceState(Activity a,Bundle b){}
 public void onActivityDestroyed(Activity a){}

 static byte[] load(String path,int max)throws Exception {
  HttpURLConnection c=(HttpURLConnection)new URL(BASE+path+"?t="+System.currentTimeMillis()/EVERY).openConnection();
  c.setConnectTimeout(5000); c.setReadTimeout(9000); c.setInstanceFollowRedirects(false);
  try{
   if(c.getResponseCode()!=200||c.getContentLength()>max)throw new IOException();
   try(InputStream in=c.getInputStream();ByteArrayOutputStream buf=new ByteArrayOutputStream()){
    byte[] block=new byte[16384];int n;
    while((n=in.read(block))!=-1){if(buf.size()+n>max)throw new IOException();buf.write(block,0,n);}
    return buf.toByteArray();
   }
  }finally{c.disconnect();}
 }
 static boolean valid(String p){return p!=null&&p.matches("fondos/[A-Za-z0-9_-]{1,64}\\.(jpg|jpeg|png|webp)");}

 /** {ruta, fin} vigentes; {"",""} si la temporada está apagada; null si no hubo respuesta. */
 static String[] remote(int k){
  try{
   JSONObject j=new JSONObject(new String(load("updates/fondo.json",8192),"UTF-8"));
   long now=System.currentTimeMillis(), end=j.optLong("end",Long.MAX_VALUE);
   String p=j.optString(k==0?"tv":"mobile","");
   if(!j.optBoolean("enabled",false)||now<j.optLong("start",0)||now>=end||!valid(p))return new String[]{"",""};
   return new String[]{p,String.valueOf(end)};
  }catch(Exception e){return null;}
 }

 static File file(String path){return new File(dir,path.substring(path.lastIndexOf('/')+1));}
 static File marker(int k){return new File(dir,k==0?"tv.txt":"mobile.txt");}
 static byte[] read(File f)throws IOException{
  long n=f.length();
  if(n<1||n>MAX)throw new IOException();
  byte[] b=new byte[(int)n];
  try(DataInputStream in=new DataInputStream(new FileInputStream(f))){in.readFully(b);}
  return b;
 }
 static void write(File f,byte[] data)throws IOException{
  dir.mkdirs();
  File t=new File(dir,f.getName()+".tmp");
  try(FileOutputStream o=new FileOutputStream(t)){o.write(data);}
  if(!t.renameTo(f)){t.delete();throw new IOException();}
 }
 /** Último fondo guardado y vigente para la orientación, o null. */
 static String saved(int k){
  try{
   String[] s=new String(read(marker(k)),"UTF-8").split("\n");
   if(s.length==2&&valid(s[0])&&System.currentTimeMillis()<Long.parseLong(s[1])&&file(s[0]).isFile())return s[0];
  }catch(Exception ignored){}
  return null;
 }
 static void prune(){
  Set<String> keep=new HashSet<>();
  for(int i=0;i<2;i++){String p=saved(i);if(p!=null){keep.add(file(p).getName());keep.add(marker(i).getName());}}
  File[] all=dir.listFiles();
  if(all!=null)for(File f:all)if(!keep.contains(f.getName()))f.delete();
 }

 /** Decodifica al tamaño justo para cubrir la pantalla, sin pérdida de color. */
 static Bitmap decode(byte[] b,int k){
  BitmapFactory.Options o=new BitmapFactory.Options();o.inJustDecodeBounds=true;
  BitmapFactory.decodeByteArray(b,0,b.length,o);
  if(o.outWidth<1||o.outHeight<1||o.outWidth>4096||o.outHeight>4096)return null;
  int tw=k==0?longSide:shortSide, th=k==0?shortSide:longSide;
  float need=Math.max((float)tw/o.outWidth,(float)th/o.outHeight);
  int s=1;
  while(need*s*2<=1f)s*=2;
  o.inJustDecodeBounds=false;o.inSampleSize=s;o.inPreferredConfig=Bitmap.Config.ARGB_8888;
  float rest=need*s;
  if(rest<0.95f){o.inScaled=true;o.inDensity=1000;o.inTargetDensity=Math.max(1,Math.round(1000*rest));}
  Bitmap r=BitmapFactory.decodeByteArray(b,0,b.length,o);
  if(r!=null)r.setDensity(Bitmap.DENSITY_NONE);
  return r;
 }

 void paint(ImageView v,Bitmap b){
  if(b==null){v.clearColorFilter();v.setImageDrawable(defaults.get(v));}
  else{v.setImageBitmap(b);v.setColorFilter(TINT,PorterDuff.Mode.SRC_OVER);}
 }
 static int side(View v){return v.getResources().getConfiguration().orientation==Configuration.ORIENTATION_PORTRAIT?1:0;}
 void show(final int k,final String path,final Bitmap bmp,final boolean done){
  ui.post(new Runnable(){public void run(){
   current[k]=path;cache[k]=bmp;
   if(done){busy[k]=false;checked[k]=SystemClock.elapsedRealtime();}
   for(ImageView img:new ArrayList<ImageView>(defaults.keySet()))
    if(img!=null&&side(img)==k)paint(img,bmp);
  }});
 }
 void refresh(final int k){
  busy[k]=true;
  pool.execute(new Runnable(){public void run(){
   String path=current[k];Bitmap bmp=cache[k];
   try{
    if(path==null){
     String last=saved(k);
     if(last!=null){Bitmap b=decode(read(file(last)),k);if(b!=null){path=last;bmp=b;show(k,path,bmp,false);}}
    }
    String[] r=remote(k);
    if(r!=null){
     if(r[0].isEmpty()){
      path="";bmp=null;marker(k).delete();prune();
     }else if(!r[0].equals(path)){
      File f=file(r[0]);
      byte[] data=f.isFile()?read(f):load(r[0],MAX);
      Bitmap b=decode(data,k);
      if(b!=null){
       if(!f.isFile())write(f,data);
       write(marker(k),(r[0]+"\n"+r[1]).getBytes("UTF-8"));
       prune();path=r[0];bmp=b;
      }
     }
    }
   }catch(Throwable ignored){}
   show(k,path,bmp,true);
  }});
 }
 public void onActivityResumed(Activity a){
  final View view=a.getWindow().getDecorView().findViewWithTag("nxSeason");
  if(!(view instanceof ImageView))return;
  final ImageView v=(ImageView)view;
  if(!defaults.containsKey(v))defaults.put(v,v.getDrawable());
  final int k=side(v);
  paint(v,cache[k]);
  if(busy[k]||checked[k]!=0&&SystemClock.elapsedRealtime()-checked[k]<EVERY)return;
  refresh(k);
 }
}
