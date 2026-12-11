// 1 Bills
$('ninv').textContent=D.inv_total;
function showBill(i){const b=D.bills[i];document.querySelectorAll('.bill').forEach((e,j)=>e.classList.toggle('on',i==j));
 $('billdetail').innerHTML=`<h4>Constitution (${ord(+b.n)} Amendment) Bill: ${b.title}</h4><div class="soft sans" style="font-size:13px;margin:0 0 10px">${b.status} · changes articles ${b.arts.join(', ')}</div>`+
 (b.broken.length?`<table><tr><th>What would stop being true</th><th>Article</th></tr>${b.broken.map(x=>`<tr><td>${x.says} ${GL(D.grades.bills[b.n+'|'+x.id])}</td><td>${x.art}</td></tr>`).join('')}</table>`:
 `<p class="sans" style="margin:0;font-size:15px">All ${D.inv_total} tests still hold after this Bill: it adds new rules without changing any fact we test.</p>`)}
$('billcards').innerHTML=D.bills.map((b,i)=>`<div class="card bill" data-i="${i}"><h4>${ord(+b.n)} Amendment Bill</h4><div class="st">${b.title}</div>
 <div class="big ${b.broken.length?'red':'teal'}">${b.broken.length}<small> of ${D.inv_total} tests fail</small></div><div class="st" style="margin-top:6px">${b.status}</div></div>`).join('');
document.querySelectorAll('.bill').forEach(e=>e.onclick=()=>showBill(+e.dataset.i));showBill(D.bills.length-1);
