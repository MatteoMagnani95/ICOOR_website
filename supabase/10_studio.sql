-- ICOOR Studio 2.0: run AFTER 08_portfolio.sql on an isolated database first.
begin;
create table if not exists public.icoor_studio_drafts(
 content_id uuid primary key, snapshot jsonb not null check(jsonb_typeof(snapshot)='object'),
 base_updated_at timestamptz, updated_at timestamptz not null default now(), updated_by uuid references auth.users(id) on delete set null
);
create table if not exists public.icoor_studio_history(
 id bigint generated always as identity primary key, content_id uuid not null,
 snapshot jsonb not null, action text not null, created_at timestamptz not null default now(), author uuid references auth.users(id) on delete set null
);
alter table public.icoor_studio_drafts enable row level security;
alter table public.icoor_studio_history enable row level security;
revoke all on public.icoor_studio_drafts,public.icoor_studio_history from anon,authenticated;
grant select on public.icoor_studio_drafts,public.icoor_studio_history to authenticated;
drop policy if exists studio_drafts_read on public.icoor_studio_drafts;
create policy studio_drafts_read on public.icoor_studio_drafts for select to authenticated using ((select public.icoor_can_edit()));
drop policy if exists studio_history_read on public.icoor_studio_history;
create policy studio_history_read on public.icoor_studio_history for select to authenticated using ((select public.icoor_can_edit()));
-- Prevent legacy clients from bypassing the editorial workflow.
revoke insert,update,delete on public.icoor_content from authenticated;
create or replace function public.icoor_is_admin() returns boolean language sql stable security definer set search_path='' as $$
 select exists(select 1 from public.icoor_staff where user_id=auth.uid() and role='admin');
$$;
drop policy if exists media_staff on public.icoor_media;
drop policy if exists studio_media_read on public.icoor_media;
drop policy if exists studio_media_insert on public.icoor_media;
drop policy if exists studio_media_update on public.icoor_media;
drop policy if exists studio_media_delete on public.icoor_media;
create policy studio_media_read on public.icoor_media for select to authenticated using ((select public.icoor_can_edit()));
create policy studio_media_insert on public.icoor_media for insert to authenticated with check ((select public.icoor_can_edit()));
create policy studio_media_update on public.icoor_media for update to authenticated using ((select public.icoor_can_edit())) with check ((select public.icoor_can_edit()));
revoke update on public.icoor_media from authenticated;
grant update(alt) on public.icoor_media to authenticated;
create policy studio_media_delete on public.icoor_media for delete to authenticated using ((select public.icoor_is_admin()));
create or replace function public.icoor_studio_save(p_id uuid,p_snapshot jsonb,p_base timestamptz,p_expected timestamptz)
returns public.icoor_studio_drafts language plpgsql security definer set search_path='' as $$
declare d public.icoor_studio_drafts; c public.icoor_content; n public.icoor_content;
begin
 if auth.uid() is null or not public.icoor_can_edit() then raise exception 'Accesso negato'; end if;
 perform pg_catalog.pg_advisory_xact_lock(pg_catalog.hashtextextended(p_id::text,0));
 select * into d from public.icoor_studio_drafts where content_id=p_id;
 if d.updated_at is distinct from p_expected then raise exception 'Bozza modificata da un altro utente: ricaricare'; end if;
 select * into c from public.icoor_content where id=p_id;
 if c.updated_at is distinct from p_base then raise exception 'Contenuto pubblicato modificato: ricaricare'; end if;
 n:=pg_catalog.jsonb_populate_record(null::public.icoor_content,p_snapshot);
 if n.id is distinct from p_id or n.title is null or length(btrim(n.title))=0 or n.path is null or n.path !~ '^/([a-z0-9][a-z0-9_-]*(/[a-z0-9][a-z0-9_-]*)*)?$' or n.path ~ '^/(admin|api|_next|mirror|router)(/|$)' then raise exception 'Titolo o percorso non valido'; end if;
 if c.path='/' and (n.path<>'/' or n.kind<>'page') then raise exception 'La homepage non può cambiare URL o tipo'; end if;
 if n.kind not in ('page','news','project','document') or (n.kind<>'page' and n.parent_path is null) or n.parent_path=n.path then raise exception 'Tipo o sezione padre non valida'; end if;
 if exists(select 1 from public.icoor_content where path=n.path and id<>p_id) then raise exception 'URL già esistente'; end if;
 if exists(select 1 from unnest(n.media_ids) u(id) where not exists(select 1 from public.icoor_media m where m.id=u.id)) then raise exception 'Allegato inesistente'; end if;
 insert into public.icoor_studio_drafts(content_id,snapshot,base_updated_at,updated_by) values(p_id,p_snapshot,p_base,auth.uid())
 on conflict(content_id) do update set snapshot=excluded.snapshot,base_updated_at=excluded.base_updated_at,updated_at=clock_timestamp(),updated_by=auth.uid() returning * into d;
 return d;
end;$$;
create or replace function public.icoor_studio_publish(p_id uuid,p_expected timestamptz,p_action text default 'publish') returns void
language plpgsql security definer set search_path='' as $$
declare d public.icoor_studio_drafts; c public.icoor_content; n public.icoor_content;
begin
 if not public.icoor_is_admin() then raise exception 'Solo amministratori possono pubblicare'; end if;
 perform pg_catalog.pg_advisory_xact_lock(pg_catalog.hashtextextended(p_id::text,0));
 select * into d from public.icoor_studio_drafts where content_id=p_id;
 select * into c from public.icoor_content where id=p_id;
 if p_action='discard' then
 if d.updated_at is distinct from p_expected then raise exception 'Bozza modificata'; end if;
 delete from public.icoor_studio_drafts where content_id=p_id; return; end if;
 if p_action in ('archive','delete') then
 if c.id is null or c.path='/' then raise exception 'Homepage o contenuto inesistente'; end if;
 if d.content_id is not null then raise exception 'Scartare prima la bozza'; end if;
 if c.updated_at is distinct from p_expected then raise exception 'Contenuto modificato: ricaricare'; end if;
 insert into public.icoor_studio_history(content_id,snapshot,action,author) values(p_id,to_jsonb(c),p_action,auth.uid());
 if p_action='delete' then delete from public.icoor_content where id=p_id; else update public.icoor_content set status='draft' where id=p_id; end if;
 return; end if;
 if p_action<>'publish' or d.content_id is null or d.updated_at is distinct from p_expected or d.base_updated_at is distinct from c.updated_at then raise exception 'Bozza mancante o non aggiornata'; end if;
 n:=pg_catalog.jsonb_populate_record(null::public.icoor_content,d.snapshot);
 if c.id is not null then insert into public.icoor_studio_history(content_id,snapshot,action,author) values(p_id,to_jsonb(c),'previous',auth.uid()); end if;
 insert into public.icoor_content(id,path,kind,title,body,summary,parent_path,status,media_ids,nav_order,show_in_nav,seo_description,event_date,project_meta,presentation)
 values(p_id,n.path,n.kind,n.title,n.body,n.summary,n.parent_path,'published',n.media_ids,n.nav_order,n.show_in_nav,n.seo_description,n.event_date,n.project_meta,n.presentation)
 on conflict(id) do update set path=excluded.path,kind=excluded.kind,title=excluded.title,body=excluded.body,summary=excluded.summary,parent_path=excluded.parent_path,status='published',media_ids=excluded.media_ids,nav_order=excluded.nav_order,show_in_nav=excluded.show_in_nav,seo_description=excluded.seo_description,event_date=excluded.event_date,project_meta=excluded.project_meta,presentation=excluded.presentation;
 insert into public.icoor_studio_history(content_id,snapshot,action,author) select p_id,to_jsonb(x),'published',auth.uid() from public.icoor_content x where id=p_id;
 delete from public.icoor_studio_drafts where content_id=p_id;
end;$$;
create or replace function public.icoor_studio_staff() returns table(user_id uuid,email text,role text) language plpgsql security definer set search_path='' as $$
begin if not public.icoor_is_admin() then raise exception 'Accesso negato'; end if;
return query select s.user_id,u.email::text,s.role from public.icoor_staff s join auth.users u on u.id=s.user_id; end;$$;
create or replace function public.icoor_studio_set_role(p_email text,p_role text) returns void language plpgsql security definer set search_path='' as $$
declare target uuid;
begin
 if not public.icoor_is_admin() then raise exception 'Accesso negato'; end if;
 select id into target from auth.users where lower(email)=lower(trim(p_email));
 if target is null or target=auth.uid() then raise exception 'Account inesistente o proprio account'; end if;
 if p_role='remove' then delete from public.icoor_staff where user_id=target;
 elsif p_role in ('admin','editor') then insert into public.icoor_staff(user_id,role) values(target,p_role) on conflict(user_id) do update set role=excluded.role;
 else raise exception 'Ruolo non valido'; end if;
end;$$;
create or replace function public.icoor_studio_media_guard() returns trigger language plpgsql security definer set search_path='' as $$
begin
 if exists(select 1 from public.icoor_studio_drafts where snapshot->'media_ids' ? old.id::text) or exists(select 1 from public.icoor_studio_history where snapshot->'media_ids' ? old.id::text) then raise exception 'File utilizzato in bozze o cronologia'; end if;
 return old;
end;$$;
drop trigger if exists icoor_studio_media_guard on public.icoor_media;
create trigger icoor_studio_media_guard before delete on public.icoor_media for each row execute function public.icoor_studio_media_guard();
revoke all on function public.icoor_is_admin(),public.icoor_studio_save(uuid,jsonb,timestamptz,timestamptz),public.icoor_studio_publish(uuid,timestamptz,text),public.icoor_studio_staff(),public.icoor_studio_set_role(text,text) from public,anon;
grant execute on function public.icoor_is_admin(),public.icoor_studio_save(uuid,jsonb,timestamptz,timestamptz),public.icoor_studio_publish(uuid,timestamptz,text),public.icoor_studio_staff(),public.icoor_studio_set_role(text,text) to authenticated;
commit;
