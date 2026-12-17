-- Read only. Check actual database; results must be reviewed, not assumed.
SELECT count(*) AS project_total, count(*) FILTER (WHERE status='published') AS published,
 count(*) FILTER (WHERE status='draft') AS drafts, count(*) FILTER (WHERE btrim(summary)='') AS missing_summary
FROM public.icoor_content WHERE kind='project';
SELECT path,title,status,project_meta->>'grant_agreement' AS grant_agreement,project_meta->>'start_date' AS start_date,project_meta->>'end_date' AS end_date,project_meta->>'verification' AS verification FROM public.icoor_content WHERE kind='project' ORDER BY title;
SELECT regexp_replace(lower(coalesce(nullif(project_meta->>'acronym',''),title)),'[^a-z0-9]','','g') AS normalized_acronym,count(*) FROM public.icoor_content WHERE kind='project' GROUP BY 1 HAVING count(*)>1;
SELECT project_meta->>'grant_agreement' AS grant_agreement,count(*) FROM public.icoor_content WHERE kind='project' AND nullif(project_meta->>'grant_agreement','') IS NOT NULL GROUP BY 1 HAVING count(*)>1;
BEGIN;
SET LOCAL ROLE anon;
SELECT count(*) AS public_projects FROM public.icoor_content WHERE kind='project';
SELECT count(*) AS exposed_drafts FROM public.icoor_content WHERE status='draft';
ROLLBACK;
