-- Compartir Navideño · La Biblia Dice
-- Ejecuta todo este archivo en Supabase → SQL Editor.
-- No contiene claves ni datos personales.

create extension if not exists unaccent with schema extensions;

create table if not exists public.rsvps (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(name) between 2 and 80),
  name_key text not null unique,
  guests jsonb not null default '[]'::jsonb,
  party_size int not null check (party_size between 1 and 30),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

comment on table public.rsvps is 'Confirmaciones del Compartir Navideño. Una fila por envío (titular + invitados).';

alter table public.rsvps enable row level security;
revoke all on table public.rsvps from anon, authenticated;

-- Confirma o actualiza un envío (titular + invitados) y devuelve los totales.
create or replace function public.confirm_rsvp(p_name text, p_guests jsonb default '[]'::jsonb)
returns jsonb
language plpgsql
security definer
set search_path = public, extensions
as $$
declare
  v_name text;
  v_key text;
  v_guests jsonb := coalesce(p_guests, '[]'::jsonb);
  v_party int;
  v_updated boolean;
  v_households int;
  v_attendees int;
begin
  v_name := regexp_replace(trim(p_name), '\s+', ' ', 'g');
  v_key := lower(regexp_replace(unaccent(trim(p_name)), '\s+', ' ', 'g'));

  if char_length(v_key) < 2 or char_length(v_key) > 80 then
    raise exception 'Nombre inválido';
  end if;
  if jsonb_typeof(v_guests) <> 'array' then
    raise exception 'Invitados inválidos';
  end if;
  if jsonb_array_length(v_guests) > 15 then
    raise exception 'Máximo 15 invitados';
  end if;

  v_party := 1 + jsonb_array_length(v_guests);
  if v_party > 30 then
    raise exception 'Máximo 30 personas por confirmación';
  end if;

  select exists(select 1 from public.rsvps where name_key = v_key) into v_updated;

  insert into public.rsvps (name, name_key, guests, party_size)
  values (v_name, v_key, v_guests, v_party)
  on conflict (name_key) do update
    set name = excluded.name,
        guests = excluded.guests,
        party_size = excluded.party_size,
        updated_at = now();

  select count(*), coalesce(sum(party_size), 0)
    into v_households, v_attendees
    from public.rsvps;

  return jsonb_build_object(
    'updated', v_updated,
    'households', v_households,
    'attendees', v_attendees
  );
end;
$$;

-- Totales sin exponer nombres.
create or replace function public.get_totals()
returns jsonb
language sql
security definer
set search_path = public
as $$
  select jsonb_build_object(
    'households', count(*),
    'attendees', coalesce(sum(party_size), 0)
  )
  from public.rsvps;
$$;

revoke all on function public.confirm_rsvp(text, jsonb) from public;
revoke all on function public.get_totals() from public;
grant execute on function public.confirm_rsvp(text, jsonb) to anon;
grant execute on function public.get_totals() to anon;

-- Vista para revisar en el panel (no accesible desde la página).
-- "confirmaciones" = envíos recibidos, no hogares: no sabemos si vienen en familia.
drop view if exists public.resumen_asistencia;
create view public.resumen_asistencia as
select
  count(*) as confirmaciones,
  coalesce(sum(party_size), 0) as asistentes,
  coalesce(sum(party_size) - count(*), 0) as invitados,
  max(updated_at) as ultima_confirmacion
from public.rsvps;

revoke all on public.resumen_asistencia from anon, authenticated;

-- ---------------------------------------------------------------
-- Panel privado (panel.html)
-- La clave se guarda como hash; nunca viaja en el HTML ni en el repo.
-- ---------------------------------------------------------------
create extension if not exists pgcrypto with schema extensions;

create table if not exists public.app_secrets (
  name text primary key,
  value text not null
);
alter table public.app_secrets enable row level security;
revoke all on table public.app_secrets from anon, authenticated;

-- Lista de confirmaciones, solo con la clave correcta.
create or replace function public.admin_rsvp(p_key text)
returns jsonb
language plpgsql
security definer
set search_path = public, extensions
as $$
declare
  v_ok boolean;
begin
  select exists (
    select 1 from public.app_secrets
    where name = 'admin_key'
      and value = encode(digest(coalesce(p_key, ''), 'sha256'), 'hex')
  ) into v_ok;

  if not v_ok then
    raise exception 'Clave incorrecta' using errcode = '28000';
  end if;

  return jsonb_build_object(
    'households', (select count(*) from public.rsvps),
    'attendees', (select coalesce(sum(party_size), 0) from public.rsvps),
    'rows', (
      select coalesce(jsonb_agg(jsonb_build_object(
        'name', name,
        'guests', guests,
        'party_size', party_size,
        'created_at', created_at,
        'updated_at', updated_at
      ) order by updated_at desc), '[]'::jsonb)
      from public.rsvps
    )
  );
end;
$$;

revoke all on function public.admin_rsvp(text) from public;
grant execute on function public.admin_rsvp(text) to anon;
