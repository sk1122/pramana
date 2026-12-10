// 7 old names
$('oldt').textContent=fmt(D.old_total);$('olda').textContent=D.old_acts;
(function(){const s=$('oldbars'),O=D.old.slice(0,16),mx=O[0].n,ink=css('--ink'),red=css('--red'),soft=css('--soft');s.setAttribute('viewBox',`0 0 1000 ${O.length*25+10}`);
 O.forEach((o,i)=>{const y=i*25+5;S('text',{x:300,y:y+15,'text-anchor':'end','font-size':14,fill:ink},s,o.was);
  const w=(o.n/mx)*380;hov(S('rect',{x:310,y:y+3,width:w,height:16,fill:red,opacity:.8},s),`<b>${o.was}</b> → ${o.now}`);
  S('text',{x:316+w,y:y+15,'font-size':13,fill:soft},s,`${fmt(o.n)} in ${o.acts} Acts · ${o.now.length>34?o.now.slice(0,33)+'…':o.now} since ${o.since}`)})})();
