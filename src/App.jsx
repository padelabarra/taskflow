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
