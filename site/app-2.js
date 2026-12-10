// 2 Article 334
(function(){const s=$('a334'),a=D.sunsets.find(x=>x.art=='334');if(!a)return;
 const y0=1950,y1=2046,X=y=>40+(y-y0)/(y1-y0)*940,red=css('--red'),ink=css('--ink'),soft=css('--soft'),teal=css('--teal');
 for(let y=1950;y<=2030;y+=10){S('line',{x1:X(y),x2:X(y),y1:28,y2:244,stroke:css('--rule')},s);S('text',{x:X(y),y:264,'text-anchor':'middle','font-size':13,fill:soft},s,y)}
 const yr=d=>d?(+d.slice(0,4)+(+d.slice(5,7)-1)/12+(+d.slice(8,10)-1)/365):null;
 S('text',{x:40,y:16,'font-size':12,fill:soft},s,'Each bar is the time one amendment added. The dot is the day it received assent.');
 S('rect',{x:X(1950.07),y:32,width:X(1960.07)-X(1950.07),height:18,fill:soft,opacity:.45},s);
 S('text',{x:X(1960.07)+6,y:46,'font-size':12,fill:ink},s,'1949 text: ten years');
 let end=1960.07;
 a.links.forEach((l,i)=>{const yy=58+i*26,as=yr(l.assent),ne=1950.07+(i+2)*10,late=as&&as>end+0.01;
  const r=S('rect',{x:X(end),y:yy,width:X(ne)-X(end),height:18,fill:late?red:teal,opacity:.85},s);
  const yrs=/eighty years/.test(l.new)||/clause \(b\)/.test(l.new)?'eighty years (SC/ST seats)':((l.new.match(/(\w+) years/)||[])[1]||'')+' years';
  S('text',{x:X(ne)+6,y:yy+14,'font-size':12,fill:late?red:ink},s,late?`${ord(l.act)}: assent ${l.assent}, 11 weeks after the end`:`${ord(l.act)} Amendment: ${yrs}`);
  hov(r,`<b>${ord(l.act)} Amendment</b><br>“${l.old}” → “${l.new}”<br>assent ${l.assent||'not read'} · in force ${l.force||'not read'}`);
  if(late)S('rect',{x:X(end),y:yy-3,width:Math.max(4,X(as)-X(end)),height:24,fill:'none',stroke:red,'stroke-width':2},s);
  if(as)S('circle',{cx:X(as),cy:yy+9,r:3.5,fill:ink},s);end=ne})})();
$('othersun').innerHTML='<table><tr><th>Article</th><th>Changes, in order</th></tr>'+D.sunsets.filter(a=>a.art!='334').map(a=>`<tr><td>${a.art}</td><td>${a.links.map(l=>`${ord(l.act)} Amendment (${(l.assent||l.force||'').slice(0,4)}): “…${l.old.slice(-40)}” → “…${l.new.slice(-40)}”`).join('<br>')}</td></tr>`).join('')+'</table>';
