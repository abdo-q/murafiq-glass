/* القراءة التعليمية داخل المصحف — TajweedFormer V4 (Quran Lab) */
(()=>{
document.head.insertAdjacentHTML('beforeend',`<style>
.tl{width:100%;padding:12px;border-radius:24px;margin-top:8px;text-align:center;color:#fff;background:linear-gradient(145deg,rgba(255,255,255,.24),rgba(255,255,255,.06) 48%,rgba(255,255,255,.13));border:1px solid rgba(255,255,255,.28);box-shadow:inset 0 1.5px 0 rgba(255,255,255,.4),0 10px 26px rgba(0,0,0,.3)}
.tl p{margin:0 0 8px;font-size:14px;line-height:1.8}.tl small{display:block;opacity:.75;font-size:11.5px;margin-top:6px}
#mft w.tl-ok{color:#39d98a}#mft w.tl-bad{color:#ff6b61;text-decoration:underline wavy}
.tlw{position:fixed;inset:0;z-index:999;background:rgba(0,0,0,.32);display:flex;align-items:center;justify-content:center;padding:18px;direction:rtl}
.tlw.tlw{backdrop-filter:blur(18px) saturate(160%)!important;-webkit-backdrop-filter:blur(18px) saturate(160%)!important}
.tlw>div{width:100%;max-width:380px;max-height:92vh;overflow:auto;color:#141416;border-radius:24px;padding:14px 16px;text-align:right;font-size:13.5px;line-height:1.6;background:linear-gradient(145deg,rgba(255,255,255,.78),rgba(255,255,255,.56) 50%,rgba(255,255,255,.68));border:1px solid rgba(255,255,255,.85);box-shadow:inset 0 1.5px 0 #fff,0 20px 60px rgba(0,0,0,.35)}
html.night .tlw>div{color:#fff;background:linear-gradient(145deg,rgba(66,74,74,.82),rgba(26,32,32,.66) 50%,rgba(52,60,60,.76));border-color:rgba(255,255,255,.24);box-shadow:0 20px 60px rgba(0,0,0,.5)}
.tlw p{margin:4px 0}.tlw .st:empty{display:none}.tlw h3{margin:0 0 4px;font-size:17px}.tlw ul{margin:6px 0;padding:0 18px 0 0}
.tlw input{width:100%;box-sizing:border-box;margin:4px 0;padding:8px 10px;border-radius:12px;border:1px solid rgba(127,127,127,.4);background:rgba(255,255,255,.6);color:#141416;direction:ltr;font:inherit}
.tlw .bar{height:8px;border-radius:9px;background:rgba(127,127,127,.28);overflow:hidden;margin:8px 0 4px}.tlw .bar i{display:block;height:100%;width:0;background:#1a9d63}
.tlw button{width:100%;margin-top:6px;padding:8px;border:0;border-radius:12px;font:inherit;background:rgba(127,127,127,.2);color:inherit}.tlw button.go{background:#1a9d63;color:#fff}
.tlw [hidden]{display:none}
html .tlw.tlw.tlw{background:transparent!important;backdrop-filter:none!important;-webkit-backdrop-filter:none!important}
.tlw.dl>div{max-width:300px;text-align:center}
.tlw.dl .mb{display:block;opacity:.7;font-size:12px;margin-top:2px}.tlw .stop{background:rgba(255,107,97,.2);color:#d3342a;font-weight:800}
html.night .tlw .stop{color:#ff8a82}
.tlw h4{margin:10px 0 2px;font-size:13.5px;opacity:.85}
.tlw .chips{display:flex;flex-wrap:wrap;gap:6px;margin:8px 0 2px}.tlw .chips span{padding:4px 10px;border-radius:999px;font-size:12px;font-weight:700;background:rgba(26,157,99,.16);border:1px solid rgba(26,157,99,.4);color:#0e7a4b}
html.night .tlw .chips span{color:#6ee7a8;background:rgba(57,217,138,.14);border-color:rgba(57,217,138,.4)}
html:not(.night) #app .tl{color:#141416;background:linear-gradient(145deg,rgba(255,255,255,.72),rgba(255,255,255,.42) 48%,rgba(255,255,255,.6));backdrop-filter:blur(18px) saturate(160%);-webkit-backdrop-filter:blur(18px) saturate(160%);border:1px solid rgba(255,255,255,.9);box-shadow:inset 0 1.5px 0 #fff,0 10px 26px rgba(0,0,0,.14)}
html:not(.night) #app #mft w.tl-ok{color:#0e8a4f!important}html:not(.night) #app #mft w.tl-bad{color:#d3342a!important;text-decoration:underline wavy}
.tlw.tlw.tlw>div{display:flex;flex-direction:column;max-width:360px;max-height:92vh;overflow:hidden;padding:0;border-radius:38px;text-align:right;background:linear-gradient(160deg,rgba(255,255,255,.72),rgba(255,255,255,.42) 45%,rgba(255,255,255,.62))!important;border:1px solid rgba(255,255,255,.95);box-shadow:inset 0 1.5px 1px #fff,inset 0 -1.5px 1px rgba(255,255,255,.8),inset 0 0 22px rgba(255,255,255,.55),0 0 0 .5px rgba(0,0,0,.12),0 24px 60px rgba(0,0,0,.2)!important;backdrop-filter:none!important;-webkit-backdrop-filter:none!important}
html.night .tlw.tlw.tlw>div{background:linear-gradient(160deg,rgba(255,255,255,.18),rgba(20,8,8,.55) 45%,rgba(255,255,255,.1))!important;border-color:rgba(255,255,255,.28);box-shadow:inset 0 1.5px 1px rgba(255,255,255,.4),inset 0 0 22px rgba(255,255,255,.08),0 24px 60px rgba(0,0,0,.45)!important}
.tlw.tlw h3{margin:0;padding:8px 20px 4px;text-align:center;font-size:19px}
.tlw.tlw h3::before{content:"";display:block;width:36px;height:5px;border-radius:9px;background:rgba(127,127,127,.45);margin:0 auto 10px}
.tlw.tlw section{min-height:0;overflow:auto;padding:4px 16px 16px}.tlw section>p{text-align:center}
.tlw.tlw .chips,.tlw.tlw ul{background:rgba(255,255,255,.55);border-radius:18px;box-shadow:inset 0 1px 0 rgba(255,255,255,.7)}
html.night .tlw.tlw .chips,html.night .tlw.tlw ul{background:rgba(255,255,255,.09);box-shadow:inset 0 1px 0 rgba(255,255,255,.12)}
.tlw.tlw .chips{display:grid;grid-template-columns:repeat(3,1fr);gap:0;padding:8px 0;text-align:center}
.tlw.tlw .chips span{display:flex;align-items:center;justify-content:center;padding:2px 6px;border:0;border-radius:0;background:none;line-height:1.5}.tlw.tlw .chips span+span{border-inline-start:.5px solid rgba(127,127,127,.4)}
.tlw.tlw h4{margin:10px 14px 4px;font-size:12px;opacity:.6}
.tlw.tlw ul{list-style:none;margin:0;padding:0 14px}.tlw.tlw li{padding:7px 0;line-height:1.5}.tlw.tlw li+li{border-top:.5px solid rgba(127,127,127,.35)}
.tlw.tlw button{border-radius:999px;padding:12px;margin-top:9px;font-weight:700;background:rgba(127,127,127,.18);box-shadow:inset 0 1px 0 rgba(255,255,255,.55)}
.tlw.tlw button.go{background:linear-gradient(180deg,rgba(255,255,255,.22),transparent 55%),var(--ln,#0a8f3c);color:#fff}
.tlw.tlw button:active{transform:scale(.97)}
.tlw.tlw button.go{background:rgba(10,143,60,.22);background:color-mix(in srgb,var(--ln,#0a8f3c) 22%,transparent);color:#06642b;border:1px solid rgba(10,143,60,.45);box-shadow:inset 0 1.5px 0 rgba(255,255,255,.65)}
html.night .tlw.tlw button.go{color:#8ff0b6;box-shadow:inset 0 1px 0 rgba(255,255,255,.25)}
</style>`);


/* النموذج يعمل داخل الهاتف (WebAssembly) بلا أي مفتاح أو خادم؛ يُنزَّل مرة واحدة ويُحفظ في ذاكرة التطبيق */
const TF='https://cdn.jsdelivr.net/npm/@huggingface/transformers@3.7.6',MODEL='omartariq612/whisper-tiny-ar-quran-onnx',MB=125e6;
let asr=null,box=null,win=null,busy=false,loading=null,rec=null,onProgress=null;
const q=s=>win&&win.querySelector(s);
const say=t=>{if(box)box.querySelector('p').textContent=t};
const btn=t=>{if(box){const b=box.querySelector('[data-tl]');b.textContent=t;b.disabled=busy}};
const errText=e=>String(e&&(e.code||e.message||e.name)||'خطأ');

/* ---------- التحميل (قابل للإيقاف، ويكمل من حيث توقف: الملفات المكتملة تبقى محفوظة) ---------- */
let ctl=null;
const closeWin=()=>{if(win){win.remove();win=null}};
const _fetch=window.fetch.bind(window);
const ourFetch=(u,o)=>{const url=String(u&&u.url||u);return ctl&&/huggingface\.co|hf\.co/.test(url)?_fetch(u,Object.assign({},o,{signal:ctl.signal})):_fetch(u,o)};
function load(){if(asr)return Promise.resolve();if(loading)return loading;
 return loading=(async()=>{
  ctl=new AbortController();window.fetch=ourFetch;
  let T;try{T=await import(TF)}catch(e){if(ctl.signal.aborted)throw{code:'aborted'};throw{code:'needs_connection'}}
  T.env.allowLocalModels=false;T.env.useBrowserCache=true;try{T.env.fetch=ourFetch;T.env.backends.onnx.wasm.numThreads=1}catch(_){}
  const f={};
  try{asr=await T.pipeline('automatic-speech-recognition',MODEL,{dtype:{encoder_model:'int8',decoder_model_merged:'int8'},device:'wasm',
   progress_callback:p=>{if(p.status==='progress'&&p.file){f[p.file]=[p.loaded||0,p.total||0];
    let d=0,t=0;for(const k in f){d+=f[k][0];t+=f[k][1]}onProgress&&onProgress(d,Math.max(t,MB))}}})}
  catch(e){if(ctl&&ctl.signal.aborted)throw{code:'aborted'};throw e}
  localStorage.tf='1';navigator.storage&&navigator.storage.persist&&navigator.storage.persist()})()
  .catch(e=>{asr=null;throw e}).finally(()=>{loading=null;window.fetch=_fetch;ctl=null})}
const cancelLoad=()=>{if(ctl)ctl.abort()};

/* نافذة زجاجية فوق خلفية صفحة الهجري (لا يظهر ما خلفها)، وفيها زر إيقاف */
const mbs=n=>(n/1048576).toLocaleString('ar-EG',{maximumFractionDigits:0});
function sheet(msg){if(win)win.remove();win=document.createElement('div');win.className='tlw';
 win.innerHTML=`<div><h3>معلّم التلاوة</h3><section><p>تقرأ الآية بصوتك، فيلوّن لك الكلمات التي تحتاج مراجعة.</p>
 <div class="chips"><span>حجم التنزيل ≈ ١٢٠ ميجابايت</span><span>مرة واحدة فقط</span><span>يعمل بلا إنترنت بعدها</span></div>
 <h4>ما فائدته؟</h4><ul>
 <li>يستمع لتلاوتك آية آية، ويقارنها بنص المصحف.</li>
 <li>الكلمة الصحيحة تظهر بالأخضر، والتي تحتاج مراجعة بالأحمر.</li>
 <li>تدرّب على التلاوة في أي وقت دون الحاجة لمعلّم بجانبك.</li></ul>
 <h4>الخصوصية</h4><ul>
 <li>التعرّف يتم داخل هاتفك بالكامل، ولا يُرسل صوتك لأي جهة.</li>
 <li>يُفضّل التنزيل عبر الواي فاي، وأن يكون الشحن كافيًا.</li>
 <li>التصحيح الآلي قد يخطئ، ولا يغني عن معلّم.</li></ul>
 <p class="st"></p><button class="go" data-w="go">تنزيل النموذج (≈ ١٢٠ ميجابايت)</button><button data-w="close">إغلاق</button></section></div>`;
 document.body.append(win);q('.st').textContent=msg||'';
 const dl=()=>{win.classList.add('dl');win.firstElementChild.innerHTML=`<h3>تنزيل النموذج</h3><section><p class="st">جارٍ التجهيز…</p><div class="bar"><i></i></div><small class="mb"></small><button class="stop" data-w="stop">إيقاف التنزيل</button></section>`};
 win.onclick=async e=>{e.stopPropagation();const k=e.target.dataset&&e.target.dataset.w;
  if(k==='close'){closeWin()}
  else if(k==='stop'){cancelLoad()}
  else if(k==='go'||k==='retry'){if(asr){closeWin();return open()}
   dl();
   onProgress=(d,t)=>{if(win&&t){const r=Math.min(1,d/t);q('.bar i').style.width=100*r+'%';q('.st').textContent='جارٍ التنزيل… '+Math.round(100*r).toLocaleString('ar-EG')+'٪';q('.mb').textContent=mbs(d)+' من '+mbs(t)+' ميجابايت'}};
   try{await load();if(win){win.firstElementChild.innerHTML=`<h3>المعلّم جاهز</h3><section><p>تم تنزيل النموذج وحفظه في التطبيق.</p><button class="go" data-w="go">ابدأ الاستخدام</button></section>`}}
   catch(x){console.error(x);if(win){const ab=x&&x.code==='aborted';win.classList.remove('dl');win.firstElementChild.innerHTML=`<h3>${ab?'تم إيقاف التنزيل':'تعذّر التنزيل'}</h3><section><p>${ab?'ما اكتمل تنزيله محفوظ، وسيكمل من حيث توقف عند المحاولة التالية.':(x&&x.code==='needs_connection'?'يلزم اتصال بالإنترنت للتنزيل أول مرة.':errText(x))}</p><button class="go" data-w="retry">${ab?'متابعة التنزيل':'إعادة المحاولة'}</button><button data-w="close">إغلاق</button></section>`}}}}}

/* ---------- التسجيل (16 كيلوهرتز، داخل الهاتف) ---------- */
async function record(onLevel){
 const st=await navigator.mediaDevices.getUserMedia({audio:{channelCount:1,echoCancellation:false,noiseSuppression:false,autoGainControl:true}}).catch(()=>{throw{code:'microphone_denied'}});
 const AC=window.AudioContext||window.webkitAudioContext;let ctx;try{ctx=new AC({sampleRate:16000})}catch(_){ctx=new AC()}
 const src=ctx.createMediaStreamSource(st),sp=ctx.createScriptProcessor(4096,1,1),mute=ctx.createGain();mute.gain.value=0;
 const parts=[];let n=0,spoke=false,quiet=0,fin;const done=new Promise(r=>fin=r);
 sp.onaudioprocess=e=>{const d=new Float32Array(e.inputBuffer.getChannelData(0));parts.push(d);n+=d.length;
  let s=0;for(let i=0;i<d.length;i+=8)s+=d[i]*d[i];const rms=Math.sqrt(s/(d.length/8));
  if(rms>.02){spoke=true;quiet=0}else if(spoke)quiet+=d.length/ctx.sampleRate;
  if((spoke&&quiet>3)||n/ctx.sampleRate>90)fin()};
 src.connect(sp);sp.connect(mute);mute.connect(ctx.destination);
 const stop=async()=>{try{sp.disconnect();src.disconnect()}catch(_){}st.getTracks().forEach(t=>t.stop());const sr=ctx.sampleRate;ctx.close().catch(()=>{});
  const a=new Float32Array(n);let o=0;for(const p of parts){a.set(p,o);o+=p.length}
  if(sr===16000)return a;const r=sr/16000,m=Math.floor(a.length/r),b=new Float32Array(m);
  for(let i=0;i<m;i++){const x=i*r,i0=Math.floor(x),f=x-i0;b[i]=a[i0]*(1-f)+(a[i0+1]||a[i0])*f}return b};
 return{done,finish:()=>fin(),stop,cancel:()=>{fin();stop().catch(()=>{})}}}

/* ---------- القراءة ---------- */
function ayah(){const {M,pick}=tlCtx;if(!M)return;if(!M.sel&&M.ay[0])pick(M.ay[0].n);return M.d.querySelector(`.ay[data-n="${M.sel}"]`)}
async function start(){const el=ayah();if(!el)return say('انتظر تحميل السورة');tlCtx.MA.pause();
 const n=+el.dataset.n,ws=[...el.querySelectorAll('w')];
 ws.forEach(x=>x.classList.remove('tl-ok','tl-bad'));busy=true;btn('انتظر…');
 try{const r=await record();rec=r;busy=false;say('اقرأ الآية '+AR(n)+' من أولها، ثم اضغط «إنهاء»');btn('إنهاء');
  await r.done;if(rec!==r)return;busy=true;say('جارٍ التحليل…');btn('انتظر…');
  const audio=await r.stop();rec=null;
  if(audio.length<16000*.8){say('لم أسمع تلاوة واضحة')}
  else{const out=await asr(audio,{language:'arabic',task:'transcribe',chunk_length_s:30,stride_length_s:5}),heard=String(out&&out.text||'');
   const A=tlAlign(ws.map(x=>x.textContent),heard),bad=A.marks.filter(m=>m==='bad').length,tot=A.marks.filter(Boolean).length;
   if(heard.replace(/\s/g,'').length<2)say('لم أسمع تلاوة واضحة');
   else if(tot&&bad/tot>.6)say('لم تطابق التلاوة هذه الآية، أعد القراءة من أولها');
   else{ws.forEach((x,i)=>{if(A.marks[i]==='ok')x.classList.add('tl-ok');else if(A.marks[i]==='bad')x.classList.add('tl-bad')});
    say(bad?`راجع ${AR(bad)} من الكلمات الملوّنة`:'أحسنت، لم تظهر أخطاء')}}
 }catch(e){console.error(e);rec=null;say(e&&e.code==='microphone_denied'?'اسمح للتطبيق باستخدام الميكروفون':'تعذّر التنفيذ: '+errText(e))}
 busy=false;btn('ابدأ القراءة')}
function stop(){const r=rec;if(r){rec=null;r.cancel()}busy=false}
async function open(){if(box&&box.isConnected){stop();box.remove();return}
 if(!asr&&!localStorage.tf)return sheet();
 box=document.createElement('div');box.className='tl';box.innerHTML='<p></p><div class="mfb" style="justify-content:center"><button data-tl></button></div><small>التصحيح الآلي قد يخطئ. لا يفحص عدد حركات المد ولا أحكام التجويد بدقة.</small>';
 tlCtx.M.d.querySelector('[data-m=why]').parentNode.before(box);
 box.querySelector('[data-tl]').onclick=e=>{e.stopPropagation();if(busy)return;if(rec)return rec.finish();if(asr)start()};
 if(!asr){busy=true;say('جارٍ تجهيز المعلّم…');btn('انتظر…');
  try{await load()}catch(e){busy=false;box.remove();localStorage.removeItem('tf');return sheet('تعذّر التشغيل: '+(e&&e.code==='needs_connection'?'يلزم اتصال بالإنترنت':errText(e)))}busy=false}
 say('المس آية ثم اضغط «ابدأ القراءة»');btn('ابدأ القراءة')}
new MutationObserver(()=>{const m=document.querySelector('.mus [data-m=why]');if(m&&!m.parentNode.querySelector('[data-tlo]')){const b=document.createElement('button');b.textContent='تعليمية';b.dataset.tlo=1;b.onclick=e=>{e.stopPropagation();open()};m.after(b)}
 if(rec&&box&&!box.isConnected)stop()}).observe(document.body,{childList:true,subtree:true});
})();
