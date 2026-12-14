package cl.nexumid;
import android.app.*;
import android.os.*;
import android.view.*;
import android.widget.ImageView;
import android.graphics.*;
import java.io.*;
import java.net.*;
import java.util.*;
import java.util.concurrent.*;
import org.json.JSONObject;

public final class Season implements Application.ActivityLifecycleCallbacks {
 static final String BASE="https://raw.githubusercontent.com/NexumID/NexumID/main/";
 static final ExecutorService pool=Executors.newSingleThreadExecutor();
 static final Handler ui=new Handler(Looper.getMainLooper());
 static Bitmap[] cache=new Bitmap[2];
 static long[] checked=new long[2];
 static boolean[] busy=new boolean[2];
 final Map<ImageView,android.graphics.drawable.Drawable> defaults=new WeakHashMap<>();
 public static void install(Application app){app.registerActivityLifecycleCallbacks(new Season());}
 public void onActivityCreated(Activity a, Bundle b){}
 public void onActivityStarted(Activity a){}
 public void onActivityPaused(Activity a){}
 public void onActivityStopped(Activity a){}
 public void onActivitySaveInstanceState(Activity a,Bundle b){}
 public void onActivityDestroyed(Activity a){}
 static byte[] load(String path,int max)throws Exception {
  HttpURLConnection c=(HttpURLConnection)new URL(BASE+path+"?t="+System.currentTimeMillis()/300000).openConnection();
  c.setConnectTimeout(5000); c.setReadTimeout(7500); c.setInstanceFollowRedirects(false);
  try{
   if(c.getResponseCode()!=200||c.getContentLength()>max)throw new IOException();
   try(InputStream in=c.getInputStream();ByteArrayOutputStream buf=new ByteArrayOutputStream()){
    byte[] block=new byte[8192];int n;
    while((n=in.read(block))!=-1){if(buf.size()+n>max)throw new IOException();buf.write(block,0,n);}
    return buf.toByteArray();
   }
  }finally{c.disconnect();}
 }
 static Bitmap read(int k)throws Exception{
  JSONObject j=new JSONObject(new String(load("updates/fondo.json",8192),"UTF-8"));
  long now=System.currentTimeMillis();
  if(!j.optBoolean("enabled",false)||now<j.optLong("start",0)||now>=j.optLong("end",Long.MAX_VALUE))return null;
  String path=j.optString(k==0?"tv":"mobile","");
  if(!path.matches("fondos/[A-Za-z0-9_-]{1,64}\\.(jpg|jpeg|png|webp)"))return null;
  byte[] b=load(path,3145728);
  BitmapFactory.Options o=new BitmapFactory.Options();o.inJustDecodeBounds=true;
  BitmapFactory.decodeByteArray(b,0,b.length,o);
  if(o.outWidth<1||o.outHeight<1||o.outWidth>4096||o.outHeight>4096) return null;
  o.inJustDecodeBounds=false;o.inSampleSize=1;o.inPreferredConfig=Bitmap.Config.RGB_565;
  while(Math.max(o.outWidth,o.outHeight)/o.inSampleSize>1560)o.inSampleSize*=2;
  return BitmapFactory.decodeByteArray(b,0,b.length,o);
 }
 void paint(ImageView v,Bitmap b){
  if(b==null){v.clearColorFilter();v.setImageDrawable(defaults.get(v));}
  else{v.setImageBitmap(b);v.setColorFilter(0x68020a18,PorterDuff.Mode.SRC_OVER);}
 }
 public void onActivityResumed(Activity a){
  final View view=a.getWindow().getDecorView().findViewWithTag("nxSeason");
  if(!(view instanceof ImageView))return;
  final ImageView v=(ImageView)view;
  if(!defaults.containsKey(v))defaults.put(v,v.getDrawable());
  final int k=a.getResources().getConfiguration().orientation==1?1:0;
  paint(v,cache[k]);
  if(busy[k]||SystemClock.elapsedRealtime()-checked[k]<300000L&&checked[k]!=0)return;
  busy[k]=true;
  pool.execute(new Runnable(){public void run(){
   Bitmap value=null;
   try{value=read(k);}catch(Exception|OutOfMemoryError ignored){}
   final Bitmap result=value;
   ui.post(new Runnable(){public void run(){
    busy[k]=false;checked[k]=SystemClock.elapsedRealtime();cache[k]=result;
    for(ImageView img:new ArrayList<ImageView>(defaults.keySet()))
     if(img!=null&&(img.getResources().getConfiguration().orientation==1?1:0)==k)paint(img,result);
   }});
  }});
 }
}
