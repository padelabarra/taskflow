import { useState, useEffect } from 'react'
import { X, Plus, Trash2 } from 'lucide-react'

const PRIORITIES = ['urgent','high','medium','low']
const PRIO_COLORS = { urgent:'#d94f4f', high:'#e8a020', medium:'#4f8fad', low:'#7a7570' }

export default function TaskForm({ task, categories, onSave, onClose }) {
  const [form, setForm] = useState({ title:'', description:'', priority:'medium', category_id:'', due_date:'', subtasks:[] })
  const [newSub, setNewSub] = useState('')
  const [saving, setSaving] = useState(false)

  useEffect(()=>{
    if (task) setForm({ title:task.title||'', description:task.description||'', priority:task.priority||'medium',
      category_id:task.category_id||'', due_date:task.due_date?task.due_date.split('T')[0]:'', subtasks:task.subtasks||[] })
  },[task])

  const set = (k,v) => setForm(f=>({...f,[k]:v}))

  const addSub = () => {
    if (newSub.trim()) { set('subtasks',[...form.subtasks,{id:crypto.randomUUID(),title:newSub.trim(),completed:false}]); setNewSub('') }
  }

  const handleSave = async () => {
    if (!form.title.trim()) return
    setSaving(true)
    try { await onSave({...form, category_id:form.category_id||null, due_date:form.due_date||null}) }
    finally { setSaving(false) }
  }

  const inp = {padding:'10px 12px',fontSize:'13px',width:'100%'}
  const lbl = {fontSize:'11px',fontFamily:'var(--font-head)',fontWeight:700,letterSpacing:'.08em',textTransform:'uppercase',color:'var(--text-dim)',marginBottom:'6px',display:'block'}

  return (
    <div onClick={e=>e.target===e.currentTarget&&onClose()} style={{position:'fixed',inset:0,background:'rgba(0,0,0,.7)',backdropFilter:'blur(4px)',display:'flex',alignItems:'center',justifyContent:'center',zIndex:200,padding:'24px'}}>
      <div style={{background:'var(--bg2)',border:'1px solid var(--border-bright)',borderRadius:'10px',width:'100%',maxWidth:'500px',maxHeight:'90vh',display:'flex',flexDirection:'column'}}>
        <div style={{display:'flex',alignItems:'center',justifyContent:'space-between',padding:'20px 24px',borderBottom:'1px solid var(--border)'}}>
          <h2 style={{fontFamily:'var(--font-head)',fontSize:'18px',fontWeight:700}}>{task?'Edit Task':'New Task'}</h2>
          <button onClick={onClose} style={{width:'32px',height:'32px',borderRadius:'var(--radius)',display:'flex',alignItems:'center',justifyContent:'center',color:'var(--text-dim)'}}><X size={18}/></button>
        </div>
        <div style={{flex:1,overflowY:'auto',padding:'20px 24px',display:'flex',flexDirection:'column',gap:'16px'}}>
          <div><label style={lbl}>Title *</label>
            <input autoFocus type="text" placeholder="What needs to be done?" value={form.title}
              onChange={e=>set('title',e.target.value)} onKeyDown={e=>e.key==='Enter'&&handleSave()} style={inp}/>
          </div>
          <div><label style={lbl}>Description</label>
            <textarea placeholder="Add more details..." value={form.description} onChange={e=>set('description',e.target.value)} rows={2} style={{...inp,resize:'vertical'}}/>
          </div>
          <div style={{display:'flex',gap:'16px'}}>
            <div style={{flex:1}}><label style={lbl}>Priority</label>
              <div style={{display:'grid',gridTemplateColumns:'repeat(4,1fr)',gap:'5px'}}>
                {PRIORITIES.map(p=>{const sel=form.priority===p; const c=PRIO_COLORS[p]; return(
                  <button key={p} onClick={()=>set('priority',p)} style={{padding:'7px 3px',borderRadius:'var(--radius)',fontSize:'10px',
                    fontFamily:'var(--font-head)',fontWeight:700,letterSpacing:'.05em',textTransform:'capitalize',cursor:'pointer',
                    border:`1px solid ${sel?c:'var(--border)'}`,color:sel?c:'var(--text-dim)',background:sel?`${c}18`:'none'}}>{p}</button>
                )})}
              </div>
            </div>
            <div style={{flex:1}}><label style={lbl}>Category</label>
              <select value={form.category_id} onChange={e=>set('category_id',e.target.value)} style={inp}>
                <option value="">No category</option>
                {categories.map(c=><option key={c.id} value={c.id}>{c.name}</option>)}
              </select>
            </div>
          </div>
          <div><label style={lbl}>Due Date</label>
            <input type="date" value={form.due_date} onChange={e=>set('due_date',e.target.value)} style={inp}/>
          </div>
          <div><label style={lbl}>Subtasks</label>
            <div style={{display:'flex',flexDirection:'column',gap:'4px',marginBottom:'6px'}}>
              {form.subtasks.map(s=>(
                <div key={s.id} style={{display:'flex',alignItems:'center',gap:'8px',padding:'6px 10px',background:'var(--bg3)',borderRadius:'var(--radius)',fontSize:'13px'}}>
                  <span style={{flex:1}}>{s.title}</span>
                  <button onClick={()=>set('subtasks',form.subtasks.filter(x=>x.id!==s.id))} style={{color:'var(--text-dim)'}}><Trash2 size={12}/></button>
                </div>
              ))}
            </div>
            <div style={{display:'flex',gap:'6px'}}>
              <input type="text" placeholder="Add a subtask..." value={newSub} onChange={e=>setNewSub(e.target.value)}
                onKeyDown={e=>e.key==='Enter'&&addSub()} style={{...inp,flex:1}}/>
              <button onClick={addSub} style={{width:'36px',height:'36px',background:'var(--bg3)',border:'1px solid var(--border)',borderRadius:'var(--radius)',display:'flex',alignItems:'center',justifyContent:'center',color:'var(--text-mid)'}}><Plus size={14}/></button>
            </div>
          </div>
        </div>
        <div style={{display:'flex',alignItems:'center',justifyContent:'flex-end',gap:'10px',padding:'16px 24px',borderTop:'1px solid var(--border)'}}>
          <button onClick={onClose} style={{padding:'9px 18px',borderRadius:'var(--radius)',fontSize:'13px',color:'var(--text-dim)'}}>Cancel</button>
          <button onClick={handleSave} disabled={!form.title.trim()||saving}
            style={{padding:'9px 22px',background:'var(--accent)',color:'#000',borderRadius:'var(--radius)',fontFamily:'var(--font-head)',
              fontWeight:700,fontSize:'13px',opacity:(!form.title.trim()||saving)?.5:1,cursor:(!form.title.trim()||saving)?'not-allowed':'pointer'}}>
            {saving?'Saving...':task?'Save Changes':'Create Task'}
          </button>
        </div>
      </div>
    </div>
  )
}
