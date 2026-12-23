package cl.nexumid;
import java.util.*;

/** Oculta servidor, usuario y contraseña en las pantallas y mensajes que ve el cliente (2.5.1). */
public final class Priv {
 static String host(String url){
  if(url==null)return "";
  String h=url.trim().replaceFirst("(?i)^[a-z]+://","");
  int i=h.indexOf('/');if(i>=0)h=h.substring(0,i);
  i=h.indexOf(':');if(i>=0)h=h.substring(0,i);
  return h.toLowerCase(Locale.ROOT);
 }
 static boolean has(String text,String part){
  return part!=null&&part.trim().length()>2&&text.toLowerCase(Locale.ROOT).contains(part.trim().toLowerCase(Locale.ROOT));
 }
 /** Nombre de la lista; si contiene datos de la cuenta o parece un dominio, muestra «Lista N». */
 public static String name(P1.r p){
  if(p==null)return "";
  String n=p.a==null?"":p.a.trim();
  boolean hide=n.isEmpty()||has(n,host(p.b))||has(n,p.c)||has(n,p.d)||n.matches("(?i).*(://|[a-z0-9-]+\\.[a-z]{2,}(:\\d+)?|\\d+\\.\\d+\\.\\d+\\.\\d+).*");
  if(!hide)return n;
  int k=1;
  try{
   int i=0;
   for(Object o:D2.e.F()){i++;P1.r q=(P1.r)o;if(p.b.equals(q.b)&&p.c.equals(q.c)){k=i;break;}}
  }catch(Throwable ignored){}
  return "Lista "+k;
 }
 public static String expiry(P1.a a){
  Long t=a==null?null:a.c;
  if(t==null||t.longValue()<=0)return "sin fecha";
  long ms=t.longValue();if(ms<100000000000L)ms*=1000;
  return new java.text.SimpleDateFormat("dd-MM-yyyy",Locale.ROOT).format(new Date(ms));
 }
 /** Quita de un texto los datos de las listas guardadas. */
 public static String scrub(String s){
  if(s==null||s.isEmpty())return s;
  try{
   for(Object o:D2.e.F()){
    P1.r p=(P1.r)o;
    for(String x:new String[]{p.b,host(p.b),p.c,p.d})
     if(x!=null&&x.trim().length()>3)s=s.replaceAll("(?i)"+java.util.regex.Pattern.quote(x.trim()),"•••");
   }
  }catch(Throwable ignored){}
  return s.replaceAll("(?i)https?://\\S+","•••");
 }
 /** Mensaje de error apto para el cliente. */
 public static String message(Throwable t){
  if(t instanceof java.net.SocketTimeoutException)return "El servicio tardó demasiado en responder";
  if(t instanceof java.net.UnknownHostException||t instanceof java.net.SocketException)return "Sin conexión con el servicio. Revisa tu internet";
  return t==null?null:scrub(t.getMessage());
 }
}
