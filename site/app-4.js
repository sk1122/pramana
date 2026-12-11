// 4 Old codes
$('stn').textContent=fmt(D.stale.n);$('sta').textContent=D.stale.acts;
(function(){const s=$('stdots'),cols={ipc:css('--red'),crpc:css('--blue'),iea:css('--gold'),crpc1898:css('--soft')},soft=css('--soft');
 const X=y=>40+(y-1860)/(2026-1860)*920,bins={};
 for(let y=1860;y<=2020;y+=20)S('text',{x:X(y),y:264,'text-anchor':'middle','font-size':12,fill:soft},s,y);
 S('text',{x:40,y:40,'font-size':12,fill:soft},s,'One dot per citation, stacked by the year of the citing Act');
 D.stale.dots.slice().sort((a,b)=>a.y-b.y).forEach(d=>{const k=d.y;bins[k]=(bins[k]||0)+1;
  hov(S('circle',{cx:X(k),cy:248-bins[k]*3.3,r:1.5,fill:cols[d.c]},s),`<b>${d.a.replace(/-/g,' ').replace(/^the /,'').replace(/^./,c=>c.toUpperCase())}</b>, s.${d.s}<br>${d.r}`)});
 const names={ipc:'Indian Penal Code',crpc:'CrPC, 1973',iea:'Evidence Act',crpc1898:'CrPC, 1898'};let lx=40;
 for(const k in names){S('circle',{cx:lx,cy:14,r:5,fill:cols[k]},s);S('text',{x:lx+10,y:18,'font-size':13,fill:css('--ink')},s,names[k]);lx+=150}})();
$('deadt').innerHTML+=D.stale.dead.map((d,i)=>`<tr><td>${d.t}, s.${d.sec} ${GL(D.grades.dead[i])}</td><td class="q">${d.words}</td><td>${d.reason}</td></tr>`).join('');
