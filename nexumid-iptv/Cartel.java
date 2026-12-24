package cl.nexumid;
import android.app.*;
import android.content.*;
import android.content.pm.PackageInfo;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.os.*;
import android.util.DisplayMetrics;
import android.view.*;
import android.widget.*;
import com.nexumid.iptv.ui.HomeActivity;

/**
 * Cartel de novedades (2.5.6): sale una vez en el menú después de actualizar.
 * Para el próximo cartel, cambiar las imágenes de res/ y subir VERSION al versionCode nuevo.
 * El de la base se perdía si la pantalla giraba al abrir el menú, porque se marcaba visto antes de mostrarse.
 */
public final class Cartel implements Application.ActivityLifecycleCallbacks, Runnable {
 static final int VERSION=33;
 static final Handler ui=new Handler(Looper.getMainLooper());
 static Dialog open;
 Activity cur;

 public static void install(Application app){app.registerActivityLifecycleCallbacks(new Cartel());}

 public void onActivityResumed(Activity a){
  if(!(a instanceof HomeActivity)||D2.e.a==null||D2.e.a.getInt("nx_cartel",0)>=VERSION)return;
  cur=a;ui.removeCallbacks(this);ui.postDelayed(this,1200);
 }
 public void onActivityPaused(Activity a){if(a==cur){cur=null;ui.removeCallbacks(this);}}
 public void onActivityDestroyed(Activity a){
  if(open!=null&&open.getOwnerActivity()==a){try{open.dismiss();}catch(Throwable ignored){}open=null;}
 }
 public void onActivityCreated(Activity a,Bundle b){}
 public void onActivityStarted(Activity a){}
 public void onActivityStopped(Activity a){}
 public void onActivitySaveInstanceState(Activity a,Bundle b){}

 static void seen(){D2.e.a.edit().putInt("nx_cartel",VERSION).apply();}

 public void run(){
  final Activity a=cur;
  if(a==null||a.isFinishing())return;
  try{
   // Si hay otra ventana encima (aviso de actualización o de error), espera.
   if(!a.hasWindowFocus()){ui.postDelayed(this,1500);return;}
   PackageInfo p=a.getPackageManager().getPackageInfo(a.getPackageName(),0);
   if(p.firstInstallTime==p.lastUpdateTime){seen();return;} // Instalación nueva: no hay nada que comparar.
   show(a);
  }catch(Throwable t){android.util.Log.w("NexumCartel",t);seen();}
 }

 static void show(Activity a){
  DisplayMetrics m=a.getResources().getDisplayMetrics();
  float dp=m.density;
  boolean tall=a.getResources().getConfiguration().orientation==Configuration.ORIENTATION_PORTRAIT;
  float ratio=tall?900f/1400:1280f/720;
  int maxH=Math.round(m.heightPixels*(tall?.80f:.82f)-60*dp), w=Math.round(Math.min(m.widthPixels*.94f,maxH*ratio)), h=Math.round(w/ratio);
  LinearLayout box=new LinearLayout(a);
  box.setOrientation(LinearLayout.VERTICAL);box.setGravity(Gravity.CENTER_HORIZONTAL);
  ImageView img=new ImageView(a);
  img.setImageResource(a.getResources().getIdentifier("whatsnew_cartel","drawable",a.getPackageName()));
  img.setContentDescription("Novedades de NexumID IPTV: más canales, menos cortes, idioma y subtítulos, descargas recomendadas solo en celular, más privacidad y nuevo aspecto");
  box.addView(img,new LinearLayout.LayoutParams(w,h));
  Button ok=new Button(a);
  ok.setText("¡Genial!");ok.setTextColor(Color.WHITE);ok.setTextSize(17);ok.setTransformationMethod(null);
  ok.setBackgroundResource(a.getResources().getIdentifier("bg_button","drawable",a.getPackageName()));
  LinearLayout.LayoutParams l=new LinearLayout.LayoutParams(Math.round(200*dp),Math.round(48*dp));l.topMargin=Math.round(12*dp);
  box.addView(ok,l);
  final Dialog d=new Dialog(a);
  d.requestWindowFeature(Window.FEATURE_NO_TITLE);
  d.setOwnerActivity(a);d.setContentView(box);
  d.getWindow().setBackgroundDrawable(new ColorDrawable(0));
  d.getWindow().setDimAmount(.8f);
  d.setCanceledOnTouchOutside(false);
  // Se marca visto recién cuando la persona lo cierra.
  ok.setOnClickListener(new View.OnClickListener(){public void onClick(View v){seen();d.dismiss();}});
  d.setOnCancelListener(new DialogInterface.OnCancelListener(){public void onCancel(DialogInterface x){seen();}});
  d.show();
  d.getWindow().setLayout(ViewGroup.LayoutParams.WRAP_CONTENT,ViewGroup.LayoutParams.WRAP_CONTENT);
  ok.requestFocus();open=d;
  android.util.Log.i("NexumWatch","cartel "+(tall?"vertical":"horizontal"));
 }
}
