package cl.nexumid.panel.sbc;
import android.app.Activity;
import android.os.Bundle;
import android.content.Intent;
import android.net.Uri;
import android.view.WindowManager;
import android.webkit.*;
import android.widget.Toast;
import java.io.*;

public final class Panel extends Activity {
 WebView web;
 ValueCallback<Uri[]> files;
 String pending;
 static final String HOME="https://nxpanel.invalid/";
 protected void onCreate(Bundle state){
  super.onCreate(state);
  getWindow().setFlags(WindowManager.LayoutParams.FLAG_SECURE,WindowManager.LayoutParams.FLAG_SECURE);
  getWindow().setStatusBarColor(0xff06111e);
  web=new WebView(this);setContentView(web);
  WebSettings s=web.getSettings();s.setJavaScriptEnabled(true);s.setDomStorageEnabled(true);s.setAllowFileAccess(false);
  s.setAllowContentAccess(false);s.setCacheMode(WebSettings.LOAD_NO_CACHE);s.setSaveFormData(false);
  web.setWebViewClient(new WebViewClient(){
   public boolean shouldOverrideUrlLoading(WebView v,WebResourceRequest r){return true;}
   public WebResourceResponse shouldInterceptRequest(WebView v,WebResourceRequest r){
    Uri u=r.getUrl();
    if("https".equals(u.getScheme())&&"api.github.com".equals(u.getHost())&&u.getPath().startsWith("/repos/NexumID/NexumID/contents/"))return null;
    if("blob".equals(u.getScheme())||"data".equals(u.getScheme()))return null;
    return new WebResourceResponse("text/plain","UTF-8",new ByteArrayInputStream(new byte[0]));
   }
  });
  web.setWebChromeClient(new WebChromeClient(){
   public boolean onShowFileChooser(WebView v,ValueCallback<Uri[]> cb,FileChooserParams p){
    if(files!=null)files.onReceiveValue(null);files=cb;
    Intent i=new Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE);
    i.setType(p.getAcceptTypes().length>0&&p.getAcceptTypes()[0].startsWith("image")?"image/*":"*/*");
    try{startActivityForResult(i,1);}catch(Exception e){files=null;return false;}return true;
   }
  });
  web.addJavascriptInterface(new Export(),"NxPrivate");
  try(InputStream stream=getAssets().open("index.html");ByteArrayOutputStream bytes=new ByteArrayOutputStream()){
   byte[] b=new byte[8192];int n;while((n=stream.read(b))!=-1)bytes.write(b,0,n);
   web.loadDataWithBaseURL(HOME,bytes.toString("UTF-8"),"text/html","UTF-8",null);
  }catch(Exception e){finish();}
 }
 public final class Export{
  @JavascriptInterface public void save(final String text){
   runOnUiThread(()->{if(pending!=null||text.length()>2000000)return;
    pending=text;
    try{startActivityForResult(new Intent(Intent.ACTION_CREATE_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType("application/json").putExtra(Intent.EXTRA_TITLE,"nexumid-clientes-"+System.currentTimeMillis()+".json"),2);}
    catch(Exception e){pending=null;toast("No se pudo abrir el selector.");}
   });
  }
 }
 void toast(String s){Toast.makeText(this,s,Toast.LENGTH_LONG).show();}
 protected void onActivityResult(int request,int result,Intent data){
  super.onActivityResult(request,result,data);
  Uri uri=result==RESULT_OK&&data!=null?data.getData():null;
  if(uri!=null&&!"content".equals(uri.getScheme()))uri=null;
  if(request==1&&files!=null){files.onReceiveValue(uri==null?null:new Uri[]{uri});files=null;}
  if(request==2){
   if(uri!=null&&pending!=null)try(OutputStream o=getContentResolver().openOutputStream(uri,"wt")){
    o.write(pending.getBytes("UTF-8"));toast("Índice exportado");
   }catch(Exception e){toast("No se pudo guardar el índice");}
   pending=null;
  }
 }
 @Override public void onBackPressed(){
  new android.app.AlertDialog.Builder(this).setTitle("¿Cerrar panel?").setMessage("Se conserva la agenda guardada. Se borran el token y los cambios sin guardar.").setPositiveButton("Salir",(d,i)->finish()).setNegativeButton("Volver",null).show();
 }
 protected void onDestroy(){if(web!=null){web.removeJavascriptInterface("NxPrivate");web.destroy();}super.onDestroy();}
}
