-- Run in Supabase Dashboard -> SQL Editor (demo project with test data only)
create table public.tasks (
  id bigint generated always as identity primary key,
  title text not null,
  description text,
  completed boolean default false
);

grant select, insert, update, delete on public.tasks to anon;

alter table public.tasks enable row level security;

create policy "public select" on public.tasks for select to anon using (true);
create policy "public insert" on public.tasks for insert to anon with check (true);
create policy "public update" on public.tasks for update to anon using (true) with check (true);
create policy "public delete" on public.tasks for delete to anon using (true);
