'use strict';
// Teclado, mouse, mando y pantalla táctil. ACCIONES se puede reasignar más adelante.
{
const {clamp}=BX;
const I=BX.Input={mx:0,mz:0,run:false,lx:0,ly:0,pressed:{},held:{},touch:false,
  map:{KeyW:'up',ArrowUp:'up',KeyS:'down',ArrowDown:'down',KeyA:'left',ArrowLeft:'left',KeyD:'right',ArrowRight:'right',ShiftLeft:'run',ShiftRight:'run',Space:'jump',ControlLeft:'dodge',KeyC:'dodge',KeyQ:'skill',KeyE:'use',KeyF:'attack',Tab:'bag',KeyI:'bag',KeyH:'heal',Escape:'pause',KeyP:'pause'}};
const down=a=>{if(!I.held[a])I.pressed[a]=true;I.held[a]=true},up=a=>{I.held[a]=false};I.down=down;I.up=up;
addEventListener('keydown',e=>{const a=I.map[e.code];if(!a)return;e.preventDefault();if(!e.repeat)down(a)});
addEventListener('keyup',e=>{const a=I.map[e.code];if(a)up(a)});
addEventListener('blur',()=>{I.held={};joy.id=null;joy.x=joy.y=0;kn()});
const cv=document.getElementById('c');
cv.addEventListener('mousedown',e=>{if(I.touch||!BX.Game?.playing)return;if(!document.pointerLockElement&&!I.nolock){try{const p=cv.requestPointerLock();p?.catch?.(()=>{I.nolock=true})}catch{I.nolock=true}}down(e.button===2?'skill':'attack')});
addEventListener('mouseup',e=>{up('attack');up('skill')});addEventListener('contextmenu',e=>e.preventDefault());
addEventListener('mousemove',e=>{if(document.pointerLockElement||(I.nolock&&BX.Game?.playing&&!I.touch)){I.lx+=e.movementX*.0026;I.ly+=e.movementY*.0022}});
document.addEventListener('pointerlockchange',()=>{if(!document.pointerLockElement&&BX.Game?.playing&&!I.freeUnlock)BX.UI?.pause()});
// táctil: mitad izquierda = palanca, mitad derecha = cámara
const joy={id:null,x:0,y:0,ox:0,oy:0},look=new Map(),pt=e=>BX.stage?.rot?[e.clientY,innerWidth-e.clientX]:[e.clientX,e.clientY];
const kb=document.getElementById('joy'),kk=document.getElementById('knob');const kn=()=>{kk.style.transform=`translate(${joy.x*38}px,${joy.y*38}px)`;kb.classList.toggle('on',joy.id!==null)};
const tz=document.getElementById('touch');
tz.addEventListener('pointerdown',e=>{if(e.target.closest('[data-a]'))return;e.preventDefault();const[x,y]=pt(e);if(x<BX.stage.w*.42&&joy.id===null){joy.id=e.pointerId;joy.ox=x;joy.oy=y;kb.style.left=x+'px';kb.style.top=y+'px';kn()}else look.set(e.pointerId,[x,y])});
addEventListener('pointermove',e=>{const[x,y]=pt(e);if(e.pointerId===joy.id){let a=(x-joy.ox)/46,b=(y-joy.oy)/46;const l=Math.hypot(a,b);if(l>1){a/=l;b/=l}joy.x=a;joy.y=b;kn()}else if(look.has(e.pointerId)){const o=look.get(e.pointerId);I.lx+=(x-o[0])*.0062;I.ly+=(y-o[1])*.005;o[0]=x;o[1]=y}});
for(const n of['pointerup','pointercancel'])addEventListener(n,e=>{if(e.pointerId===joy.id){joy.id=null;joy.x=joy.y=0;kn();kb.style.left=kb.style.top=''}look.delete(e.pointerId)});
document.querySelectorAll('[data-a]').forEach(b=>{const a=b.dataset.a;b.addEventListener('pointerdown',e=>{e.preventDefault();e.stopPropagation();b.classList.add('on');down(a);look.set(e.pointerId,pt(e))});for(const n of['pointerup','pointercancel'])addEventListener(n,()=>{b.classList.remove('on');up(a)})});
let pb={};
I.poll=dt=>{let x=(I.held.right?1:0)-(I.held.left?1:0),y=(I.held.down?1:0)-(I.held.up?1:0),run=!!I.held.run;const l=Math.hypot(x,y);if(l>1){x/=l;y/=l}
  if(joy.id!==null){x=joy.x;y=joy.y;run=Math.hypot(x,y)>.72}
  let g=null;try{g=[...(navigator.getGamepads?.()||[])].find(Boolean)}catch{}
  if(g){const z=v=>Math.abs(v||0)<.16?0:v,a=z(g.axes[0]),b=z(g.axes[1]);if(a||b){x=a;y=b;run=Math.hypot(a,b)>.75;BX.Game.pad=true}I.lx+=z(g.axes[2])*dt*2.9;I.ly+=z(g.axes[3])*dt*2.1;const B={0:'jump',1:'dodge',2:'attack',3:'skill',4:'heal',5:'skill',7:'attack',9:'pause',8:'bag',12:'use',10:'run'};for(const k in B){const p=!!g.buttons[k]?.pressed;if(p!==!!pb[k]){p?down(B[k]):up(B[k]);if(p&&k==='0'&&BX.Game.target)down('use');pb[k]=p}}}
  I.mx=x;I.mz=y;I.run=run};
I.take=a=>{const p=I.pressed[a];I.pressed[a]=false;return p};
I.clear=()=>{I.pressed={};I.lx=I.ly=0};
}
