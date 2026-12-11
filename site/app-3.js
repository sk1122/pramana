// 3 Pending
(function(){const s=$('pend'),P=D.pending,now=+D.today.slice(0,4),red=css('--red'),soft=css('--soft'),ink=css('--ink'),gold=css('--gold');
 const X=y=>130+(y-1970)/(now-1970)*780;s.setAttribute('viewBox',`0 0 1000 ${34+P.length*22}`);
 for(let y=1970;y<=2020;y+=10)S('text',{x:X(y),y:14,'text-anchor':'middle','font-size':12,fill:soft},s,y);
 P.forEach((p,i)=>{const yy=24+i*22;S('text',{x:120,y:yy+12,'text-anchor':'end','font-size':13,fill:ink},s,`Article ${p.art}`);
  const r=S('rect',{x:X(p.year),y:yy+2,width:X(p.undone?1979.5:now)-X(p.year),height:13,fill:p.undone?soft:(p.year<2000?red:gold),opacity:p.undone?.35:.85},s);
  hov(r,`<b>${p.act} Amendment, ${p.year}</b> ${GL(D.grades.pending[i])}<br>${p.note}`);if(!p.undone)S('text',{x:X(now)+6,y:yy+12,'font-size':12,fill:red},s,`${now-p.year} years`)});
 const a22=P.find(p=>p.art=='22');$('wait22').textContent=a22?now-a22.year:''})();
