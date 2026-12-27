-- GymTrack: notas por ejercicio. Pega todo esto en Supabase > SQL Editor y pulsa Run (solo una vez).
-- Van en su propia tabla porque son privadas: tus amigos pueden leer tus ejercicios, pero no tus notas.
create table if not exists notes (
  id text primary key references exercises(id) on delete cascade, -- el ejercicio
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  note text not null
);
alter table notes enable row level security;
create policy "own notes" on notes for all to authenticated using (auth.uid() = user_id)
  with check (auth.uid() = user_id and exists (select 1 from exercises e where e.id = notes.id and e.user_id = auth.uid()));
grant select, insert, update, delete on notes to authenticated;
notify pgrst, 'reload schema'; -- para que la app vea la tabla enseguida
