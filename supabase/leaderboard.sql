-- Shared by Kang Parkir Legend, Warung Madura 24 Jam, Awas Ketipu and Penjaga Kos Berhantu.
create table public.arcade_scores (
  id bigint generated always as identity primary key,
  game text not null,
  player text not null check (char_length(player) between 8 and 40),
  name text not null check (char_length(btrim(name)) between 1 and 14),
  score integer not null,
  created_at timestamptz not null default now(),
  constraint arcade_scores_limit check (case game
    when 'kang-parkir' then score between 1 and 5000
    when 'warung-madura' then score between 1000 and 100000000
    when 'awas-ketipu' then score between 1 and 10000000
    when 'penjaga-kos' then score between 5 and 14400
    else false end)
);
create index arcade_scores_rank on public.arcade_scores (game, player, score desc);
alter table public.arcade_scores enable row level security;
revoke all on public.arcade_scores from anon, authenticated;
grant insert (game, player, name, score) on public.arcade_scores to anon, authenticated;
create policy "arcade insert" on public.arcade_scores for insert to anon, authenticated with check (true);

create function public.arcade_rate_limit() returns trigger language plpgsql security definer set search_path = '' as $$
begin
  if exists (select 1 from public.arcade_scores where player = new.player and game = new.game and created_at > now() - interval '5 seconds') then
    raise exception 'too many scores';
  end if;
  return new;
end $$;
revoke execute on function public.arcade_rate_limit() from public, anon, authenticated;
create trigger arcade_rate before insert on public.arcade_scores for each row execute function public.arcade_rate_limit();

-- Player ids stay private: the public only gets rank, name, score and whether the row is their own.
create function public.arcade_top(p_game text, p_player text default '')
returns table (pos bigint, name text, score integer, me boolean)
language sql stable security definer set search_path = '' as $$
  with best as (
    select distinct on (s.player) s.player, s.name, s.score, s.created_at
    from public.arcade_scores s where s.game = p_game
    order by s.player, s.score desc, s.created_at
  ), ranked as (
    select row_number() over (order by b.score desc, b.created_at) as pos, b.name, b.score, b.player = p_player as me from best b
  )
  select r.pos, r.name, r.score, r.me from ranked r where r.pos <= 20 or r.me order by r.pos
$$;
revoke execute on function public.arcade_top(text, text) from public;
grant execute on function public.arcade_top(text, text) to anon, authenticated;
