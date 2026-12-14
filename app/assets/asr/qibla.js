/* بوصلة القبلة — كل الحساب داخل الجوال. الانحراف المغناطيسي من نموذج WMM2025 (شبكة لعام 2027) */
(()=>{
const rad=Math.PI/180,norm=a=>(a%360+360)%360;
const W=[[1,0,-29351.8,0.0,12.0,0.0],[1,1,-1410.8,4545.4,9.7,-21.5],[2,0,-2556.6,0.0,-11.6,0.0],[2,1,2951.1,-3133.6,-5.2,-27.7],[2,2,1649.3,-815.1,-8.0,-12.1],[3,0,1361.0,0.0,-1.3,0.0],[3,1,-2404.1,-56.6,-4.2,4.0],[3,2,1243.8,237.5,0.4,-0.3],[3,3,453.6,-549.5,-15.6,-4.1],[4,0,895.0,0.0,-1.6,0.0],[4,1,799.5,278.6,-2.4,-1.1],[4,2,55.7,-133.9,-6.0,4.1],[4,3,-281.1,212.0,5.6,1.6],[4,4,12.1,-375.6,-7.0,-4.4],[5,0,-233.2,0.0,0.6,0.0],[5,1,368.9,45.4,1.4,-0.5],[5,2,187.2,220.2,0.0,2.2],[5,3,-138.7,-122.9,0.6,0.4],[5,4,-142.0,43.0,2.2,1.7],[5,5,20.9,106.1,0.9,1.9],[6,0,64.4,0.0,-0.2,0.0],[6,1,63.8,-18.4,-0.4,0.3],[6,2,76.9,16.8,0.9,-1.6],[6,3,-115.7,48.8,1.2,-0.4],[6,4,-40.9,-59.8,-0.9,0.9],[6,5,14.9,10.9,0.3,0.7],[6,6,-60.7,72.7,0.9,0.9],[7,0,79.5,0.0,-0.0,0.0],[7,1,-77.0,-48.9,-0.1,0.6],[7,2,-8.8,-14.4,-0.1,0.5],[7,3,59.3,-1.0,0.5,-0.8],[7,4,15.8,23.4,-0.1,0.0],[7,5,2.5,-7.4,-0.8,-1.0],[7,6,-11.1,-25.1,-0.8,0.6],[7,7,14.2,-2.3,0.8,-0.2],[8,0,23.2,0.0,-0.1,0.0],[8,1,10.8,7.1,0.2,-0.2],[8,2,-17.5,-12.6,0.0,0.5],[8,3,2.0,11.4,0.5,-0.4],[8,4,-21.7,-9.7,-0.1,0.4],[8,5,16.9,12.7,0.3,-0.5],[8,6,15.0,0.7,0.2,-0.6],[8,7,-16.8,-5.2,-0.0,0.3],[8,8,0.9,3.9,0.2,0.2],[9,0,4.6,0.0,-0.0,0.0],[9,1,7.8,-24.8,-0.1,-0.3],[9,2,3.0,12.2,0.1,0.3],[9,3,-0.2,8.3,0.3,-0.3],[9,4,-2.5,-3.3,-0.3,0.3],[9,5,-13.1,-5.2,0.0,0.2],[9,6,2.4,7.2,0.3,-0.1],[9,7,8.6,-0.6,-0.1,-0.2],[9,8,-8.7,0.8,0.1,0.4],[9,9,-12.9,10.0,-0.1,0.1],[10,0,-1.3,0.0,0.1,0.0],[10,1,-6.4,3.3,0.0,0.0],[10,2,0.2,0.0,0.1,-0.0],[10,3,2.0,2.4,0.1,-0.2],[10,4,-1.0,5.3,-0.0,0.1],[10,5,-0.6,-9.1,-0.3,-0.1],[10,6,-0.9,0.4,0.0,0.1],[10,7,1.5,-4.2,-0.1,0.0],[10,8,0.9,-3.8,-0.1,-0.1],[10,9,-2.7,0.9,-0.0,0.2],[10,10,-3.9,-9.1,-0.0,-0.0],[11,0,2.9,0.0,0.0,0.0],[11,1,-1.5,0.0,-0.0,-0.0],[11,2,-2.5,2.9,0.0,0.1],[11,3,2.4,-0.6,0.0,-0.0],[11,4,-0.6,0.2,0.0,0.1],[11,5,-0.1,0.5,-0.1,-0.0],[11,6,-0.6,-0.3,0.0,-0.0],[11,7,-0.1,-1.2,-0.0,0.1],[11,8,1.1,-1.7,-0.1,-0.0],[11,9,-1.0,-2.9,-0.1,0.0],[11,10,-0.2,-1.8,-0.1,0.0],[11,11,2.6,-2.3,-0.1,0.0],[12,0,-2.0,0.0,0.0,0.0],[12,1,-0.2,-1.3,0.0,-0.0],[12,2,0.3,0.7,-0.0,0.0],[12,3,1.2,1.0,-0.0,-0.1],[12,4,-1.3,-1.4,-0.0,0.1],[12,5,0.6,-0.0,-0.0,-0.0],[12,6,0.6,0.6,0.1,-0.0],[12,7,0.5,-0.1,-0.0,-0.0],[12,8,-0.1,0.8,0.0,0.0],[12,9,-0.4,0.1,0.0,-0.0],[12,10,-0.2,-1.0,-0.1,-0.0],[12,11,-1.3,0.1,-0.0,0.0],[12,12,-0.7,0.2,-0.1,-0.1]];
const decl=(la,lo)=>{const d=new Date(),yr=Math.min(5,Math.max(0,d.getFullYear()+d.getMonth()/12-2025)),f=1/298.257223563,e2=f*(2-f),a=6378.137,p=Math.max(-89.9,Math.min(89.9,la))*rad,l=lo*rad,N=a/Math.sqrt(1-e2*Math.sin(p)**2),x=N*Math.cos(p),z=N*(1-e2)*Math.sin(p),r=Math.hypot(x,z),pc=Math.asin(z/r),c=Math.sin(pc),s=Math.cos(pc);
 const P=[[1]],D=[[0]],Q=[[1]];for(let n=1;n<13;n++){P[n]=[];D[n]=[];Q[n]=[Q[n-1][0]*(2*n-1)/n];for(let m=0;m<=n;m++){if(m)Q[n][m]=Q[n][m-1]*Math.sqrt((n-m+1)*(m===1?2:1)/(n+m));if(m===n){P[n][n]=s*P[n-1][n-1];D[n][n]=s*D[n-1][n-1]+c*P[n-1][n-1]}else{const K=n>1?((n-1)**2-m*m)/((2*n-1)*(2*n-3)):0,p2=n>1&&m<=n-2?P[n-2][m]:0,d2=n>1&&m<=n-2?D[n-2][m]:0;P[n][m]=c*P[n-1][m]-K*p2;D[n][m]=c*D[n-1][m]-s*P[n-1][m]-K*d2}}}
 let X=0,Y=0,Z=0;for(const[n,m,g,h,gd,hd]of W){const k=(6371.2/r)**(n+2)*Q[n][m],G=g+gd*yr,H=h+hd*yr,u=G*Math.cos(m*l)+H*Math.sin(m*l);X+=k*u*D[n][m];Y+=k*m*(G*Math.sin(m*l)-H*Math.cos(m*l))*P[n][m]/s;Z-=(n+1)*k*u*P[n][m]}
 const t=pc-p;return Math.atan2(Y,X*Math.cos(t)-Z*Math.sin(t))/rad};
const qibla=(la,lo)=>{const a=la*rad,b=21.4225*rad,d=(39.8262-lo)*rad;return norm(Math.atan2(Math.sin(d),Math.cos(a)*Math.tan(b)-Math.sin(a)*Math.cos(d))/rad)};
const DIR=['شمال','شمال شرق','شرق','جنوب شرق','جنوب','جنوب غرب','غرب','شمال غرب'],ar=n=>Math.round(n).toLocaleString('ar-EG');
document.head.insertAdjacentHTML('beforeend',`<style>
.qbp{position:fixed;inset:0;z-index:998;overflow:auto;direction:rtl;padding:calc(env(safe-area-inset-top,0px) + 24px) 14px calc(env(safe-area-inset-bottom,0px) + 18px);box-sizing:border-box}
.qbp{display:flex;flex-direction:column}.qbp .host{margin:auto 0}.qbp .back{flex:none;margin-top:12px}.qbp .back button{width:100%}
.qbp .qb{background:none!important;border:0!important;box-shadow:none!important;padding:0;margin:0;text-shadow:0 0 8px #fff,0 0 3px #fff}html.night .qbp .qb{text-shadow:0 1px 6px #000}
.qbtn{position:fixed;left:0;top:46%;z-index:30;display:flex;flex-direction:column;align-items:center;gap:2px;padding:10px 8px 8px 6px!important;border-radius:0 30px 30px 0!important;background:linear-gradient(160deg,rgba(255,255,255,.85),rgba(255,255,255,.55))!important;border:1.5px solid #fff!important;border-left:0!important;box-shadow:0 10px 24px rgba(0,0,0,.2),inset 0 1px 0 #fff;color:#141416!important;font:800 12px/1.2 inherit;font-family:inherit}
.qbtn svg{width:42px;height:47px}.qbtn::after{content:"";position:absolute;right:-1.5px;top:22%;bottom:22%;width:4px;border-radius:4px;background:linear-gradient(#f6dd8a,#a87d20)}
body.onbg .qbtn{display:none}.qbtn{filter:hue-rotate(calc(-1 * var(--h,140deg)))!important}
.qb{direction:rtl;text-align:center;margin:0 0 16px;padding:16px 10px 12px;border-radius:32px;color:#141416;background:linear-gradient(160deg,rgba(255,255,255,.8),rgba(255,255,255,.5) 50%,rgba(255,255,255,.72));border:1px solid #fff;box-shadow:inset 0 1.5px 1px #fff,0 14px 34px rgba(0,0,0,.12)}
html.night .qb{color:#fff;background:linear-gradient(160deg,rgba(255,255,255,.16),rgba(20,8,8,.5) 50%,rgba(255,255,255,.1));border-color:rgba(255,255,255,.26);box-shadow:none}
.qb h3{margin:0;font-size:18px}.qb p{margin:2px 0;font-size:13px}.qb .st{min-height:20px;font-weight:700}
.qb.ok .st{color:var(--ln,#0a8f3c)}
.qb .stage{position:relative;width:min(100%,350px);aspect-ratio:1/.82;margin:0 auto;perspective:800px}
.qb .tilt{position:absolute;left:0;right:0;top:-9%;aspect-ratio:1;transform:rotateX(42deg)}
.qb .dial{width:100%;height:100%;border-radius:50%;transition:transform .25s linear;background:radial-gradient(circle,rgba(255,255,255,.2) 40%,rgba(255,255,255,.85) 72%,rgba(190,200,205,.55));box-shadow:0 0 0 6px rgba(255,255,255,.55),0 18px 30px rgba(0,0,0,.22),inset 0 0 24px #fff}
html.night .qb .dial{background:radial-gradient(circle,rgba(255,255,255,.06) 40%,rgba(255,255,255,.2) 72%,rgba(255,255,255,.08));box-shadow:0 0 0 6px rgba(255,255,255,.14),inset 0 0 24px rgba(255,255,255,.2)}
.qb.ok .dial{box-shadow:0 0 0 7px var(--ln,#0a8f3c),0 0 34px var(--ln,#0a8f3c)}
.qb svg{width:100%;height:100%;fill:currentColor;overflow:visible}.qb .kaaba{position:absolute;left:31%;top:15%;width:38%;height:auto}
.qb button{border:0;border-radius:999px;padding:9px 22px;font:inherit;font-weight:700;color:inherit;background:rgba(127,127,127,.18)}
.qrow:not(.a){display:grid;grid-template-columns:1fr 1fr;gap:10px;margin:10px 0 14px!important}#app .qrow:not(.a){background:none!important;border:0!important;box-shadow:none!important;padding:0!important;backdrop-filter:none!important}#app .qrow:not(.a) button{position:relative;overflow:hidden;border:1px solid rgba(255,255,255,.7)!important;border-radius:26px!important;background:linear-gradient(145deg,rgba(255,255,255,.46),rgba(255,255,255,.1) 52%,rgba(255,255,255,.26))!important;-webkit-backdrop-filter:blur(22px) saturate(200%) brightness(1.06)!important;backdrop-filter:blur(22px) saturate(200%) brightness(1.06)!important;box-shadow:0 10px 28px rgba(0,0,0,.12),inset 0 1.5px 0 rgba(255,255,255,.95),inset 0 -8px 18px rgba(255,255,255,.28),inset 0 0 16px rgba(255,255,255,.2)!important}#app .qrow:not(.a) button::before{content:"";position:absolute;left:-10%;right:-10%;top:0;height:52%;border-radius:0 0 50% 50%/0 0 34% 34%;background:linear-gradient(180deg,rgba(255,255,255,.5),rgba(255,255,255,0));pointer-events:none}#app .qrow:not(.a) button:active{transform:scale(.97);background:linear-gradient(145deg,rgba(255,255,255,.6),rgba(255,255,255,.2) 52%,rgba(255,255,255,.4))!important}html.night.night #app .qrow:not(.a) button,html.night #app .qrow:not(.a) button{background:linear-gradient(145deg,rgba(255,255,255,.2),rgba(255,255,255,.04) 52%,rgba(255,255,255,.1))!important;border:1px solid rgba(255,255,255,.3)!important;-webkit-backdrop-filter:blur(22px) saturate(160%)!important;backdrop-filter:blur(22px) saturate(160%)!important;box-shadow:0 12px 30px rgba(0,0,0,.35),inset 0 1.5px 0 rgba(255,255,255,.35),inset 0 -8px 16px rgba(255,255,255,.06)!important}html.night #app .qrow:not(.a) button::before{background:linear-gradient(180deg,rgba(255,255,255,.18),rgba(255,255,255,0))}#app .qrow:not(.a) button>*{position:relative;z-index:1}.qrow:not(.a) button{display:flex;flex-direction:column;align-items:center;justify-content:center;gap:6px;min-height:104px;margin:0!important;padding:12px 8px;text-align:center}.qrow:not(.a) b{font-size:14px}.qrow:not(.a) .qic{display:grid;place-items:center;height:50px}.qrow:not(.a) .qbi{filter:hue-rotate(calc(-1 * var(--h,140deg)))}.qrow:not(.a) .qbi svg{width:46px;height:52px}
</style>`);
const dial=q=>{let s='';for(let a=0;a<360;a+=5){const big=a%30===0;s+=`<path d="M0 -96v${big?9:4}" stroke="currentColor" stroke-width="${big?1.2:.5}" opacity=".6" transform="rotate(${a})"/>`;if(big&&a%90)s+=`<text y="-77" font-size="7" text-anchor="middle" opacity=".65" transform="rotate(${a})">${ar(a)}</text>`}
 ['شمال','شرق','جنوب','غرب'].forEach((t,i)=>s+=`<g transform="rotate(${i*90})"><path d="M0 -66L7 -9L0 0L-7 -9Z" opacity="${i?.22:.45}"/><text y="-72" font-size="12" font-weight="800" text-anchor="middle">${t}</text></g>`);
 if(q!=null)s+=`<g transform="rotate(${q})" style="color:var(--ln,#0a8f3c)"><path d="M0 -94L9 -68L3 -71V-20H-3V-71L-9 -68Z"/><text y="-104" font-size="13" font-weight="800" text-anchor="middle">الكعبة</text></g>`;
 return `<svg viewBox="-100 -100 200 200">${s}</svg>`};
const R2=(x,y,w,h,f,e='')=>`<rect x="${x}" y="${y}" width="${w}" height="${h}" fill="${f}" ${e}/>`,G='url(#kg)';
const face=(m,shade,txt,door)=>{let s=`<g transform="matrix(${m})">`+R2(0,0,80,100,shade);
 for(let x=4;x<80;x+=6)s+=`<path d="M${x} 0V100" stroke="#fff" stroke-width=".25" opacity=".09"/>`;
 for(let y=46;y<94;y+=11)for(let x=(y%2)*5+3;x<76;x+=12)s+=`<path d="M${x} ${y}l4 -3l4 3l-4 3z" fill="none" stroke="#fff" stroke-width=".3" opacity=".12"/>`;
 s+=R2(0,21,80,15,G)+R2(0,23,80,.7,'#3a2a08')+R2(0,33.3,80,.7,'#3a2a08')+`<text x="40" y="31" font-size="6.6" text-anchor="middle" textLength="72" lengthAdjust="spacingAndGlyphs" direction="rtl" fill="#2a1d03" font-family="serif" font-weight="700">${txt}</text>`;
 for(const x of[6,32,58])s+=R2(x,40,16,7,'none',`stroke="${G}" stroke-width=".8" rx="1.5"`)+`<path d="M${x+3} 44q2 -3 4 0t4 0t2 -1" fill="none" stroke="#e6c35c" stroke-width=".7"/>`;
 if(door){s+=R2(9,51,24,38,G,'rx="1"')+R2(11,53,20,35,'#8a6616')+R2(12,54,8.6,33,G)+R2(21.4,54,8.6,33,G);
  for(const x of[13.2,22.6]){s+=`<path d="M${x} 66V60q3.1 -6 6.2 0v6z" fill="none" stroke="#5a3f08" stroke-width=".7"/>`+R2(x,69,6.2,7,'none','stroke="#5a3f08" stroke-width=".6"')+R2(x,78,6.2,7,'none','stroke="#5a3f08" stroke-width=".6"')}
  s+=`<circle cx="19.6" cy="73" r="1" fill="#3a2a08"/><circle cx="22.4" cy="73" r="1" fill="#3a2a08"/>`+R2(7,48.5,28,2.5,G)}
 return s+R2(0,95,80,5,'#d9d4c8')+R2(0,95,80,1,'#8f897c')+'</g>'};
const CUBE=`<svg class="kaaba" viewBox="0 0 200 224" role="img" aria-label="الكعبة المشرفة"><defs><linearGradient id="kg" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#8d6a1c"/><stop offset=".35" stop-color="#f6dd8a"/><stop offset=".65" stop-color="#c99a2e"/><stop offset="1" stop-color="#f0d27a"/></linearGradient></defs>
<ellipse cx="100" cy="196" rx="96" ry="24" fill="#000" opacity=".2"/><path d="M14 161L100 204L186 161L100 118Z" fill="#e9e5da"/>
${face('1 .5 0 1 20 60','#121214','الله جل جلاله • محمد رسول الله')}${face('1 -.5 0 1 100 100','#202023','لا إله إلا الله محمد رسول الله',true)}
<path d="M20 60L100 20L180 60L100 100Z" fill="#4a4a50"/><path d="M27 60L100 24L173 60L100 96Z" fill="#8c8a86"/><path d="M34 60L100 28L166 60L100 92Z" fill="#a9a6a0"/><path d="M58 40l-11 -5" stroke="url(#kg)" stroke-width="4" stroke-linecap="round"/><path d="M100 100V200" stroke="#fff" opacity=".18"/>
<ellipse cx="100" cy="180" rx="7.5" ry="10" fill="#e8eaee" stroke="#8b9096" stroke-width="1.5"/><ellipse cx="100" cy="180" rx="4" ry="6" fill="#171210"/></svg>`;
let vx=0,vy=0,since=0,head=null,shown=0,flat=true,was=false,timer=0;
const onOri=e=>{if(e.alpha==null||(e.type==='deviceorientation'&&!e.absolute))return;
 const v=(-e.alpha+((screen.orientation&&screen.orientation.angle)||0))*rad,k=head==null?1:.18;vx+=(Math.cos(v)-vx)*k;vy+=(Math.sin(v)-vy)*k;head=norm(Math.atan2(vy,vx)/rad);flat=Math.abs(e.beta)<50&&Math.abs(e.gamma)<50;paint()};
addEventListener('deviceorientationabsolute',onOri,true);addEventListener('deviceorientation',onOri,true);
function paint(){const c=document.querySelector('.qb');if(!c||!c.dataset.q)return;const st=c.querySelector('.st'),q=+c.dataset.q;
 if(head==null){st.textContent='لا توجد قراءة من حساس البوصلة';return}
 const h=norm(head+ +c.dataset.d),d=norm(q-h+180)-180;shown+=norm(-h-shown+180)-180;c.querySelector('.dial').style.transform=`rotate(${shown}deg)`;
 const t=Date.now(),near=flat&&Math.abs(d)<=(was?4:2);if(!near)since=0;else if(!since)since=t;const ok=near&&(was||t-since>=300);c.classList.toggle('ok',ok);if(ok&&!was&&navigator.vibrate)navigator.vibrate([250,90,250]);was=ok;
 st.textContent=!flat?'امسك الجوال مستويًا':ok?'أنت باتجاه القبلة':`لف ${d>0?'يمينًا':'يسارًا'} ${ar(Math.abs(d))}°`}
function card(){const s=document.querySelector('.qbp .host');if(!s)return;s.innerHTML='';
 const L=S.loc,c=document.createElement('section');c.className='qb';let q=null;
 if(L&&L.lat!=null){q=qibla(+L.lat,+L.lng);c.dataset.q=q;c.dataset.d=decl(+L.lat,+L.lng)}
 c.innerHTML=`<h3>الاتجاه إلى الكعبة المشرفة</h3><p class="pl"></p>${q==null?'<p>حدّد موقعك لنحسب اتجاه القبلة.</p>':`<p>${ar(q)}° ${DIR[Math.round(q/45)%8]}</p>`}<div class="stage"><div class="tilt"><div class="dial">${dial(q)}</div></div>${CUBE}</div><p class="st"></p><button>${q==null?'حدّد موقعي':'تحديث الموقع'}</button><p class="qloc" style="min-height:18px;font-weight:700"></p><p>امسك الجوال مستويًا بعيدًا عن المعادن، وحرّكه على شكل ٨ للمعايرة.</p>`;
 c.querySelector('.pl').textContent=q==null?'':(L.full||L.n||'موقعك الحالي');
 c.querySelector('button').onclick=async e=>{e.stopPropagation();const btn=e.currentTarget,msg=c.querySelector('.qloc');clearInterval(timer);
  if(navigator.permissions&&navigator.permissions.query){try{const r=await navigator.permissions.query({name:'geolocation'});
   if(r.state==='denied'){msg.textContent='إذن الموقع مرفوض. فعّله من: إعدادات الجهاز ← التطبيقات ← رفيق المسلم ← الأذونات ← الموقع.';return}}catch(_){}}
  btn.disabled=true;msg.textContent='جارٍ تحديد موقعك بدقة عبر GPS… قد يستغرق حتى دقيقة، يفضّل مكان مفتوح.';const before=S.loc;
  await locate(true);
  if(S.loc!==before){card();return}
  btn.disabled=false;const ec=window.__locErr;msg.textContent='تعذّر تحديد الموقع'+(ec==1?' (الإذن مرفوض للتطبيق).':ec==2?' (الجهاز لم يستطع تحديد موقعه: شغّل خدمة الموقع وجرّب في مكان مفتوح).':ec==3?' (انتهت المهلة: اخرج لمكان مفتوح وفعّل دقة الموقع العالية).':ec==4?' (الإشارة ضعيفة جدًا: اخرج لمكان مفتوح).':'.')+' ثم جرّب تاني.'};
 s.append(c);shown=0;was=false;since=0;paint()}
const page=()=>document.querySelector('.qbp');
const close=()=>{const p=page();if(p)p.remove();clearInterval(timer)};
function open(){if(page())return;const p=document.createElement('div');p.className='qbp';p.innerHTML='<div class="host"></div><div class="back"><button></button></div>';
 const b=p.querySelector('.back button');b.className='';b.style.cssText='border:1px solid #fff;border-radius:999px;padding:9px 20px;font:inherit;font-weight:800;background:rgba(255,255,255,.75);color:#141416;box-shadow:0 6px 16px rgba(0,0,0,.14)';b.textContent='رجوع';b.style.padding='13px';
 b.onclick=()=>history.state&&history.state.qb?history.back():close();document.body.append(p);history.pushState({qb:1},'');card()}
addEventListener('popstate',close);
function side(){const i=document.querySelector('#screen .qbi');if(i&&!i.firstChild)i.innerHTML=CUBE.replace('class="kaaba"','').replace(/kg/g,'kgs')}
document.getElementById('screen').addEventListener('click',e=>{if(e.target.closest('[data-x=qibla]'))open()});
const _r=render;render=function(){_r.apply(this,arguments);side()};side();

})();
