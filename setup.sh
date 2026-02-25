#!/bin/bash
set -e

echo "🚀 Setting up TaskFlow..."

# Create project structure
mkdir -p src/components src/lib public

# ── package.json ─────────────────────────────────────────────────────────────
cat > package.json << 'EOF'
{
  "name": "taskflow",
  "private": true,
  "version": "1.0.0",
  "type": "module",
  "scripts": {
    "dev": "vite",
    "build": "vite build",
    "preview": "vite preview"
  },
  "dependencies": {
    "@supabase/supabase-js": "^2.39.0",
    "date-fns": "^3.3.1",
    "lucide-react": "^0.344.0",
    "react": "^18.2.0",
    "react-dom": "^18.2.0"
  },
  "devDependencies": {
    "@vitejs/plugin-react": "^4.2.1",
    "vite": "^5.1.4"
  }
}
EOF

# ── vite.config.js ────────────────────────────────────────────────────────────
cat > vite.config.js << 'EOF'
import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'
export default defineConfig({ plugins: [react()] })
EOF

# ── netlify.toml ──────────────────────────────────────────────────────────────
cat > netlify.toml << 'EOF'
[[redirects]]
  from = "/*"
  to = "/index.html"
  status = 200

[build]
  command = "npm run build"
  publish = "dist"
EOF

# ── .gitignore ────────────────────────────────────────────────────────────────
cat > .gitignore << 'EOF'
node_modules
.env
dist
.DS_Store
*.local
EOF

# ── .env.example ─────────────────────────────────────────────────────────────
cat > .env.example << 'EOF'
VITE_SUPABASE_URL=https://ahhwfbgislgzkzzizxcn.supabase.co
VITE_SUPABASE_ANON_KEY=sb_publishable_-FbLB9qFNv3iCXjOPwK6Rg_4g7Ei5dj
EOF

# ── index.html ────────────────────────────────────────────────────────────────
cat > index.html << 'EOF'
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>TaskFlow</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;500;600;700;800&family=DM+Mono:wght@300;400;500&display=swap" rel="stylesheet">
  </head>
  <body>
    <div id="root"></div>
    <script type="module" src="/src/main.jsx"></script>
  </body>
</html>
EOF

# ── src/lib/supabase.js ───────────────────────────────────────────────────────
cat > src/lib/supabase.js << 'EOF'
import { createClient } from '@supabase/supabase-js'

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL || 'https://ahhwfbgislgzkzzizxcn.supabase.co'
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY || 'sb_publishable_-FbLB9qFNv3iCXjOPwK6Rg_4g7Ei5dj'

export const supabase = createClient(supabaseUrl, supabaseAnonKey)
EOF

# ── src/main.jsx ──────────────────────────────────────────────────────────────
cat > src/main.jsx << 'EOF'
import React from 'react'
import ReactDOM from 'react-dom/client'
import App from './App.jsx'
import './index.css'

ReactDOM.createRoot(document.getElementById('root')).render(
  <React.StrictMode>
    <App />
  </React.StrictMode>,
)
EOF

# ── src/index.css ─────────────────────────────────────────────────────────────
cat > src/index.css << 'EOF'
*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
:root {
  --bg:#0e0e0e; --bg2:#161616; --bg3:#1e1e1e;
  --border:#2a2a2a; --border-bright:#3a3a3a;
  --text:#f0ede8; --text-dim:#7a7570; --text-mid:#a09890;
  --accent:#e8a020; --accent-dim:rgba(232,160,32,0.15); --accent-hover:#f0b030;
  --red:#d94f4f; --red-dim:rgba(217,79,79,0.15);
  --green:#4fad7f; --green-dim:rgba(79,173,127,0.15);
  --blue:#4f8fad; --purple:#9f6fcc;
  --radius:4px; --font-head:'Syne',sans-serif; --font-mono:'DM Mono',monospace;
}
html { scroll-behavior: smooth; }
body { font-family:var(--font-mono); background:var(--bg); color:var(--text); min-height:100vh; -webkit-font-smoothing:antialiased; }
::selection { background:var(--accent); color:#000; }
::-webkit-scrollbar { width:6px; } ::-webkit-scrollbar-track { background:var(--bg); } ::-webkit-scrollbar-thumb { background:var(--border-bright); border-radius:3px; }
button { cursor:pointer; border:none; background:none; font-family:inherit; color:inherit; }
input, textarea, select { font-family:var(--font-mono); color:var(--text); background:var(--bg3); border:1px solid var(--border); border-radius:var(--radius); outline:none; transition:border-color .15s; }
input:focus, textarea:focus, select:focus { border-color:var(--accent); }
@keyframes fadeIn { from{opacity:0;transform:translateY(8px)} to{opacity:1;transform:translateY(0)} }
@keyframes pulse { 0%,100%{opacity:1} 50%{opacity:.5} }
.fade-in { animation:fadeIn .25s ease forwards; }
EOF

# ── src/App.css ───────────────────────────────────────────────────────────────
cat > src/App.css << 'EOF'
.app { display:flex; flex-direction:column; min-height:100vh; }
.app-body { display:flex; flex:1; height:calc(100vh - 60px); }
.main { flex:1; overflow-y:auto; padding:24px 32px; }
.loading { display:flex; align-items:center; justify-content:center; height:200px; }
.loading-dots { display:flex; gap:8px; }
.loading-dots span { width:8px; height:8px; background:var(--accent); border-radius:50%; animation:pulse 1.2s ease infinite; }
.loading-dots span:nth-child(2){animation-delay:.2s} .loading-dots span:nth-child(3){animation-delay:.4s}
@media(max-width:768px){.app-body{flex-direction:column}.main{padding:16px}}
EOF

# ── src/App.jsx ───────────────────────────────────────────────────────────────
cat > src/App.jsx << 'EOF'
import { useState, useEffect } from 'react'
import { supabase } from './lib/supabase'
import TaskList from './components/TaskList'
import TaskForm from './components/TaskForm'
import Sidebar from './components/Sidebar'
import Header from './components/Header'
import './App.css'

const PRIORITY_ORDER = { urgent:0, high:1, medium:2, low:3 }

export default function App() {
  const [tasks, setTasks] = useState([])
  const [categories, setCategories] = useState([])
  const [loading, setLoading] = useState(true)
  const [showForm, setShowForm] = useState(false)
  const [editTask, setEditTask] = useState(null)
  const [filter, setFilter] = useState({ status:'active', category:null, priority:null })
  const [search, setSearch] = useState('')
  const [dbReady, setDbReady] = useState(false)

  useEffect(() => { initDB() }, [])

  const initDB = async () => {
    try {
      const { error } = await supabase.from('tasks').select('id').limit(1)
      if (!error) { setDbReady(true); await fetchData() }
      else { loadLocal(); setLoading(false) }
    } catch(e) { loadLocal(); setLoading(false) }
  }

  const loadLocal = () => {
    const t = localStorage.getItem('tf_tasks')
    const c = localStorage.getItem('tf_cats')
    setTasks(t ? JSON.parse(t) : [])
    setCategories(c ? JSON.parse(c) : [
      {id:'work',name:'Work',color:'#4f8fad'},
      {id:'personal',name:'Personal',color:'#4fad7f'},
      {id:'health',name:'Health',color:'#d94f4f'},
    ])
  }

  const saveLocal = (t, c) => {
    localStorage.setItem('tf_tasks', JSON.stringify(t))
    if (c) localStorage.setItem('tf_cats', JSON.stringify(c))
  }

  const fetchData = async () => {
    const [tr, cr] = await Promise.all([
      supabase.from('tasks').select('*, subtasks(*)').order('created_at', { ascending:false }),
      supabase.from('categories').select('*').order('name')
    ])
    if (tr.data) setTasks(tr.data)
    if (cr.data) setCategories(cr.data)
    setLoading(false)
  }

  const addTask = async (data) => {
    const newTask = { ...data, id:crypto.randomUUID(), completed:false, created_at:new Date().toISOString(),
      subtasks: data.subtasks?.map(s=>({id:crypto.randomUUID(),title:s,completed:false})) || [] }
    if (!dbReady) { const u=[newTask,...tasks]; setTasks(u); saveLocal(u); return }
    const { subtasks, ...rest } = newTask
    const { data:d } = await supabase.from('tasks').insert([rest]).select().single()
    if (d && subtasks?.length) await supabase.from('subtasks').insert(subtasks.map(s=>({...s,task_id:d.id})))
    await fetchData()
  }

  const updateTask = async (id, updates) => {
    if (!dbReady) { const u=tasks.map(t=>t.id===id?{...t,...updates}:t); setTasks(u); saveLocal(u); return }
    const { subtasks, ...rest } = updates
    await supabase.from('tasks').update({...rest,updated_at:new Date().toISOString()}).eq('id',id)
    if (subtasks) {
      await supabase.from('subtasks').delete().eq('task_id',id)
      if (subtasks.length) await supabase.from('subtasks').insert(subtasks.map(s=>({...s,task_id:id})))
    }
    await fetchData()
  }

  const deleteTask = async (id) => {
    if (!dbReady) { const u=tasks.filter(t=>t.id!==id); setTasks(u); saveLocal(u); return }
    await supabase.from('subtasks').delete().eq('task_id',id)
    await supabase.from('tasks').delete().eq('id',id)
    setTasks(p=>p.filter(t=>t.id!==id))
  }

  const toggleTask = async (id) => {
    const t = tasks.find(t=>t.id===id)
    if (t) await updateTask(id,{completed:!t.completed,completed_at:!t.completed?new Date().toISOString():null})
  }

  const toggleSubtask = async (taskId, subId) => {
    if (!dbReady) {
      const u=tasks.map(t=>t.id!==taskId?t:{...t,subtasks:t.subtasks.map(s=>s.id===subId?{...s,completed:!s.completed}:s)})
      setTasks(u); saveLocal(u); return
    }
    const t=tasks.find(t=>t.id===taskId)
    const s=t?.subtasks?.find(s=>s.id===subId)
    if (s) { await supabase.from('subtasks').update({completed:!s.completed}).eq('id',subId); await fetchData() }
  }

  const addCategory = async (cat) => {
    const n={id:crypto.randomUUID(),...cat}
    if (!dbReady) { const u=[...categories,n]; setCategories(u); saveLocal(tasks,u); return }
    await supabase.from('categories').insert([n]); await fetchData()
  }

  const filteredTasks = tasks.filter(t => {
    if (filter.status==='active' && t.completed) return false
    if (filter.status==='completed' && !t.completed) return false
    if (filter.category && t.category_id!==filter.category) return false
    if (filter.priority && t.priority!==filter.priority) return false
    if (search && !t.title.toLowerCase().includes(search.toLowerCase()) &&
        !(t.description||'').toLowerCase().includes(search.toLowerCase())) return false
    return true
  }).sort((a,b) => {
    if (a.completed!==b.completed) return a.completed?1:-1
    if (a.due_date&&b.due_date) return new Date(a.due_date)-new Date(b.due_date)
    if (a.due_date) return -1; if (b.due_date) return 1
    return (PRIORITY_ORDER[a.priority]??4)-(PRIORITY_ORDER[b.priority]??4)
  })

  const counts = { active:tasks.filter(t=>!t.completed).length, completed:tasks.filter(t=>t.completed).length, total:tasks.length }

  return (
    <div className="app">
      <Header search={search} setSearch={setSearch} onNew={()=>{setEditTask(null);setShowForm(true)}} dbReady={dbReady} />
      <div className="app-body">
        <Sidebar categories={categories} filter={filter} setFilter={setFilter} counts={counts} onAddCategory={addCategory} />
        <main className="main">
          {loading ? <div className="loading"><div className="loading-dots"><span/><span/><span/></div></div> :
            <TaskList tasks={filteredTasks} categories={categories} onToggle={toggleTask}
              onEdit={t=>{setEditTask(t);setShowForm(true)}} onDelete={deleteTask}
              onToggleSubtask={toggleSubtask} filter={filter} search={search} />}
        </main>
      </div>
      {showForm && <TaskForm task={editTask} categories={categories}
        onSave={async d=>{ if(editTask) await updateTask(editTask.id,d); else await addTask(d); setShowForm(false);setEditTask(null) }}
        onClose={()=>{setShowForm(false);setEditTask(null)}} />}
    </div>
  )
}
EOF

# ── src/components/Header.jsx ─────────────────────────────────────────────────
cat > src/components/Header.jsx << 'EOF'
import { Search, Plus, Zap, Wifi, WifiOff } from 'lucide-react'

export default function Header({ search, setSearch, onNew, dbReady }) {
  return (
    <header style={{height:'60px',borderBottom:'1px solid var(--border)',display:'flex',alignItems:'center',padding:'0 24px',gap:'20px',background:'var(--bg)',position:'sticky',top:0,zIndex:100}}>
      <div style={{display:'flex',alignItems:'center',gap:'8px',flexShrink:0}}>
        <Zap size={18} style={{color:'var(--accent)'}}/>
        <span style={{fontFamily:'var(--font-head)',fontWeight:800,fontSize:'15px',letterSpacing:'.15em'}}>TASKFLOW</span>
      </div>
      <div style={{flex:1,maxWidth:'400px',margin:'0 auto',position:'relative'}}>
        <Search size={14} style={{position:'absolute',left:'12px',top:'50%',transform:'translateY(-50%)',color:'var(--text-dim)',pointerEvents:'none'}}/>
        <input type="text" placeholder="search tasks..." value={search} onChange={e=>setSearch(e.target.value)}
          style={{width:'100%',padding:'8px 12px 8px 34px',fontSize:'13px',background:'var(--bg2)'}}/>
      </div>
      <div style={{display:'flex',alignItems:'center',gap:'12px',flexShrink:0}}>
        <div style={{display:'flex',alignItems:'center',gap:'5px',fontSize:'11px',padding:'4px 10px',borderRadius:'20px',
          border:`1px solid ${dbReady?'rgba(79,173,127,.3)':'var(--border)'}`,
          color:dbReady?'var(--green)':'var(--text-dim)',background:dbReady?'var(--green-dim)':'transparent'}}>
          {dbReady ? <Wifi size={13}/> : <WifiOff size={13}/>}
          <span>{dbReady ? 'live' : 'demo'}</span>
        </div>
        <button onClick={onNew} style={{display:'flex',alignItems:'center',gap:'6px',padding:'8px 16px',background:'var(--accent)',
          color:'#000',borderRadius:'var(--radius)',fontFamily:'var(--font-head)',fontWeight:600,fontSize:'13px',transition:'background .15s'}}
          onMouseOver={e=>e.currentTarget.style.background='var(--accent-hover)'}
          onMouseOut={e=>e.currentTarget.style.background='var(--accent)'}>
          <Plus size={15}/><span>New Task</span>
        </button>
      </div>
    </header>
  )
}
EOF

# ── src/components/Sidebar.jsx ────────────────────────────────────────────────
cat > src/components/Sidebar.jsx << 'EOF'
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
EOF

# ── src/components/TaskList.jsx ───────────────────────────────────────────────
cat > src/components/TaskList.jsx << 'EOF'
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
EOF

# ── src/components/TaskCard.jsx ───────────────────────────────────────────────
cat > src/components/TaskCard.jsx << 'EOF'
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
EOF

# ── src/components/TaskForm.jsx ───────────────────────────────────────────────
cat > src/components/TaskForm.jsx << 'EOF'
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
EOF

# ── supabase-schema.sql ───────────────────────────────────────────────────────
cat > supabase-schema.sql << 'EOF'
CREATE TABLE IF NOT EXISTS categories (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  color TEXT DEFAULT '#4f8fad',
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS tasks (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  description TEXT,
  completed BOOLEAN DEFAULT FALSE,
  priority TEXT CHECK (priority IN ('urgent','high','medium','low')) DEFAULT 'medium',
  category_id UUID REFERENCES categories(id) ON DELETE SET NULL,
  due_date DATE,
  completed_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS subtasks (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  task_id UUID NOT NULL REFERENCES tasks(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  completed BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE tasks ENABLE ROW LEVEL SECURITY;
ALTER TABLE subtasks ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Allow all for anon" ON categories FOR ALL TO anon USING (true) WITH CHECK (true);
CREATE POLICY "Allow all for anon" ON tasks FOR ALL TO anon USING (true) WITH CHECK (true);
CREATE POLICY "Allow all for anon" ON subtasks FOR ALL TO anon USING (true) WITH CHECK (true);

INSERT INTO categories (name, color) VALUES
  ('Work','#4f8fad'),('Personal','#4fad7f'),('Health','#d94f4f'),('Learning','#9f6fcc')
ON CONFLICT DO NOTHING;
EOF

echo ""
echo "✅ All files created!"
echo ""
echo "Next steps:"
echo "  1. npm install"
echo "  2. npm run dev"