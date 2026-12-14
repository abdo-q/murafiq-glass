/* خلفية الهجري (حلقات الموجات) لكل الصفحات: نهارًا أخضر بنفس ثيم التطبيق، وليلًا أخضر غامق */
(()=>{
/* الوضع الأساسي نهاري: يتحول لليلي فقط لو المستخدم شغّله بنفسه. مرة واحدة فقط نرجّع أي حالة ليلية قديمة للنهاري */
try{if(!localStorage.getItem('ib_day1')){localStorage.setItem('ib_day1','1');if(S.night==='on'){S.night='off';save();document.documentElement.classList.remove('night');if(typeof render==='function')render(true)}}}catch(e){}
const night=()=>document.documentElement.classList.contains('night');
const hue=()=>{try{return (HUE[RW().c]||HUE.green)[1]}catch(e){return 140}};
const rgb=(H,S,L)=>{const a=S*Math.min(L,1-L),f=n=>{const k=(n+H/30)%12;return 255*(L-a*Math.max(-1,Math.min(k-3,9-k,1)))};return[f(0),f(8),f(4)]};
let H=-1,B=[0,0,0],T1=[0,0,0];
const css=document.createElement('style');document.head.appendChild(css);
function paint(){
 const n=hue();if(n===H)return;H=n;
 B=rgb(H,.7,.045);T1=rgb(H,.55,.26);
 css.textContent=`
html.night #bg{mix-blend-mode:normal!important;filter:blur(2px)!important}
#app.pg-today::before,#app.pg-tasks::before,#app.pg-notes::before,#app.pg-quran::before,#app.pg-set::before,#app.pg-cal::before{background:none!important}
html.night.night:root #app{--h:${H}deg!important;--red:hsl(${H} 38% 62%);--ink:#eef7f0;--sub:hsl(${H} 18% 78%);background:hsl(${H} 70% 4%)!important}
html.night.night:root #app :is(.glass,.st,.chip,.pg-set .card,.pg-set .st,.pg-tasks .row,.pg-notes #res .row,.pg-notes .search,.pg-cal .cal,.qpill,.qrow,.qinf,.qbar,.qdet,.qopen.alt,.qctl button:not(.pl),.qli,.tss div,.tsm2,.qg,.mi){background:linear-gradient(145deg,hsla(${H},35%,62%,.34),hsla(${H},40%,34%,.2) 45%,hsla(${H},40%,34%,.34))!important;border-color:hsla(${H},35%,70%,.42)!important;box-shadow:inset 0 1.5px 0 hsla(${H},60%,90%,.2),0 12px 30px rgba(0,12,4,.45)!important}
html.night.night:root #app :is(.sheet,.dlg>div,.toast,.axbar){background:linear-gradient(160deg,hsla(${H},35%,24%,.96),hsla(${H},65%,7%,.98))!important}
html.night.night:root #app :is(.qopen:not(.alt),.qctl .pl,.sw.on,.cd.sel,.dlg nav button.yes,.av.big,.chip.on,.ring.done,.done .ring,#mini button:first-of-type){background:linear-gradient(145deg,hsl(${H} 38% 52%),hsl(${H} 42% 30%))!important;border-color:hsl(${H} 38% 60%)!important;box-shadow:inset 0 1px 0 hsla(${H},60%,92%,.35),0 6px 16px rgba(0,12,4,.4)!important}
html.night.night:root #app .sw{background:rgba(0,10,4,.5)!important}
html.night.night:root #app .sec button,html.night.night:root #app :is(.link,.tab.on,.mh button,.mth,.late){color:hsl(${H} 45% 80%)!important}`;
}
paint();setInterval(paint,1000);
const sm=(a,b,x)=>{x=Math.min(1,Math.max(0,(x-a)/(b-a)));return x*x*(3-2*x)};
const dayCal=SH.cal;
function ripple(x,y,t){let r=0;for(let k=0;k<3;k++){const sx=.25+Math.sin(t*.3+k*2.1)*.22,sy=.3+k*.28+Math.cos(t*.25+k)*.1,d=Math.hypot(x-sx,y-sy);r+=Math.sin(d*26-t*2.2)/(1+d*4)}return r}
function cal(x,y,t){
 if(!night())return dayCal(x,y,t);
 const r=ripple(x,y,t),s=sm(.35,1.1,r)*.55,e=Math.abs(r)<.06?.12:0,d=Math.min(1,s/.55*.85+e*2.2);
 o[0]=B[0]+(T1[0]-B[0])*d;o[1]=B[1]+(T1[1]-B[1])*d;o[2]=B[2]+(T1[2]-B[2])*d}
SH.cal=cal;
for(const k of ['today','tasks','notes','quran','set']){
 const f=SH[k];
 SH[k]=(x,y,t)=>{
  if(!night()){f(x,y,t);return}
  const kn=nt,ks=S.sky;nt=false;S.sky=false;
  try{f(x,y,t)}finally{nt=kn;S.sky=ks}
  const d=Math.min(1,Math.max(0,(255-o[1])/196*.95));
  o[0]=B[0]+(T1[0]-B[0])*d;o[1]=B[1]+(T1[1]-B[1])*d;o[2]=B[2]+(T1[2]-B[2])*d}
}
SH.quiz=SH.tasks;
})();
