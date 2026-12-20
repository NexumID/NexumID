package cl.sbc.reel;
import android.app.Activity;
import android.os.*;
import android.content.*;
import android.graphics.*;
import android.net.Uri;
import android.view.*;
import android.widget.*;
import java.io.InputStream;

public final class Bienvenida extends Activity {
    private final Handler timer = new Handler(Looper.getMainLooper());
    private final Runnable next = this::enter;
    private boolean leaving, paused;
    private int dp(int n){return Math.round(n*getResources().getDisplayMetrics().density);}
    @Override public void onCreate(Bundle state) {
        super.onCreate(state);
        paused=false;
        LinearLayout root=new LinearLayout(this);
        root.setBackgroundColor(Color.BLACK);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setGravity(Gravity.CENTER_HORIZONTAL);
        root.setOnApplyWindowInsetsListener((view,i)->{
            view.setPadding(i.getSystemWindowInsetLeft(),i.getSystemWindowInsetTop(),
                    i.getSystemWindowInsetRight(),i.getSystemWindowInsetBottom()+dp(10));return i;});
        ImageView ig=new ImageView(this);
        try(InputStream stream=getAssets().open("mi_splash.png")){
            BitmapFactory.Options opt=new BitmapFactory.Options();
            if(getResources().getDisplayMetrics().widthPixels<=800)opt.inSampleSize=2;
            Bitmap logo=BitmapFactory.decodeStream(stream,null,opt);
            if(logo==null){enter();return;}
            ig.setImageBitmap(logo);
        }catch(Exception|OutOfMemoryError ex){enter();return;}
        ig.setScaleType(ImageView.ScaleType.FIT_CENTER);
        ig.setContentDescription("Abrir Instagram de @smartboxconnect2.0");
        ig.setFocusable(true);
        ig.setOnClickListener(v->{
            try{startActivity(new Intent(Intent.ACTION_VIEW,Uri.parse("https://www.instagram.com/smartboxconnect2.0/")));}
            catch(ActivityNotFoundException ex){Toast.makeText(this,"Instagram · @smartboxconnect2.0",Toast.LENGTH_LONG).show();}
        });
        root.addView(ig,new LinearLayout.LayoutParams(-1,0,1));
        setContentView(root);
    }
    private void pauseTimer(){paused=true;timer.removeCallbacks(next);}
    @Override protected void onResume(){super.onResume();if(!leaving&&!paused)timer.postDelayed(next,3000);}
    @Override protected void onPause(){timer.removeCallbacks(next);super.onPause();}
    @Override public void onBackPressed(){enter();}
    private void enter(){
        if(leaving)return;
        leaving=true;pauseTimer();
        Intent target=getPackageManager().getLaunchIntentForPackage("com.newleaf.app.android.victor");
        if(target!=null) {
            try {startActivity(target);finish();return;}
            catch(ActivityNotFoundException | SecurityException ex) {android.util.Log.w("SBCInicio","No se pudo iniciar ReelShort",ex);}
        }
        new android.app.AlertDialog.Builder(this).setTitle("ReelShort no disponible")
          .setMessage("Instala primero una versión de ReelShort que abra correctamente en este teléfono. Después vuelve a Inicio SBC.")
          .setPositiveButton("Cerrar",(dialog,which)->finish()).setOnCancelListener(dialog->finish()).show();
    }
}
