-- Controlli di configurazione; non modificano dati.
select kind,status,count(*) from public.icoor_content group by kind,status;
select count(*) as staff_count from public.icoor_staff;
select id,public,file_size_limit from storage.buckets where id='icoor-media';
select schemaname,tablename,policyname,roles,cmd from pg_policies where tablename in ('icoor_staff','icoor_media','icoor_content') or policyname like 'icoor_storage_%';
-- Verifica lettura anonima (eseguire in SQL Editor):
begin;
set local role anon;
select count(*) as visible_drafts from public.icoor_content where status='draft';
rollback;
