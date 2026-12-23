-- «Пусть говорят»: база для голосов, комментов (с прикреплёнными фото) и счётчика.
-- Таблица posts осталась от блога — сайт её больше не использует, можно не трогать.
-- Supabase → SQL Editor → New query → вставить всё → Run.

create table posts (
  id bigint generated always as identity primary key,
  name text not null check (char_length(name) between 1 and 40),
  title text check (char_length(title) <= 120),
  text text not null check (char_length(text) between 1 and 5000),
  created_at timestamptz not null default now()
);

create table comments (
  id bigint generated always as identity primary key,
  name text not null check (char_length(name) between 1 and 40),
  text text not null check (char_length(text) between 1 and 1000),
  photos text[] not null default '{}' check (coalesce(array_length(photos,1),0) <= 4),
  created_at timestamptz not null default now()
);

-- один голос на браузер; повторный голос переносится на другое фото
create table votes (
  voter text primary key check (char_length(voter) <= 64),
  photo_id text not null,
  updated_at timestamptz not null default now()
);

create table counter (id int primary key, n bigint not null default 0);
insert into counter values (1, 0);

-- права: посты и комменты все читают и добавляют, но не меняют и не удаляют
alter table posts    enable row level security;
alter table comments enable row level security;
alter table votes    enable row level security;  -- напрямую закрыта, только через функцию
alter table counter  enable row level security;  -- то же

create policy "read posts"     on posts    for select using (true);
create policy "add posts"      on posts    for insert with check (true);
create policy "read comments"  on comments for select using (true);
create policy "add comments"   on comments for insert with check (true);

-- итоги голосования (без id голосовавших)
create view vote_counts as
  select photo_id, count(*)::int as n from votes group by photo_id;
grant select on vote_counts to anon;

-- голос: один на браузер, повторный переносится на другое фото
create function cast_vote(p_voter text, p_photo text) returns void
language plpgsql security definer set search_path = public as $$
begin
  if p_photo !~ '^p[0-9]{3}$' then raise exception 'bad photo id'; end if;
  insert into votes (voter, photo_id) values (p_voter, p_photo)
  on conflict (voter) do update set photo_id = excluded.photo_id, updated_at = now();
end $$;

-- счётчик посещений: +1 один раз за сессию браузера
create function hit(inc boolean) returns bigint
language sql security definer set search_path = public as $$
  update counter set n = n + (case when inc then 1 else 0 end) where id = 1 returning n;
$$;

-- в новых проектах Supabase таблицы не открываются сайту сами: права выдаём явно
grant usage on schema public to anon;
grant select, insert on comments to anon;
grant usage, select on sequence comments_id_seq to anon;
grant execute on function cast_vote(text, text) to anon;
grant execute on function hit(boolean) to anon;
