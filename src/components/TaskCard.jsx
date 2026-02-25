import { useState } from 'react'
import { Check, ChevronDown, ChevronRight, Pencil, Trash2, AlertTriangle, ArrowUp, Minus, ArrowDown, Calendar } from 'lucide-react'

const PRIO = {
  urgent:{label:'Urgent',color:'#d94f4f',Icon:AlertTriangle},
  high:{label:'High',color:'#e8a020',Icon:ArrowUp},
  medium:{label:'Medium',color:'#4f8fad',Icon:Minus},
  low:{label:'Low',color:'#7a7570',Icon:ArrowDown},
}

export default function TaskCard({ task, categories, onToggle, onEdit, onDelete, onToggleSubtask, index }) {
  const [expanded, setExpanded] = useState(false)
  const [confirmDel, setConfirmDel] = useState(false)
  const [hovered, setHovered] = useState(false)

  const cat = categories.find(c=>c.id===task.category_id)
  const p = PRIO[task.priority]
  const subs = task.subtasks||[]
  const doneSubs = subs.filter(s=>s.completed).length

  const dueDate = task.due_date ? new Date(task.due_date+'T00:00:00') : null
  const today = new Date(); today.setHours(0,0,0,0)
  const isOver = dueDate&&dueDate<today&&!task.completed
  const isToday = dueDate&&dueDate.getTime()===today.getTime()
  const fmt = dueDate ? dueDate.toLocaleDateString('en-US',{month:'short',day:'numeric'}) : ''

  const tag = (children, style) => (
    <span style={{display:'flex',alignItems:'center',gap:'4px',fontSize:'11px',padding:'2px 8px',borderRadius:'3px',border:'1px solid',...style}}>{children}</span>
  )

  return (
    <div onMouseEnter={()=>setHovered(true)} onMouseLeave={()=>{setHovered(false);setConfirmDel(false)}}
      style={{background:'var(--bg2)',border:`1px solid ${hovered?'var(--border-bright)':'var(--border)'}`,borderRadius:'6px',
        overflow:'hidden',transition:'border-color .15s,transform .1s',transform:hovered?'translateY(-1px)':'none',
        opacity:task.completed?.55:1,animation:`fadeIn .22s ease ${index*.04}s both`}}>
      <div style={{display:'flex',alignItems:'flex-start',gap:'12px',padding:'14px 16px'}}>
        <button onClick={()=>onToggle(task.id)} style={{width:'20px',height:'20px',borderRadius:'50%',flexShrink:0,marginTop:'2px',
          display:'flex',alignItems:'center',justifyContent:'center',transition:'all .15s',cursor:'pointer',
          background:task.completed?'var(--accent)':'none',border:`2px solid ${task.completed?'var(--accent)':'var(--border-bright)'}`,
          color:task.completed?'#000':'transparent'}}>
          {task.completed&&<Check size={12} strokeWidth={3}/>}
        </button>
        <div style={{flex:1,minWidth:0}}>
          <div style={{display:'flex',alignItems:'center',gap:'8px',marginBottom:'4px'}}>
            <span style={{fontFamily:'var(--font-head)',fontSize:'14px',fontWeight:600,
              textDecoration:task.completed?'line-through':'none',color:task.completed?'var(--text-dim)':'var(--text)'}}>{task.title}</span>
            {subs.length>0&&<button onClick={()=>setExpanded(v=>!v)}
              style={{display:'flex',alignItems:'center',gap:'4px',color:'var(--text-dim)',fontSize:'11px',flexShrink:0}}>
              {expanded?<ChevronDown size={13}/>:<ChevronRight size={13}/>}
              <span>{doneSubs}/{subs.length}</span>
            </button>}
          </div>
          {task.description&&!expanded&&<p style={{fontSize:'12px',color:'var(--text-mid)',marginBottom:'8px',lineHeight:1.5,display:'-webkit-box',WebkitLineClamp:2,WebkitBoxOrient:'vertical',overflow:'hidden'}}>{task.description}</p>}
          <div style={{display:'flex',flexWrap:'wrap',gap:'6px',marginTop:'8px'}}>
            {p&&tag(<><p.Icon size={11}/>{p.label}</>,{color:p.color,borderColor:`${p.color}40`,background:`${p.color}12`})}
            {cat&&tag(<><span style={{width:'6px',height:'6px',borderRadius:'50%',background:cat.color,flexShrink:0}}/>{cat.name}</>,{color:cat.color,borderColor:`${cat.color}40`,background:`${cat.color}12`})}
            {dueDate&&tag(<><Calendar size={11}/>{isOver?'Overdue · ':isToday?'Today · ':''}{fmt}</>,
              isOver?{color:'var(--red)',borderColor:'rgba(217,79,79,.4)',background:'var(--red-dim)'}:
              isToday?{color:'var(--accent)',borderColor:'rgba(232,160,32,.4)',background:'var(--accent-dim)'}:
              {color:'var(--text-dim)',borderColor:'var(--border)',background:'transparent'})}
          </div>
          {subs.length>0&&<div style={{height:'2px',background:'var(--border)',borderRadius:'2px',marginTop:'10px',overflow:'hidden'}}>
            <div style={{height:'100%',background:'var(--accent)',borderRadius:'2px',width:`${(doneSubs/subs.length*100).toFixed(0)}%`,transition:'width .3s'}}/>
          </div>}
        </div>
        <div style={{display:'flex',alignItems:'center',gap:'4px',opacity:hovered?1:0,transition:'opacity .15s'}}>
          <button onClick={()=>onEdit(task)} title="Edit"
            style={{width:'28px',height:'28px',borderRadius:'var(--radius)',display:'flex',alignItems:'center',justifyContent:'center',color:'var(--text-dim)',transition:'all .1s'}}
            onMouseOver={e=>{e.currentTarget.style.background='var(--bg3)';e.currentTarget.style.color='var(--accent)'}}
            onMouseOut={e=>{e.currentTarget.style.background='none';e.currentTarget.style.color='var(--text-dim)'}}>
            <Pencil size={13}/>
          </button>
          {confirmDel?(
            <div style={{display:'flex',gap:'4px',alignItems:'center'}}>
              <button onClick={()=>onDelete(task.id)} style={{fontSize:'11px',color:'var(--red)',padding:'3px 6px',borderRadius:'var(--radius)',border:'1px solid rgba(217,79,79,.4)',background:'var(--red-dim)'}}>delete</button>
              <button onClick={()=>setConfirmDel(false)} style={{fontSize:'11px',color:'var(--text-dim)',padding:'3px 5px'}}>cancel</button>
            </div>
          ):(
            <button onClick={()=>setConfirmDel(true)} title="Delete"
              style={{width:'28px',height:'28px',borderRadius:'var(--radius)',display:'flex',alignItems:'center',justifyContent:'center',color:'var(--text-dim)',transition:'all .1s'}}
              onMouseOver={e=>{e.currentTarget.style.background='var(--red-dim)';e.currentTarget.style.color='var(--red)'}}
              onMouseOut={e=>{e.currentTarget.style.background='none';e.currentTarget.style.color='var(--text-dim)'}}>
              <Trash2 size={13}/>
            </button>
          )}
        </div>
      </div>
      {expanded&&subs.length>0&&(
        <div style={{borderTop:'1px solid var(--border)',padding:'8px 16px 12px 48px',display:'flex',flexDirection:'column',gap:'6px'}}>
          {subs.map(s=>(
            <div key={s.id} onClick={()=>onToggleSubtask(task.id,s.id)}
              style={{display:'flex',alignItems:'center',gap:'8px',fontSize:'13px',color:s.completed?'var(--text-dim)':'var(--text-mid)',
                cursor:'pointer',padding:'3px 0',textDecoration:s.completed?'line-through':'none'}}>
              <div style={{width:'15px',height:'15px',borderRadius:'50%',flexShrink:0,display:'flex',alignItems:'center',justifyContent:'center',
                background:s.completed?'var(--green)':'none',border:`1.5px solid ${s.completed?'var(--green)':'var(--border-bright)'}`,color:'#000'}}>
                {s.completed&&<Check size={9} strokeWidth={3}/>}
              </div>
              <span>{s.title}</span>
            </div>
          ))}
        </div>
      )}
    </div>
  )
}
