-- Ma Petite École — initial backend schema
-- Apply only to the dedicated Ma Petite École Supabase project.
-- No service-role key is used by the Flutter client.

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null default '',
  role text not null default 'parent'
    check (role in ('parent', 'teacher', 'admin')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.children (
  id uuid primary key default gen_random_uuid(),
  parent_id uuid not null references public.profiles(id) on delete cascade,
  display_name text not null check (char_length(trim(display_name)) between 1 and 60),
  level text not null default 'M2'
    check (level in ('M1', 'M2', 'M3', 'CP', 'CE1', 'CE2', 'CM1', 'CM2')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.learning_activities (
  id text primary key,
  title text not null,
  description text not null default '',
  level text not null default 'M2',
  domain text not null,
  content jsonb not null default '{}'::jsonb,
  is_published boolean not null default false,
  published_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.learning_progress (
  id uuid primary key default gen_random_uuid(),
  child_id uuid not null references public.children(id) on delete cascade,
  activity_id text not null references public.learning_activities(id) on delete cascade,
  best_score integer not null default 0 check (best_score between 0 and 100),
  stars integer not null default 0 check (stars between 0 and 3),
  completed_at timestamptz,
  updated_at timestamptz not null default now(),
  unique (child_id, activity_id)
);

create index if not exists children_parent_id_idx
  on public.children(parent_id);
create index if not exists learning_progress_child_id_idx
  on public.learning_progress(child_id);
create index if not exists learning_activities_published_level_idx
  on public.learning_activities(is_published, level);

alter table public.profiles enable row level security;
alter table public.children enable row level security;
alter table public.learning_activities enable row level security;
alter table public.learning_progress enable row level security;

revoke all on public.profiles from anon, authenticated;
revoke all on public.children from anon, authenticated;
revoke all on public.learning_activities from anon, authenticated;
revoke all on public.learning_progress from anon, authenticated;

grant select, insert on public.profiles to authenticated;
grant update (full_name) on public.profiles to authenticated;
grant select, insert, update, delete on public.children to authenticated;
grant select on public.learning_activities to anon, authenticated;
grant insert, update, delete on public.learning_activities to authenticated;
grant select, insert, update, delete on public.learning_progress to authenticated;

drop policy if exists "profile_select_own" on public.profiles;
create policy "profile_select_own"
  on public.profiles for select to authenticated
  using ((select auth.uid()) = id);

drop policy if exists "profile_insert_as_parent" on public.profiles;
create policy "profile_insert_as_parent"
  on public.profiles for insert to authenticated
  with check ((select auth.uid()) = id and role = 'parent');

drop policy if exists "profile_update_own_name" on public.profiles;
create policy "profile_update_own_name"
  on public.profiles for update to authenticated
  using ((select auth.uid()) = id)
  with check ((select auth.uid()) = id);

drop policy if exists "children_select_owned" on public.children;
create policy "children_select_owned"
  on public.children for select to authenticated
  using (parent_id = (select auth.uid()));

drop policy if exists "children_insert_owned" on public.children;
create policy "children_insert_owned"
  on public.children for insert to authenticated
  with check (parent_id = (select auth.uid()));

drop policy if exists "children_update_owned" on public.children;
create policy "children_update_owned"
  on public.children for update to authenticated
  using (parent_id = (select auth.uid()))
  with check (parent_id = (select auth.uid()));

drop policy if exists "children_delete_owned" on public.children;
create policy "children_delete_owned"
  on public.children for delete to authenticated
  using (parent_id = (select auth.uid()));

drop policy if exists "activities_read_published" on public.learning_activities;
create policy "activities_read_published"
  on public.learning_activities for select to anon, authenticated
  using (is_published = true);

drop policy if exists "activities_manage_staff" on public.learning_activities;
create policy "activities_manage_staff"
  on public.learning_activities for all to authenticated
  using (
    exists (
      select 1 from public.profiles p
      where p.id = (select auth.uid())
        and p.role in ('teacher', 'admin')
    )
  )
  with check (
    exists (
      select 1 from public.profiles p
      where p.id = (select auth.uid())
        and p.role in ('teacher', 'admin')
    )
  );

drop policy if exists "progress_select_child_owner" on public.learning_progress;
create policy "progress_select_child_owner"
  on public.learning_progress for select to authenticated
  using (
    exists (
      select 1 from public.children c
      where c.id = child_id and c.parent_id = (select auth.uid())
    )
  );

drop policy if exists "progress_insert_child_owner" on public.learning_progress;
create policy "progress_insert_child_owner"
  on public.learning_progress for insert to authenticated
  with check (
    exists (
      select 1 from public.children c
      where c.id = child_id and c.parent_id = (select auth.uid())
    )
  );

drop policy if exists "progress_update_child_owner" on public.learning_progress;
create policy "progress_update_child_owner"
  on public.learning_progress for update to authenticated
  using (
    exists (
      select 1 from public.children c
      where c.id = child_id and c.parent_id = (select auth.uid())
    )
  )
  with check (
    exists (
      select 1 from public.children c
      where c.id = child_id and c.parent_id = (select auth.uid())
    )
  );

drop policy if exists "progress_delete_child_owner" on public.learning_progress;
create policy "progress_delete_child_owner"
  on public.learning_progress for delete to authenticated
  using (
    exists (
      select 1 from public.children c
      where c.id = child_id and c.parent_id = (select auth.uid())
    )
  );
