-- GymTrack: amigos. Pega todo esto en Supabase > SQL Editor y pulsa Run (solo una vez).

-- Nombre de usuario público de cada cuenta, para poder buscar amigos.
create table if not exists profiles (
  id uuid primary key default auth.uid() references auth.users on delete cascade,
  username text unique not null check (username ~ '^[a-z0-9._-]{1,30}$')
);
alter table profiles enable row level security;
create policy "profiles readable" on profiles for select to authenticated using (true);
create policy "own profile insert" on profiles for insert to authenticated with check (id = auth.uid());
create policy "own profile update" on profiles for update to authenticated using (id = auth.uid()) with check (id = auth.uid());

-- Solicitudes de amistad: pending hasta que la otra persona acepta.
create table if not exists friendships (
  id bigint generated always as identity primary key,
  requester uuid not null default auth.uid() references auth.users on delete cascade,
  addressee uuid not null references auth.users on delete cascade,
  status text not null default 'pending' check (status in ('pending', 'accepted')),
  unique (requester, addressee),
  check (requester <> addressee)
);
alter table friendships enable row level security;
create policy "see own friendships" on friendships for select to authenticated using (auth.uid() in (requester, addressee));
create policy "send request" on friendships for insert to authenticated with check (requester = auth.uid() and status = 'pending');
create policy "accept request" on friendships for update to authenticated using (addressee = auth.uid()) with check (addressee = auth.uid());
create policy "remove friendship" on friendships for delete to authenticated using (auth.uid() in (requester, addressee));

-- ¿Es "other" amigo aceptado de quien hace la consulta?
create or replace function is_friend(other uuid) returns boolean
language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from friendships
    where status = 'accepted'
      and ((requester = auth.uid() and addressee = other) or (addressee = auth.uid() and requester = other))
  );
$$;

-- Los amigos pueden LEER (no cambiar) tus ejercicios, entrenos y series.
create policy "friends read exercises" on exercises for select to authenticated using (is_friend(user_id));
create policy "friends read workouts" on workouts for select to authenticated using (is_friend(user_id));
create policy "friends read entries" on entries for select to authenticated using (is_friend(user_id));

grant select, insert, update, delete on profiles to authenticated;
grant select, insert, delete on friendships to authenticated;
grant update (status) on friendships to authenticated; -- al aceptar solo se puede cambiar el estado
grant execute on function is_friend(uuid) to authenticated;
