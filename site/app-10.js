// lookup
function look(){const q=$('q').value.toLowerCase().trim();const L=(q?D.lookup.filter(x=>x.t.toLowerCase().includes(q)):D.lookup).slice(0,25);
 $('res').innerHTML=L.map(x=>{const i=D.lookup.indexOf(x),on=Object.values(x.o).reduce((a,b)=>a+b,0);
  return `<div class="row" data-i="${i}"><span>${x.t}</span><span class="soft">${[x.r&&fmt(x.r)+' rules',x.nf&&x.nf+' flags',on&&on+' old names',x.st&&x.st+' old-code citations'].filter(Boolean).join(' · ')}</span></div><div class="det" id="d${i}" style="display:none"></div>`}).join('');
 document.querySelectorAll('.res .row').forEach(r=>r.onclick=()=>{const i=+r.dataset.i,x=D.lookup[i],d=$('d'+i);if(d.style.display=='block'){d.style.display='none';return}
  d.innerHTML=(x.r?`<p>${fmt(x.r)} rules read; each quote proved to stand in its section.</p>`:'')+
  (x.st?`<p>${x.st} citations of the repealed criminal codes.</p>`:'')+
  (Object.keys(x.o).length?`<p>Old names: ${Object.entries(x.o).map(([k,v])=>`<span class="pill">${k} ×${v}</span>`).join('')}</p>`:'')+
  (x.fi.length?`<p>Fines: ${x.fi.map(f=>`<span class="pill">s.${f[1]} ₹${fmt(f[0])}${f[2]?' per day':''}</span>`).join('')}</p>`:'')+
  (x.f.length?`<table><tr><th>Check</th><th>Where</th><th>Words</th><th></th></tr>${x.f.map(f=>`<tr><td>${f[0]}</td><td>s.${f[1]}</td><td class="q">${f[2]}</td><td>${f[3]=='proved'?'<span class="pill p">proved</span>':'<span class="pill">flag</span>'}</td></tr>`).join('')}</table>`:'')||'<p>Nothing found.</p>';
  d.style.display='block'})}
$('q').oninput=look;look();
