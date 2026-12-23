"""Servidor Xtream falso con fallos a propósito. Solo para la prueba en emulador."""
import http.server,json,os,re,subprocess,sys,threading,time
from urllib.parse import urlparse,parse_qs
D=sys.argv[1];MOV=os.path.join(D,'peli.mp4');T0=time.time();n={'hls2':0,'mov':0,'l':0}
def log(*a):print('%6.1f'%(time.time()-T0),*a,flush=True)
class H(http.server.BaseHTTPRequestHandler):
 protocol_version='HTTP/1.1'
 def log_message(s,*a):pass
 def out(s,b,t='application/json'):
  s.send_response(200);s.send_header('Content-Type',t);s.send_header('Content-Length',str(len(b)));s.end_headers();s.wfile.write(b)
 def do_GET(s):
  try:s.go()
  except (BrokenPipeError,ConnectionResetError):log('cliente cerró',s.path[-24:])
 def go(s):
  u=urlparse(s.path);q=parse_qs(u.query);p=u.path
  if p=='/player_api.php':
   a=q.get('action',[''])[0]
   ch=lambda i,x:{'num':i,'name':x,'stream_id':i,'stream_type':'live','category_id':'1','stream_icon':'','tv_archive':0}
   r={'get_live_categories':[{'category_id':'1','category_name':'Prueba'}],'get_live_streams':[ch(1,'Canal Bueno'),ch(2,'Canal Cortado'),ch(3,'Canal Lento'),ch(4,'Canal Antiguo'),ch(5,'Canal Mudo'),ch(6,'Canal Rechazado')],
      'get_vod_categories':[{'category_id':'5','category_name':'Cine'}],'get_vod_streams':[{'num':1,'name':'Pelicula Prueba','stream_id':50,'category_id':'5','container_extension':'mp4','stream_icon':'','rating':'7','added':'1700000000'}],
      'get_series_categories':[],'get_series':[],'get_vod_info':{'info':{'name':'Pelicula Prueba','plot':'x'},'movie_data':{'stream_id':50,'name':'Pelicula Prueba','container_extension':'mp4'}},
      '':{'user_info':{'username':'clienteprueba77','password':'clavesecreta88','auth':1,'status':'Active','exp_date':'1830000000','is_trial':'0','active_cons':'0','max_connections':'1'},'server_info':{'url':'10.0.2.2','port':'8080','server_protocol':'http','timezone':'UTC'}}}
   return s.out(json.dumps(r.get(a,{'epg_listings':[]})).encode())
  m=re.match(r'/live/[^/]+/[^/]+/(\d+)\.(\w+)',p)
  if m and m[1]=='6':log('RECHAZADO 403',m[2]);return s.send_error(403)
  if m and m[1]=='3' and time.time()-n['l']>8:
   log('LENTO espera 18 s',m[2]);time.sleep(18)
  if m and m[1]=='3':n['l']=time.time()
  if m and m[2]=='m3u8':
   log('HLS lista canal',m[1])
   t=open(D+('/h%s/l.m3u8'%m[1] if m[1] in '45' else '/hls/l.m3u8')).read()
   return s.out(re.sub(r'(?m)^(s\d+\.ts)$',r'/seg%s/\1'%m[1],t).encode(),'application/vnd.apple.mpegurl')
  m2=re.match(r'/seg(\d)/(s\d+\.ts)',p)
  if m2:
   if m2[1]=='2':
    n['hls2']+=1
    if n['hls2']%4==0:log('CORTE segmento canal 2');time.sleep(70);return
   return s.out(open(D+('/h%s/'%m2[1] if m2[1] in '45' else '/hls/')+m2[2],'rb').read(),'video/mp2t')
  if m:
   log('TS canal',m[1])
   s.send_response(200);s.send_header('Content-Type','video/mp2t');s.send_header('Connection','close');s.end_headers()
   f=subprocess.Popen(['ffmpeg','-v','error','-re','-stream_loop','-1','-i',(D+'/c%s.ts'%m[1] if m[1] in '45' else MOV),'-c','copy',*([] if m[1] in '45' else ['-bsf:v','h264_mp4toannexb']),'-strict','-2','-f','mpegts','-'],stdout=subprocess.PIPE)
   try:
    while True:
     b=f.stdout.read(18800)
     if not b:break
     s.wfile.write(b)
   finally:f.kill();s.close_connection=True
   return
  if p.startswith('/movie/'):
   z=os.path.getsize(MOV);r=re.match(r'bytes=(\d+)-',s.headers.get('Range',''));a=int(r[1]) if r else 0
   if time.time()-n.get('mt',0)>90:n['mov']=0
   n['mt']=time.time();n['mov']+=1;log('PELICULA pedido',n['mov'],'desde',a)
   s.send_response(206 if r else 200);s.send_header('Content-Type','video/mp4');s.send_header('Accept-Ranges','bytes');s.send_header('Content-Length',str(z-a))
   if r:s.send_header('Content-Range','bytes %d-%d/%d'%(a,z-1,z))
   s.end_headers()
   stop=int(z*.2) if n['mov']<=2 else z
   with open(MOV,'rb') as f:
    f.seek(a);k=a
    while k<z:
     if k>=stop:log('CORTE pelicula en',k);time.sleep(70);return
     b=f.read(65536);s.wfile.write(b);k+=len(b)
   return
  s.send_error(404)
subprocess.Popen(['ffmpeg','-v','error','-re','-stream_loop','-1','-i',MOV,'-c','copy','-bsf:v','h264_mp4toannexb','-f','hls','-hls_time','2','-hls_list_size','6','-hls_flags','delete_segments+omit_endlist','-hls_segment_filename',D+'/hls/s%d.ts',D+'/hls/l.m3u8'])
for k in '45':subprocess.Popen(['ffmpeg','-v','error','-re','-stream_loop','-1','-i',D+'/c%s.ts'%k,'-c','copy','-strict','-2','-f','hls','-hls_time','2','-hls_list_size','6','-hls_flags','delete_segments+omit_endlist','-hls_segment_filename',D+'/h'+k+'/s%d.ts',D+'/h'+k+'/l.m3u8'])
http.server.ThreadingHTTPServer(('0.0.0.0',8080),H).serve_forever()
