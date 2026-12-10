// Write a Bill
/*ENGINE*/
const ENG=(()=>{const enc=new TextEncoder(),dec=new TextDecoder();
 const occ=(t,w)=>{const a=enc.encode(t),b=enc.encode(w),r=[];if(!b.length)return r;
  outer:for(let p=0;p+b.length<=a.length;p++){for(let k=0;k<b.length;k++)if(a[p+k]!==b[k])continue outer;r.push(p)}return r};
 const splice=(t,p,o,n)=>{const a=enc.encode(t),ob=enc.encode(o).length;return dec.decode(a.slice(0,p))+n+dec.decode(a.slice(p+ob))};
 const apply=(t,c)=>{if(c.op==='substitute')return c.text;const w=c.op==='after'?c.anchor:c.old,o=occ(t,w);if(o.length!==1)return null;
  if(c.op==='replace')return splice(t,o[0],c.old,c.new);if(c.op==='strike')return splice(t,o[0],c.old,'');
  return splice(t,o[0]+enc.encode(c.anchor).length,'',c.new)};
 const result=(bill,art,base)=>bill.filter(c=>c.art===art).reduce((acc,c)=>acc===null?null:apply(acc,c),base);
 const applies=(bill,texts)=>bill.every(c=>result(bill,c.art,texts[c.art])!==null);
 const broken=(bill,tests,texts)=>tests.filter(t=>{if(!bill.some(c=>c.art===t.art))return !occ(texts[t.art],t.words).length;
  const x=result(bill,t.art,texts[t.art]);return x===null||!occ(x,t.words).length}).map(t=>t.id);
 const q=s=>'"'+s.replace(/\\/g,'\\\\').replace(/"/g,'\\"')+'"';
 const lean=(name,title,bill)=>`bill ${name} ${q(title)} where\n`+bill.map(c=>`  in a${c.art} `+(c.op==='replace'?`replace ${q(c.old)} with ${q(c.new)}`:c.op==='strike'?`strike ${q(c.old)}`:c.op==='after'?`after ${q(c.anchor)} insert ${q(c.new)}`:`substitute ${q(c.text)}`)).join('\n');
 const dangling=(bill,refs,heads,texts)=>Object.keys(refs).sort().flatMap(a=>{if(!bill.some(c=>c.art===a))return[];const x=result(bill,a,texts[a]);if(x===null)return[];
  const h=enc.encode(heads[a]),xb=enc.encode(x);let starts=h.length<=xb.length;for(let k=0;starts&&k<h.length;k++)if(xb[k]!==h[k])starts=false;
  return starts?refs[a].filter(([l])=>l&&!occ(x,l).length).map(r=>r[1]):refs[a].map(r=>r[1])});
 return {occ,apply,result,applies,broken,dangling,lean,q}})();
/*END ENGINE*/
(()=>{const E=D.editor;if(!E)return;const sel=$('wart'),tx=$('wtext'),ln=$('wlean');
 sel.innerHTML=E.order.map(a=>`<option>${a}</option>`).join('');sel.value='326';
 // the smallest clause that turns the old text into the new: common ends trimmed to word edges, widened until unique
 const diff=(art,a,b)=>{if(a===b)return[];let i=0;while(i<a.length&&i<b.length&&a[i]===b[i])i++;let j=0;while(j<a.length-i&&j<b.length-i&&a[a.length-1-j]===b[b.length-1-j])j++;
  while(i>0&&/\S/.test(a[i-1]))i--;while(j>0&&/\S/.test(a[a.length-j]))j--;
  for(;;){const o=a.slice(i,a.length-j),n=b.slice(i,b.length-j);
   if(o&&ENG.occ(a,o).length===1)return[{art,op:n?'replace':'strike',old:o,new:n}];
   if(!o&&i>0){const an=a.slice(Math.max(0,i-40),i);if(ENG.occ(a,an).length===1)return[{art,op:'after',anchor:an,new:n}]}
   if(i===0&&j===0)return[{art,op:'substitute',text:b}];
   if(i>0){i--;while(i>0&&/\S/.test(a[i-1]))i--}else{j--;while(j>0&&/\S/.test(a[a.length-j]))j--}}};
 const parse=s=>{const out=[];const re=/in a(\S+)\s+(replace|strike|after|substitute)\s+("(?:[^"\\]|\\.)*")(?:\s+(with|insert)\s+("(?:[^"\\]|\\.)*"))?/g;let m;
  while((m=re.exec(s))){const u=JSON.parse(m[3]),v=m[5]?JSON.parse(m[5]):'';out.push(m[2]==='replace'?{art:m[1],op:'replace',old:u,new:v}:m[2]==='strike'?{art:m[1],op:'strike',old:u}:m[2]==='after'?{art:m[1],op:'after',anchor:u,new:v}:{art:m[1],op:'substitute',text:u})}return out};
 let bill=[];
 const show=()=>{const a=sel.value,why=E.ratify[a]||E.maybe[a];$('wratify').textContent=why?(E.ratify[a]?'Needs ratification by half the States: ':'')+why:'';
  const ok=ENG.applies(bill,E.art),br=ok?ENG.broken(bill,E.tests,E.art):[];
  const touch=[...new Set(bill.map(c=>c.art))],need=touch.filter(x=>E.ratify[x]);
  $('wres').innerHTML=!bill.length?'No change yet.':!ok?'<b>Lean would refuse this Bill:</b> a clause\'s words do not stand exactly once in the article.':
   (br.length?`<b>Breaks ${br.length} of ${E.tests.length} tests:</b> `+br.map(id=>{const t=E.tests.find(x=>x.id===id);return `<code>${id}</code> (art. ${t.art}: ${t.means})`}).join('; '):`Breaks none of the ${E.tests.length} tests.`)+
   (need.length?` Needs ratification by half the States (art. 368(2)), for art. ${need.join(', ')}.`:'')+
   (ok&&bill.length?(()=>{const d=ENG.dangling(bill,E.refs,E.heads,E.art);return d.length?`<br><b>Would leave ${d.length} reference${d.length>1?'s':''} pointing at nothing</b> (<code>#lint</code>): `+d.join('; '):' No reference would point at nothing (<code>#lint</code>).'})():'')};
 const fromText=()=>{const a=sel.value;bill=bill.filter(c=>c.art!==a).concat(diff(a,E.art[a],tx.value));ln.value=ENG.lean('MyBill','My Bill',bill);show()};
 const fromLean=()=>{bill=parse(ln.value);const a=sel.value,r=ENG.result(bill,a,E.art[a]);if(r!==null)tx.value=r;show()};
 const load=()=>{const a=sel.value,r=ENG.result(bill,a,E.art[a]);tx.value=r===null?E.art[a]:r;ln.value=ENG.lean('MyBill','My Bill',bill);show()};
 sel.onchange=load;tx.oninput=fromText;ln.oninput=fromLean;$('wreset').onclick=()=>{bill=[];load()};
 $('wdl').onclick=()=>{const f=`import IndiaLaw.Charter\n\n/-! Written in the editor at the site. Check it inside the project: lake env lean MyBill.lean -/\nopen IndiaLaw.Lang\n\n${ENG.lean('MyBill','My Bill',bill)}\n\n#test MyBill\n#lint MyBill\n`;
  const u=URL.createObjectURL(new Blob([f],{type:'text/plain'}));const l=document.createElement('a');l.href=u;l.download='MyBill.lean';l.click()};
 load()})();