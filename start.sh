#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$PROJECT_DIR"
PORT="${PORT:-3000}"
[[ "$PORT" =~ ^[0-9]+$ ]] && (( PORT > 0 && PORT < 65536 )) || { echo 'PORT must be a valid TCP port.' >&2; exit 1; }

/usr/bin/time -p mkdir -p "$PROJECT_DIR/dist"
if [[ -f "$PROJECT_DIR/package.json" ]]; then
  /usr/bin/time -p npm install
  if /usr/bin/time -p node -e "process.exit(require('./package.json').scripts?.build ? 0 : 1)"; then
    /usr/bin/time -p npm run build
  fi
fi

# This project is intentionally dependency-free: the game is its own static build.
/usr/bin/time -p cat > "$PROJECT_DIR/dist/index.html" <<'HTML'
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">
<meta name="theme-color" content="#101117"><meta name="description" content="Neon Clash — a playable arcade street-fighting duel.">
<title>Neon Clash — After Hours</title>
<style>
@import url('https://fonts.googleapis.com/css2?family=Barlow+Condensed:wght@500;600;700;800;900&family=DM+Mono:wght@400;500&display=swap');
:root{color-scheme:dark;--ink:#f6f1e9;--muted:#a9a9b5;--acid:#d5ff3f;--pink:#ff4e82;--panel:#17181f;--line:#34353d}*{box-sizing:border-box}body{margin:0;min-height:100vh;background:radial-gradient(ellipse at 50% -25%,#343144 0%,#191922 42%,#101117 78%);color:var(--ink);font-family:'Barlow Condensed',Impact,sans-serif;display:flex;justify-content:center;padding:clamp(14px,3vw,34px) 16px 30px}.shell{width:min(1120px,100%)}.topline{display:flex;align-items:center;justify-content:space-between;margin-bottom:15px}.brand{font-size:15px;font-weight:800;letter-spacing:.17em;text-transform:uppercase}.brand b{color:var(--acid)}.edition{font:10px 'DM Mono',monospace;letter-spacing:.14em;color:#9999a6;text-transform:uppercase}.title-row{display:flex;align-items:end;justify-content:space-between;margin-bottom:15px}.eyebrow{font:10px 'DM Mono',monospace;color:var(--acid);letter-spacing:.2em;text-transform:uppercase}.title{font-size:clamp(40px,7vw,72px);line-height:.87;letter-spacing:.015em;font-weight:900;margin:6px 0 0;text-transform:uppercase}.title span{color:var(--pink)}.round-chip{border:1px solid #494954;background:#20212a;padding:9px 14px;color:#c5c5ce;font:10px 'DM Mono',monospace;letter-spacing:.1em;white-space:nowrap}.arena{border:1px solid #45434c;background:#13141a;padding:10px;box-shadow:0 24px 80px #0008;position:relative}.hud{display:grid;grid-template-columns:1fr 74px 1fr;gap:12px;align-items:center;padding:4px 5px 12px}.fighter-name{display:flex;justify-content:space-between;align-items:baseline;margin-bottom:6px;text-transform:uppercase}.fighter-name strong{font-size:18px;letter-spacing:.08em}.fighter-name small{font:9px 'DM Mono',monospace;letter-spacing:.12em;color:#858591}.right .fighter-name{flex-direction:row-reverse}.health{height:13px;border:1px solid #61616a;background:#292a31;padding:2px;transform:skewX(-11deg)}.health-fill{height:100%;width:100%;transition:width .18s ease;background:linear-gradient(90deg,#c8ff39,#efff8d);box-shadow:0 0 12px #c8ff3970}.right .health-fill{margin-left:auto;background:linear-gradient(90deg,#ff9a79,#ff477e);box-shadow:0 0 12px #ff477e70}.vs{font-size:18px;font-weight:900;color:#777681;text-align:center;font-style:italic}.canvas-wrap{position:relative;overflow:hidden;border:1px solid #42434b;background:#141721;aspect-ratio:16/8.4}.canvas-wrap canvas{display:block;width:100%;height:100%;image-rendering:auto}.round-banner{position:absolute;top:17%;left:50%;transform:translateX(-50%);font-size:clamp(22px,4vw,42px);font-weight:900;letter-spacing:.12em;text-shadow:0 3px 20px #000;text-transform:uppercase;pointer-events:none;color:#fff;white-space:nowrap}.round-banner em{color:var(--acid);font-style:normal}.bottom-row{display:flex;align-items:center;justify-content:space-between;padding:11px 3px 2px;color:#a8a8b2;font:10px 'DM Mono',monospace;letter-spacing:.06em}.bottom-row strong{color:var(--acid);font-weight:500}.arena-footer{display:flex;justify-content:space-between;margin-top:8px;color:#767681;font:9px 'DM Mono',monospace;letter-spacing:.14em;text-transform:uppercase}.controls{margin-top:16px;display:grid;grid-template-columns:1.04fr 1.6fr;gap:10px}.control-card{border:1px solid var(--line);background:linear-gradient(135deg,#1d1e26,#17181f);padding:12px 14px}.card-heading{font:9px 'DM Mono',monospace;color:#8e8d99;letter-spacing:.18em;text-transform:uppercase;margin-bottom:9px}.keyline{display:flex;align-items:center;gap:7px;flex-wrap:wrap;font-size:13px;color:#d4d2d8}.key{min-width:24px;height:23px;border:1px solid #555660;border-bottom-width:3px;border-radius:4px;background:#282932;display:inline-grid;place-items:center;padding:0 6px;font:10px 'DM Mono',monospace;color:#f8f6ef}.moves{display:grid;grid-template-columns:repeat(3,1fr);gap:8px}.move{border-left:2px solid var(--pink);padding-left:8px}.move:nth-child(2){border-color:var(--acid)}.move:nth-child(3){border-color:#72caff}.move b{display:block;font-size:13px;text-transform:uppercase;letter-spacing:.04em}.move small{font:9px 'DM Mono',monospace;color:#93929e}.touch-controls{display:none;grid-template-columns:repeat(5,1fr);gap:6px;margin-top:10px}.touch-controls button{border:1px solid #51515c;background:#24252e;color:#f4f0e9;border-radius:5px;height:42px;font:11px 'DM Mono',monospace;touch-action:none}.touch-controls button.special{color:var(--acid);border-color:#656d42}.touch-controls button.attack{color:#ff8ca8;border-color:#764355}.credits{text-align:center;color:#686873;font:9px 'DM Mono',monospace;letter-spacing:.1em;margin-top:15px}
@media(max-width:680px){body{padding:14px 10px 24px}.title-row{align-items:center}.round-chip{font-size:8px;padding:8px}.arena{padding:6px}.hud{grid-template-columns:1fr 38px 1fr;gap:6px;padding:3px 2px 8px}.fighter-name strong{font-size:14px}.fighter-name small{font-size:7px}.health{height:11px}.vs{font-size:14px}.canvas-wrap{aspect-ratio:1.18}.bottom-row{font-size:8px}.controls{grid-template-columns:1fr;gap:7px}.control-card{padding:10px}.touch-controls{display:grid}.edition{font-size:8px}.arena-footer{font-size:7px}.move b{font-size:11px}}
</style>
</head>
<body><main class="shell">
<header class="topline"><div class="brand">✦ <b>NEON</b> CLASH</div><div class="edition">Arcade division · 01</div></header>
<section class="title-row"><div><div class="eyebrow">Metro District / 02:17 AM</div><h1 class="title">After <span>Hours</span></h1></div><div class="round-chip">FIRST TO K.O. &nbsp;·&nbsp; NO MERCY</div></section>
<section class="arena" aria-label="Neon Clash fighting game"><div class="hud">
<div class="fighter left"><div class="fighter-name"><strong>Rook <small style="color:var(--acid)">1P</small></strong><small>THE ENFORCER</small></div><div class="health"><div class="health-fill" id="p-health"></div></div></div><div class="vs">VS</div>
<div class="fighter right"><div class="fighter-name"><strong>Vex <small style="color:var(--pink)">CPU</small></strong><small>THE OUTLAW</small></div><div class="health"><div class="health-fill" id="e-health"></div></div></div>
</div><div class="canvas-wrap"><canvas id="game" width="960" height="504" aria-label="Fight arena"></canvas><div class="round-banner" id="banner"><em>FIGHT!</em></div></div>
<div class="bottom-row"><span>ROUND <strong id="round">01</strong> &nbsp;·&nbsp; <span id="timer">60</span> SEC</span><span id="state">● &nbsp; MATCH LIVE</span><span>WINS <strong id="wins">0 — 0</strong></span></div></section>
<div class="arena-footer"><span>◆ RING OUT DISABLED</span><span>METRO ROOFTOP · NIGHT SHIFT</span><span>INSERT COIN: FREE</span></div>
<section class="controls"><div class="control-card"><div class="card-heading">Movement & strikes</div><div class="keyline"><span class="key">A</span><span class="key">D</span> Move <span class="key">W</span> Jump <span class="key">J</span> Punch <span class="key">K</span> Kick <span class="key">S</span> Block</div></div><div class="control-card"><div class="card-heading">Special arsenal · build meter by landing hits</div><div class="moves"><div class="move"><b>Q · Pulse shot</b><small>Fast ranged blast</small></div><div class="move"><b>E · Rising fury</b><small>Armored uppercut</small></div><div class="move"><b>R · Cyclone</b><small>Spinning sweep</small></div></div></div></section>
<div class="touch-controls" aria-label="Touch fight controls"><button data-hold="a">◀ MOVE</button><button data-hold="w">JUMP ▲</button><button class="attack" data-hit="j">PUNCH</button><button class="attack" data-hit="k">KICK</button><button data-hold="d">MOVE ▶</button><button data-hold="s">BLOCK</button><button class="special" data-hit="q">Q · BLAST</button><button class="special" data-hit="e">E · RISE</button><button class="special" data-hit="r">R · SPIN</button><button data-hit="Enter">REMATCH</button></div>
<div class="credits">A ONE-NIGHT-ONLY ARCADE GRUDGE MATCH &nbsp; / &nbsp; © NEON CLASH</div>
</main>
<script>
(()=>{'use strict';const c=document.querySelector('#game'),x=c.getContext('2d'),W=960,H=504,keys=new Set(),pbar=document.querySelector('#p-health'),ebar=document.querySelector('#e-health'),banner=document.querySelector('#banner'),timerEl=document.querySelector('#timer'),stateEl=document.querySelector('#state'),winsEl=document.querySelector('#wins');let last=performance.now(),time=60,round=1,wins=[0,0],ended=false,announce=2.2,shake=0,particles=[],projectiles=[],tick=0;
const make=(x,color,trim,face)=>({x,y:385,vx:0,vy:0,hp:100,meter:0,color,trim,face,ground:385,dir:face===1?1:-1,pose:'idle',poseT:0,attackCd:0,invul:0,block:false,ai:face===-1,walk:0});let p=make(310,'#dbff55','#263825',1),e=make(650,'#ff477d','#431e32',-1);
function restart(){p=make(310,'#dbff55','#263825',1);e=make(650,'#ff477d','#431e32',-1);time=60;ended=false;announce=1.5;banner.innerHTML='<em>FIGHT!</em>';stateEl.innerHTML='● &nbsp; MATCH LIVE'}
function effect(cx,cy,color,n=12){for(let i=0;i<n;i++){let a=Math.random()*6.28,s=1+Math.random()*5;particles.push({x:cx,y:cy,vx:Math.cos(a)*s,vy:Math.sin(a)*s-1,life:.35+Math.random()*.45,color})}}
function pose(f,name,dur=.35){f.pose=name;f.poseT=dur}
function act(f,name){if(ended||f.attackCd>0)return;if(name==='q'||name==='e'||name==='r'){if(f.meter<25){if(!f.ai){stateEl.textContent='BUILD METER WITH HITS!'}return}f.meter-=25;const dir=f===p?1:-1;f.dir=dir;if(name==='q'){f.attackCd=.7;pose(f,'cast',.32);projectiles.push({x:f.x+dir*40,y:f.y-61,vx:dir*440,life:1.7,owner:f,kind:'pulse',color:f.color})}if(name==='e'){f.attackCd=.8;f.vy=-540;pose(f,'rise',.5);hit(f,105,24,80)}if(name==='r'){f.attackCd=.9;pose(f,'spin',.62);hit(f,92,21,58)}return}f.attackCd=name==='k'?.48:.3;pose(f,name==='k'?'kick':'punch',name==='k'?.3:.22);hit(f,name==='k'?72:54,name==='k'?12:8,name==='k'?47:34)}
function hit(f,range,dmg,knock){let t=f===p?e:p,dist=Math.abs(t.x-f.x);if(dist<range+18&&Math.sign(t.x-f.x)===f.dir&&t.invul<=0){let blocked=t.block&&t.dir===-f.dir;let actual=blocked?Math.ceil(dmg*.18):dmg;t.hp=Math.max(0,t.hp-actual);t.invul=.28;t.vx=f.dir*(blocked?90:knock*3.1);if(!blocked)t.vy=-75;f.meter=Math.min(100,f.meter+(blocked?6:14));if(t===p)p.meter=Math.min(100,p.meter+(blocked?4:9));shake=blocked?3:7;effect((f.x+t.x)/2,330,blocked?'#d7e5ff':f.color,blocked?6:13);if(t.hp<=0)finish(f===p?0:1)}}
function finish(w){if(ended)return;ended=true;wins[w]++;winsEl.textContent=wins[0]+' — '+wins[1];banner.innerHTML='<em>'+ (w===0?'ROOK WINS':'VEX WINS')+'</em>';stateEl.innerHTML='✦ &nbsp; PRESS ENTER TO REMATCH'}
function update(dt){tick+=dt;if(!ended){time-=dt;if(time<=0){time=0;finish(p.hp>=e.hp?0:1)}if(announce>0){announce-=dt;if(announce<=0)banner.innerHTML=''} }
for(const f of [p,e]){f.attackCd=Math.max(0,f.attackCd-dt);f.invul=Math.max(0,f.invul-dt);f.poseT=Math.max(0,f.poseT-dt);if(f.poseT===0&&['punch','kick','cast','rise','spin'].includes(f.pose))f.pose='idle';f.vy+=1250*dt;f.y+=f.vy*dt;if(f.y>=f.ground){f.y=f.ground;f.vy=0}f.x+=f.vx*dt;f.vx*=Math.pow(.001,dt);f.x=Math.max(60,Math.min(W-60,f.x));}
if(!ended){let dx=e.x-p.x;if(Math.abs(dx)>0){p.dir=dx>0?1:-1;e.dir=dx>0?-1:1}p.block=keys.has('s')&&p.attackCd===0;let move=(keys.has('d')?1:0)-(keys.has('a')?1:0);if(!p.block){p.vx=move*215;if(move&&p.pose==='idle')p.pose='walk';else if(!move&&p.pose==='walk')p.pose='idle'}if(keys.has('w')&&p.y>=p.ground-1){p.vy=-510;keys.delete('w')}
// Deliberate CPU spacing, defense and mixed attacks.
e.block=false;let ad=Math.abs(dx),toward=Math.sign(-dx);if(ad>106){e.vx=toward*(ad>230?128:70);e.block=false}else if(ad<76){e.vx=-toward*80;e.block=Math.random()<.14}else{e.vx=0;e.block=Math.random()<.32}e.walk+=dt;if(e.attackCd<=0&&ad<125){let r=Math.random();if(e.meter>=25&&r<.12)act(e,['q','e','r'][Math.floor(Math.random()*3)]);else if(r<.48)act(e,r<.27?'k':'j')}
// Resolve close body overlap without trapping either fighter.
if(ad<53&&p.y>p.ground-2&&e.y>e.ground-2){let push=(53-ad)/2;p.x-=Math.sign(dx)*push;e.x+=Math.sign(dx)*push}
for(let i=projectiles.length-1;i>=0;i--){let b=projectiles[i];b.x+=b.vx*dt;b.life-=dt;let target=b.owner===p?e:p;if(Math.abs(b.x-target.x)<27&&Math.abs(b.y-(target.y-60))<38){let blocked=target.block&&target.dir===-Math.sign(b.vx);target.hp=Math.max(0,target.hp-(blocked?4:17));target.invul=.28;target.vx=Math.sign(b.vx)*(blocked?55:210);b.life=0;shake=6;effect(b.x,b.y,b.color,16);b.owner.meter=Math.min(100,b.owner.meter+13);if(target.hp<=0)finish(b.owner===p?0:1)}if(b.life<=0||b.x<0||b.x>W)projectiles.splice(i,1)}}
particles=particles.filter(a=>a.life>0);for(let a of particles){a.x+=a.vx;a.y+=a.vy;a.vy+=220*dt;a.life-=dt}pbar.style.width=p.hp+'%';ebar.style.width=e.hp+'%';timerEl.textContent=Math.ceil(time).toString().padStart(2,'0');stateEl.innerHTML=ended?'✦ &nbsp; PRESS ENTER TO REMATCH':`● &nbsp; METER ${Math.floor(p.meter)}%`}
function rounded(x,y,w,h,r){x.fillStyle='#252633';x.beginPath();x.roundRect(x,y,w,h,r);x.fill()}
function drawBg(){let g=x.createLinearGradient(0,0,0,H);g.addColorStop(0,'#1a2030');g.addColorStop(.55,'#363348');g.addColorStop(1,'#101119');x.fillStyle=g;x.fillRect(0,0,W,H);
// violet night haze and distant moon
let glow=x.createRadialGradient(720,100,5,720,100,210);glow.addColorStop(0,'#ff58822e');glow.addColorStop(1,'#ff588200');x.fillStyle=glow;x.fillRect(500,0,460,310);x.fillStyle='#ffc9b1';x.globalAlpha=.72;x.beginPath();x.arc(720,91,36,0,7);x.fill();x.globalAlpha=1;
// layered city skyline
for(let layer=0;layer<3;layer++){let base=300+layer*31,offset=layer*34;for(let i=-1;i<12;i++){let bw=67+(i*19+layer*11)%40,bh=65+Math.abs((i*73+layer*43)%138);let bx=i*100-offset;x.fillStyle=['#202333','#242437','#2a293d'][layer];x.fillRect(bx,base-bh,bw,bh);x.fillStyle=layer===0?'#d5a840':'#8bb2c9';for(let wy=base-bh+13;wy<base-12;wy+=19)for(let wx=bx+10;wx<bx+bw-8;wx+=18){if(((Math.floor(wx+wy)+i*13)%5)!==0){x.globalAlpha=.22+((Math.floor(wx+wy)%4)*.08);x.fillRect(wx,wy,5,8)}}x.globalAlpha=1}}
// glowing signs, skyline wires
x.save();x.shadowBlur=15;x.shadowColor='#fb477c';x.strokeStyle='#fb477c';x.lineWidth=2;x.strokeRect(93,143,92,40);x.fillStyle='#ff7192';x.font='bold 17px sans-serif';x.fillText('OPEN 24H',103,169);x.shadowColor='#c7ff53';x.strokeStyle='#c7ff53';x.strokeRect(794,165,94,34);x.fillStyle='#d5ff71';x.font='bold 15px sans-serif';x.fillText('龍 / FIGHT',802,188);x.restore();
// street plane
let floor=x.createLinearGradient(0,310,0,H);floor.addColorStop(0,'#252434');floor.addColorStop(.25,'#171720');floor.addColorStop(1,'#101117');x.fillStyle=floor;x.fillRect(0,300,W,204);x.fillStyle='#dd4c7d';x.globalAlpha=.35;x.fillRect(0,315,W,2);x.globalAlpha=1;
// perspective markings + wet neon reflections
for(let i=0;i<11;i++){let bx=i*112-45;x.fillStyle=i%2?'#ff477d':'#d5ff55';x.globalAlpha=.045;x.beginPath();x.moveTo(bx,318);x.lineTo(bx+28,318);x.lineTo(bx+75,504);x.lineTo(bx-25,504);x.fill()}x.globalAlpha=1;x.strokeStyle='#5e4d72';x.globalAlpha=.36;for(let y=347;y<500;y+=31){x.beginPath();x.moveTo(0,y);x.lineTo(W,y);x.stroke()}x.globalAlpha=1;
// floor line
x.fillStyle='#a5ff6860';x.fillRect(0,383,W,2);}
function drawFighter(f){let face=f.dir,walking=f.pose==='walk',s=Math.sin(tick*11+(f===e?2:0)),bob=walking?Math.abs(s)*3:Math.sin(tick*3)*1.5,base=f.y+bob,active=f.pose!=='idle'&&f.pose!=='walk';x.save();x.translate(f.x,base);x.scale(face,1);if(f.invul>0&&Math.floor(f.invul*32)%2===0)x.globalAlpha=.48;
// shadow
x.globalAlpha*=.35;x.fillStyle='#000';x.beginPath();x.ellipse(0,5,39,9,0,0,7);x.fill();x.globalAlpha=f.invul>0&&Math.floor(f.invul*32)%2===0?.48:1;
// graphic limb pose geometry in local fighter coordinates
let kick=f.pose==='kick',punch=f.pose==='punch',spin=f.pose==='spin',rise=f.pose==='rise',cast=f.pose==='cast';let legSwing=walking?s*8:0;
// back leg, boot and shin
x.strokeStyle=f.trim;x.lineWidth=13;x.lineCap='round';x.beginPath();x.moveTo(-7,-38);x.lineTo(-14+legSwing,-16);x.lineTo(-24+legSwing,-4);x.stroke();x.fillStyle='#11131b';x.fillRect(-34+legSwing,-10,23,9);
// torso silhouette with jacket
x.fillStyle=f.color;x.beginPath();x.moveTo(-15,-79);x.quadraticCurveTo(-24,-71,-19,-44);x.lineTo(-12,-37);x.lineTo(13,-38);x.lineTo(20,-68);x.lineTo(9,-81);x.closePath();x.fill();x.fillStyle=f.trim;x.fillRect(-14,-71,28,5);x.fillRect(5,-67,5,24);
// belt
x.fillStyle='#f0d7b0';x.fillRect(-12,-44,25,4);x.fillStyle='#2c2934';x.fillRect(-2,-45,6,6);
// front leg animation
x.strokeStyle=f.trim;x.lineWidth=14;x.beginPath();x.moveTo(8,-39);if(kick){x.lineTo(31,-35);x.lineTo(52,-49)}else if(spin){x.lineTo(30,-29);x.lineTo(46,-26)}else{x.lineTo(13+legSwing,-19);x.lineTo(23+legSwing,-4)}x.stroke();x.fillStyle='#15151c';if(kick||spin)x.fillRect(kick?43:38,kick?-53:-31,22,10);else x.fillRect(15+legSwing,-10,23,9);
// neck/head
x.fillStyle='#d9a080';x.fillRect(-5,-87,12,12);x.fillStyle='#e2b393';x.beginPath();x.arc(1,-99,17,0,7);x.fill();x.fillStyle='#171923';x.beginPath();x.moveTo(-16,-101);x.quadraticCurveTo(-14,-122,5,-117);x.quadraticCurveTo(20,-117,18,-99);x.lineTo(10,-105);x.lineTo(-5,-107);x.closePath();x.fill();x.fillStyle='#f4eddd';x.fillRect(7,-100,5,3);x.fillStyle=f.color;x.fillRect(-17,-96,8,7);
// arm action
x.strokeStyle=f.color;x.lineWidth=13;x.lineCap='round';x.beginPath();x.moveTo(-13,-72);if(punch){x.lineTo(5,-74);x.lineTo(36,-76)}else if(cast){x.lineTo(12,-70);x.lineTo(28,-62)}else if(rise){x.lineTo(-3,-92);x.lineTo(2,-115)}else if(spin){x.lineTo(30,-66);x.lineTo(45,-56)}else{x.lineTo(-25,-60);x.lineTo(-18,-51)}x.stroke();x.fillStyle='#e2b393';x.beginPath();x.arc(punch?38:cast?28:rise?2:spin?46:-18,punch?-76:cast?-62:rise?-116:spin?-56:-50,8,0,7);x.fill();
// opposite forearm guard
x.strokeStyle=f.trim;x.lineWidth=11;x.beginPath();x.moveTo(12,-69);x.lineTo(25,-57);x.lineTo(18,-49);x.stroke();
if(f.block){x.strokeStyle='#d5ff55';x.lineWidth=3;x.globalAlpha=.8;x.beginPath();x.arc(4,-62,43,-1.2,1.2);x.stroke();x.globalAlpha=1}if(f.meter>=25){x.globalAlpha=.72;x.fillStyle=f.color;x.shadowColor=f.color;x.shadowBlur=12;x.beginPath();x.arc(0,-128,3+Math.sin(tick*7)*1.3,0,7);x.fill();x.shadowBlur=0;x.globalAlpha=1}x.restore();}
function draw(){x.save();if(shake>0){x.translate((Math.random()-.5)*shake,(Math.random()-.5)*shake);shake=Math.max(0,shake-0.65)}drawBg();for(let i=0;i<3;i++){let bw=130+i*12;x.globalAlpha=.13-i*.025;x.fillStyle=i%2?'#ff477d':'#d5ff55';x.fillRect(i*340-50,315,120,4)}x.globalAlpha=1;
// meter lamps in lower arena
for(const [f,xx]of [[p,22],[e,W-22]]){x.fillStyle='#252530';x.fillRect(xx-4,405,8,75);x.fillStyle=f.color;x.globalAlpha=.2;x.fillRect(xx-4,405,8,75);x.globalAlpha=1;x.fillRect(xx-4,480-f.meter*.75,8,f.meter*.75)}
for(const b of projectiles){x.save();x.shadowColor=b.color;x.shadowBlur=25;x.fillStyle=b.color;x.beginPath();x.ellipse(b.x,b.y,21,12,0,0,7);x.fill();x.fillStyle='#fff7c5';x.beginPath();x.ellipse(b.x,b.y,8,5,0,0,7);x.fill();x.restore()}
for(const f of [p,e])drawFighter(f);for(const a of particles){x.globalAlpha=Math.max(0,a.life*1.6);x.fillStyle=a.color;x.fillRect(a.x,a.y,4,4)}x.globalAlpha=1;
// subtly persistent floor HUD meter bars
x.fillStyle='#12131b';x.fillRect(31,473,150,8);x.fillStyle=p.color;x.fillRect(31,473,150*p.meter/100,8);x.fillStyle='#12131b';x.fillRect(W-181,473,150,8);x.fillStyle=e.color;x.fillRect(W-31-150*e.meter/100,473,150*e.meter/100,8);x.restore()}
function frame(now){let dt=Math.min(.034,(now-last)/1000);last=now;update(dt);draw();requestAnimationFrame(frame)}requestAnimationFrame(frame);
window.addEventListener('keydown',ev=>{let k=ev.key.toLowerCase();if([' ','arrowleft','arrowright','arrowup','arrowdown'].includes(k))ev.preventDefault();if(k==='enter'){if(ended)restart();return}if(!keys.has(k)){keys.add(k);if(['j','k','q','e','r'].includes(k))act(p,k)}});window.addEventListener('keyup',ev=>keys.delete(ev.key.toLowerCase()));window.addEventListener('blur',()=>keys.clear());document.querySelectorAll('[data-hold]').forEach(b=>{let k=b.dataset.hold;b.addEventListener('pointerdown',ev=>{ev.preventDefault();keys.add(k);b.setPointerCapture(ev.pointerId)});for(let type of ['pointerup','pointercancel','lostpointercapture'])b.addEventListener(type,()=>keys.delete(k))});document.querySelectorAll('[data-hit]').forEach(b=>b.addEventListener('pointerdown',ev=>{ev.preventDefault();if(b.dataset.hit==='Enter'){if(ended)restart()}else act(p,b.dataset.hit)}));
})();
</script></body></html>
HTML

/usr/bin/time -p node -e 'const fs=require("node:fs");const project=process.cwd();const directory=project+"/dist";fs.mkdirSync("/home/runner/work/_temp/omgithub-web",{recursive:true});fs.writeFileSync("/home/runner/work/_temp/omgithub-web/deployment-output.json",JSON.stringify({project,directory}))'

# Keep the server attached to this process so the controller can supervise it.
/usr/bin/time -p node - "$PROJECT_DIR/dist" "$PORT" <<'NODE'
const http = require('node:http');
const fs = require('node:fs');
const path = require('node:path');
const root = path.resolve(process.argv[2]);
const port = Number(process.argv[3]);
const types = {'.html':'text/html; charset=utf-8','.css':'text/css; charset=utf-8','.js':'text/javascript; charset=utf-8','.json':'application/json','.png':'image/png','.svg':'image/svg+xml'};
http.createServer((req,res)=>{
  let pathname;
  try { pathname = decodeURIComponent(new URL(req.url,'http://localhost').pathname); } catch { res.writeHead(400).end('Bad request'); return; }
  let file = path.resolve(root, '.' + pathname);
  if (!file.startsWith(root + path.sep) && file !== root) { res.writeHead(403).end('Forbidden'); return; }
  if (pathname.endsWith('/')) file = path.join(file,'index.html');
  fs.stat(file,(err,st)=>{
    if (err || !st.isFile()) file = path.join(root,'index.html');
    fs.readFile(file,(readErr,data)=>{if(readErr){res.writeHead(404).end('Not found');return;}res.writeHead(200,{'content-type':types[path.extname(file)]||'application/octet-stream','cache-control':'no-store'});res.end(data);});
  });
}).listen(port,'0.0.0.0',()=>console.log(`Neon Clash ready at http://0.0.0.0:${port}/`));
NODE
