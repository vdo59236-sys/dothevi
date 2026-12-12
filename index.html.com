<!doctype html><html lang="vi"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Giáng Sinh An Lành</title>
<meta name="claude:search" content="Trang thiệp chúc mừng Giáng Sinh bằng tiếng Việt. Mở hộp quà để nghe nhạc, chạm vào quả cầu tuyết để làm tuyết bay và đọc lời chúc mới. Phong cách dễ thương, nền trời đêm, có người tuyết và đếm ngược Noel.">
<link href="https://fonts.googleapis.com/css2?family=Baloo+2:wght@500;700&family=Pacifico&display=swap" rel="stylesheet">
<style>
:root{box-sizing:border-box;color-scheme:dark;padding:env(safe-area-inset-top,0) 0 env(safe-area-inset-bottom,0)}
*{box-sizing:inherit;margin:0}
html,body{min-height:100%}
body{background:radial-gradient(120% 80% at 50% 45%,#2b3a78,#16204a 55%,#0d1434) fixed #16204a;color:#f6f8ff;font:500 17px/1.5 'Baloo 2',system-ui,sans-serif;text-align:center;overflow-x:hidden;-webkit-tap-highlight-color:transparent}
#sky{position:fixed;inset:0;width:100%;height:100%;pointer-events:none}
main{position:relative;display:flex;flex-direction:column;align-items:center;gap:14px;padding:28px 18px 90px}
h1{font:400 clamp(34px,10vw,60px)/1.35 'Pacifico',cursive;color:#ffe3a3;text-shadow:0 0 24px #ffd47766}
button{font:700 17px 'Baloo 2',system-ui,sans-serif;cursor:pointer;border:0;color:inherit;background:none}
button:focus-visible{outline:3px solid #ffd477;outline-offset:4px}
#globe{width:min(88vw,400px,56vh);min-width:260px;padding:0;border-radius:40px}
#globe canvas{display:block;width:100%;aspect-ratio:400/470}
#wish{max-width:30ch;min-height:5em;font-size:19px;transition:opacity .4s,transform .4s}
#wish.out{opacity:0;transform:translateY(8px)}
.pill{background:#d9455f;border-radius:99px;padding:12px 28px;box-shadow:0 5px 0 #9d2c43;transition:transform .15s,box-shadow .15s}
.pill:active{transform:translateY(4px);box-shadow:0 1px 0 #9d2c43}
#count{color:#b9c4f0}
#music{position:fixed;right:16px;bottom:calc(16px + env(safe-area-inset-bottom,0px));width:54px;height:54px;border-radius:50%;background:#2f7a5b;font-size:24px;box-shadow:0 4px 16px #0006}
#music.on span{display:inline-block;animation:spin 3s linear infinite}
@keyframes spin{to{transform:rotate(360deg)}}
#intro{position:fixed;inset:0;z-index:5;display:flex;flex-direction:column;align-items:center;justify-content:center;gap:34px;background:radial-gradient(circle,#2b3a78,#0d1434 75%);transition:opacity .8s,visibility .8s}
#intro.gone{opacity:0;visibility:hidden}
#gift{position:relative;width:150px;height:140px;animation:hop 2.2s ease-in-out infinite}
#gift i{position:absolute;display:block}
.box{left:12px;right:12px;bottom:0;height:96px;background:#d9455f;border-radius:6px 6px 18px 18px}
.lid{left:0;right:0;top:26px;height:30px;background:#ee5e76;border-radius:10px;box-shadow:0 5px 8px #0004}
.rib{left:63px;width:24px;top:26px;bottom:0;background:#ffd477}
.bow{top:0;width:40px;height:30px;border:9px solid #ffd477;border-radius:50% 50% 8px 50%;left:36px}
.bow.r{left:74px;border-radius:50% 50% 50% 8px}
@keyframes hop{0%,60%,100%{transform:none}70%{transform:translateY(-12px) rotate(-5deg)}80%{transform:rotate(5deg)}90%{transform:translateY(-4px)}}
@media(prefers-reduced-motion:reduce){*{animation:none!important;transition:none!important}}
</style></head><body>
<canvas id="sky" aria-hidden="true"></canvas>
<div id="intro"><h1>Có quà cho bạn nè</h1>
<div id="gift" aria-hidden="true"><i class="box"></i><i class="lid"></i><i class="rib"></i><i class="bow"></i><i class="bow r"></i></div>
<button class="pill" id="open">Mở quà</button></div>
<main>
<h1>Giáng Sinh An Lành</h1>
<button id="globe" aria-label="Lắc quả cầu tuyết"><canvas id="g" width="800" height="940"></canvas></button>
<p id="wish" aria-live="polite">Chúc bạn một mùa Noel ấm áp, bình yên và thật nhiều tiếng cười.</p>
<button class="pill" id="next">Thêm một lời chúc</button>
<p id="count"></p>
</main>
<button id="music" aria-label="Bật hoặc tắt nhạc"><span>🎵</span></button>
<audio id="song" loop preload="auto" src="phimtat_vn-audio-2025.m4a"></audio>
<script>
const $=s=>document.querySelector(s),R=Math.random,TAU=Math.PI*2;
const calm=matchMedia('(prefers-reduced-motion: reduce)').matches;
const song=$('#song'),mb=$('#music');
const play=()=>song.play().catch(()=>{});
song.onplay=()=>mb.classList.add('on');song.onpause=()=>mb.classList.remove('on');
mb.onclick=()=>song.paused?play():song.pause();
// Thử phát ngay; nếu trình duyệt chặn thì phát ở lần chạm đầu tiên
const evs=['click','touchend','keydown'];
const first=e=>{if(!mb.contains(e.target))play()};
evs.forEach(n=>document.addEventListener(n,first,true));
song.addEventListener('playing',()=>evs.forEach(n=>document.removeEventListener(n,first,true)),{once:true});
play();
let shake=0,sparks=[];
function burst(x,y,n){if(calm)return;for(let i=0;i<n;i++){const a=R()*TAU,v=2+R()*6;sparks.push({x,y,vx:Math.cos(a)*v,vy:Math.sin(a)*v-2,l:1,c:['#ffd477','#ff7d93','#7fe0b5','#fff'][i%4]})}}
$('#open').onclick=()=>{play();$('#intro').classList.add('gone');shake=1;burst(innerWidth/2,innerHeight/2,110)};
const wishes=['Chúc bạn một mùa Noel ấm áp, bình yên và thật nhiều tiếng cười.','Mong ông già Noel bỏ vào tất của bạn thật nhiều may mắn.','Chúc bạn luôn khỏe mạnh, vui vẻ và được yêu thương thật nhiều.','Trời có lạnh thì mong tim bạn vẫn luôn ấm nhé.','Chúc những điều bạn ấp ủ sẽ sớm thành hiện thực.','Cảm ơn bạn vì đã làm năm nay đáng nhớ hơn.'];
let w=0,busy=false;
function nextWish(){if(busy)return;busy=true;const p=$('#wish');p.classList.add('out');setTimeout(()=>{p.textContent=wishes[w=(w+1)%wishes.length];p.classList.remove('out');busy=false},400)}
function rattle(){shake=1;nextWish()}
$('#next').onclick=e=>{const r=e.target.getBoundingClientRect();burst(r.x+r.width/2,r.y,36);rattle()};
$('#globe').onclick=rattle;
function countdown(){const n=new Date(),t=new Date(n.getFullYear(),n.getMonth(),n.getDate());let x=new Date(n.getFullYear(),11,25);if(n.getMonth()==11&&n.getDate()==25){$('#count').textContent='Hôm nay là Noel rồi đó 🎄';return}if(t>x)x.setFullYear(x.getFullYear()+1);$('#count').textContent='Còn '+Math.round((x-t)/864e5)+' ngày nữa là đến Noel 🎄'}
countdown();setInterval(countdown,60000);

const sky=$('#sky'),s=sky.getContext('2d'),c=$('#g').getContext('2d');
let W,H,flakes=[];
function size(){const d=Math.min(devicePixelRatio,2);W=innerWidth;H=innerHeight;sky.width=W*d;sky.height=H*d;s.setTransform(d,0,0,d,0,0);flakes=Array.from({length:Math.min(130,W/5|0)+30},()=>({x:R()*W,y:R()*H,r:.6+R()*2.4,p:R()*TAU}))}
size();addEventListener('resize',size);
const inner=Array.from({length:150},()=>({a:R()*TAU,d:Math.sqrt(R())*330,y:R()*680,r:2+R()*5,p:R()*TAU,v:.5+R()}));
const oval=(x,y,rx,ry,f)=>{c.fillStyle=f;c.beginPath();c.ellipse(x,y,rx,ry,0,0,TAU);c.fill()};
const poly=(f,...p)=>{c.fillStyle=f;c.strokeStyle=f;c.lineJoin='round';c.lineWidth=16;c.beginPath();p.forEach((q,i)=>i?c.lineTo(...q):c.moveTo(...q));c.closePath();c.fill();c.stroke()};
const line=(f,w,...p)=>{c.strokeStyle=f;c.lineWidth=w;c.lineCap='round';c.beginPath();p.forEach((q,i)=>i?c.lineTo(...q):c.moveTo(...q));c.stroke()};
function glow(x,y,r,col){const g=c.createRadialGradient(x,y,0,x,y,r);g.addColorStop(0,col);g.addColorStop(1,'transparent');oval(x,y,r,r,g)}
function star(x,y,r){poly('#ffd477',...Array.from({length:10},(_,i)=>{const a=i*Math.PI/5-Math.PI/2,q=i%2?r*.45:r;return[x+Math.cos(a)*q,y+Math.sin(a)*q]}))}
function globe(t){
c.clearRect(0,0,800,940);
c.save();c.beginPath();c.arc(400,390,370,0,TAU);c.clip();
const g=c.createLinearGradient(0,20,0,760);g.addColorStop(0,'#1d2a66');g.addColorStop(1,'#6f86d6');c.fillStyle=g;c.fillRect(0,0,800,800);
glow(610,170,130,'#fff6cf66');oval(610,170,46,46,'#fff3c4');oval(630,156,40,40,'#2b3a7c');
oval(190,720,390,170,'#c9d6ff');
// ngôi nhà
poly('#b8495c',[105,500],[245,500],[245,610],[105,610]);poly('#f6f8ff',[88,500],[175,420],[262,500]);
glow(148,552,60,'#ffd47799');c.fillStyle='#ffd477';c.fillRect(128,532,40,40);c.fillStyle='#6b3a34';c.fillRect(190,540,36,74);
line('#b8495c',3,[148,532],[148,572]);line('#b8495c',3,[128,552],[168,552]);
// cây thông
c.fillStyle='#6b4535';c.fillRect(548,570,34,70);
[[430,600,135],[350,505,112],[280,410,86]].forEach(([y,b,h])=>poly('#2f7a5b',[565,y-20],[565+h,b],[565-h,b]));
[[545,330],[595,385],[520,440],[610,465],[480,540],[575,525],[650,565],[540,585]].forEach(([x,y],i)=>{const col=['#ffd477','#ff7d93','#9fe8ff'][i%3];glow(x,y,26+8*Math.sin(t*3+i),col+'aa');oval(x,y,9,9,col)});
star(565,250,34);glow(565,250,75,'#ffd47766');
oval(480,765,430,170,'#f6f8ff');
// người tuyết
const b=Math.sin(t*2)*4;
oval(330,665,92,80,'#fff');oval(330,560+b,66,62,'#fff');
line('#6b4535',8,[272,640],[205,590],[190,560]);line('#6b4535',8,[388,640],[450,585+b*3],[462,552+b*3]);
const blink=t%4<.15?2:9;oval(308,545+b,8,blink,'#16204a');oval(352,545+b,8,blink,'#16204a');
oval(288,570+b,13,8,'#ffa3b199');oval(372,570+b,13,8,'#ffa3b199');
poly('#ff9a4a',[330,560+b],[372,572+b],[330,576+b]);
c.strokeStyle='#16204a';c.lineWidth=4;c.beginPath();c.arc(326,580+b,14,.4,2.6);c.stroke();
line('#d9455f',24,[282,608+b],[330,620+b],[378,608+b]);line('#d9455f',22,[362,618+b],[380,670+b]);
poly('#d9455f',[280,515+b],[322,440+b],[398,478+b],[378,515+b]);line('#fff',20,[280,515+b],[378,515+b]);oval(402,482+b,17,17,'#fff');
[645,678,711].forEach(y=>oval(330,y,7,7,'#2f7a5b'));
// tuyết trong cầu
inner.forEach(f=>{f.y=(f.y+f.v*(1+shake*3))%740;f.a+=shake*.09*f.v;const x=400+Math.cos(f.a)*f.d+Math.sin(t+f.p)*14;oval(x,20+f.y-shake*Math.abs(Math.sin(f.a+f.p))*90,f.r,f.r,'#ffffffdd')});
c.restore();
// kính và đế
glow(250,200,170,'#ffffff30');
c.strokeStyle='#dfe8ff88';c.lineWidth=8;c.beginPath();c.arc(400,390,370,0,TAU);c.stroke();
line('#ffffffaa',16,...Array.from({length:12},(_,i)=>{const a=3.5+i*.07;return[400+Math.cos(a)*328,390+Math.sin(a)*328]}));
poly('#9d2c43',[190,710],[610,710],[665,900],[135,900]);
line('#ffd477',14,[186,732],[400,768],[614,732]);
c.fillStyle='#ffe3a3';c.font="64px Pacifico, cursive";c.textAlign='center';c.fillText('Merry Christmas',400,858);
}
let last=0;
function frame(ms){const t=ms/1000,k=Math.min((ms-last)/16.7,3);last=ms;
s.clearRect(0,0,W,H);
flakes.forEach(f=>{if(!calm){f.y+=(.25+f.r*.28)*k;f.x+=Math.sin(t+f.p)*.35*k;if(f.y>H){f.y=-5;f.x=R()*W}}s.globalAlpha=.3+f.r/5;s.fillStyle='#fff';s.beginPath();s.arc(f.x,f.y,f.r,0,TAU);s.fill()});
sparks=sparks.filter(p=>p.l>0);sparks.forEach(p=>{p.x+=p.vx*k;p.y+=p.vy*k;p.vy+=.14*k;p.l-=.016*k;s.globalAlpha=Math.max(p.l,0);s.fillStyle=p.c;s.beginPath();s.arc(p.x,p.y,3.5,0,TAU);s.fill()});
s.globalAlpha=1;globe(calm?1:t);shake*=Math.pow(.975,k);requestAnimationFrame(frame)}
requestAnimationFrame(frame);
</script></body></html>
