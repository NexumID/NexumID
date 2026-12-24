package cl.nexumid;
import android.app.AlertDialog;
import android.content.*;
import android.util.Log;
import android.view.*;
import android.widget.TextView;
import com.nexumid.iptv.ui.PlayerActivity;
import java.util.*;

/** Idioma y subtítulos en películas y series (2.5.4). Recuerda lo elegido para lo próximo que se vea. */
public final class Pistas {
 static final int AUDIO=1, TEXTO=3;
 static Object last;

 static final class Pista{V.Z g;int i;boolean on;String name,key;}

 static List<Pista> list(d0.D d,int type){
  ArrayList<Pista> l=new ArrayList<Pista>();
  for(Object o:(List)(Object)d.C().a){
   V.Z g=(V.Z)o;
   if(g.b.c!=type)continue;
   for(int i=0;i<g.a;i++){
    if(!g.c(i))continue;
    V.o f=g.b.d[i];
    Pista p=new Pista();p.g=g;p.i=i;p.on=g.e[i];
    String lang=f.d==null||f.d.equals("und")||f.d.isEmpty()?null:f.d, label=f.b==null||f.b.trim().isEmpty()?null:f.b.trim();
    String n=lang==null?null:new Locale(lang.split("-")[0]).getDisplayLanguage(new Locale("es"));
    if(n!=null&&!n.isEmpty())n=n.substring(0,1).toUpperCase(Locale.ROOT)+n.substring(1);
    p.name=n==null?(label==null?(type==AUDIO?"Audio ":"Subtítulo ")+(l.size()+1):label):label==null||label.equalsIgnoreCase(n)?n:n+" · "+label;
    p.key=lang==null?(label==null?"":"#"+label):lang.split("-")[0]+"|"+(label==null?"":label);
    l.add(p);
   }
  }
  // Dos pistas con el mismo nombre se numeran.
  for(int a=0;a<l.size();a++){int n=1;for(int b=a+1;b<l.size();b++)if(l.get(b).name.equals(l.get(a).name))l.get(b).name+=" ("+(++n)+")";}
  return l;
 }

 /** p nulo en TEXTO apaga los subtítulos. */
 static void select(d0.D d,int type,Pista p){
  q0.i b=new q0.i(d.I());
  for(Iterator it=b.q.keySet().iterator();it.hasNext();)if(((V.U)it.next()).c==type)it.remove();
  if(p==null)b.r.add(type);
  else{b.r.remove(type);b.q.put(p.g.b,new V.V(p.g.b,Collections.singletonList(p.i)));}
  d.W(new q0.j(b));
  Log.i("NexumPistas",(type==AUDIO?"audio ":"subtítulos ")+(p==null?"no":p.name));
 }

 static SharedPreferences sp(){return D2.e.a;}
 static String pref(int type){return type==AUDIO?"nx_audio":"nx_subs";}

 /** Una vez por segundo: al empezar otro video, aplica el idioma y los subtítulos guardados. */
 static void tick(PlayerActivity a,d0.D d){
  Object now=d.C();
  if(now==last||((List)(Object)((V.a0)now).a).isEmpty())return;
  boolean first=last==null||!sameGroups(last,now);
  last=now;
  if(!first||sp()==null)return;
  for(int type:new int[]{AUDIO,TEXTO}){
   String want=sp().getString(pref(type),null);
   if(want==null)continue;
   if(want.equals("no")){if(type==TEXTO)select(d,type,null);continue;}
   Pista best=null;
   for(Pista p:list(d,type)){
    if(p.key.equals(want)){best=p;break;}
    if(best==null&&!want.startsWith("#")&&p.key.startsWith(want.substring(0,want.indexOf('|')+1)))best=p;
   }
   if(best!=null&&!best.on)select(d,type,best);
  }
 }
 static boolean sameGroups(Object x,Object y){
  List a=(List)(Object)((V.a0)x).a,b=(List)(Object)((V.a0)y).a;
  if(a.size()!=b.size())return false;
  for(int i=0;i<a.size();i++)if(((V.Z)a.get(i)).b!=((V.Z)b.get(i)).b)return false;
  return true;
 }

 // ---- Pantalla ----
 static void bind(final PlayerActivity a){
  last=null;
  int id=a.getResources().getIdentifier("btnTracks","id",a.getPackageName()), t=a.getResources().getIdentifier("tvTitle","id",a.getPackageName());
  final View b=id==0?null:a.findViewById(id), title=a.findViewById(t);
  if(b==null||title==null||b.getTag()!=null)return;
  b.setTag("nx");Q1.E0.c(b,1.06f);
  b.setOnClickListener(new View.OnClickListener(){public void onClick(View v){menu(a);}});
  // Aparece y desaparece junto con el título y los controles.
  title.getViewTreeObserver().addOnGlobalLayoutListener(new ViewTreeObserver.OnGlobalLayoutListener(){public void onGlobalLayout(){
   if(b.getVisibility()!=title.getVisibility())b.setVisibility(title.getVisibility());
  }});
  b.setVisibility(title.getVisibility());
 }

 static String current(List<Pista> l,String none){for(Pista p:l)if(p.on)return p.name;return none;}

 static void menu(final PlayerActivity a){
  final d0.D d=a.I;
  if(d==null)return;
  final List<Pista> audio=list(d,AUDIO), text=list(d,TEXTO);
  if(audio.isEmpty()&&text.isEmpty()){Descargas.say(a,"Espera a que empiece el video");return;}
  String[] rows={"Idioma:  "+current(audio,"—")+(audio.size()<2?"  (es el único)":"  ›"),
   "Subtítulos:  "+(text.isEmpty()?"este video no trae":current(text,"Desactivados")+"  ›")};
  Descargas.dialog(a).setTitle("Idioma y subtítulos").setItems(rows,new DialogInterface.OnClickListener(){public void onClick(DialogInterface x,int w){
   if(w==0){if(audio.size()<2)Descargas.say(a,"Este video trae un solo idioma");else choose(a,d,AUDIO,audio);}
   else if(text.isEmpty())Descargas.say(a,"Este video no trae subtítulos");
   else choose(a,d,TEXTO,text);
  }}).setNegativeButton("Cerrar",null).show();
 }

 static void choose(final PlayerActivity a,final d0.D d,final int type,final List<Pista> l){
  final int off=type==TEXTO?1:0;
  String[] n=new String[l.size()+off];int on=off==1?0:-1;
  if(off==1)n[0]="Desactivados";
  for(int i=0;i<l.size();i++){n[i+off]=l.get(i).name;if(l.get(i).on)on=i+off;}
  Descargas.dialog(a).setTitle(type==AUDIO?"Idioma":"Subtítulos").setSingleChoiceItems(n,on,new DialogInterface.OnClickListener(){public void onClick(DialogInterface x,int w){
   Pista p=w<off?null:l.get(w-off);
   select(d,type,p);
   if(p==null||!p.key.isEmpty())sp().edit().putString(pref(type),p==null?"no":p.key).apply();
   x.dismiss();
  }}).setNegativeButton("Cerrar",null).show();
 }

 /** Teclas «subtítulos» y «audio» de los controles que las traen. */
 public static boolean key(PlayerActivity a,KeyEvent e){
  int k=e.getKeyCode();
  if(k!=175&&k!=222)return false;
  if(e.getAction()==KeyEvent.ACTION_DOWN&&e.getRepeatCount()==0)menu(a);
  return true;
 }
}
