package cl.smartboxconnect.panel;

import android.util.Base64;
import org.json.*;
import java.io.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import java.util.*;

final class RevisionApi {
    private static final String BASE="https://api.github.com/repos/NexumID/retro-recepcion-privada";
    static final class Receipt {
        final String sha,name; final long size; final boolean reviewed;
        Receipt(String s,JSONObject o,boolean ready)throws Exception{
            sha=s;name=o.getString("name");size=o.getLong("size");reviewed=ready;
            if(!s.matches("[0-9a-f]{64}")||!s.equals(o.getString("sha256"))||size<=0||size>RecepcionPrivada.LIMIT)throw new IOException("Manifiesto inválido.");
        }
        @Override public String toString(){return name+" · "+(size/1048576)+" MiB"+(reviewed?" · Informe listo":" · Pendiente");}
    }
    private static String request(String method,String path,String token,byte[] data,boolean missing)throws Exception{
        if(token.trim().isEmpty())throw new IOException("Ingresa el token de GitHub.");
        RecepcionPrivada.check();
        HttpURLConnection c=(HttpURLConnection)new URL(BASE+path).openConnection();
        try{
            c.setInstanceFollowRedirects(false);c.setConnectTimeout(15000);c.setReadTimeout(30000);c.setRequestMethod(method);
            c.setRequestProperty("Accept","application/vnd.github+json");c.setRequestProperty("User-Agent","PanelSBCRetro/5.2");c.setRequestProperty("Authorization","Bearer "+token);c.setRequestProperty("Cache-Control","no-cache");
            if(data!=null){c.setDoOutput(true);c.setRequestProperty("Content-Type","application/json");c.setFixedLengthStreamingMode(data.length);try(OutputStream o=c.getOutputStream()){o.write(data);}}
            int code=c.getResponseCode();if(code==204)return "";if(code==404&&missing)return null;
            if(code!=200)throw new IOException("GitHub HTTP "+code+" en revisión privada. Comprueba token y permisos.");
            try(InputStream in=c.getInputStream();ByteArrayOutputStream out=new ByteArrayOutputStream()){
                byte[] b=new byte[8192];int n;while((n=in.read(b))!=-1){RecepcionPrivada.check();if(out.size()+n>16*1024*1024)throw new IOException("Respuesta excede límite");out.write(b,0,n);}
                return new String(out.toByteArray(),StandardCharsets.UTF_8);
            }
        }finally{c.disconnect();}
    }
    private static JSONObject metadata(String path,String token,boolean missing)throws Exception{
        String raw=request("GET","/contents/"+path+"?ref=main",token,null,missing);
        if(raw==null)return null;
        JSONObject file=new JSONObject(raw);
        if(!"base64".equals(file.getString("encoding")))throw new IOException("Metadatos demasiado grandes.");
        return new JSONObject(new String(Base64.decode(file.getString("content"),Base64.DEFAULT),StandardCharsets.UTF_8));
    }
    static ArrayList<Receipt> list(String token)throws Exception{
        RecepcionPrivada.verifyPrivate(token);
        JSONObject tree=new JSONObject(request("GET","/git/trees/main?recursive=1",token,null,false));
        if(tree.getBoolean("truncated"))throw new IOException("Inventario demasiado grande; consulta GitHub.");
        JSONArray entries=tree.getJSONArray("tree");Set<String> reviewed=new HashSet<>();ArrayList<String> manifests=new ArrayList<>();
        for(int i=0;i<entries.length();i++){
            JSONObject item=entries.getJSONObject(i);String p=item.optString("path");
            if(p.matches("recepcion/[0-9a-f]{64}/revision\\.json"))reviewed.add(p.substring(10,74));
            if(p.matches("recepcion/[0-9a-f]{64}/manifest\\.json"))manifests.add(p.substring(10,74));
        }
        ArrayList<Receipt> result=new ArrayList<>();
        if(manifests.size()>100)throw new IOException("Hay más de 100 recepciones. Consulta GitHub.");
        for(String sha:manifests){
            JSONObject m=metadata("recepcion/"+sha+"/manifest.json",token,false);
            result.add(new Receipt(sha,m,reviewed.contains(sha)));
        }
        return result;
    }
    static void dispatch(String token,Receipt r)throws Exception{
        RecepcionPrivada.verifyPrivate(token);
        JSONObject p=new JSONObject().put("event_type","retro-revisar-recepcion").put("client_payload",new JSONObject().put("receipt",r.sha));
        request("POST","/dispatches",token,p.toString().getBytes(StandardCharsets.UTF_8),false);
    }
    static JSONObject report(String token,Receipt r)throws Exception{
        RecepcionPrivada.verifyPrivate(token);
        JSONObject o=metadata("recepcion/"+r.sha+"/revision.json",token,true);
        if(o!=null&&!r.sha.equals(o.getString("receipt")))throw new IOException("Informe no coincide con la recepción");
        return o;
    }
}
