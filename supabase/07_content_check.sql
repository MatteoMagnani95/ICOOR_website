-- Read-only verification after 06_site_content.sql.
SELECT kind, count(*) AS records, count(*) FILTER (WHERE status='published') AS published FROM public.icoor_content GROUP BY kind ORDER BY kind;
SELECT path,title,status,show_in_nav,parent_path FROM public.icoor_content WHERE path IN ('/','/who-we-are-giusto','/members-2','/what-we-do','/european-projects','/news-events','/transparency-in-administration') ORDER BY nav_order;
SELECT count(*) AS categories FROM public.icoor_content WHERE parent_path='/transparency-in-administration';
