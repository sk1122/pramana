// Private Members' Bills
(()=>{const P=D.pmb;if(!P)return;
 $('pmbh').textContent=`${fmt(P.total)} Private Members' Bills since 1952; ${P.law.length} recorded as law, the last in ${Math.max(...P.law.map(l=>+(l.assent||'0').slice(-4)))}`;
 $('pmblede').innerHTML=`Members who are not Ministers may bring their own Bills. sansad.in lists ${fmt(P.total)} of them. It records ${P.law.length} as having become Acts; ${P.passed_one_house.length} more passed one House only (${P.passed_one_house.join('; ')}). Of ${fmt(P.constitution)} Private Members' Bills to amend the Constitution, ${P.constitution_law?P.constitution_law+" became law":"none became law"}.`;
 $('pmbt').innerHTML='<tr><th>Bill</th><th>Introduced</th><th>Act</th><th>In India Code today</th></tr>'+P.law.map(l=>`<tr><td>${l.bill}</td><td>${l.house}, ${l.year}</td><td>No. ${l.act_no}, assent ${l.assent}</td><td>${l.in_force||'-'}</td></tr>`).join('')})();
