-- Bookmark Bridge — rode uma vez no SQL Editor do seu projeto Supabase.
-- Cada usuário só enxerga e altera as próprias linhas (Row Level Security).

create table if not exists public.bookmark_nodes (
  user_id     uuid        not null default auth.uid() references auth.users (id) on delete cascade,
  guid        text        not null,
  parent_guid text        not null,          -- GUID da pasta-mãe ou root_toolbar / root_other / root_menu
  kind        text        not null check (kind in ('folder', 'bookmark')),
  title       text        not null default '',
  url         text,
  position    integer     not null default 0,
  deleted     boolean     not null default false,  -- "lápide": exclusão propagada para os outros navegadores
  modified_at timestamptz,                         -- hora da edição no navegador (resolve conflitos)
  updated_at  timestamptz not null default now(),  -- hora em que o servidor recebeu
  updated_by  text,                                -- Chrome / Edge / Firefox (ou o nome que você der)
  primary key (user_id, guid)
);

create index if not exists bookmark_nodes_user_updated on public.bookmark_nodes (user_id, updated_at);

create or replace function public.bookmark_nodes_touch()
returns trigger language plpgsql set search_path = '' as $$
begin
  new.updated_at := now();
  return new;
end $$;

drop trigger if exists bookmark_nodes_touch on public.bookmark_nodes;
create trigger bookmark_nodes_touch
  before insert or update on public.bookmark_nodes
  for each row execute function public.bookmark_nodes_touch();

alter table public.bookmark_nodes enable row level security;

drop policy if exists "bookmarks: ler os meus"     on public.bookmark_nodes;
drop policy if exists "bookmarks: criar os meus"   on public.bookmark_nodes;
drop policy if exists "bookmarks: alterar os meus" on public.bookmark_nodes;
drop policy if exists "bookmarks: apagar os meus"  on public.bookmark_nodes;

create policy "bookmarks: ler os meus" on public.bookmark_nodes
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "bookmarks: criar os meus" on public.bookmark_nodes
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "bookmarks: alterar os meus" on public.bookmark_nodes
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "bookmarks: apagar os meus" on public.bookmark_nodes
  for delete to authenticated using ((select auth.uid()) = user_id);

grant select, insert, update, delete on public.bookmark_nodes to authenticated;

-- Opcional: limpar "lápides" com mais de 180 dias (só depois que todos os navegadores sincronizaram).
-- delete from public.bookmark_nodes where deleted and updated_at < now() - interval '180 days';
