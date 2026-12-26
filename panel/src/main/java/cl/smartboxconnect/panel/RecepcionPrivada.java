package cl.smartboxconnect.panel;

import android.content.Context;
import android.net.Uri;
import android.util.Base64;
import org.json.*;
import java.io.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.*;

/** Recepción de material propio, exclusivamente privada; no actualiza el catálogo. */
final class RecepcionPrivada {
    private static final String BASE="https://api.github.com/repos/NexumID/retro-recepcion-privada";
    static final long LIMIT=512L*1024*1024;
    private static final int CHUNK=4*1024*1024;
    interface Progress { void report(String text,int pct); }
    static String hex(byte[] bytes){StringBuilder s=new StringBuilder();for(byte b:bytes)s.append(String.format(Locale.ROOT,"%02x",b&255));return s.toString();}
    static void check() throws InterruptedIOException {if(Thread.currentThread().isInterrupted())throw new InterruptedIOException("Recepción interrumpida");}
    private static JSONObject request(String method,String path,String token,byte[] body,boolean missing)throws Exception{
        check();
        HttpURLConnection c=(HttpURLConnection)new URL(BASE+path).openConnection();
        try{
            c.setInstanceFollowRedirects(false);c.setConnectTimeout(15000);c.setReadTimeout(60000);
            c.setRequestMethod(method);c.setRequestProperty("Accept",method.equals("GET")&&path.startsWith("/contents/")?"application/vnd.github.object+json":"application/vnd.github+json");
            c.setRequestProperty("Authorization","Bearer "+token);c.setRequestProperty("User-Agent","PanelSBCRetro/5.1");
            if(body!=null){c.setDoOutput(true);c.setRequestProperty("Content-Type","application/json");c.setFixedLengthStreamingMode(body.length);try(OutputStream out=c.getOutputStream()){out.write(body);}}
            int status=c.getResponseCode();
            if(status==404&&missing)return null;
            if(status!=200&&status!=201)throw new IOException("GitHub HTTP "+status+". Comprueba conexión y Contents lectura/escritura de retro-recepcion-privada.");
            try(InputStream in=c.getInputStream();ByteArrayOutputStream out=new ByteArrayOutputStream()){
                byte[] b=new byte[8192];int n;while((n=in.read(b))!=-1){check();if(out.size()+n>8*1024*1024)throw new IOException("Respuesta demasiado grande");out.write(b,0,n);}
                return new JSONObject(new String(out.toByteArray(),StandardCharsets.UTF_8));
            }
        }finally{c.disconnect();}
    }
    static void verifyPrivate(String token)throws Exception{
        JSONObject repo=request("GET","",token,null,false);
        if(!repo.getBoolean("private")||!"NexumID/retro-recepcion-privada".equalsIgnoreCase(repo.getString("full_name")))throw new IOException("Destino no privado: envío bloqueado.");
    }
    private static String gitHash(byte[] bytes)throws Exception{
        MessageDigest h=MessageDigest.getInstance("SHA-1");h.update(("blob "+bytes.length+"\0").getBytes(StandardCharsets.UTF_8));return hex(h.digest(bytes));
    }
    private static void save(String path,byte[] bytes,String token)throws Exception{
        String sha=gitHash(bytes);
        JSONObject old=request("GET","/contents/"+path+"?ref=main",token,null,true);
        if(old!=null){if(sha.equals(old.getString("sha")))return;throw new IOException("Conflicto de recepción: no se sobrescribió el archivo.");}
        verifyPrivate(token);
        byte[] body=new JSONObject().put("message","Recepción privada para revisión").put("branch","main").put("content",Base64.encodeToString(bytes,Base64.NO_WRAP)).toString().getBytes(StandardCharsets.UTF_8);
        JSONObject reply=request("PUT","/contents/"+path,token,body,false);
        JSONObject confirmed=reply.optJSONObject("content");
        if(confirmed==null||!sha.equals(confirmed.getString("sha")))throw new IOException("GitHub no confirmó la integridad.");
    }
    private static InputStream open(Context c,String uri)throws IOException{InputStream in=c.getContentResolver().openInputStream(Uri.parse(uri));if(in==null)throw new IOException("Archivo no accesible");return in;}
    static void receive(Context c,String token,ArrayList<String> uris,ArrayList<String> names,String evidence,Progress p)throws Exception{
        if(token.trim().isEmpty()||evidence.trim().isEmpty()||uris.isEmpty()||uris.size()>100||uris.size()!=names.size())throw new IOException("Faltan datos de recepción.");
        verifyPrivate(token);long total=0;
        for(int index=0;index<uris.size();index++){
            check();String uri=uris.get(index),name=names.get(index),label=(index+1)+"/"+uris.size()+" · "+name;
            p.report("Verificando "+label,0);
            MessageDigest h=MessageDigest.getInstance("SHA-256");long size=0;
            try(InputStream in=open(c,uri)){byte[] b=new byte[65536];int n;while((n=in.read(b))!=-1){check();size+=n;if(size>LIMIT-total)throw new IOException("Lote supera 512 MiB.");h.update(b,0,n);}}
            if(size==0)throw new IOException("Archivo vacío: "+name);
            total+=size;String hash=hex(h.digest()),root="recepcion/"+hash+"/";
            int count=0;long sent=0;MessageDigest again=MessageDigest.getInstance("SHA-256");
            try(InputStream in=open(c,uri)){
                byte[] buf=new byte[CHUNK];while(sent<size){check();int used=0;
                    while(used<buf.length&&sent+used<size){int n=in.read(buf,used,(int)Math.min(buf.length-used,size-sent-used));if(n<0)throw new IOException("Archivo cambió durante la recepción.");if(n==0)continue;used+=n;}
                    byte[] data=used==buf.length?buf:Arrays.copyOf(buf,used);again.update(data);
                    save(root+String.format(Locale.ROOT,"partes/%06d.bin",count++),data,token);
                    sent+=used;p.report(label+" · "+(sent*100/size)+"% recibido",(int)(sent*100/size));
                }
                if(in.read()!=-1||!hash.equals(hex(again.digest())))throw new IOException("Archivo cambió: recepción no confirmada.");
            }
            JSONObject manifest=new JSONObject().put("sha256",hash).put("size",size).put("parts",count).put("name",name).put("source_evidence",evidence).put("status","pending_review");
            // A second receipt of identical bytes retains its original metadata.
            if(request("GET","/contents/"+root+"manifest.json?ref=main",token,null,true)==null)save(root+"manifest.json",manifest.toString().getBytes(StandardCharsets.UTF_8),token);
        }
    }
}
