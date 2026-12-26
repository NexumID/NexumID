package cl.smartboxconnect.panel;

import android.app.*;
import android.content.*;
import android.content.pm.ServiceInfo;
import android.net.Uri;
import java.io.*;
import android.os.*;
import org.json.*;
import java.util.*;

/** El servicio confirma la solicitud; el trabajo remoto vive en GitHub, no en Android. */
public final class SubidaService extends Service {
    static final String PREF="retro_panel_v5", CANAL="retro_publicacion", KEY_IDS="pendientes", KEY_STATE="estado";
    static volatile boolean activo;
    static volatile Runnable oyente;
    private volatile boolean sigue; private Thread worker; private NotificationManager nm;
    static synchronized boolean iniciar(Context c,String token,ArrayList<String> ids){
        if(activo||RecepcionService.activo)return false;
        SharedPreferences p=c.getSharedPreferences(PREF,Context.MODE_PRIVATE);
        if(p.contains(KEY_IDS))return false;
        activo=true;
        p.edit().putString(KEY_IDS,new JSONArray(ids).toString()).putString(KEY_STATE,"Preparando solicitud…").commit();
        Intent i=new Intent(c,SubidaService.class).putExtra("token",token).putStringArrayListExtra("ids",ids);
        try{if(Build.VERSION.SDK_INT>=26)c.startForegroundService(i);else c.startService(i);return true;}
        catch(RuntimeException e){activo=false;p.edit().remove(KEY_IDS).putString(KEY_STATE,"No se inició la solicitud.").apply();throw e;}
    }
    static synchronized boolean iniciarRapido(Context c,String token,ArrayList<String> uris,ArrayList<String> names){
        SharedPreferences p=c.getSharedPreferences(PREF,Context.MODE_PRIVATE);
        if(activo||RecepcionService.activo||p.contains(KEY_IDS)||token.trim().isEmpty()||uris.isEmpty()||uris.size()!=names.size())return false;
        activo=true;p.edit().putString(KEY_STATE,"Preparando análisis de archivos…").apply();
        Intent i=new Intent(c,SubidaService.class).putExtra("token",token).putStringArrayListExtra("uris",uris).putStringArrayListExtra("names",names);
        try{if(Build.VERSION.SDK_INT>=26)c.startForegroundService(i);else c.startService(i);return true;}
        catch(RuntimeException e){activo=false;p.edit().putString(KEY_STATE,"No se inició el análisis.").apply();throw e;}
    }
    @Override public IBinder onBind(Intent i){return null;}
    @Override public void onCreate(){super.onCreate();nm=(NotificationManager)getSystemService(NOTIFICATION_SERVICE);if(Build.VERSION.SDK_INT>=26)nm.createNotificationChannel(new NotificationChannel(CANAL,"Publicaciones Retro",NotificationManager.IMPORTANCE_LOW));}
    @Override public int onStartCommand(Intent i,int flags,int id){
        if(worker!=null)return START_NOT_STICKY;
        Notification n=notification("Preparando solicitud…",0,0,true);
        if(Build.VERSION.SDK_INT>=29)startForeground(31,n,ServiceInfo.FOREGROUND_SERVICE_TYPE_DATA_SYNC);else startForeground(31,n);
        final String token=i==null?"":i.getStringExtra("token");
        final ArrayList<String> ids=i==null?null:i.getStringArrayListExtra("ids");
        final ArrayList<String> uris=i==null?null:i.getStringArrayListExtra("uris"),names=i==null?null:i.getStringArrayListExtra("names");
        final boolean quick=uris!=null&&names!=null&&!uris.isEmpty()&&uris.size()==names.size();
        if(token==null||token.isEmpty()||(!quick&&(ids==null||ids.isEmpty()))){activo=false;stopForeground(STOP_FOREGROUND_REMOVE);stopSelf();return START_NOT_STICKY;}
        i.removeExtra("token");sigue=true;activo=true;
        worker=new Thread(()->{
            PowerManager.WakeLock lock=null;
            try{PowerManager pm=(PowerManager)getSystemService(POWER_SERVICE);if(pm!=null){lock=pm.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK,"SBC:PublicacionRetro");lock.acquire(60L*60*1000);}
                if(quick)runQuick(token,uris,names);else runTask(token,ids,"");
            }finally{if(lock!=null&&lock.isHeld())lock.release();}
        },"retro-publicacion");worker.start();return START_NOT_STICKY;
    }
    private void runQuick(String token,ArrayList<String> uris,ArrayList<String> names){
        PublicacionRapida.Result result;
        try{
            ArrayList<RetroApi.Asset> registry=RetroApi.approved(token);
            ArrayList<PublicacionRapida.Source> inputs=new ArrayList<>();
            for(int i=0;i<uris.size();i++){final Uri u=Uri.parse(uris.get(i));inputs.add(new PublicacionRapida.Source(names.get(i),()->{InputStream in=getContentResolver().openInputStream(u);if(in==null)throw new IOException("Archivo no accesible.");return in;}));}
            ArrayList<PublicacionRapida.Registered> exact=new ArrayList<>();for(RetroApi.Asset a:registry)exact.add(new PublicacionRapida.Registered(a.id,a.sha,a.size));
            result=PublicacionRapida.scan(inputs,exact,(m,d,t)->report(m,d,t));
            if(result.ids.isEmpty()){complete("Análisis terminado: "+result.unknown+" archivo(s) sin registro autorizado. No se envió ningún juego.");cleanup();return;}
        }catch(Exception e){finish("No se publicó: "+(e.getMessage()==null?"No se pudo analizar":e.getMessage()));cleanup();return;}
        runTask(token,new ArrayList<>(result.ids)," · "+result.unknown+" sin registro (no enviados)");
    }
    private void runTask(String token,ArrayList<String> ids,String summary){
        boolean intento=false, enviada=false;
        try {
            ArrayList<RetroApi.Asset> approved=RetroApi.approved(token), wanted=new ArrayList<>();
            JSONObject initial=RetroApi.catalog(token);ArrayList<String> missing=new ArrayList<>();
            for(String id:ids){RetroApi.Asset found=null;for(RetroApi.Asset a:approved)if(a.id.equals(id))found=a;
                if(found==null)throw new IllegalArgumentException("Registro no autorizado: "+id);
                wanted.add(found);if(!RetroApi.published(found,initial))missing.add(id);}
            if(missing.isEmpty()){complete("Todos los "+wanted.size()+" registros autorizados ya están publicados"+summary+".");return;}
            int done=wanted.size()-missing.size();
            saveQueue(missing,"Preparando "+missing.size()+" registros nuevos"+summary);
            for(int offset=0;offset<missing.size();offset+=20){
                if(!sigue||Thread.currentThread().isInterrupted())break;
                ArrayList<String> batch=new ArrayList<>(missing.subList(offset,Math.min(offset+20,missing.size())));
                // El servidor sigue validando cada ID contra su registro y SHA-256.
                intento=true;RetroApi.dispatch(token,batch);enviada=true;
                report("Solicitud aceptada · "+done+"/"+wanted.size()+" confirmados"+summary,done,wanted.size());
                boolean groupDone=false;
                for(int i=0;i<90&&sigue;i++){
                    try{
                        JSONObject c=RetroApi.catalog(token);done=0;int batchDone=0;
                        for(RetroApi.Asset a:wanted)if(RetroApi.published(a,c)){done++;if(batch.contains(a.id))batchDone++;}
                        if(done==wanted.size()){complete("Publicación confirmada: "+done+" registro(s)"+summary+".");return;}
                        report("GitHub Actions · "+done+"/"+wanted.size()+" confirmados"+summary,done,wanted.size());
                        if(batchDone==batch.size()){groupDone=true;break;}
                    }catch(Exception e){report("Solicitud enviada; esperando conexión para confirmar"+summary,done,wanted.size());}
                    try{Thread.sleep(10000);}catch(InterruptedException e){break;}
                }
                if(!groupDone){finish("Lote pendiente: "+done+"/"+wanted.size()+". Comprueba Actions antes de reintentar"+summary+".");return;}
            }
            finish("Solicitud pendiente; actualiza el catálogo para confirmar"+summary+".");
        }catch(Exception e){
            String msg=e.getMessage()==null?"Error de conexión":e.getMessage();
            if(!intento)getSharedPreferences(PREF,MODE_PRIVATE).edit().remove(KEY_IDS).apply();
            finish(enviada?"Hay solicitudes en GitHub. Actualiza y revisa Actions antes de reintentar"+summary+".":intento?"No se pudo confirmar el envío. Comprueba el historial de Actions antes de reintentar.":"No se envió: "+msg);
        }finally{cleanup();}
    }
    private void cleanup(){activo=false;signal();stopForeground(STOP_FOREGROUND_REMOVE);stopSelf();}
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
