import { useState } from 'react'
import { CheckSquare, Square, Clock, Plus, AlertTriangle, ArrowUp, Minus, ArrowDown } from 'lucide-react'

const PRIORITIES = [
  {value:'urgent',label:'Urgent',color:'#d94f4f',Icon:AlertTriangle},
  {value:'high',label:'High',color:'#e8a020',Icon:ArrowUp},
  {value:'medium',label:'Medium',color:'#4f8fad',Icon:Minus},
  {value:'low',label:'Low',color:'#7a7570',Icon:ArrowDown},
]

const S = {
  aside:{width:'220px',flexShrink:0,borderRight:'1px solid var(--border)',background:'var(--bg2)',overflowY:'auto',padding:'16px 0'},
  section:{padding:'0 12px',marginBottom:'8px'},
  item:{display:'flex',alignItems:'center',gap:'8px',width:'100%',padding:'7px 10px',borderRadius:'var(--radius)',fontSize:'13px',color:'var(--text-mid)',textAlign:'left',transition:'background .1s,color .1s',cursor:'pointer',border:'none',background:'none',fontFamily:'var(--font-mono)'},
  label:{fontSize:'11px',fontFamily:'var(--font-head)',fontWeight:700,letterSpacing:'.08em',textTransform:'uppercase',color:'var(--text-dim)',padding:'6px 10px',display:'block'},
  count:{marginLeft:'auto',fontSize:'11px',color:'var(--text-dim)',background:'var(--bg3)',padding:'1px 6px',borderRadius:'10px'},
  dot:{width:'8px',height:'8px',borderRadius:'50%',flexShrink:0},
}

export default function Sidebar({ categories, filter, setFilter, counts, onAddCategory }) {
  const [adding, setAdding] = useState(false)
  const [name, setName] = useState('')
  const [color, setColor] = useState('#4f8fad')

  const activeStyle = {background:'var(--accent-dim)',color:'var(--accent)'}
  const hov = (e,active)=>{ if(!active){e.currentTarget.style.background='var(--bg3)';e.currentTarget.style.color='var(--text)'} }
  const hout = (e,active)=>{ if(!active){e.currentTarget.style.background='none';e.currentTarget.style.color='var(--text-mid)'} }

  const btn = (active, onClick, children) => (
    <button style={{...S.item,...(active?activeStyle:{})}} onClick={onClick}
      onMouseOver={e=>hov(e,active)} onMouseOut={e=>hout(e,active)}>{children}</button>
  )

  return (
    <aside style={S.aside}>
      <div style={S.section}>
        {btn(filter.status==='active'&&!filter.category&&!filter.priority, ()=>setFilter({status:'active',category:null,priority:null}), <><Square size={14}/><span>Active</span><span style={S.count}>{counts.active}</span></>)}
        {btn(filter.status==='completed', ()=>setFilter({...filter,status:'completed'}), <><CheckSquare size={14}/><span>Completed</span><span style={S.count}>{counts.completed}</span></>)}
        {btn(filter.status==='all', ()=>setFilter({...filter,status:'all'}), <><Clock size={14}/><span>All Tasks</span><span style={S.count}>{counts.total}</span></>)}
      </div>
      <div style={S.section}>
        <span style={S.label}>Priority</span>
        {PRIORITIES.map(p=>{const active=filter.priority===p.value; return btn(active,()=>setFilter(f=>({...f,priority:f.priority===p.value?null:p.value})),<><p.Icon size={13} style={{color:p.color}}/><span>{p.label}</span></>)})}
      </div>
      <div style={S.section}>
        <span style={S.label}>Categories</span>
        {categories.map(c=>{const active=filter.category===c.id; return btn(active,()=>setFilter(f=>({...f,category:f.category===c.id?null:c.id})),<><span style={{...S.dot,background:c.color}}/><span>{c.name}</span></>)})}
        {adding ? (
          <div style={{padding:'8px',background:'var(--bg3)',borderRadius:'var(--radius)',border:'1px solid var(--border)',display:'flex',flexDirection:'column',gap:'6px',marginTop:'4px'}}>
            <input autoFocus type="text" placeholder="Category name" value={name} onChange={e=>setName(e.target.value)}
              onKeyDown={e=>{if(e.key==='Enter'&&name.trim()){onAddCategory({name:name.trim(),color});setName('');setAdding(false)}if(e.key==='Escape')setAdding(false)}}
              style={{width:'100%',padding:'6px 8px',fontSize:'12px'}}/>
            <div style={{display:'flex',gap:'6px',alignItems:'center'}}>
              <input type="color" value={color} onChange={e=>setColor(e.target.value)} style={{width:'28px',height:'28px',padding:'2px',borderRadius:'4px',cursor:'pointer',background:'var(--bg)',border:'1px solid var(--border)'}}/>
              <button onClick={()=>{if(name.trim()){onAddCategory({name:name.trim(),color});setName('');setAdding(false)}}}
                style={{flex:1,padding:'4px',background:'var(--accent)',color:'#000',borderRadius:'var(--radius)',fontSize:'11px',fontWeight:700,fontFamily:'var(--font-head)'}}>Add</button>
              <button onClick={()=>setAdding(false)} style={{color:'var(--text-dim)',fontSize:'16px',padding:'2px 6px'}}>×</button>
            </div>
          </div>
        ) : (
          <button onClick={()=>setAdding(true)} style={{...S.item,color:'var(--text-dim)',marginTop:'2px'}}
            onMouseOver={e=>{e.currentTarget.style.color='var(--accent)'}} onMouseOut={e=>{e.currentTarget.style.color='var(--text-dim)'}}>
            <Plus size={12}/><span>Add category</span>
          </button>
        )}
      </div>
    </aside>
  )
}
