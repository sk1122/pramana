// 8 fines
(function(){const s=$('finesvg'),F=D.fines,red=css('--red'),soft=css('--soft'),ink=css('--ink');
 const X=y=>70+(y-1850)/(2026-1850)*890,Y=r=>340-Math.log10(r)/8*320;
 [1,10,100,1000,1e4,1e5,1e6,1e7,1e8].forEach(v=>{S('line',{x1:70,x2:960,y1:Y(v),y2:Y(v),stroke:css('--rule')},s);S('text',{x:64,y:Y(v)+4,'text-anchor':'end','font-size':12,fill:soft},s,v>=1e7?'₹'+v/1e7+' crore':v>=1e5?'₹'+v/1e5+' lakh':'₹'+fmt(v))});
 for(let y=1860;y<=2020;y+=20)S('text',{x:X(y),y:368,'text-anchor':'middle','font-size':12,fill:soft},s,y);
 F.forEach((f,i)=>{if(!f.y)return;const sm=f.r<=100;hov(S('circle',{cx:X(f.y)+((i*37)%9-4)*.6,cy:Y(f.r),r:sm?3.6:2.4,fill:sm?red:ink,opacity:sm?.9:.3},s),`<b>₹${fmt(f.r)}</b> · ${f.t}, s.${f.s}<br>…${f.c}`)})})();
$('smallt').innerHTML+=D.fines.filter(f=>f.r<=100).sort((a,b)=>a.r-b.r).slice(0,12).map(f=>`<tr><td class="red">₹${f.r}</td><td>${f.t}</td><td>${f.s} ${GL(D.grades.fines[f.t+'|'+f.s+'|'+f.r])}</td></tr>`).join('');
