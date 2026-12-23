package cl.nexumid;
import android.app.*;
import android.content.*;
import android.database.Cursor;
import android.net.Uri;
import android.os.*;
import android.view.View;
import android.widget.*;
import com.nexumid.iptv.ui.SeriesDetailActivity;
import com.nexumid.iptv.ui.VodDetailActivity;
import java.util.*;
import org.json.*;

/**
 * Descarga de películas y capítulos a la carpeta Download del equipo (2.5.4).
 * Usa el gestor de descargas de Android y una cola propia: va de a una, para no pasar el límite de conexiones.
 */
public final class Descargas extends BroadcastReceiver implements Application.ActivityLifecycleCallbacks, Runnable {
 static final int ESPERA=0, BAJANDO=1, LISTA=2, FALLA=3;
 static final Handler ui=new Handler(Looper.getMainLooper());
 static Activity cur;
 static ArrayList<JSONObject> pending;

 public static void install(Application app){app.registerActivityLifecycleCallbacks(new Descargas());}

 // ---- Cola (guardada en preferencias privadas de la app) ----
 static SharedPreferences sp(Context c){return c.getSharedPreferences("nx_descargas",0);}
 static ArrayList<JSONObject> load(Context c){
  ArrayList<JSONObject> l=new ArrayList<JSONObject>();
  try{JSONArray a=new JSONArray(sp(c).getString("cola","[]"));for(int i=0;i<a.length();i++)l.add(a.getJSONObject(i));}catch(JSONException ignored){}
  return l;
 }
 static void save(Context c,List<JSONObject> l){
  JSONArray a=new JSONArray();
  int skip=Math.max(0,l.size()-300);
  for(JSONObject o:l){if(skip>0&&o.optInt("s")>=LISTA){skip--;continue;}a.put(o);}
  sp(c).edit().putString("cola",a.toString()).commit();
 }
 static JSONObject find(List<JSONObject> l,String key){for(JSONObject o:l)if(key.equals(o.optString("k")))return o;return null;}

 static JSONObject item(String kind,String id,String ext,String title) {
  try{
   B.g s=P1.H.h();
   ext=ext==null||!ext.matches("[A-Za-z0-9]{2,4}")?"mp4":ext.toLowerCase(Locale.ROOT);
   String url=s.k+"/"+kind+"/"+B.g.l((String)s.i)+"/"+B.g.l((String)s.j)+"/"+id+"."+ext;
   String name=title.replaceAll("[\\\\/:*?\"<>|\\p{Cntrl}]"," ").replaceAll("\\s+"," ").trim();
   if(name.length()>110)name=name.substring(0,110).trim();
   if(name.isEmpty())name="Video "+id;
   return new JSONObject().put("k",kind+":"+(s.k+"|"+id).hashCode()).put("u",url).put("n",name+"."+ext).put("t",title).put("s",ESPERA);
  }catch(Exception e){return null;}
 }

 static synchronized int add(Context c,List<JSONObject> items){
  ArrayList<JSONObject> l=load(c);int n=0;
  for(JSONObject it:items){
   JSONObject old=find(l,it.optString("k"));
   if(old!=null){
    if(old.optInt("s")<=BAJANDO||old.optInt("s")==LISTA&&exists(c,old))continue;
    l.remove(old);
   }
   l.add(it);n++;
  }
  save(c,l);pump(c);
  return n;
 }

 static boolean exists(Context c,JSONObject o){int[] q=query(c,o.optLong("d",-1));return q!=null&&q[0]==DownloadManager.STATUS_SUCCESSFUL;}

 /** {estado, motivo, porcentaje}, o null si ya no está en el gestor. */
 static int[] query(Context c,long id){
  if(id<0)return null;
  Cursor q=null;
  try{
   q=((DownloadManager)c.getSystemService(Context.DOWNLOAD_SERVICE)).query(new DownloadManager.Query().setFilterById(id));
   if(q==null||!q.moveToFirst())return null;
   long done=q.getLong(q.getColumnIndex(DownloadManager.COLUMN_BYTES_DOWNLOADED_SO_FAR)), all=q.getLong(q.getColumnIndex(DownloadManager.COLUMN_TOTAL_SIZE_BYTES));
   return new int[]{q.getInt(q.getColumnIndex(DownloadManager.COLUMN_STATUS)),q.getInt(q.getColumnIndex(DownloadManager.COLUMN_REASON)),all>0?(int)(done*100/all):-1};
  }catch(Exception e){return null;}
  finally{if(q!=null)q.close();}
 }

 /** Revisa la descarga en curso y parte la siguiente si corresponde. */
 static synchronized void pump(Context c){
  ArrayList<JSONObject> l=load(c);
  boolean busy=false;
  try{
   for(Iterator<JSONObject> it=l.iterator();it.hasNext();){
    JSONObject o=it.next();
    if(o.optInt("s")!=BAJANDO)continue;
    int[] q=query(c,o.optLong("d",-1));
    if(q==null){it.remove();continue;} // La canceló desde la notificación.
    if(q[0]==DownloadManager.STATUS_SUCCESSFUL){o.put("s",LISTA);o.remove("u");}
    else if(q[0]==DownloadManager.STATUS_FAILED){
     boolean retry=o.optInt("r")<2&&q[1]!=DownloadManager.ERROR_INSUFFICIENT_SPACE&&q[1]!=DownloadManager.ERROR_DEVICE_NOT_FOUND&&(q[1]<400||q[1]>=500);
     o.put("e",q[1]);
     if(retry){((DownloadManager)c.getSystemService(Context.DOWNLOAD_SERVICE)).remove(o.optLong("d"));o.put("r",o.optInt("r")+1).put("s",ESPERA);}
     else{o.put("s",FALLA);o.remove("u");}
    }else busy=true;
   }
   if(!busy)for(JSONObject o:l)if(o.optInt("s")==ESPERA){
    try{o.put("d",start(c,o)).put("s",BAJANDO);break;}
    catch(Exception e){android.util.Log.w("NexumDescargas",e);o.put("s",FALLA).put("e",-1);}
   }
  }catch(JSONException ignored){}
  save(c,l);
 }

 static long start(Context c,JSONObject o){
  DownloadManager.Request r=new DownloadManager.Request(Uri.parse(o.optString("u")));
  r.setTitle(o.optString("t"));
  r.setDescription("NexumID IPTV");
  r.setNotificationVisibility(DownloadManager.Request.VISIBILITY_VISIBLE_NOTIFY_COMPLETED);
  r.setDestinationInExternalPublicDir(Environment.DIRECTORY_DOWNLOADS,o.optString("n"));
  String ua=D2.e.a==null?null:D2.e.a.getString("ua",null);
  if(ua==null||ua.trim().isEmpty())ua="Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36 (KHTML, like Gecko) NexumIDIPTV/1.0";
  r.addRequestHeader("User-Agent",ua);
  android.util.Log.i("NexumDescargas","parte "+o.optString("n"));
  return ((DownloadManager)c.getSystemService(Context.DOWNLOAD_SERVICE)).enqueue(r);
 }

 static synchronized void cancel(Context c,String key){
  ArrayList<JSONObject> l=load(c);
  JSONObject o=find(l,key);
  if(o==null)return;
  if(o.optInt("s")==BAJANDO)((DownloadManager)c.getSystemService(Context.DOWNLOAD_SERVICE)).remove(o.optLong("d"));
  l.remove(o);save(c,l);pump(c);
 }

 /** Aviso del gestor de Android: terminó una descarga. */
 public void onReceive(Context c,Intent i){
  if(DownloadManager.ACTION_DOWNLOAD_COMPLETE.equals(i.getAction()))pump(c.getApplicationContext());
 }

 // ---- Pantallas ----
 static Button button(Activity a){
  int id=a.getResources().getIdentifier("btnDownload","id",a.getPackageName());
  View v=id==0?null:a.findViewById(id);
  return v instanceof Button?(Button)v:null;
 }
 static AlertDialog.Builder dialog(Context c){return new AlertDialog.Builder(c,AlertDialog.THEME_DEVICE_DEFAULT_DARK);}
 static void say(Context c,String s){Toast.makeText(c,s,Toast.LENGTH_LONG).show();}
 static final String AVISO="Importante: las descargas se recomiendan solo en celulares. No se recomiendan en TV ni en TV Box, porque tienen poco espacio.\n\nSe guarda en la carpeta Descargas. Mientras baja, puede ocupar una de las conexiones de tu cuenta.";

 public void onActivityResumed(final Activity a){
  if(!(a instanceof VodDetailActivity||a instanceof SeriesDetailActivity))return;
  Button b=button(a);
  if(b==null)return;
  cur=a;
  if(b.getTag()==null){
   b.setTag("nx");Q1.E0.c(b,1.06f);
   b.setOnClickListener(new View.OnClickListener(){public void onClick(View v){
    if(a instanceof VodDetailActivity)movie((VodDetailActivity)a);else series((SeriesDetailActivity)a);
   }});
  }
  if(pending!=null&&allowed(a)){ArrayList<JSONObject> p=pending;pending=null;queue(a,p);}
  ui.removeCallbacks(this);ui.post(this);
 }
 public void onActivityPaused(Activity a){if(a==cur){cur=null;ui.removeCallbacks(this);}}
 public void onActivityCreated(Activity a,Bundle b){}
 public void onActivityStarted(Activity a){}
 public void onActivityStopped(Activity a){}
 public void onActivitySaveInstanceState(Activity a,Bundle b){}
 public void onActivityDestroyed(Activity a){}

 /** Refresca el texto del botón mientras la ficha está a la vista. */
 public void run(){
  Activity a=cur;Button b=a==null?null:button(a);
  if(b==null)return;
  pump(a.getApplicationContext());
  ArrayList<JSONObject> l=load(a);
  String t="▼  Descargar";
  if(a instanceof VodDetailActivity){
   JSONObject m=item((VodDetailActivity)a);
   JSONObject o=m==null?null:find(l,m.optString("k"));
   if(o!=null){
    int s=o.optInt("s");
    if(s==ESPERA)t="▼  En cola";
    else if(s==BAJANDO){int[] q=query(a,o.optLong("d"));t=q!=null&&q[2]>=0?"▼  Descargando "+q[2]+" %":"▼  Descargando…";}
    else if(s==LISTA&&exists(a,o))t="✓  Descargada";
    else if(s==FALLA)t="▼  Reintentar descarga";
   }
  }else{
   int n=0;
   for(JSONObject o:l)if(o.optInt("s")<=BAJANDO&&o.optString("k").startsWith("series:"))n++;
   if(n>0)t="▼  Bajando ("+n+")";
  }
  if(!t.contentEquals(b.getText()))b.setText(t);
  ui.postDelayed(this,2000);
 }

 static JSONObject item(VodDetailActivity a){return item("movie",String.valueOf(a.F),a.I,a.G==null?"":a.G);}
 static JSONObject item(SeriesDetailActivity a,P1.l e){
  return item("series",e.a,e.e,(a.G==null?"Serie":a.G)+" - T"+e.b+"E"+(e.c<10?"0":"")+e.c);
 }

 static void movie(final VodDetailActivity a){
  final JSONObject m=item(a);
  if(m==null){say(a,"No se pudo preparar la descarga");return;}
  JSONObject o=find(load(a),m.optString("k"));
  int s=o==null?-1:o.optInt("s");
  if(s==ESPERA||s==BAJANDO){
   dialog(a).setTitle("Descarga en curso").setMessage("¿Quieres cancelarla?")
    .setPositiveButton("Seguir descargando",null)
    .setNegativeButton("Cancelar descarga",new DialogInterface.OnClickListener(){public void onClick(DialogInterface d,int w){cancel(a,m.optString("k"));}}).show();
   return;
  }
  if(s==LISTA&&exists(a,o)){say(a,"Ya está en la carpeta Descargas: "+o.optString("n"));return;}
  confirm(a,a.G,Collections.singletonList(m));
 }

 static void confirm(final Activity a,String title,final List<JSONObject> items){
  dialog(a).setTitle("Descargar").setMessage(title+"\n\n"+AVISO)
   .setPositiveButton("Descargar",new DialogInterface.OnClickListener(){public void onClick(DialogInterface d,int w){queue(a,items);}})
   .setNegativeButton("Ahora no",null).show();
 }

 /** Elegir capítulos de la temporada que está a la vista. */
 static void series(final SeriesDetailActivity a){
  final ArrayList<P1.l> eps=new ArrayList<P1.l>();
  if(a.I!=null)for(Object o:a.I.j)if(((P1.l)o).b==a.J)eps.add((P1.l)o);
  if(eps.isEmpty()){say(a,"Espera a que carguen los capítulos");return;}
  String[] names=new String[eps.size()];
  for(int i=0;i<names.length;i++)names[i]=eps.get(i).c+". "+(eps.get(i).d==null?"Capítulo":eps.get(i).d);
  final boolean[] on=new boolean[names.length];
  dialog(a).setTitle("Temporada "+a.J+": elige qué descargar")
   .setMultiChoiceItems(names,on,new DialogInterface.OnMultiChoiceClickListener(){public void onClick(DialogInterface d,int w,boolean c){on[w]=c;}})
   .setPositiveButton("Descargar elegidos",new DialogInterface.OnClickListener(){public void onClick(DialogInterface d,int w){pick(a,eps,on);}})
   .setNeutralButton("Toda la temporada",new DialogInterface.OnClickListener(){public void onClick(DialogInterface d,int w){Arrays.fill(on,true);pick(a,eps,on);}})
   .setNegativeButton("Cerrar",null).show();
 }
 static void pick(SeriesDetailActivity a,List<P1.l> eps,boolean[] on){
  ArrayList<JSONObject> l=new ArrayList<JSONObject>();
  for(int i=0;i<on.length;i++)if(on[i]){JSONObject o=item(a,eps.get(i));if(o!=null)l.add(o);}
  if(l.isEmpty())say(a,"No elegiste ningún capítulo");
  else confirm(a,l.size()==1?l.get(0).optString("t"):l.size()+" capítulos de "+a.G,l);
 }

 /** Mantener OK (o el dedo) sobre un capítulo. */
 public static boolean hold(View v,List list,Integer index){
  if(index==null||list==null||index>=list.size()||!(list.get(index) instanceof P1.l)||!(cur instanceof SeriesDetailActivity))return false;
  JSONObject o=item((SeriesDetailActivity)cur,(P1.l)list.get(index));
  if(o==null)return false;
  confirm(cur,o.optString("t"),Collections.singletonList(o));
  return true;
 }

 static void queue(Activity a,List<JSONObject> items){
  if(!allowed(a)){
   pending=new ArrayList<JSONObject>(items);
   try{Activity.class.getMethod("requestPermissions",String[].class,int.class).invoke(a,new String[]{"android.permission.WRITE_EXTERNAL_STORAGE"},77);}
   catch(Exception e){pending=null;say(a,"No hay permiso para guardar archivos");}
   return;
  }
  int n=add(a.getApplicationContext(),items);
  JSONObject o=items.size()==1?find(load(a),items.get(0).optString("k")):null;
  if(o!=null&&o.optInt("s")==FALLA)say(a,"Este equipo no permite descargar archivos");
  else say(a,n==0?"Ya estaba descargado o en la cola":n==1?"Descarga agregada":n+" descargas agregadas. Bajan de a una");
 }
 /** Solo Android 6 a 9 piden permiso para escribir en Descargas. */
 static boolean allowed(Activity a){
  if(Build.VERSION.SDK_INT<23||Build.VERSION.SDK_INT>28)return true;
  return a.checkPermission("android.permission.WRITE_EXTERNAL_STORAGE",android.os.Process.myPid(),android.os.Process.myUid())==0;
 }
}
