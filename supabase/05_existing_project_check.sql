-- Safe for an existing ICOOR project. Read-only; no schema or data changes.
BEGIN;
SET LOCAL ROLE anon;
SELECT path,title,status FROM public.icoor_content WHERE path='/';
SELECT count(*) AS public_pages FROM public.icoor_content WHERE status='published';
ROLLBACK;
