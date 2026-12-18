begin;
create table if not exists public.icoor_studio_drafts (content_id uuid primary key references public.icoor_content(id) on delete cascade, presentation jsonb not null, updated_at timestamptz not null default now());
create table if not exists public.icoor_studio_history (id uuid primary key default gen_random_uuid(), content_id uuid not null references public.icoor_content(id) on delete cascade, presentation jsonb not null, created_at timestamptz not null default now());
alter table public.icoor_studio_drafts enable row level security;
alter table public.icoor_studio_history enable row level security;
grant select,insert,update,delete on public.icoor_studio_drafts,public.icoor_studio_history to authenticated;
create policy studio_draft_staff on public.icoor_studio_drafts for all to authenticated using(public.icoor_can_edit()) with check(public.icoor_can_edit());
create policy studio_history_staff on public.icoor_studio_history for all to authenticated using(public.icoor_can_edit()) with check(public.icoor_can_edit());
create or replace function public.icoor_studio_publish(cid uuid, p jsonb, mids uuid[]) returns void language plpgsql security invoker set search_path='' as $$begin
 if not public.icoor_can_edit() then raise exception 'Forbidden'; end if;
 insert into public.icoor_studio_history(content_id,presentation) select id,presentation from public.icoor_content where id=cid;
 update public.icoor_content set presentation=p,media_ids=array(select distinct unnest(media_ids||mids)) where id=cid;
 delete from public.icoor_studio_drafts where content_id=cid;
end;$$;
revoke all on function public.icoor_studio_publish(uuid,jsonb,uuid[]) from public,anon;
grant execute on function public.icoor_studio_publish(uuid,jsonb,uuid[]) to authenticated;
commit;
