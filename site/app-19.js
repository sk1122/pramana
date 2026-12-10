// The Constitution on any day
(()=>{const R=D.onday;if(!R){$('onday').style.display='none';return}
 const V=Object.fromEntries(R.versions),arts=R.versions.map(x=>x[0]);
 $('ondaylede').innerHTML=`For ${fmt(arts.length)} articles and Seventh Schedule entries changed since 1950, Lean proves the exact words in force before each change and after the last one: the 1950 words come from undoing every Amendment Act (or the print's own footnotes) from today's official print, and agree with the 1949 text. ${fmt(R.unchanged)} more are proved unchanged since 1950.`;
 const SN={5:'Fifth',6:'Sixth',8:'Eighth',9:'Ninth',10:'Tenth',11:'Eleventh',12:'Twelfth'};const lab=a=>{const m=a.match(/^S7_(I{1,3})_(.+)$/);if(m)return `Seventh Schedule, List ${m[1]}, entry ${m[2]}`;const x=a.match(/^S(\d+)_(.+)$/);return x?(x[1]==='8'?'Eighth Schedule (languages)':`${SN[x[1]]} Schedule, ${x[1]==='9'||x[1]==='11'||x[1]==='12'?'entry':'paragraph'} ${x[2]}`):`Article ${a}`};
 $('odart').innerHTML=arts.map(a=>`<option value="${a}">${lab(a)}</option>`).join('');
 const show=()=>{const a=$('odart').value,d=+$('oddate').value.replaceAll('-','');const v=V[a];let k=-1;
  for(let i=0;i<v.length;i++)if(v[i][0]<=d)k=i;
  if(d<19500126||k<0){$('odtext').textContent='The Constitution was not yet in force.';$('odproof').textContent='';return}
  const t=v[k][1];$('odtext').textContent=t===null?`${lab(a)} was not yet in the Constitution.`:t;
  const nx=v[k+1];$('odproof').innerHTML=nx?`Proved in Lean: <code>Replay1950.a${a}_before_${nx[0]}</code> (these words were changed on ${nx[0].toString().replace(/(\d{4})(\d\d)(\d\d)/,'$3-$2-$1')}).${R.from_scan[a]?` The 1950 words of ${R.from_scan[a].join('; ')}, which an Act replaced without quoting them, are as both 1949 scans read them.`:''}`:`Proved in Lean: <code>Replay1950.a${a}_replays</code> (today's official print).`};
 $('odart').onchange=show;$('oddate').onchange=show;$('odart').value=arts.includes('74')?'74':arts[0];show()})();
