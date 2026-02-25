import TaskCard from './TaskCard'
import { ClipboardList } from 'lucide-react'

export default function TaskList({ tasks, categories, onToggle, onEdit, onDelete, onToggleSubtask, filter, search }) {
  if (!tasks.length) return (
    <div style={{display:'flex',flexDirection:'column',alignItems:'center',justifyContent:'center',padding:'80px 24px',color:'var(--text-dim)',textAlign:'center'}}>
      <ClipboardList size={40} style={{opacity:.3,marginBottom:'16px'}}/>
      <p style={{fontFamily:'var(--font-head)',fontSize:'16px',fontWeight:600,marginBottom:'6px'}}>
        {search?`No tasks matching "${search}"`:filter.status==='completed'?'No completed tasks yet':'No tasks yet'}
      </p>
      {!search&&filter.status==='active'&&<p style={{fontSize:'13px',opacity:.6}}>Hit "New Task" to get started.</p>}
    </div>
  )
  return (
    <div style={{display:'flex',flexDirection:'column',gap:'8px'}}>
      {tasks.map((t,i)=><TaskCard key={t.id} task={t} categories={categories} onToggle={onToggle}
        onEdit={onEdit} onDelete={onDelete} onToggleSubtask={onToggleSubtask} index={i}/>)}
    </div>
  )
}
