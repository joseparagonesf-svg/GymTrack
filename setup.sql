-- Pega esto en Supabase > SQL Editor y pulsa Run.
create table if not exists exercises (
  id text primary key,
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  name text not null
);
create table if not exists routines (
  id text primary key,
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  name text not null,
  items jsonb not null default '[]'
);
create table if not exists workouts (
  id text primary key,
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  routine text,
  name text not null,
  date date not null,
  started bigint not null,
  ended bigint not null
);
create table if not exists entries (
  id text primary key,
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  exercise_id text not null references exercises(id) on delete cascade,
  workout_id text,
  date date not null,
  weight numeric not null,
  sets int not null,
  reps int not null,
  t bigint not null
);
alter table exercises enable row level security;
alter table routines enable row level security;
alter table workouts enable row level security;
alter table entries enable row level security;
-- Cada usuario solo ve y cambia sus propios datos.
create policy "own exercises" on exercises for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "own routines" on routines for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "own workouts" on workouts for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "own entries" on entries for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
-- Los proyectos nuevos de Supabase no dan acceso a las tablas por defecto: se lo damos solo a usuarios con sesión.
grant select, insert, update, delete on exercises, routines, workouts, entries to authenticated;
