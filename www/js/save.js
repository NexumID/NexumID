'use strict';
// Guardado local en el equipo (localStorage)
{
const K='boxi-cronicas-1';
BX.Save={get(){try{const d=JSON.parse(localStorage.getItem(K));return d&&d.v===1?d:null}catch{return null}},
 write(){const G=BX.Game,P=BX.Player;if(G.state!=='play'||P.dead||G.busy)return false;const p=BX.R.cave?[-44,0,48.5]:P.gr?P.pos:G.safe||P.pos;const d={v:1,s:P.s,q:BX.Quests.st,got:G.got,p:p.map(v=>+v.toFixed(2)),y:+P.ch.yaw.toFixed(2),day:+G.day.toFixed(3),time:Math.round(G.time),k:G.kills||0,at:Date.now()};try{localStorage.setItem(K,JSON.stringify(d));return true}catch{BX.UI.toast('No se pudo guardar: revisa el espacio del equipo');return false}},
 auto(){clearTimeout(BX.Save.t);BX.Save.t=setTimeout(()=>{if(BX.Save.write())BX.UI.saved()},400)},
 opt(o){try{if(o)localStorage.setItem(K+'-op',JSON.stringify(o));return JSON.parse(localStorage.getItem(K+'-op'))}catch{return null}},
 clear(){try{localStorage.removeItem(K)}catch{}}};
}
