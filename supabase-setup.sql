-- Pulse: tabele na poziomy i rankingi + publiczny schowek na utwory
create table if not exists levels (
  id text primary key, v int, title text, author text, diff text,
  song jsonb, n text, count int, by text, at bigint, audio text
);
create table if not exists scores (
  id text primary key, lv text, name text, score int, acc real, at bigint
);
grant select, insert, update on levels, scores to anon, authenticated;
alter table levels enable row level security;
alter table scores enable row level security;
create policy "levels read"   on levels for select using (true);
create policy "levels add"    on levels for insert with check (true);
create policy "levels update" on levels for update using (true);
create policy "scores read"   on scores for select using (true);
create policy "scores add"    on scores for insert with check (true);
create policy "scores update" on scores for update using (true);

insert into storage.buckets (id, name, public) values ('songs', 'songs', true)
  on conflict (id) do nothing;
create policy "songs read"   on storage.objects for select using (bucket_id = 'songs');
create policy "songs upload" on storage.objects for insert with check (bucket_id = 'songs');
create policy "songs update" on storage.objects for update using (bucket_id = 'songs');
