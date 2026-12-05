create table if not exists public.collections (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
 name text not null,
 category text not null default 'อื่น ๆ',
 series text,
 price numeric(12,2) not null default 0 check(price >= 0),
 purchase_date date,
 condition text,
 image_url text,
 notes text,
 created_at timestamptz not null default now()
);
alter table public.collections enable row level security;
create policy "read own collection" on public.collections for select using(auth.uid()=user_id);
create policy "insert own collection" on public.collections for insert with check(auth.uid()=user_id);
create policy "update own collection" on public.collections for update using(auth.uid()=user_id) with check(auth.uid()=user_id);
create policy "delete own collection" on public.collections for delete using(auth.uid()=user_id);
