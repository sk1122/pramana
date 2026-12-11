// 10 Every amending Bill
(function(){const b=D.billchk;if(!b){$('allbills').style.display='none';return}
 const c=b.counts,g=k=>c[k]||0;
 $('billlede').innerHTML=`sansad.in lists <b>${fmt(b.listed)}</b> Bills in the two Houses since 1952. For each amending Bill that is pending or became an Act,
 and whose text we have, we read the instructions that quote words (“for the words A, the words B shall be substituted”) and looked for those words in
 today's official text of the section. A pending Bill must find its old words; an Act's new words should now stand.`;
 $('billnums').innerHTML=[[b.checked,'amending Bills checked'],[g('old words stand')+g('new words stand'),'quoted words found where the Bill says'],
  [g('old words missing'),'pending-Bill quotes the Act does not contain'],[g("new words not in today's India Code text"),'enacted changes whose words are not in today\'s text: changed again by a later Act, or not consolidated (not checked by a person)']]
  .map(([n,t])=>`<div><b>${fmt(n)}</b><span>${t}</span></div>`).join('');
 if(!b.rows.length)$('billt').innerHTML+=`<tr><td colspan="4" class="soft">No pending Bill, among those whose text we have read so far, quotes words that are not in the Act it amends.</td></tr>`;
 $('billt').innerHTML+=b.rows.slice(0,200).map((r,i)=>`<tr><td>${r.b}<div class="soft" style="font-size:13px">${r.h}, No. ${r.no} · ${r.st||''}</div></td><td>${r.a}, s. ${r.s}</td>
  <td class="q">“${r.old}”</td><td class="red">not in the Act's text: to be read by a person ${GL(D.grades.billrows[i])}</td></tr>`).join('')})();
