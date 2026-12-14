package cl.nexumid.panel.sbc;
import android.app.Activity;
import android.os.Bundle;
import android.content.Intent;
import android.net.Uri;
import android.view.WindowManager;
import android.webkit.*;
import android.widget.Toast;
import java.io.*;
import android.content.SharedPreferences;
import android.security.keystore.KeyGenParameterSpec;
import android.security.keystore.KeyProperties;
import android.util.Base64;
import java.security.KeyStore;
import javax.crypto.Cipher;
import javax.crypto.KeyGenerator;
import javax.crypto.SecretKey;
import javax.crypto.spec.GCMParameterSpec;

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
  @JavascriptInterface public boolean putToken(String t){
   try{
    if(t==null||t.isEmpty()||t.length()>400)return false;
    Cipher c=Cipher.getInstance("AES/GCM/NoPadding");c.init(Cipher.ENCRYPT_MODE,key());
    byte[] ct=c.doFinal(t.getBytes("UTF-8"));
    return prefs().edit().putString("iv",Base64.encodeToString(c.getIV(),Base64.NO_WRAP)).putString("t",Base64.encodeToString(ct,Base64.NO_WRAP)).commit();
   }catch(Exception e){return false;}
  }
  @JavascriptInterface public String getToken(){
   try{
    SharedPreferences p=prefs();String iv=p.getString("iv",null),t=p.getString("t",null);
    if(iv==null||t==null)return "";
    Cipher c=Cipher.getInstance("AES/GCM/NoPadding");
    c.init(Cipher.DECRYPT_MODE,key(),new GCMParameterSpec(128,Base64.decode(iv,Base64.NO_WRAP)));
    return new String(c.doFinal(Base64.decode(t,Base64.NO_WRAP)),"UTF-8");
   }catch(Exception e){return "";}
  }
  @JavascriptInterface public void clearToken(){prefs().edit().clear().commit();}
  @JavascriptInterface public void save(final String text){
   runOnUiThread(()->{if(pending!=null||text.length()>2000000)return;
    pending=text;
    try{startActivityForResult(new Intent(Intent.ACTION_CREATE_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType("application/json").putExtra(Intent.EXTRA_TITLE,"nexumid-clientes-"+System.currentTimeMillis()+".json"),2);}
    catch(Exception e){pending=null;toast("No se pudo abrir el selector.");}
   });
  }
 }
 static final String ALIAS="nx_panel_token";
 SharedPreferences prefs(){return getSharedPreferences("nx_secure",MODE_PRIVATE);}
 /** Clave AES del almacén seguro de Android: el token queda cifrado y no sale del teléfono. */
 static SecretKey key()throws Exception{
  KeyStore ks=KeyStore.getInstance("AndroidKeyStore");ks.load(null);
  if(ks.containsAlias(ALIAS))return ((KeyStore.SecretKeyEntry)ks.getEntry(ALIAS,null)).getSecretKey();
  KeyGenerator g=KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES,"AndroidKeyStore");
  g.init(new KeyGenParameterSpec.Builder(ALIAS,KeyProperties.PURPOSE_ENCRYPT|KeyProperties.PURPOSE_DECRYPT)
   .setBlockModes(KeyProperties.BLOCK_MODE_GCM).setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE).setKeySize(256).build());
  return g.generateKey();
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
  new android.app.AlertDialog.Builder(this).setTitle("¿Cerrar panel?").setMessage("Se conservan la agenda y el token. Se pierden los cambios sin guardar.").setPositiveButton("Salir",(d,i)->finish()).setNegativeButton("Volver",null).show();
 }
 protected void onDestroy(){if(web!=null){web.removeJavascriptInterface("NxPrivate");web.destroy();}super.onDestroy();}
}
