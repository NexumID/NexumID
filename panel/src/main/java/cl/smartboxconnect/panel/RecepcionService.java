package cl.smartboxconnect.panel;
import android.app.*;
import android.content.*;
import android.content.pm.ServiceInfo;
import android.os.*;
import java.util.*;

public final class RecepcionService extends Service {
    static final String PREF="retro_recepcion", STATE="estado", CANAL="retro_recepcion_privada";
    static volatile boolean activo;
    static volatile Runnable oyente;
    private Thread worker;private NotificationManager nm;
    static synchronized boolean iniciar(Context c,String token,ArrayList<String> uris,ArrayList<String> names,String evidence){
        if(activo||SubidaService.activo)return false;activo=true;
        Intent i=new Intent(c,RecepcionService.class).putExtra("token",token).putExtra("evidence",evidence).putStringArrayListExtra("uris",uris).putStringArrayListExtra("names",names);
        try{if(Build.VERSION.SDK_INT>=26)c.startForegroundService(i);else c.startService(i);return true;}
        catch(RuntimeException e){activo=false;throw e;}
    }
    @Override public IBinder onBind(Intent i){return null;}
    @Override public void onCreate(){super.onCreate();nm=(NotificationManager)getSystemService(NOTIFICATION_SERVICE);if(Build.VERSION.SDK_INT>=26)nm.createNotificationChannel(new NotificationChannel(CANAL,"Recepción privada Retro",NotificationManager.IMPORTANCE_LOW));}
    @Override public int onStartCommand(Intent i,int f,int id){
        if(worker!=null)return START_NOT_STICKY;
        Notification n=notification("Preparando recepción privada…",0,true);
        if(Build.VERSION.SDK_INT>=29)startForeground(41,n,ServiceInfo.FOREGROUND_SERVICE_TYPE_DATA_SYNC);else startForeground(41,n);
        if(i==null){activo=false;stopForeground(STOP_FOREGROUND_REMOVE);stopSelf();return START_NOT_STICKY;}
        final String token=i.getStringExtra("token"),evidence=i.getStringExtra("evidence");i.removeExtra("token");
        final ArrayList<String> uris=i.getStringArrayListExtra("uris"),names=i.getStringArrayListExtra("names");
        worker=new Thread(()->{
            PowerManager.WakeLock lock=null;
            try{
                if(token==null||evidence==null||uris==null||names==null)throw new IllegalArgumentException("Selección no disponible");
                PowerManager pm=(PowerManager)getSystemService(POWER_SERVICE);if(pm!=null){lock=pm.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK,"SBC:RecepcionRetro");lock.acquire(60L*60*1000);}
                RecepcionPrivada.receive(this,token,uris,names,evidence,(s,p)->report(s,p,true));
                report("Recepción privada confirmada: "+uris.size()+" archivo(s), pendientes de revisión.",100,false);
            }catch(Exception ex){report("Recepción sin completar: "+(ex.getMessage()==null?"error":ex.getMessage())+". Reelige los mismos archivos para reintentar.",0,false);}
            finally{if(lock!=null&&lock.isHeld())lock.release();activo=false;signal();stopForeground(STOP_FOREGROUND_REMOVE);stopSelf();}
        },"retro-recepcion");worker.start();return START_NOT_STICKY;
    }
    private static void signal(){Runnable r=oyente;if(r!=null)r.run();}
    private void report(String s,int p,boolean ongoing){getSharedPreferences(PREF,MODE_PRIVATE).edit().putString(STATE,s).apply();signal();try{nm.notify(ongoing?41:42,notification(s,p,ongoing));}catch(Exception ignored){}}
    private Notification notification(String s,int p,boolean ongoing){
        Notification.Builder b=Build.VERSION.SDK_INT>=26?new Notification.Builder(this,CANAL):new Notification.Builder(this);
        b.setSmallIcon(android.R.drawable.stat_sys_upload).setContentTitle("Smart Box Retro · Recepción privada").setContentText(s).setStyle(new Notification.BigTextStyle().bigText(s)).setOngoing(ongoing).setAutoCancel(!ongoing).setContentIntent(PendingIntent.getActivity(this,1,new Intent(this,PanelActivity.class),PendingIntent.FLAG_UPDATE_CURRENT|PendingIntent.FLAG_IMMUTABLE));
        if(ongoing)b.setProgress(100,p,p==0);return b.build();
    }
    @Override public void onTimeout(int id,int type){if(worker!=null)worker.interrupt();stopForeground(STOP_FOREGROUND_REMOVE);stopSelf();}
    @Override public void onDestroy(){if(worker!=null)worker.interrupt();super.onDestroy();}
}
