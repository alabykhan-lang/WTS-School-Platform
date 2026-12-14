import {useEffect, useState} from 'react';
import type {SchoolStatus} from './ResumptionStatus';
import {classDisplayLabel} from '../../data/class-display';
import {getIndexablePublicNewsItems} from '../../data/news';

type Duty={classKey:string;label:string};
type Sheet={name:string;open:boolean};
type Display={session:string;term:string;current:(Duty & {sheets:Sheet[]})[];history:{session:string;term:string;duties:Duty[]}[]};
export function useDuties(status:SchoolStatus|null,ready:boolean){
  const [data,setData]=useState<Display|null>(null);
  const [failed,setFailed]=useState(false);
  const [attempt,retry]=useState(0);
  const session=status?.academic_session, term=status?.term;
  useEffect(()=>{
    setData(null);setFailed(false);
    if(!ready || !session || !term)return;
    let pending:AbortController|undefined;
    async function load(){
      if(document.hidden)return;
      pending?.abort();pending=new AbortController();const {signal}=pending;
      try{
        const res=await fetch('/api/my-duties',{signal,cache:'no-store',credentials:'same-origin'});
        const result=await res.json();
        if(!res.ok || !result.ok || result.session!==session || result.term!==term || !Array.isArray(result.current) || !Array.isArray(result.history)) throw Error();
        if(!signal.aborted){setData(result);setFailed(false);}
      }catch{if(!signal.aborted){setData(null);setFailed(true);}}
    }
    void load();const timer=window.setInterval(load,60000);
    window.addEventListener('focus',load);document.addEventListener('visibilitychange',load);
    return ()=>{pending?.abort();window.clearInterval(timer);window.removeEventListener('focus',load);document.removeEventListener('visibilitychange',load);};
  },[session,term,ready,attempt]);
  return {data:data && data.session===session && data.term===term?data:null,failed,reload:()=>retry(n=>n+1)};
}
export function DutyCard({view,calendar}:{view:ReturnType<typeof useDuties>;calendar:boolean}){
  return <section id="duties" className="schoolPaper"><h2>My Allocation &amp; Duties</h2>
    {!calendar?<p role="status">Waiting for the school calendar…</p>:view.failed?<p role="status">Duties and score entry status are unavailable. <button onClick={view.reload}>Try again</button></p>:!view.data?<p role="status">Loading your duties…</p>:view.data.current.length===0?<p>No class or subject duties have been assigned to you this term.</p>:<>
    <p className="schoolHint">Score entry for your assigned classes and subjects</p>
    {view.data.current.map(({label,classKey,sheets},i)=>{
      const open=sheets.filter(x=>x.open).length;
      const text=!sheets.length?'Status unavailable':open===0?'Closed':open===sheets.length?'Open':`${open} of ${sheets.length} open`;
      const row=<><span><b>{label}</b> · {classDisplayLabel(classKey)}</span><span className={open?'schoolState isOpen':'schoolState'}>{text}</span></>;
      return sheets.length>1?<details className="schoolDuty" key={i}><summary>{row}</summary>{sheets.map((sheet,n)=><div key={n}>{sheet.name}<strong>{sheet.open?'Open':'Closed'}</strong></div>)}</details>:<div key={i} className="schoolDuty">{row}</div>;
    })}</>}
  </section>;
}
export function DutyHistory({view}:{view:ReturnType<typeof useDuties>}){
  return <section id="history" className="schoolPaper"><h2>My History</h2><h3>Past duties</h3>
    {!view.data?<p>{view.failed?'Duty history is unavailable.':'Waiting for duty history…'}</p>:view.data.history.length?view.data.history.map(group=><details key={group.session+group.term}><summary>{group.session} · {group.term}</summary>
      {group.duties.length?group.duties.map((item,i)=><p key={i}>{classDisplayLabel(item.classKey)} · {item.label}</p>):<p>No duties recorded for this term.</p>}</details>):<p>No previous terms recorded.</p>}
  </section>;
}
export function Notices(){
  const items=getIndexablePublicNewsItems().filter(x=>['announcements','examination-notices','resumption-holiday-notices'].includes(x.category));
  return <section className="schoolPaper"><h2>Notices from management</h2>{items.length?items.map(x=><article key={x.id}><h3>{x.title}</h3><p>{x.summary}</p></article>):<p>No notices to show.</p>}</section>;
}
const icons:Record<string,string>={
 results:'M4 3h16v18H4z M8 16v-3m4 3V8m4 8v-6',
 registry:'M3 6h7l2 2h9v12H3z M3 6V4h7l2 2 M7 12h10 M7 16h6',
 analysis:'M3 4v16h18 M6 15l5-6 4 3 6-8 M16 4h5v5',
 assistant:'M4 4h16a2 2 0 0 1 2 2v10a2 2 0 0 1-2 2H9l-5 4v-4a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2 M7 9h10 M7 13h6',
 attendance:'M4 5h16v16H4z M4 9h16 M8 3v4m8-4v4 M9 15l2 2 5-5'
};
export function SchoolLink({href,title,icon,description,launch}:{href?:string;title:string;icon:string;description:string;launch?:(label:string)=>void}){
 if(!href)return null;
 return <a className="schoolLink" href={href} onClick={()=>launch?.(title)}><span className="schoolIcon"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.7" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d={icons[icon]}/></svg></span><strong>{title}</strong><span className="schoolCopy">{description}</span><span className="schoolOpen">Open <span aria-hidden="true">→</span></span></a>;
}
