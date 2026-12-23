-- Verifica non distruttiva dopo schema e SQL dati.
SELECT source_type,source_status,count(*) FROM public.icoor_legacy_review GROUP BY source_type,source_status ORDER BY 1,2;
SELECT count(*) AS media_censiti,count(imported_media_id) AS media_importati FROM public.icoor_legacy_media;
SELECT count(*) AS progetti_con_metadati_storici FROM public.icoor_content WHERE kind='project' AND project_meta ? 'legacy';
SELECT tablename,rowsecurity FROM pg_tables WHERE schemaname='public' AND tablename IN ('icoor_content','icoor_media','icoor_legacy_review','icoor_legacy_media');
SELECT grantee,table_name,privilege_type FROM information_schema.role_table_grants WHERE grantee IN ('anon','authenticated') AND table_name IN ('icoor_legacy_review','icoor_legacy_media') ORDER BY 1,2,3;
SELECT path,status,title FROM public.icoor_content WHERE path IN ('/','/european-projects','/nous','/hologistics','/roads4all','/zevup','/prospects-5-0','/diversify-ccam','/automotif','/wibicharge','/sensei') ORDER BY path;

SELECT grantee,table_name,column_name,privilege_type FROM information_schema.column_privileges WHERE grantee IN ('anon','authenticated') AND table_name IN ('icoor_legacy_review','icoor_legacy_media') AND privilege_type='UPDATE' ORDER BY 1,2,3;
