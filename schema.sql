-- IDEA MARKET : profil utilisateur lié à Supabase Auth
-- À exécuter dans Supabase > SQL Editor.
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default '',
  role text not null default 'both' check (role in ('buyer','seller','both')),
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;

create policy "Les profils sont visibles par leur propriétaire"
on public.profiles for select to authenticated
using (auth.uid() = id);

create policy "Le propriétaire peut créer son profil"
on public.profiles for insert to authenticated
with check (auth.uid() = id);

create policy "Le propriétaire peut modifier son profil"
on public.profiles for update to authenticated
using (auth.uid() = id)
with check (auth.uid() = id);

-- Crée automatiquement un profil lors d'une inscription.
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (id, display_name, role)
  values (
    new.id,
    coalesce(new.raw_user_meta_data ->> 'full_name', ''),
    coalesce(new.raw_user_meta_data ->> 'role', 'both')
  );
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
after insert on auth.users
for each row execute procedure public.handle_new_user();
