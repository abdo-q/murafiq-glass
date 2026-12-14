/* مقارنة حرفية لهيكل الكلمات: تتحمل فروق الرسم العثماني والإملائي */
(g=>{
const skel=t=>t.replace(/و(?=\u0670)/g,'').replace(/ى\u0670/g,'ى').replace(/[^\u0621-\u064A\u0671-\u06D3\s]/g,'').replace(/[\u0640\u064B-\u065F\u0670ءأإآٱاٴ]/g,'').replace(/ؤ/g,'و').replace(/[ئىی]/g,'ي').replace(/ة/g,'ه');
g.tlAlign=(words,heard)=>{const ex=[],own=[];words.forEach((w,i)=>{for(const c of skel(w).replace(/\s/g,'')){ex.push(c);own.push(i)}});
 const h=[...skel(heard).replace(/\s/g,'')],n=ex.length,m=h.length;
 const D=Array.from({length:n+1},(_,i)=>{const r=new Int32Array(m+1);r[0]=i;return r});for(let j=0;j<=m;j++)D[0][j]=j;
 for(let i=1;i<=n;i++)for(let j=1;j<=m;j++)D[i][j]=Math.min(D[i-1][j-1]+(ex[i-1]!==h[j-1]),D[i-1][j]+1,D[i][j-1]+1);
 const err=words.map(()=>0),len=words.map(()=>0);own.forEach(i=>len[i]++);
 let i=n,j=m,extra=0;while(i>0||j>0){
  if(i>0&&j>0&&D[i][j]===D[i-1][j-1]+(ex[i-1]!==h[j-1])){if(ex[i-1]!==h[j-1])err[own[i-1]]++;i--;j--}
  else if(i>0&&D[i][j]===D[i-1][j]+1){err[own[i-1]]++;i--}
  else{const a=own[i-1],b=own[i];if(a!==undefined&&a===b)err[a]++;else extra++;j--}}
 return{marks:words.map((_,k)=>!len[k]?'':!err[k]?'ok':err[k]/len[k]>.34?'bad':'warn'),extra}};
})(typeof window!=='undefined'?window:globalThis);
