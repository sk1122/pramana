// 6 wrong refs
$('nrefok').textContent=fmt(D.refs_inside);$('nom').textContent=new Set(D.omitted_refs.map(r=>r.to)).size;
let wAll=false;function wr(){$('wrongt').innerHTML='<tr><th>Act</th><th>Where</th><th>The words</th><th>What is wrong</th></tr>'+(wAll?D.wrong:D.wrong.slice(0,8)).map((w,i)=>`<tr><td>${w.a}</td><td>s.${w.s}</td><td class="q">${w.w}</td><td>${w.r.replace(/^as worded it names [\w-]+ /,'names ')} ${GL(D.grades.wrong[i])}</td></tr>`).join('');$('wrongmore').style.display=wAll?'none':''}
wr();$('wrongmore').onclick=()=>{wAll=true;wr()};
$('omt').innerHTML+=D.omitted_refs.map((r,i)=>`<tr><td>${r.src}${r.path}</td><td class="q">${r.raw}</td><td class="red">article ${r.to}, deleted ${GL(D.grades.omitted[i])}</td></tr>`).join('');
