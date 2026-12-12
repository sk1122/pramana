// Pramana chat panel. History lives in localStorage; each question sends the newest messages that fit the budget.
(()=>{
const KEY='pramana-chat-v1',KEEP=120,SEND_MSGS=30,SEND_CHARS=24000;
const GROUPS=[["Criminal law", ["Is theft under BNS 303(2) bailable, and which court tries it?", "What replaced section 420 IPC, and what does it connect to?"]], ["Tax", ["I got a GST section 73 notice for 2019-20 dated 20 June 2024. Any way out?", "GST rate on HSN 3004 today and in 2020?"]], ["Constitution and Bills", ["What did Article 21A say on 1 June 2009?", "Which pending Bills would change Article 83?"]]],SITEKEY="";
const NAMES={get_provision:'Read',check_citations:'Checked citations in',old_to_new:'Mapped to the new code',new_to_old:'Mapped to the old code',offence_classification:'BNSS First Schedule for BNS',search_law:'Searched the Acts for',get_gst_notification:'Read notification',gst_chain_of_authority:'Traced the authority for',search_gst_documents:'Searched GST documents for',get_gst_circular:'Read circular',gst_rate_2017:'2017 rate schedule',gst_rate_on_date:'Rates on the date',gst_notice_time_limit:'Worked out the time limit',related_provisions:'Followed the connections of',bills_affecting:'Checked Bills affecting',about_pramana:'About the data'};
const LIVE={get_provision:'Reading',search_law:'Searching',related_provisions:'Following connections of',bills_affecting:'Checking Bills for',gst_notice_time_limit:'Working out the time limit',offence_classification:'Checking the First Schedule for',old_to_new:'Finding the new section for',new_to_old:'Finding the old section for'};
let msgs=[];try{msgs=JSON.parse(localStorage.getItem(KEY)||'[]').filter(m=>m&&typeof m.content==='string')}catch{}
const save=()=>{try{localStorage.setItem(KEY,JSON.stringify(msgs.slice(-KEEP)))}catch{}};
const esc=s=>String(s).replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[c]));
function md(t){t=t.replace(/\n*Not legal advice\.?\s*$/i,'');
 const lines=esc(t).replace(/\*\*(.+?)\*\*/g,'<b>$1</b>').replace(/`([^`]+)`/g,'<code>$1</code>').split('\n');let h='',list='',p=[];
 const fl=()=>{if(p.length){h+='<p>'+p.join('<br>')+'</p>';p=[]}},cl=()=>{if(list){h+='</'+list+'>';list=''}};
 for(const l of lines){let m;
  if((m=l.match(/^\s*#{1,4}\s+(.*)/))){fl();cl();h+='<h4>'+m[1].replace(/<\/?b>/g,'')+'</h4>'}
  else if((m=l.match(/^\s*<b>([^<]{2,40})<\/b>:?\s*$/))){fl();cl();h+='<h4>'+m[1]+'</h4>'}
  else if((m=l.match(/^\s*[-*•]\s+(.*)/))){fl();if(list!=='ul'){cl();h+='<ul>';list='ul'}h+='<li>'+m[1]+'</li>'}
  else if((m=l.match(/^\s*\d+[.)]\s+(.*)/))){fl();if(list!=='ol'){cl();h+='<ol>';list='ol'}h+='<li>'+m[1]+'</li>'}
  else{cl();if(l.trim())p.push(l);else fl()}}
 fl();cl();return h}
function label(name,g,live){g=g||{};const what=(g.section?((g.act||g.code||'')+' s.'+g.section).trim():g.notification||g.number||(g.hsn?'HSN '+g.hsn:'')||g.financial_year||(g.query?'"'+g.query+'"':'')).trim();
 return ((live?LIVE[name]||'Checking':NAMES[name]||name)+' '+what).trim()}
function window_(){let n=0,c=0,i=msgs.length;while(i>0&&n<SEND_MSGS&&c+msgs[i-1].content.length<=SEND_CHARS){i--;n++;c+=msgs[i].content.length}
 while(i<msgs.length&&msgs[i].role!=='user')i++;return i}
const bk=document.createElement('div');bk.className='chatbk';document.body.appendChild(bk);
const panel=document.createElement('aside');panel.className='chatp';panel.setAttribute('aria-label','Ask the law');
panel.innerHTML='<div class="ch"><div class="t"><b>Ask the law</b><small>From Pramana\'s checked texts</small></div><button type="button" class="qb" data-new>New chat</button><button type="button" class="qb x" data-close aria-label="Close the chat">&times;</button></div>'
 +'<div class="cl" aria-live="polite"></div>'
 +'<form><label class="sr" for="chatq">Your question</label><div class="box"><textarea id="chatq" rows="1" maxlength="2000" placeholder="Ask about an Act, a section, GST..."></textarea><button class="send" type="submit">Ask</button></div>'
 +(SITEKEY?'<div class="cf"></div>':'')+'<div class="note">Not legal advice. Check anything important with a lawyer.</div></form>';
document.body.appendChild(panel);
const log=panel.querySelector('.cl'),form=panel.querySelector('form'),q=panel.querySelector('textarea'),send=panel.querySelector('.send');
let busy=false,ctl=null,tsId=null;
const near=()=>log.scrollHeight-log.scrollTop-log.clientHeight<140;
function srcs(m){const t=m.tools||[];return t.length?'<details class="src"><summary>Checked '+t.length+' source'+(t.length>1?'s':'')+'</summary><ul>'+t.map(x=>'<li>'+esc(x)+'</li>').join('')+'</ul></details>':''}
function aHTML(m,i){return '<div class="m a">'+(m.tools&&m.tools.length?'<div class="act">'+srcs(m)+'</div>':'')+md(m.content)+(m.stopped?'<p class="disc">Stopped.</p>':'')
 +'<div class="tools-row"><button type="button" data-copy="'+i+'">Copy</button>'+(i===msgs.length-1?'<button type="button" data-redo>Ask again</button>':'')+'</div></div>'}
function render(){
 if(!msgs.length){log.innerHTML='<div class="empty"><h3>Ask about Indian law</h3><p>Central Acts, the Constitution on any date, the new criminal codes, GST and some State Acts. Every answer cites the section. Looking for a way out? Ask for the angles.</p>'
  +GROUPS.map(g=>'<div class="grp"><div>'+esc(g[0])+'</div><div class="ex">'+g[1].map(x=>'<button type="button">'+esc(x)+'</button>').join('')+'</div></div>').join('')+'</div>';return}
 const cut=window_();let h='';
 msgs.forEach((m,i)=>{if(i===cut&&cut>0)h+='<div class="cut">older messages are no longer sent</div>';h+=m.role==='user'?'<div class="m u">'+esc(m.content)+'</div>':aHTML(m,i)});
 log.innerHTML=h}
log.addEventListener('click',e=>{const ex=e.target.closest('.ex button');if(ex)return ask(ex.textContent);
 const c=e.target.closest('[data-copy]');if(c){const m=msgs[+c.dataset.copy];navigator.clipboard&&navigator.clipboard.writeText(m.content).then(()=>{c.textContent='Copied';setTimeout(()=>c.textContent='Copy',1200)});return}
 if(e.target.closest('[data-redo]')&&!busy){const last=msgs.length-1;if(msgs[last]?.role==='assistant'){msgs.pop();const u=msgs.pop();save();ask(u.content)}}
 if(e.target.closest('[data-retry]')&&!busy){ask(e.target.closest('[data-retry]').dataset.retry)}});
function open(){document.documentElement.classList.add('chat-open');render();log.scrollTop=log.scrollHeight;
 if(SITEKEY&&window.turnstile&&tsId===null)tsId=turnstile.render(panel.querySelector('.cf'),{sitekey:SITEKEY,size:'flexible'});setTimeout(()=>q.focus(),80)}
function close(){document.documentElement.classList.remove('chat-open')}
function setBusy(b){busy=b;send.textContent=b?'Stop':'Ask';send.classList.toggle('stop',b);send.type=b?'button':'submit'}
send.addEventListener('click',e=>{if(busy){e.preventDefault();ctl&&ctl.abort()}});
async function ask(text){text=(text||'').trim();if(!text||busy)return;open();setBusy(true);
 msgs.push({role:'user',content:text});save();render();
 const a=document.createElement('div');a.className='m a';a.innerHTML='<div class="act"><div class="live"><i></i><span>Reading the law</span></div></div><div class="body"><div class="wait"><span></span><span></span><span></span></div></div>';
 log.appendChild(a);log.scrollTop=log.scrollHeight;
 const act=a.querySelector('.act'),live=a.querySelector('.live span'),body=a.querySelector('.body'),used=[];let out='',stopped=false;
 ctl=new AbortController();
 try{const tok=SITEKEY&&window.turnstile&&tsId!==null?turnstile.getResponse(tsId):'';
  const r=await fetch('/api/chat',{method:'POST',signal:ctl.signal,headers:{'content-type':'application/json'},body:JSON.stringify({messages:msgs.slice(window_()).map(m=>({role:m.role,content:m.content})),turnstile:tok||''})});
  if(!r.ok||!(r.headers.get('content-type')||'').includes('event-stream')){let e='Something went wrong. Please try again.';try{e=(await r.json()).error||e}catch{}throw new Error(e)}
  const rd=r.body.pipeThrough(new TextDecoderStream()).getReader();let buf='';
  for(;;){const{value,done}=await rd.read();if(done)break;buf+=value;let i;
   while((i=buf.indexOf('\n\n'))>=0){const line=buf.slice(0,i).replace(/^data: /,'');buf=buf.slice(i+2);let ev;try{ev=JSON.parse(line)}catch{continue}
    if(ev.t==='text'){const stick=near();if(!out){act.innerHTML=srcs({tools:used})}out+=ev.d;body.innerHTML=md(out);if(stick)log.scrollTop=log.scrollHeight}
    else if(ev.t==='tool'){used.push(label(ev.name,ev.args,false));if(!out&&live)live.textContent=label(ev.name,ev.args,true)+'...'}
    else if(ev.t==='error')throw new Error(ev.d)}}
  if(!out)throw new Error('No answer came back. Please try again.')}
 catch(e){if(e.name==='AbortError'&&out){stopped=true}else{msgs.pop();save();
  a.innerHTML='<div class="err">'+esc(e.name==='AbortError'?'Stopped.':e.message)+'</div><div class="tools-row"><button type="button" data-retry="'+esc(text)+'">Try again</button></div>';setBusy(false);return}}
 finally{ctl=null;if(SITEKEY&&window.turnstile&&tsId!==null)try{turnstile.reset(tsId)}catch{}}
 msgs.push({role:'assistant',content:out,tools:used,stopped:stopped||undefined});save();setBusy(false);
 const stick=near();render();if(stick)log.scrollTop=log.scrollHeight;q.focus()}
form.addEventListener('submit',e=>{e.preventDefault();if(busy)return;const t=q.value;q.value='';q.style.height='auto';ask(t)});
q.addEventListener('keydown',e=>{if(e.key==='Enter'&&!e.shiftKey){e.preventDefault();form.requestSubmit()}});
q.addEventListener('input',()=>{q.style.height='auto';q.style.height=Math.min(q.scrollHeight,180)+'px'});
panel.querySelector('[data-close]').onclick=close;bk.onclick=close;
panel.querySelector('[data-new]').onclick=()=>{if(busy)return;msgs=[];save();render();q.focus()};
document.addEventListener('keydown',e=>{if(e.key==='Escape'&&document.documentElement.classList.contains('chat-open'))close()});
const btn=document.getElementById('askbtn');if(btn)btn.onclick=()=>document.documentElement.classList.contains('chat-open')?close():open();
window.PramanaChat={ask,open,close};
})();
