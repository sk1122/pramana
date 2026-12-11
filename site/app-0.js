const GL=g=>g?`<span class="gr gr-${g[0]}" title="${g[1].replace(/"/g,'&quot;')}">${{p:'proved',m:'proved of a model',c:'checked by program',r:'read'}[g[0]]}</span>`:'';

const $=id=>document.getElementById(id)||Object.assign(document.createElement('div'),{value:'',checked:false}),fmt=n=>n.toLocaleString('en-IN');
const tip=$('tip');
function tipOn(e,h){tip.innerHTML=h;tip.style.display='block';tip.style.left=Math.min(e.clientX+14,innerWidth-360)+'px';tip.style.top=(e.clientY+14)+'px'}
function tipOff(){tip.style.display='none'}
function S(tag,a,parent,text){const e=document.createElementNS('http://www.w3.org/2000/svg',tag);for(const k in a)e.setAttribute(k,a[k]);if(text!=null)e.textContent=text;parent.appendChild(e);return e}
function hov(el,h){el.onmousemove=e=>tipOn(e,h);el.onmouseleave=tipOff}
const css=v=>getComputedStyle(document.documentElement).getPropertyValue(v).trim();
const ord=n=>n+(['th','st','nd','rd'][(n%100-20)%10]||['th','st','nd','rd'][n%100]||'th');
$('ason').textContent=$('ason2').textContent=new Date(D.as_on).toLocaleDateString('en-IN',{day:'numeric',month:'long',year:'numeric'});
$('nacts').textContent=fmt(D.acts);$('gen').textContent=D.today;
$('nums').innerHTML=[[D.theorems,'theorems checked by the Lean kernel'],[D.rules_total,'rules read, each quote proved to stand in its section'],
 [D.refs_ok,'cross-references proved to point at a provision that exists'],[D.acts,'central Acts read from the official text']]
 .map(([n,t])=>`<div><b>${fmt(n)}</b><span>${t}</span></div>`).join('');
const toc=[['bills','Both seat Bills break the census freeze'],['limits','Reserved seats lapsed for eleven weeks in 1980'],['pending','Amendments passed but never in force'],
 ['codes',`${fmt(D.stale.n)} citations of the repealed criminal codes`],['checked','Two provisions point at law that does not exist'],['refs','The Constitution names deleted articles'],
 ['names',`${fmt(D.old_total)} uses of names that are gone`],['fines','Fines never raised'],['power','Who holds power'],['allbills','Every amending Bill since 1952'],['pmb','Private Members&#39; Bills'],['powers','Who holds the powers'],['write','Write a Bill'],['states','State and Union territory law'],['onday','The Constitution on any day'],['repeal','Repeal a law'],['lookup','Look up any Act']];
$('toc').innerHTML=toc.map(([id,t],i)=>`<li><i>${i+1}</i><a href="#${id}">${t}</a></li>`).join('');
