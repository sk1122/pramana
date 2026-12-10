// 9 power
$('rtot').textContent=fmt(D.rules_total);
function bars(id,P){const s=$(id),mx=P[0][1],ink=css('--ink'),blue=css('--blue'),soft=css('--soft');s.setAttribute('viewBox',`0 0 480 ${P.length*27+6}`);
 P.forEach(([a,n],i)=>{const y=i*27+4;S('text',{x:180,y:y+15,'text-anchor':'end','font-size':13,fill:ink},s,a.length>26?a.slice(0,25)+'…':a);
  const w=n/mx*220;S('rect',{x:188,y:y+3,width:w,height:16,fill:blue,opacity:.85},s);S('text',{x:194+w,y:y+15,'font-size':12,fill:soft},s,fmt(n))})}
bars('pw1',D.con_powers);bars('pw2',D.act_powers);
(function(){const s=$('kinds'),K=Object.entries(D.kinds).sort((a,b)=>b[1]-a[1]),tot=K.reduce((a,b)=>a+b[1],0);
 const col={duty:css('--teal'),power:css('--blue'),definition:css('--soft'),prohibition:css('--red'),establishes:css('--gold'),saving:'#8a7f6a',right:'#7a4c8b',penalty:'#c0582f'};
 const label={duty:'must',power:'may',prohibition:'must not',definition:'defines',establishes:'sets up a body',saving:'saves earlier law',right:'gives a right',penalty:'punishes'};let x=0;
 K.forEach(([k,n])=>{const w=n/tot*1000;hov(S('rect',{x,y:8,width:Math.max(w-1,0.5),height:40,fill:col[k]||css('--soft')},s),`<b>${label[k]||k}</b>: ${fmt(n)} rules`);
  if(w>80)S('text',{x:x+4,y:68,'font-size':13,fill:css('--ink')},s,`${label[k]||k} ${Math.round(n/tot*100)}%`);x+=w})})();
