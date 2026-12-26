package cl.smartboxconnect.panel;

import android.util.Base64;
import org.json.*;
import java.io.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import java.util.*;

/** Solo envía identificadores registrados. El binario nunca sale del teléfono. */
final class RetroApi {
    private static final String BASE = "https://api.github.com/repos/NexumID/retro-juegos";
    static final class Asset {
        final String id, name, system, sha, license; final long size;
        Asset(JSONObject o) throws JSONException {
            id=o.getString("id"); name=o.getString("name"); system=o.getString("system");
            sha=o.getString("sha256"); size=o.getLong("size"); license=o.getString("license");
            if(!id.matches("[a-z0-9-]{1,64}") || !sha.matches("[0-9a-f]{64}") || size<=0 || size>64L*1024*1024 || license.trim().isEmpty()) throw new JSONException("Registro inválido");
        }
        @Override public String toString(){return name+" · "+system.toUpperCase(Locale.ROOT);}
    }
    static ArrayList<Asset> approved(String token) throws Exception {
        JSONArray a=contents("retro-autorizados.json",token).getJSONArray("assets");
        ArrayList<Asset> out=new ArrayList<>();
        for(int i=0;i<a.length();i++)out.add(new Asset(a.getJSONObject(i)));
        return out;
    }
    static JSONObject catalog(String token) throws Exception { return contents("catalogo.json",token); }
    static boolean published(Asset a, JSONObject c) {
        if ("bios".equals(a.system)) {
            JSONObject b=c.optJSONObject("bios"), n=b==null?null:b.optJSONObject("neogeo");
            return n!=null&&a.sha.equals(n.optString("sha256"));
        }
        JSONArray g=c.optJSONArray("games"); if(g==null)return false;
        for(int i=0;i<g.length();i++){JSONObject x=g.optJSONObject(i);if(x!=null&&a.sha.equals(x.optString("sha256"))&&a.system.equals(x.optString("system")))return true;}
        return false;
    }
    static void dispatch(String token, ArrayList<String> ids) throws Exception {
        if(token.trim().isEmpty())throw new IOException("Ingresa tu token de GitHub.");
        if(ids.size()<1||ids.size()>20||new HashSet<>(ids).size()!=ids.size())throw new IOException("Selecciona entre 1 y 20 registros distintos.");
        JSONArray selected=new JSONArray();for(String id:ids){if(!id.matches("[a-z0-9-]{1,64}"))throw new IOException("Registro inválido");selected.put(id);}
        JSONObject payload=new JSONObject().put("event_type","retro-publicar-aprobados").put("client_payload",new JSONObject().put("ids",selected));
        request("POST","/dispatches",token,payload.toString().getBytes(StandardCharsets.UTF_8));
    }
    private static JSONObject contents(String name,String token) throws Exception {
        JSONObject file=new JSONObject(request("GET","/contents/"+name+"?ref=main",token,null));
        return new JSONObject(new String(Base64.decode(file.getString("content"),Base64.DEFAULT),StandardCharsets.UTF_8));
    }
    private static String request(String method,String path,String token,byte[] data) throws IOException {
        HttpURLConnection c=(HttpURLConnection)new URL(BASE+path).openConnection();
        try {
            c.setInstanceFollowRedirects(false);c.setConnectTimeout(15000);c.setReadTimeout(30000);
            c.setRequestMethod(method);c.setRequestProperty("Accept","application/vnd.github+json");
            c.setRequestProperty("User-Agent","PanelSBCRetro/5");c.setRequestProperty("Cache-Control","no-cache");
            if(token!=null&&!token.isEmpty())c.setRequestProperty("Authorization","Bearer "+token);
            if(data!=null){c.setDoOutput(true);c.setRequestProperty("Content-Type","application/json");c.setFixedLengthStreamingMode(data.length);try(OutputStream o=c.getOutputStream()){o.write(data);}}
            int status=c.getResponseCode();if(status==204)return "";
            if(status!=200)throw new IOException(status==401?"Token inválido":status==403||status==404?"Comprueba el permiso Contents en retro-juegos (HTTP "+status+")":"GitHub respondió "+status);
            try(InputStream i=c.getInputStream();ByteArrayOutputStream o=new ByteArrayOutputStream()){
                byte[] b=new byte[8192];int n;while((n=i.read(b))!=-1){if(o.size()+n>8*1024*1024)throw new IOException("Respuesta demasiado grande");o.write(b,0,n);}return new String(o.toByteArray(),StandardCharsets.UTF_8);
            }
        } finally {c.disconnect();}
    }
}
