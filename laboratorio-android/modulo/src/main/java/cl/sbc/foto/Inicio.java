package cl.sbc.foto;
import android.app.*;
import android.content.*;
import android.graphics.*;
import android.net.Uri;
import android.os.*;
import android.view.*;
import android.widget.ImageView;
import de.robv.android.xposed.*;
import de.robv.android.xposed.callbacks.XC_LoadPackage.LoadPackageParam;

public final class Inicio implements IXposedHookLoadPackage,IXposedHookZygoteInit,Application.ActivityLifecycleCallbacks {
    private static final String APP="com.newleaf.app.android.victor";
    private static String path;
    private Handler h;
    private Activity current;
    private boolean registered,shown,splash;
    private Dialog dialog;
    public void initZygote(StartupParam p){path=p.modulePath;}
    public void handleLoadPackage(LoadPackageParam p){
        if(!APP.equals(p.packageName)||!APP.equals(p.processName))return;
        XposedHelpers.findAndHookMethod(Activity.class,"onCreate",Bundle.class,new XC_MethodHook(){
            protected void afterHookedMethod(MethodHookParam call){
                Activity a=(Activity)call.thisObject;
                if(!registered && APP.equals(a.getPackageName())){
                    h=new Handler(Looper.getMainLooper());
                    a.getApplication().registerActivityLifecycleCallbacks(Inicio.this);
                    registered=true;
                }
            }
        });
    }
    public void onActivityResumed(Activity a){
        if(shown)return;
        String name=a.getClass().getName();
        if(name.equals(APP+".SplashActivity")){splash=true;return;}
        if(!name.equals(APP+".MainActivity")&&!name.equals(APP+".hall.LandingPageActivity"))return;
        current=a;
        h.postDelayed(()->check(a,0),splash?400:3500);
    }
    private void check(Activity a,int n){
        if(shown||current!=a||a.isFinishing()||a.isDestroyed())return;
        if(!a.hasWindowFocus()||!a.getWindow().getDecorView().isShown()){
            if(n<80)h.postDelayed(()->check(a,n+1),200);
            return;
        }
        try{display(a);}catch(Exception|LinkageError|OutOfMemoryError ex){XposedBridge.log(ex);}
    }
    private void display(Activity a)throws Exception{
        BitmapFactory.Options opts=new BitmapFactory.Options();
        opts.inScaled=false;
        if(a.getResources().getDisplayMetrics().widthPixels<=800)opts.inSampleSize=2;
        Bitmap b;
        try(java.util.zip.ZipFile module=new java.util.zip.ZipFile(path);
            java.io.InputStream in=module.getInputStream(module.getEntry("assets/mi_splash.png"))){
            b=BitmapFactory.decodeStream(in,null,opts);
        }catch(Exception missing){
            b=null;
            try(java.util.zip.ZipInputStream stream=new java.util.zip.ZipInputStream(
                a.getAssets().open("lspatch/modules/cl.sbc.foto.apk"))){
                java.util.zip.ZipEntry e;
                while((e=stream.getNextEntry())!=null){
                    if(e.getName().equals("assets/mi_splash.png")){
                        b=BitmapFactory.decodeStream(stream,null,opts);
                        break;
                    }
                }
            }
        }
        if(b==null)return;
        Dialog d=new Dialog(a,android.R.style.Theme_Material_NoActionBar_Fullscreen);
        d.getWindow().addFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN);
        ImageView image=new ImageView(a);
        image.setBackgroundColor(Color.BLACK);
        image.setImageBitmap(b);
        image.setScaleType(ImageView.ScaleType.FIT_CENTER);
        image.setContentDescription("Instagram @smartboxconnect2.0");
        image.setFocusable(true);
        image.setOnClickListener(v->{
            d.dismiss();
            try{a.startActivity(new Intent(Intent.ACTION_VIEW,Uri.parse("https://www.instagram.com/smartboxconnect2.0/")));}
            catch(RuntimeException e){XposedBridge.log(e);}
        });
        d.setContentView(image);
        d.setCancelable(true);
        Runnable close=()->{if(d.isShowing())d.dismiss();};
        d.setOnDismissListener(x->{h.removeCallbacks(close);image.setImageDrawable(null);dialog=null;});
        d.show();
        d.getWindow().setLayout(-1,-1);
        dialog=d;
        shown=true;
        h.postDelayed(close,3000);
    }
    public void onActivityPaused(Activity a){
        if(current==a){current=null;h.removeCallbacksAndMessages(null);if(dialog!=null)dialog.dismiss();}
    }
    public void onActivityCreated(Activity a,Bundle b){}
    public void onActivityStarted(Activity a){}
    public void onActivityStopped(Activity a){}
    public void onActivityDestroyed(Activity a){}
    public void onActivitySaveInstanceState(Activity a,Bundle b){}
}
