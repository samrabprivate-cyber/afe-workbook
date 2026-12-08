-- Run once in Supabase → SQL Editor
create table if not exists public.results (
  id           uuid primary key default gen_random_uuid(),
  created_at   timestamptz not null default now(),
  student_name text not null check (char_length(student_name) between 1 and 80),
  class_code   text not null check (char_length(class_code) between 1 and 40),
  unit         text not null check (unit in ('1A','1B')),   -- add '2A','2B'… as you build more units
  score        int  not null check (score >= 0),
  total        int  not null check (total > 0),
  attempts     int  not null default 0,
  answers      jsonb not null default '{}'::jsonb,
  check (score <= total)
);

alter table public.results enable row level security;

-- Students (anon key) may only insert. No select/update/delete policy = they cannot read anyone's scores.
create policy "students can submit" on public.results
  for insert to anon with check (true);

-- Teacher view: Supabase → Table Editor → results (the dashboard bypasses RLS).
-- Best score per student and unit:
create or replace view public.best_scores with (security_invoker = true) as
  select class_code, student_name, unit, max(score) as best, max(total) as total, count(*) as submissions
  from public.results group by 1,2,3 order by 1,2,3;
