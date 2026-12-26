package cl.smartboxconnect.panel;

import java.io.*;
import java.security.MessageDigest;
import java.util.*;
import java.util.zip.*;

/** Exact-match analysis. Only registered identifiers leave this device. */
final class PublicacionRapida {
    static final long MAX_RAW=512L*1024*1024, MAX_EXPANDED=1024L*1024*1024;
    static final int MAX_ENTRIES=1000, MAX_IDS=200;
    interface Input { InputStream open() throws IOException; }
    interface Progress { void report(String text,int done,int total); }
    static final class Registered {
        final String id,sha;final long size;
        Registered(String i,String h,long s){id=i;sha=h;size=s;}
    }
    static final class Source {
        final String name;final Input input;
        Source(String n,Input i){name=n;input=i;}
    }
    static final class Result {
        final LinkedHashSet<String> ids=new LinkedHashSet<>();int unknown,entries;long raw,expanded;
    }
    private static final class Digest {
        final String sha; final long size; final boolean zip;
        Digest(String h,long s,boolean z){sha=h;size=s;zip=z;}
    }
    static void check()throws InterruptedIOException{if(Thread.currentThread().isInterrupted())throw new InterruptedIOException("Análisis cancelado");}
    private static Digest digest(InputStream in,long limit)throws Exception{
        MessageDigest h=MessageDigest.getInstance("SHA-256");byte[] b=new byte[65536],sig=new byte[4];int prefix=0;long size=0;int n;
        while((n=in.read(b))!=-1){check();if(n==0)continue;if(size+n>limit)throw new IOException("El lote supera el límite de análisis.");
            for(int i=0;i<n&&prefix<4;i++)sig[prefix++]=b[i];size+=n;h.update(b,0,n);}
        StringBuilder hex=new StringBuilder();for(byte x:h.digest())hex.append(String.format(Locale.ROOT,"%02x",x&255));
        boolean zip=prefix==4&&sig[0]==80&&sig[1]==75&&((sig[2]==3&&sig[3]==4)||(sig[2]==5&&sig[3]==6));
        return new Digest(hex.toString(),size,zip);
    }
    private static boolean match(Digest d,Map<String,List<String>> index,Result result)throws IOException{
        List<String> ids=index.get(d.size+":"+d.sha);
        if(ids==null)return false;
        result.ids.addAll(ids);if(result.ids.size()>MAX_IDS)throw new IOException("Máximo 200 registros autorizados por lote.");
        return true;
    }
    static Result scan(List<Source> sources,List<Registered> approved,Progress progress)throws Exception{
        if(sources.isEmpty()||sources.size()>100)throw new IOException("Selecciona entre 1 y 100 archivos.");
        Map<String,List<String>> index=new HashMap<>();
        for(Registered a:approved){String k=a.size+":"+a.sha;List<String> items=index.get(k);if(items==null){items=new ArrayList<>();index.put(k,items);}items.add(a.id);}
        Result r=new Result();int num=0;
        for(Source src:sources){
            check();progress.report("Analizando "+(++num)+"/"+sources.size()+" · "+src.name,num-1,sources.size());
            Digest d;try(InputStream in=src.input.open()){d=digest(in,MAX_RAW-r.raw);} r.raw+=d.size;
            if(match(d,index,r)){r.entries++;continue;}
            if(!d.zip){r.entries++;r.unknown++;continue;}
            int fileEntries=0;
            try(ZipInputStream z=new ZipInputStream(src.input.open())){
                ZipEntry e;while((e=z.getNextEntry())!=null){check();if(++fileEntries>MAX_ENTRIES)throw new IOException("ZIP excede 1000 entradas.");
                    if(!e.isDirectory()){
                        if(++r.entries>MAX_ENTRIES)throw new IOException("El lote excede 1000 archivos.");
                        Digest item=digest(z,MAX_EXPANDED-r.expanded);r.expanded+=item.size;if(!match(item,index,r))r.unknown++;
                    }
                    z.closeEntry();
                }
            }
            if(fileEntries==0){r.entries++;r.unknown++;}
        }
        return r;
    }
}
