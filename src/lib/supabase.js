import { createClient } from '@supabase/supabase-js'

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL || 'https://ahhwfbgislgzkzzizxcn.supabase.co'
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY || 'sb_publishable_-FbLB9qFNv3iCXjOPwK6Rg_4g7Ei5dj'

export const supabase = createClient(supabaseUrl, supabaseAnonKey)
