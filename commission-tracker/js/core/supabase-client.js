// Vanguard Commission Tracker - Supabase Client
// Update these values with your Supabase project credentials
const SUPABASE_URL = 'https://bstcgfjvtdajgcdpjisg.supabase.co';
const SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJzdGNnZmp2dGRhamdjZHBqaXNnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzI3MDMxNzksImV4cCI6MjA4ODI3OTE3OX0.8S9rKo4XwVHCP1WIl3pvX2hyM2kyRjHafKOV5R-fPEY';

const db = supabase.createClient(SUPABASE_URL, SUPABASE_ANON_KEY);
