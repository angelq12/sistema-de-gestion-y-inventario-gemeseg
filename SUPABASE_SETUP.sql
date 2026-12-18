-- =====================================================================
-- SUPABASE_SETUP.sql  (ejecutar en Supabase > SQL Editor)
-- Una fila por dataset: 'das2', 'inventario', 'ventas', 'anual'
-- =====================================================================
create table if not exists dashboard_data (
  id text primary key,
  rows jsonb,
  updated_at timestamptz default now(),
  constraint dashboard_data_id_valido check (id in ('das2', 'inventario', 'ventas', 'anual'))
);

alter table dashboard_data enable row level security;

-- Lectura pública (visitantes del dashboard)
create policy "public read" on dashboard_data
  for select using (true);

-- Solo usuarios autenticados pueden escribir (insert/update/delete)
create policy "auth write" on dashboard_data for all
  using (auth.role() = 'authenticated')
  with check (auth.role() = 'authenticated');

-- ---------------------------------------------------------------------
-- OPCIONAL (más estricto): limitar la escritura a UN correo concreto.
-- Si lo usas, borra antes la política "auth write" y descomenta:
--
-- drop policy "auth write" on dashboard_data;
-- create policy "admin write" on dashboard_data for all
--   using ((auth.jwt() ->> 'email') = 'admin@tuempresa.com')
--   with check ((auth.jwt() ->> 'email') = 'admin@tuempresa.com');
-- ---------------------------------------------------------------------

