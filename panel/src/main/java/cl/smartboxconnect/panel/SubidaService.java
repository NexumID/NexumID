package cl.smartboxconnect.panel;

import android.app.*;
import android.content.*;
import android.content.pm.ServiceInfo;
import android.os.*;
import org.json.*;
import java.util.*;

/** El servicio confirma la solicitud; el trabajo remoto vive en GitHub, no en Android. */
public final class SubidaService extends Service {
    static final String PREF="retro_panel_v5", CANAL="retro_publicacion", KEY_IDS="pendientes", KEY_STATE="estado";
    static volatile boolean activo;
    static volatile Runnable oyente;
    private volatile boolean sigue; private Thread worker; private NotificationManager nm;
    static boolean iniciar(Context c,String token,ArrayList<String> ids){
        if(activo)return false;
        SharedPreferences p=c.getSharedPreferences(PREF,Context.MODE_PRIVATE);
        if(p.contains(KEY_IDS))return false;
        p.edit().putString(KEY_IDS,new JSONArray(ids).toString()).putString(KEY_STATE,"Preparando solicitud…").commit();
        Intent i=new Intent(c,SubidaService.class).putExtra("token",token).putStringArrayListExtra("ids",ids);
        try{if(Build.VERSION.SDK_INT>=26)c.startForegroundService(i);else c.startService(i);return true;}
        catch(RuntimeException e){p.edit().remove(KEY_IDS).putString(KEY_STATE,"No se inició la solicitud.").apply();throw e;}
    }
    @Override public IBinder onBind(Intent i){return null;}
    @Override public void onCreate(){super.onCreate();nm=(NotificationManager)getSystemService(NOTIFICATION_SERVICE);if(Build.VERSION.SDK_INT>=26)nm.createNotificationChannel(new NotificationChannel(CANAL,"Publicaciones Retro",NotificationManager.IMPORTANCE_LOW));}
    @Override public int onStartCommand(Intent i,int flags,int id){
        if(worker!=null)return START_NOT_STICKY;
        Notification n=notification("Preparando solicitud…",0,0,true);
        if(Build.VERSION.SDK_INT>=29)startForeground(31,n,ServiceInfo.FOREGROUND_SERVICE_TYPE_DATA_SYNC);else startForeground(31,n);
        final String token=i==null?"":i.getStringExtra("token");
        final ArrayList<String> ids=i==null?null:i.getStringArrayListExtra("ids");
        if(token==null||token.isEmpty()||ids==null||ids.isEmpty()){stopForeground(STOP_FOREGROUND_REMOVE);stopSelf();return START_NOT_STICKY;}
        i.removeExtra("token");sigue=true;activo=true;
        worker=new Thread(()->runTask(token,ids),"retro-publicacion");worker.start();return START_NOT_STICKY;
    }
    private void runTask(String token,ArrayList<String> ids){
        boolean enviada=false; boolean intento=false;
        try {
            ArrayList<RetroApi.Asset> approved=RetroApi.approved(token), wanted=new ArrayList<>();
            JSONObject initial=RetroApi.catalog(token);ArrayList<String> missing=new ArrayList<>();
            for(String id:ids){RetroApi.Asset found=null;for(RetroApi.Asset a:approved)if(a.id.equals(id))found=a;
                if(found==null)throw new IllegalArgumentException("Registro no autorizado: "+id);
                wanted.add(found);if(!RetroApi.published(found,initial))missing.add(id);}
            if(missing.isEmpty()){complete("Todos los registros ya están publicados.");return;}
            saveQueue(missing,"Enviando solicitud a GitHub…");intento=true;
            RetroApi.dispatch(token,missing);enviada=true;
            report("Solicitud aceptada. GitHub está publicando en segundo plano.",0,wanted.size());
            for(int i=0;i<90&&sigue;i++){
                try{
                    JSONObject c=RetroApi.catalog(token);int done=0;
                    for(RetroApi.Asset a:wanted)if(RetroApi.published(a,c))done++;
                    if(done==wanted.size()){complete("Publicación confirmada: "+done+" archivos.");return;}
                    report("GitHub Actions · "+done+" de "+wanted.size()+" confirmados",done,wanted.size());
                }catch(Exception e){report("Solicitud enviada; esperando conexión para confirmar.",0,wanted.size());}
                try{Thread.sleep(10000);}catch(InterruptedException e){break;}
            }
            finish("Solicitud enviada a GitHub. Abre el panel y actualiza para confirmar.");
        }catch(Exception e){
            String msg=e.getMessage()==null?"Error de conexión":e.getMessage();
            if(!intento)getSharedPreferences(PREF,MODE_PRIVATE).edit().remove(KEY_IDS).apply();
            finish(enviada?"GitHub sigue procesando. Actualiza para confirmar.":intento?"No se pudo confirmar el envío. Comprueba el historial de Actions antes de reintentar.":"No se envió: "+msg);
        }finally{
            activo=false;signal();stopForeground(STOP_FOREGROUND_REMOVE);stopSelf();
        }
    }
    private void saveQueue(ArrayList<String> ids,String text){
        getSharedPreferences(PREF,MODE_PRIVATE).edit().putString(KEY_IDS,new JSONArray(ids).toString()).putString(KEY_STATE,text).commit();
    }
    private void state(String t){getSharedPreferences(PREF,MODE_PRIVATE).edit().putString(KEY_STATE,t).apply();signal();}
    private void complete(String t){getSharedPreferences(PREF,MODE_PRIVATE).edit().remove(KEY_IDS).putString(KEY_STATE,t).apply();signal();nm.notify(32,notification(t,0,0,false));}
    private void finish(String t){state(t);nm.notify(32,notification(t,0,0,false));}
    private void report(String t,int done,int total){state(t);nm.notify(31,notification(t,done,total,true));}
    private static void signal(){Runnable r=oyente;if(r!=null)r.run();}
    private Notification notification(String t,int done,int total,boolean ongoing){
        Notification.Builder b=Build.VERSION.SDK_INT>=26?new Notification.Builder(this,CANAL):new Notification.Builder(this);
        b.setSmallIcon(android.R.drawable.stat_sys_upload).setContentTitle("Smart Box Retro · Panel").setContentText(t).setStyle(new Notification.BigTextStyle().bigText(t)).setOngoing(ongoing).setAutoCancel(!ongoing)
        .setContentIntent(PendingIntent.getActivity(this,0,new Intent(this,PanelActivity.class),PendingIntent.FLAG_UPDATE_CURRENT|PendingIntent.FLAG_IMMUTABLE));
        if(ongoing)b.setProgress(Math.max(1,total),done,total==0);return b.build();
    }
    @Override public void onTimeout(int id,int type){sigue=false;if(worker!=null)worker.interrupt();state("GitHub puede seguir publicando; actualiza el catálogo al abrir.");stopForeground(STOP_FOREGROUND_REMOVE);stopSelf();}
    @Override public void onDestroy(){sigue=false;if(worker!=null)worker.interrupt();super.onDestroy();}
}
