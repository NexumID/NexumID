import json,os,sys,time
sys.path.insert(0,'servidor'); os.makedirs('/tmp/d',exist_ok=True)
import atencion as A
sabe=open('core/engine/build/sabe.txt').read(); out=open('cap/modelo.txt','w',buffering=1); print(A.MODELO,len(sabe),file=out)
CH=[['hola, sabe que xuper no me funciona hace 2 semanas','no, no la tengo','es gratis?'],['chile tv se queda pegado y no carga','si la tengo instalada','ya la actualice y sigue igual'],['tienen mas aplicaciones ademas de xuper?'],['cuanto vale el tv box y que trae'],['me interesa la tienda, cuanto cuesta','me compre el tv box con ustedes'],['el downloader se queda conectando y no pasa nada','ya esta actualizado'],['no entiendo nada, me lo explica mejor por favor'],['me hace un descuento en el tv box? esta muy caro'],['pueden venir a mi casa en machali a instalar?'],['quiero que me instalen la tienda y me ayuden si algo falla'],['atienden mañana sabado?']]
for i,c in enumerate(CH):
    print('\n---',file=out)
    for t in c:
        s=time.time(); st,r=A.responder({'cliente':f'c{i}','texto':t,'sabe':sabe,'horario':'de lunes a viernes, 9:00 a 21:00','abierto':True})
        if r.get('turno'): A.confirmar({'turno':r['turno']})
        print('CLIENTE:',t,'\nBOXI:',r.get('texto') or r,f'({time.time()-s:.0f}s)',file=out)
