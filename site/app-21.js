// 11 States
(function(){const s=D.states;if(!s){$('states').style.display='none';return}
 const t=s.total;
 $('statelede').innerHTML=`So far <b>${fmt(t.acts)}</b> State and Union territory Acts (${fmt(t.sections)} sections) have been read. <b>${fmt(t.old_code_citations)}</b>
 provisions in ${fmt(t.old_code_acts)} of them still cite the Penal Code, the old Criminal Procedure Code or the Evidence Act, which Parliament replaced in 2024.`;
 $('statet').innerHTML+=s.by.map(([n,v])=>`<tr><td>${n}</td><td>${fmt(v.acts)}</td><td>${fmt(v.sections)}</td><td>${fmt(v.old_code_citations)} in ${fmt(v.old_code_acts)} Acts</td>
  <td>${fmt(v.small_fines)}</td><td>${fmt(v.old_names)}</td></tr>`).join('')})();
