// Repeal a law
(()=>{const R=D.repeal;if(!R){$('repeal').style.display='none';return}
 const byT=Object.fromEntries(R.acts.map((a,n)=>[a[1],n]));const nst=R.counts.states.length;
 const named=R.acts.filter(a=>a[2].length).length;
 $('repeallede').innerHTML=`We searched all ${fmt(R.counts['central acts'])} central Acts and ${fmt(R.counts['documents read']-R.counts['central acts'])} State and Union territory Acts (${nst} States/UTs so far) for the names of the central Acts. ${fmt(named)} central Acts are named by at least one other Act.`;
 $('repl').innerHTML=R.acts.map(a=>`<option value="${a[1]}">`).join('');
 const show=()=>{const n=byT[$('repq').value];if(n===undefined)return;const a=R.acts[n];
  const first=a[2],c=first.filter(([d])=>R.docs[d][0]==='central'),st=first.filter(([d])=>R.docs[d][0]!=='central');
  const second=new Set();for(const [d] of c){const r=R.row[d];if(r>=0)for(const [d2] of R.acts[r][2])if(!first.some(x=>x[0]===d2)&&R.docs[d2][1]!==a[1])second.add(d2)}
  $('repnums').innerHTML=[[c.length,'central Acts name it'],[st.length,'State and UT Acts name it'],[second.size,'more Acts name one of those']].map(([x,t])=>`<div><b>${fmt(x)}</b><span>${t}</span></div>`).join('');
  $('rept').innerHTML='<tr><th>Act that names it</th><th>Where</th><th>First section</th></tr>'+first.slice(0,300).map(([d,s])=>`<tr><td>${R.docs[d][1]}</td><td>${R.docs[d][0]==='central'?'Central':R.docs[d][0].replace(/-/g,' ')}</td><td>s. ${s}</td></tr>`).join('')};
 $('repq').onchange=show;$('repq').oninput=show;$('repq').value='Code of Civil Procedure, 1908';show()})();
