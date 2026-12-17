-- Eseguire esclusivamente nel NUOVO progetto ICOOR, una sola volta.
begin;
create table public.icoor_staff (user_id uuid primary key references auth.users(id) on delete cascade, role text not null default 'editor' check(role in ('admin','editor')));
create table public.icoor_media (
 id uuid primary key default gen_random_uuid(), object_path text not null unique check(object_path ~ '^[0-9a-f-]{36}\.[a-z0-9]+$'), filename text not null, mime text not null, bytes bigint not null check(bytes between 1 and 26214400), alt text not null default '', created_at timestamptz not null default now()
);
create table public.icoor_content (
 id uuid primary key default gen_random_uuid(), path text not null unique check(path ~ '^/([a-z0-9][a-z0-9_-]*(/[a-z0-9][a-z0-9_-]*)*)?$' and path !~ '^/(admin|api|_next|mirror)(/|$)'),
 kind text not null check(kind in ('page','news','project','document')), title text not null check(length(btrim(title))>0), body text not null default '', summary text not null default '',
 parent_path text references public.icoor_content(path) on update cascade on delete restrict, status text not null default 'draft' check(status in ('draft','published')), media_ids uuid[] not null default '{}',
 nav_order integer not null default 100, show_in_nav boolean not null default false, seo_description text not null default '', event_date date, created_at timestamptz not null default now(), updated_at timestamptz not null default now(),
 check(parent_path is null or parent_path <> path), check(kind='page' or parent_path is not null)
);
create index icoor_content_parent_idx on public.icoor_content(parent_path,status);
create index icoor_content_media_idx on public.icoor_content using gin(media_ids);
alter table public.icoor_staff enable row level security;
alter table public.icoor_media enable row level security;
alter table public.icoor_content enable row level security;
revoke all on public.icoor_staff,public.icoor_media,public.icoor_content from anon,authenticated;
grant select on public.icoor_staff to authenticated;
grant select on public.icoor_media,public.icoor_content to anon,authenticated;
grant insert,update,delete on public.icoor_media,public.icoor_content to authenticated;
create policy staff_self on public.icoor_staff for select to authenticated using(user_id=(select auth.uid()));
create function public.icoor_can_edit() returns boolean language sql stable security invoker set search_path='' as $$select exists(select 1 from public.icoor_staff where user_id=(select auth.uid()));$$;
revoke all on function public.icoor_can_edit() from public,anon;
grant execute on function public.icoor_can_edit() to authenticated;
create policy content_public on public.icoor_content for select to anon,authenticated using(status='published');
create policy content_staff on public.icoor_content for all to authenticated using((select public.icoor_can_edit())) with check((select public.icoor_can_edit()));
create policy media_public on public.icoor_media for select to anon,authenticated using(exists(select 1 from public.icoor_content c where c.status='published' and c.media_ids @> array[icoor_media.id]));
create policy media_staff on public.icoor_media for all to authenticated using((select public.icoor_can_edit())) with check((select public.icoor_can_edit()));
create function public.icoor_content_validate() returns trigger language plpgsql security invoker set search_path='' as $$begin
 if exists(select 1 from unnest(new.media_ids) as u(mid) where not exists(select 1 from public.icoor_media m where m.id=u.mid)) then raise exception 'Allegato inesistente'; end if;
 new.updated_at=now(); return new; end;$$;
create trigger icoor_content_validate before insert or update on public.icoor_content for each row execute function public.icoor_content_validate();
create function public.icoor_media_guard() returns trigger language plpgsql security invoker set search_path='' as $$begin
 if exists(select 1 from public.icoor_content c where c.media_ids @> array[old.id]) then raise exception 'Rimuovere prima il file da tutti i contenuti'; end if; return old; end;$$;
create trigger icoor_media_guard before delete on public.icoor_media for each row execute function public.icoor_media_guard();
insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types) values('icoor-media','icoor-media',false,26214400,array['application/pdf','image/png','image/jpeg','image/webp','image/gif','application/vnd.openxmlformats-officedocument.wordprocessingml.document','application/vnd.openxmlformats-officedocument.spreadsheetml.sheet','application/vnd.openxmlformats-officedocument.presentationml.presentation','text/plain','video/mp4']);
create policy icoor_storage_read on storage.objects for select to anon,authenticated using(bucket_id='icoor-media' and exists(select 1 from public.icoor_media m where m.object_path=storage.objects.name));
create policy icoor_storage_staff_read on storage.objects for select to authenticated using(bucket_id='icoor-media' and (select public.icoor_can_edit()));
create policy icoor_storage_insert on storage.objects for insert to authenticated with check(bucket_id='icoor-media' and (select public.icoor_can_edit()));
create policy icoor_storage_delete on storage.objects for delete to authenticated using(bucket_id='icoor-media' and (select public.icoor_can_edit()) and not exists(select 1 from public.icoor_media m where m.object_path=storage.objects.name));
commit;
