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
