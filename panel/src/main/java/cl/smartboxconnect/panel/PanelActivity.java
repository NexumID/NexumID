package cl.smartboxconnect.panel;

import android.app.*;
import android.content.*;
import android.net.Uri;
import android.os.*;
import android.provider.OpenableColumns;
import android.database.Cursor;
import android.graphics.drawable.GradientDrawable;
import android.text.InputType;
import android.view.*;
import android.widget.*;
import org.json.*;
import java.io.*;
import java.security.MessageDigest;
import java.util.*;
import java.util.concurrent.*;
import java.util.zip.*;

public final class PanelActivity extends Activity {
    private static final int PICK=11, PICK_PRIVATE=12, PICK_QUICK=13, BG=0xFF0B111B, CARD=0xFF151E2C, BLUE=0xFF90D0FB, TEXT=0xFFEBF1FA, MUTED=0xFF9DAEC2;
    private static final long MAX=512L*1024*1024, GAME_MAX=64L*1024*1024;
    private final ExecutorService executor=Executors.newSingleThreadExecutor();
    private final ArrayList<RetroApi.Asset> approved=new ArrayList<>();
    private final LinkedHashMap<String,RetroApi.Asset> selected=new LinkedHashMap<>();
    private JSONObject catalog=new JSONObject();private EditText token;private Spinner choices;private CheckBox rights;
    private TextView status, selection, list, totals;private Button add, scan, submit, refresh, clear, release;private Button quick,privatePick,privateSend,reviewRefresh,reviewStart,reviewRead;private Spinner reviewChoices;private TextView quickState,reviewState;private final ArrayList<RevisionApi.Receipt> receipts=new ArrayList<>();private EditText evidence;private TextView privateState,privateSelection;private final ArrayList<String> privateUris=new ArrayList<>(),privateNames=new ArrayList<>();private boolean busy;private SharedPreferences prefs;
    private int dp(int n){return Math.round(n*getResources().getDisplayMetrics().density);}
    private GradientDrawable bg(int color){GradientDrawable d=new GradientDrawable();d.setColor(color);d.setCornerRadius(dp(10));return d;}
    private TextView text(LinearLayout p,String value,int size,int color){TextView t=new TextView(this);t.setText(value);t.setTextSize(size);t.setTextColor(color);t.setPadding(0,dp(6),0,dp(6));p.addView(t,new LinearLayout.LayoutParams(-1,-2));return t;}
    private LinearLayout card(LinearLayout root){LinearLayout p=new LinearLayout(this);p.setOrientation(LinearLayout.VERTICAL);p.setPadding(dp(14),dp(12),dp(14),dp(14));p.setBackground(bg(CARD));LinearLayout.LayoutParams l=new LinearLayout.LayoutParams(-1,-2);l.topMargin=dp(12);root.addView(p,l);return p;}
    private Button button(LinearLayout p,String label,boolean primary,Runnable action){Button b=new Button(this);b.setText(label);b.setAllCaps(false);b.setTextColor(primary?BG:TEXT);b.setTextSize(15);b.setBackground(bg(primary?BLUE:0xFF243447));b.setOnClickListener(v->action.run());LinearLayout.LayoutParams l=new LinearLayout.LayoutParams(-1,dp(48));l.topMargin=dp(8);p.addView(b,l);return b;}
    @Override protected void onCreate(Bundle saved){
        super.onCreate(saved);prefs=getSharedPreferences(SubidaService.PREF,MODE_PRIVATE);
        getSharedPreferences("panel",MODE_PRIVATE).edit().remove("token").apply();
        ScrollView sc=new ScrollView(this);sc.setFillViewport(true);sc.setBackgroundColor(BG);sc.setFitsSystemWindows(true);
        LinearLayout root=new LinearLayout(this);root.setOrientation(LinearLayout.VERTICAL);root.setPadding(dp(16),dp(18),dp(16),dp(28));sc.addView(root);setContentView(sc);
        text(root,"SMART BOX RETRO",25,TEXT);text(root,"Panel de administración · v5.3",14,BLUE);
        LinearLayout login=card(root);text(login,"NexumID/retro-juegos",19,TEXT);
        text(login,"Token GitHub · Contents lectura/escritura en ambos repositorios. No se guarda.",14,MUTED);
        token=new EditText(this);token.setSingleLine(true);token.setTextColor(TEXT);token.setHintTextColor(MUTED);token.setHint("Token de acceso");
        token.setInputType(InputType.TYPE_CLASS_TEXT|InputType.TYPE_TEXT_VARIATION_PASSWORD);token.setSaveEnabled(false);if(Build.VERSION.SDK_INT>=26)token.setImportantForAutofill(View.IMPORTANT_FOR_AUTOFILL_NO_EXCLUDE_DESCENDANTS);
        login.addView(token,new LinearLayout.LayoutParams(-1,-2));refresh=button(login,"Conectar / actualizar",true,()->refreshCatalog());totals=text(login,"Catálogo sin cargar",14,MUTED);
        LinearLayout quickCard=card(root);text(quickCard,"Publicación rápida",19,TEXT);
        text(quickCard,"Selecciona un ZIP o ROM: se detectan los registros autorizados por tamaño y SHA-256, se omiten duplicados y se publica en segundo plano. Los demás archivos no se envían.",13,MUTED);
        quick=button(quickCard,"Cargar ZIP / ROM y publicar autorizados",true,()->chooseQuick());
        quickState=text(quickCard,prefs.getString(SubidaService.KEY_STATE,"Sin publicación en curso."),14,BLUE);
        LinearLayout privateCard=card(root);text(privateCard,"Recepción privada",19,TEXT);
        text(privateCard,"Recibe ROMs o ZIP propios o autorizados sin registro previo. No se publican ni aparecen en la APK de jugadores. Máximo 512 MiB por lote.",13,MUTED);
        privatePick=button(privateCard,"Elegir ROMs / ZIP",false,()->choosePrivate());
        privateSelection=text(privateCard,"Sin archivos",14,TEXT);
        evidence=new EditText(this);evidence.setTextColor(TEXT);evidence.setHintTextColor(MUTED);evidence.setHint("Origen y autorización del material");evidence.setSaveEnabled(false);privateCard.addView(evidence);
        privateSend=button(privateCard,"Enviar a recepción privada",true,()->receivePrivate());
        privateState=text(privateCard,getSharedPreferences(RecepcionService.PREF,MODE_PRIVATE).getString(RecepcionService.STATE,"Sin recepciones"),14,BLUE);
        button(privateCard,"Ver recepción privada en GitHub",false,()->{try{startActivity(new Intent(Intent.ACTION_VIEW,Uri.parse("https://github.com/NexumID/retro-recepcion-privada")));}catch(ActivityNotFoundException e){privateState.setText("No hay navegador disponible.");}});
        LinearLayout reviewCard=card(root);text(reviewCard,"Revisar recepciones privadas",19,TEXT);
        text(reviewCard,"Selecciona un archivo recibido. GitHub prepara un inventario privado de formatos y hashes. Solo las coincidencias con el registro autorizado pueden pasar a publicación.",13,MUTED);
        reviewRefresh=button(reviewCard,"Cargar recepciones",false,()->loadReceipts());
        reviewChoices=new Spinner(this);reviewCard.addView(reviewChoices,new LinearLayout.LayoutParams(-1,dp(50)));
        reviewStart=button(reviewCard,"Revisar ZIP / ROM en segundo plano",true,()->startReview());
        reviewRead=button(reviewCard,"Consultar informe y preparar autorizados",false,()->readReview());
        reviewState=text(reviewCard,"Sin informe seleccionado.",14,BLUE);
        button(reviewCard,"Historial de revisión",false,()->{try{startActivity(new Intent(Intent.ACTION_VIEW,Uri.parse("https://github.com/NexumID/retro-recepcion-privada/actions/workflows/retro-revisar.yml")));}catch(ActivityNotFoundException e){reviewState.setText("No hay navegador disponible.");}});
        LinearLayout imports=card(root);text(imports,"Publicar archivos registrados",18,TEXT);
        choices=new Spinner(this);imports.addView(choices,new LinearLayout.LayoutParams(-1,dp(50)));
        add=button(imports,"Añadir registro",false,()->addApproved());
        scan=button(imports,"Analizar ROM o pack ZIP local",false,()->choose());
        text(imports,"Compara tamaño y SHA-256 con el registro autorizado. Los archivos locales no se envían; Actions descarga el origen registrado.",13,MUTED);
        selection=text(imports,"Sin selección",14,TEXT);
        rights=new CheckBox(this);rights.setText("Confirmo la autorización de distribución");rights.setTextColor(TEXT);rights.setOnCheckedChangeListener((b,c)->controls());imports.addView(rights);
        submit=button(imports,"Publicar en segundo plano",true,()->publish());clear=button(imports,"Limpiar selección",false,()->{selected.clear();rights.setChecked(false);renderSelection();});
        LinearLayout activity=card(root);text(activity,"Actividad",18,TEXT);
        status=text(activity,prefs.getString(SubidaService.KEY_STATE,"Conecta el catálogo para comenzar."),15,BLUE);
        release=button(activity,"Liberar solicitud pendiente",false,()->{if(SubidaService.activo||!hasPending())return;new AlertDialog.Builder(this).setTitle("¿Liberar solicitud local?").setMessage("No cancela GitHub Actions. Hazlo solo si verificaste que la ejecución terminó o falló.").setNegativeButton("Volver",null).setPositiveButton("Liberar",(d,w)->{prefs.edit().remove(SubidaService.KEY_IDS).putString(SubidaService.KEY_STATE,"Solicitud local liberada.").apply();status.setText("Solicitud local liberada.");controls();}).show();});
        button(activity,"Ver historial de GitHub Actions",false,()->{try{startActivity(new Intent(Intent.ACTION_VIEW,Uri.parse("https://github.com/NexumID/retro-juegos/actions/workflows/retro-publicar.yml")));}catch(ActivityNotFoundException e){status.setText("No hay navegador disponible.");}});
        text(activity,"Una solicitud aceptada continúa en GitHub aunque cierres esta aplicación. Actualiza para confirmar.",13,MUTED);
        LinearLayout published=card(root);text(published,"Juegos publicados",18,TEXT);list=text(published,"Actualiza el catálogo.",13,MUTED);
        if(Build.VERSION.SDK_INT>=33&&checkSelfPermission("android.permission.POST_NOTIFICATIONS")!=android.content.pm.PackageManager.PERMISSION_GRANTED)requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"},9);
        controls();refreshCatalog();
    }
    private String credential(){return token.getText().toString().trim();}
    private boolean hasPending(){return prefs.contains(SubidaService.KEY_IDS);}
    private void controls(){
        boolean free=!busy&&!SubidaService.activo&&!RecepcionService.activo;
        quick.setEnabled(free&&!hasPending());privatePick.setEnabled(free);privateSend.setEnabled(free&&!privateUris.isEmpty());
        reviewRefresh.setEnabled(free);reviewStart.setEnabled(free&&!receipts.isEmpty());reviewRead.setEnabled(free&&!receipts.isEmpty());
        refresh.setEnabled(!busy);add.setEnabled(free&&!approved.isEmpty());scan.setEnabled(free&&!approved.isEmpty());
        clear.setEnabled(free);rights.setEnabled(free);
        submit.setEnabled(free&&!hasPending()&&rights.isChecked()&&!selected.isEmpty());release.setVisibility(hasPending()&&!SubidaService.activo?View.VISIBLE:View.GONE);release.setEnabled(free);
    }
    private void renderSelection(){StringBuilder s=new StringBuilder();for(RetroApi.Asset a:selected.values())s.append(a).append("\n");selection.setText(s.length()==0?"Sin selección":selected.size()+" registro(s) listo(s)\n"+s);controls();}
    private void setBusy(boolean b){busy=b;controls();}
    private void refreshCatalog(){
        if(busy)return;setBusy(true);final String t=credential();status.setText("Actualizando catálogo…");
        executor.execute(()->{try{
            ArrayList<RetroApi.Asset>a=RetroApi.approved(t);JSONObject c=RetroApi.catalog(t);
            runOnUiThread(()->{if(isDestroyed())return;approved.clear();approved.addAll(a);catalog=c;
                ArrayAdapter<RetroApi.Asset> adapter=new ArrayAdapter<RetroApi.Asset>(this,android.R.layout.simple_spinner_dropdown_item,approved){
                    @Override public View getView(int pos,View v,ViewGroup g){TextView x=(TextView)super.getView(pos,v,g);x.setTextColor(TEXT);return x;}
                };choices.setAdapter(adapter);
                selected.entrySet().removeIf(e->RetroApi.published(e.getValue(),catalog));
                renderPublished();checkPending();setBusy(false);renderSelection();
                if(!hasPending()&&!SubidaService.activo)status.setText(prefs.getString(SubidaService.KEY_STATE,"Catálogo actualizado."));
            });
        }catch(Exception e){fail(e);}});
    }
    private void checkPending(){
        if(!hasPending()||SubidaService.activo)return;
        try{
            JSONArray ids=new JSONArray(prefs.getString(SubidaService.KEY_IDS,"[]"));int yes=0;
            for(int i=0;i<ids.length();i++)for(RetroApi.Asset a:approved)if(a.id.equals(ids.getString(i))&&RetroApi.published(a,catalog))yes++;
            if(ids.length()>0&&yes==ids.length()){
                String msg="Publicación confirmada: "+yes+" archivos.";prefs.edit().remove(SubidaService.KEY_IDS).putString(SubidaService.KEY_STATE,msg).apply();status.setText(msg);quickState.setText(msg);
            }else{
                status.setText("Solicitud pendiente: "+yes+" de "+ids.length()+" confirmados. Revisa Actions antes de reintentar.");
            }
        }catch(Exception e){status.setText("No se pudo comprobar la solicitud. Revisa Actions.");}
    }
    private void renderPublished(){
        JSONArray games=catalog.optJSONArray("games");StringBuilder b=new StringBuilder();int n=games==null?0:games.length();
        totals.setText(n+" juegos publicados · "+approved.size()+" registros autorizados");
        if(games!=null)for(int i=0;i<games.length();i++){JSONObject g=games.optJSONObject(i);if(g!=null)b.append(g.optString("name")).append(" · ").append(g.optString("system").toUpperCase(Locale.ROOT)).append("\n");}
        JSONObject bios=catalog.optJSONObject("bios");if(bios!=null&&bios.optJSONObject("neogeo")!=null)b.append("BIOS Neo Geo · disponible\n");
        list.setText(b.length()==0?"Sin juegos publicados":b);
    }
    private void addApproved(){Object o=choices.getSelectedItem();if(!(o instanceof RetroApi.Asset))return;RetroApi.Asset a=(RetroApi.Asset)o;
        if(RetroApi.published(a,catalog)){status.setText("Este registro ya está publicado.");return;}
        if(selected.size()>=20&&!selected.containsKey(a.id)){status.setText("Máximo 20 registros por solicitud.");return;}
        selected.put(a.id,a);renderSelection();}
    private void choose(){try{Intent i=new Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType("*/*").putExtra(Intent.EXTRA_ALLOW_MULTIPLE,true);startActivityForResult(i,PICK);}catch(ActivityNotFoundException e){status.setText("No hay selector de archivos.");}}
    private void reviewFail(Exception e){runOnUiThread(()->{if(isDestroyed())return;setBusy(false);reviewState.setText(e.getMessage()==null?"Error de revisión":e.getMessage());});}
    private RevisionApi.Receipt receipt(){Object o=reviewChoices.getSelectedItem();return o instanceof RevisionApi.Receipt?(RevisionApi.Receipt)o:null;}
    private void loadReceipts(){
        String t=credential();if(t.isEmpty()){reviewState.setText("Ingresa el token arriba para acceder a la recepción privada.");return;}
        if(busy)return;setBusy(true);reviewState.setText("Cargando recepciones…");
        executor.execute(()->{try{ArrayList<RevisionApi.Receipt> files=RevisionApi.list(t);runOnUiThread(()->{if(isDestroyed())return;receipts.clear();receipts.addAll(files);
            ArrayAdapter<RevisionApi.Receipt> adapter=new ArrayAdapter<RevisionApi.Receipt>(this,android.R.layout.simple_spinner_dropdown_item,receipts){@Override public View getView(int p,View v,ViewGroup g){TextView x=(TextView)super.getView(p,v,g);x.setTextColor(TEXT);return x;}};
            reviewChoices.setAdapter(adapter);reviewState.setText(receipts.isEmpty()?"No hay recepciones completas.":receipts.size()+" archivo(s) recibidos. Selecciona uno para revisar.");setBusy(false);
        });}catch(Exception e){reviewFail(e);}});
    }
    private void startReview(){
        final RevisionApi.Receipt r=receipt();final String t=credential();if(r==null||busy)return;
        if(t.isEmpty()){reviewState.setText("Ingresa el token arriba.");return;}
        setBusy(true);reviewState.setText("Solicitando revisión privada…");
        executor.execute(()->{try{RevisionApi.dispatch(t,r);runOnUiThread(()->{if(isDestroyed())return;setBusy(false);reviewState.setText("Solicitud aceptada. GitHub revisa en segundo plano. Puedes cerrar el panel; vuelve a consultar el informe.");});}catch(Exception e){reviewFail(e);}});
    }
    private void readReview(){
        final RevisionApi.Receipt r=receipt();final String t=credential();if(r==null||busy)return;
        if(t.isEmpty()){reviewState.setText("Ingresa el token arriba.");return;}
        setBusy(true);reviewState.setText("Consultando informe privado…");
        executor.execute(()->{try{
            JSONObject report=RevisionApi.report(t,r);if(report==null){runOnUiThread(()->{if(isDestroyed())return;setBusy(false);reviewState.setText("Informe aún no disponible. Inicia la revisión o consulta el historial.");});return;}
            if(!"reviewed_metadata_only".equals(report.optString("status")))throw new IOException("Revisión sin completar: "+report.optString("message"));
            ArrayList<RetroApi.Asset> registry=RetroApi.approved(t);JSONObject latest=RetroApi.catalog(t);JSONArray rows=report.getJSONArray("entries");
            int pending=0,matched=0,publishedCount=0,skipped=0;Map<String,RetroApi.Asset> addable=new LinkedHashMap<>();StringBuilder details=new StringBuilder();
            for(int i=0;i<rows.length();i++){
                JSONObject x=rows.getJSONObject(i);String sha=x.optString("sha256"),kind=x.optString("kind"),label=x.optString("name")+" · "+x.optString("system_hint");long size=x.getLong("size");
                if("skipped".equals(kind)){skipped++;label+=" · No analizado";}
                else{
                    RetroApi.Asset hit=null;
                    for(RetroApi.Asset v:registry)if(v.size==size&&v.sha.equals(sha)){hit=v;break;}
                    if(hit==null){pending++;label+=" · Sin registro autorizado";}
                    else{matched++;if(RetroApi.published(hit,latest)){publishedCount++;label+=" · Ya publicado";}else{addable.put(hit.id,hit);label+=" · Autorizado";}}
                }
                if(i<200)details.append(label).append("\n");
            }
            final String summary=rows.length()+" elementos (incluye archivo original) · "+matched+" coincidencias · "+publishedCount+" ya publicados · "+pending+" sin registro · "+skipped+" no analizados.\n"+details+(rows.length()>200?"… informe completo disponible en GitHub.":"");
            runOnUiThread(()->{if(isDestroyed())return;int added=0;for(RetroApi.Asset item:addable.values())if(selected.size()<20&&!selected.containsKey(item.id)){selected.put(item.id,item);added++;}
                setBusy(false);renderSelection();reviewState.setText(summary+"\n"+added+" registro(s) preparado(s) para publicación. Los demás permanecen privados.");});
        }catch(Exception e){reviewFail(e);}});
    }
    private void chooseQuick(){
        if(credential().isEmpty()){quickState.setText("Ingresa el token de GitHub arriba.");return;}
        if(busy||SubidaService.activo||RecepcionService.activo||hasPending())return;
        try{Intent i=new Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType("*/*").putExtra(Intent.EXTRA_ALLOW_MULTIPLE,true).addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION|Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION);startActivityForResult(i,PICK_QUICK);}
        catch(ActivityNotFoundException e){quickState.setText("No hay selector de archivos.");}
    }
    private void quickResult(Intent d){
        final String t=credential();if(t.isEmpty()||busy||SubidaService.activo||RecepcionService.activo||hasPending())return;
        final ArrayList<Uri> chosen=new ArrayList<>();
        if(d.getClipData()!=null)for(int i=0;i<d.getClipData().getItemCount();i++)chosen.add(d.getClipData().getItemAt(i).getUri());else if(d.getData()!=null)chosen.add(d.getData());
        if(chosen.isEmpty()||chosen.size()>100){quickState.setText("Selecciona entre 1 y 100 archivos.");return;}
        final ArrayList<String> uris=new ArrayList<>(),names=new ArrayList<>();
        for(Uri u:chosen){try{getContentResolver().takePersistableUriPermission(u,Intent.FLAG_GRANT_READ_URI_PERMISSION);}catch(Exception ignored){}uris.add(u.toString());names.add(fileName(u));}
        new AlertDialog.Builder(this).setTitle("Publicar archivos autorizados").setMessage("Se analizarán "+uris.size()+" archivo(s) y se publicarán únicamente las coincidencias exactas con el registro de distribución autorizado. Los demás no se enviarán. ¿Iniciar?").setNegativeButton("Cancelar",null).setPositiveButton("Iniciar",(d2,w)->{
            try{if(SubidaService.iniciarRapido(this,t,uris,names)){quickState.setText("Preparando análisis…");token.setText("");controls();}}
            catch(Exception e){quickState.setText("No se pudo iniciar: "+e.getMessage());controls();}
        }).show();
    }
    private void choosePrivate(){try{Intent i=new Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType("*/*").putExtra(Intent.EXTRA_ALLOW_MULTIPLE,true).addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION|Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION);startActivityForResult(i,PICK_PRIVATE);}catch(ActivityNotFoundException e){privateState.setText("No hay selector de archivos.");}}
    private void receivePrivate(){
        String t=credential(),origin=evidence.getText().toString().trim();if(t.isEmpty()||origin.isEmpty()){privateState.setText("Ingresa token y origen/autorización del material.");return;}
        if(privateUris.isEmpty()||RecepcionService.activo||SubidaService.activo)return;
        new AlertDialog.Builder(this).setTitle("Recepción privada").setMessage("Se enviarán "+privateUris.size()+" archivo(s) a NexumID/retro-recepcion-privada. No se publicarán. Confirma que son propios o tienes autorización para almacenarlos.").setNegativeButton("Cancelar",null).setPositiveButton("Enviar",(d,w)->{
            try{if(RecepcionService.iniciar(this,t,new ArrayList<>(privateUris),new ArrayList<>(privateNames),origin)){privateState.setText("Preparando recepción…");token.setText("");controls();}}
            catch(Exception e){privateState.setText("No se pudo iniciar la recepción.");controls();}
        }).show();
    }
    @Override protected void onActivityResult(int code,int result,Intent d){
        super.onActivityResult(code,result,d);if(code==PICK_QUICK&&result==RESULT_OK&&d!=null){quickResult(d);return;}if(code==PICK_PRIVATE&&result==RESULT_OK&&d!=null){
            privateUris.clear();privateNames.clear();ArrayList<Uri> picked=new ArrayList<>();if(d.getClipData()!=null)for(int i=0;i<d.getClipData().getItemCount();i++)picked.add(d.getClipData().getItemAt(i).getUri());else if(d.getData()!=null)picked.add(d.getData());
            if(picked.size()>100){privateState.setText("Máximo 100 archivos por lote.");privateSelection.setText("Sin selección");controls();return;}
            for(Uri u:picked){try{getContentResolver().takePersistableUriPermission(u,Intent.FLAG_GRANT_READ_URI_PERMISSION);}catch(Exception ignored){}privateUris.add(u.toString());privateNames.add(fileName(u));}privateSelection.setText(privateNames.size()+" archivo(s): "+privateNames.toString());controls();return;}
        if(code!=PICK||result!=RESULT_OK||d==null||busy)return;
        ArrayList<Uri> uris=new ArrayList<>();if(d.getClipData()!=null)for(int i=0;i<d.getClipData().getItemCount();i++)uris.add(d.getClipData().getItemAt(i).getUri());else if(d.getData()!=null)uris.add(d.getData());
        if(uris.size()>100){status.setText("Máximo 100 archivos por análisis.");return;}
        ArrayList<RetroApi.Asset> registry=new ArrayList<>(approved);setBusy(true);status.setText("Analizando archivos localmente…");
        executor.execute(()->{try{LinkedHashMap<String,RetroApi.Asset> matches=new LinkedHashMap<>();int missed=0;
            for(Uri u:uris){try{int old=matches.size();scanUri(u,registry,matches);if(old==matches.size())missed++;}catch(Exception e){missed++;}}
            final int rejected=missed;runOnUiThread(()->{if(isDestroyed())return;for(RetroApi.Asset a:matches.values())if(!RetroApi.published(a,catalog)&&selected.size()<20)selected.put(a.id,a);setBusy(false);renderSelection();status.setText(matches.size()+" coincidencias autorizadas · "+rejected+" archivos sin coincidencia. No se envió ningún binario.");});
        }catch(Exception e){fail(e);}});
    }
    private String fileName(Uri u){try(Cursor c=getContentResolver().query(u,new String[]{OpenableColumns.DISPLAY_NAME},null,null,null)){if(c!=null&&c.moveToFirst())return c.getString(0);}catch(Exception ignored){}return "";}
    private InputStream open(Uri u)throws IOException{InputStream in=getContentResolver().openInputStream(u);if(in==null)throw new IOException("Archivo no accesible");return in;}
    private void scanUri(Uri u,ArrayList<RetroApi.Asset> registry,LinkedHashMap<String,RetroApi.Asset> hits)throws Exception{
        Digest d;try(InputStream in=open(u)){d=digest(in,MAX);} if(match(d,registry,hits))return;
        String name=fileName(u);if(name==null||!name.toLowerCase(Locale.ROOT).endsWith(".zip"))return;
        long sum=0;int count=0;try(ZipInputStream z=new ZipInputStream(open(u))){ZipEntry e;while((e=z.getNextEntry())!=null){
            if(++count>1000)throw new IOException("ZIP excede límite de entradas");
            if(!e.isDirectory()){Digest item=digest(z,Math.min(GAME_MAX,MAX-sum));sum+=item.size;match(item,registry,hits);}
            z.closeEntry();if(sum>=MAX)break;
        }}
    }
    private static final class Digest{final long size;final String sha;Digest(long n,String s){size=n;sha=s;}}
    private static Digest digest(InputStream in,long max)throws Exception{
        MessageDigest h=MessageDigest.getInstance("SHA-256");byte[] b=new byte[65536];long size=0;int n;
        while((n=in.read(b))!=-1){if(Thread.currentThread().isInterrupted())throw new InterruptedIOException("Análisis cancelado");size+=n;if(size>max)throw new IOException("Archivo excede límite");h.update(b,0,n);}
        StringBuilder s=new StringBuilder();for(byte x:h.digest())s.append(String.format(Locale.ROOT,"%02x",x&255));return new Digest(size,s.toString());
    }
    private static boolean match(Digest d,List<RetroApi.Asset> registry,Map<String,RetroApi.Asset> hits){
        boolean found=false;for(RetroApi.Asset a:registry)if(d.size==a.size&&d.sha.equals(a.sha)){hits.put(a.id,a);found=true;}return found;
    }
    private void publish(){
        if(busy||SubidaService.activo||hasPending()||!rights.isChecked()||selected.isEmpty())return;
        String t=credential();if(t.isEmpty()){status.setText("Ingresa tu token de GitHub.");return;}
        ArrayList<String> ids=new ArrayList<>(selected.keySet());
        new AlertDialog.Builder(this).setTitle("Publicar "+ids.size()+" registro(s)").setMessage("GitHub Actions verificará y publicará los orígenes autorizados. El proceso continuará si sales del panel.").setNegativeButton("Cancelar",null).setPositiveButton("Publicar",(d,w)->{
            try{submit.setEnabled(false);if(SubidaService.iniciar(this,t,ids)){token.setText("");status.setText("Preparando solicitud…");selected.clear();rights.setChecked(false);renderSelection();}}
            catch(Exception e){status.setText("No se pudo iniciar: "+e.getMessage());controls();}
        }).show();
    }
    private void fail(Exception e){runOnUiThread(()->{if(isDestroyed())return;setBusy(false);status.setText(e.getMessage()==null?"No se pudo completar":e.getMessage());});}
    @Override protected void onResume(){super.onResume();RecepcionService.oyente=()->runOnUiThread(()->{if(!isDestroyed()&&privateState!=null){privateState.setText(getSharedPreferences(RecepcionService.PREF,MODE_PRIVATE).getString(RecepcionService.STATE,"Sin recepciones"));controls();}});if(privateState!=null)privateState.setText(getSharedPreferences(RecepcionService.PREF,MODE_PRIVATE).getString(RecepcionService.STATE,"Sin recepciones"));SubidaService.oyente=()->runOnUiThread(()->{if(!isDestroyed()){status.setText(prefs.getString(SubidaService.KEY_STATE,""));quickState.setText(prefs.getString(SubidaService.KEY_STATE,""));controls();if(!SubidaService.activo&&!busy)refreshCatalog();}});if(status!=null){quickState.setText(prefs.getString(SubidaService.KEY_STATE,"Sin publicación en curso."));if(hasPending()||SubidaService.activo)status.setText(prefs.getString(SubidaService.KEY_STATE,"Solicitud pendiente"));controls();if(!busy&&!SubidaService.activo)refreshCatalog();}}
    @Override protected void onPause(){SubidaService.oyente=null;RecepcionService.oyente=null;super.onPause();}
    @Override protected void onDestroy(){executor.shutdownNow();super.onDestroy();}
}
