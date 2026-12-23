-- ICOOR v6, progetto ICOOR esistente dopo 08_portfolio.sql; nessun DROP TABLE.
BEGIN;
DO $$
BEGIN
 IF to_regclass('public.icoor_content') IS NULL OR to_regclass('public.icoor_staff') IS NULL OR to_regclass('public.icoor_media') IS NULL THEN
  RAISE EXCEPTION 'Questo non è lo schema ICOOR: verificare il progetto prima di procedere.';
 END IF;
 IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='icoor_content' AND column_name='project_meta') THEN
  RAISE EXCEPTION 'Completare prima la migrazione v5 corretta.';
 END IF;
END $$;
CREATE TABLE IF NOT EXISTS public.icoor_legacy_review (
 source_type text NOT NULL CHECK (source_type IN ('page','post','project','menu')),
 source_id text NOT NULL,
 source_path text NOT NULL DEFAULT '',
 suggested_path text NOT NULL DEFAULT '',
 title text NOT NULL,
 source_status text NOT NULL,
 body text NOT NULL DEFAULT '',
 summary text NOT NULL DEFAULT '',
 original_meta jsonb NOT NULL DEFAULT '{}'::jsonb,
 review_status text NOT NULL DEFAULT 'pending' CHECK (review_status IN ('pending','reviewed')),
 imported_at timestamptz NOT NULL DEFAULT now(),
 PRIMARY KEY (source_type,source_id)
);
CREATE TABLE IF NOT EXISTS public.icoor_legacy_media (
 wp_id text PRIMARY KEY, title text NOT NULL DEFAULT '', original_url text NOT NULL,
 relative_file text NOT NULL DEFAULT '', parent_wp_id text NOT NULL DEFAULT '',
 imported_media_id uuid REFERENCES public.icoor_media(id) ON DELETE SET NULL
);
ALTER TABLE public.icoor_legacy_review ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.icoor_legacy_media ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.icoor_legacy_review,public.icoor_legacy_media FROM public,anon,authenticated;
GRANT SELECT ON public.icoor_legacy_review,public.icoor_legacy_media TO authenticated;
GRANT UPDATE (review_status) ON public.icoor_legacy_review TO authenticated;
GRANT UPDATE (imported_media_id) ON public.icoor_legacy_media TO authenticated;
DROP POLICY IF EXISTS legacy_review_staff_select ON public.icoor_legacy_review;
DROP POLICY IF EXISTS legacy_review_staff_update ON public.icoor_legacy_review;
DROP POLICY IF EXISTS legacy_media_staff_select ON public.icoor_legacy_media;
DROP POLICY IF EXISTS legacy_media_staff_update ON public.icoor_legacy_media;
CREATE POLICY legacy_review_staff_select ON public.icoor_legacy_review FOR SELECT TO authenticated USING ((select public.icoor_can_edit()));
CREATE POLICY legacy_review_staff_update ON public.icoor_legacy_review FOR UPDATE TO authenticated USING ((select public.icoor_can_edit())) WITH CHECK ((select public.icoor_can_edit()));
CREATE POLICY legacy_media_staff_select ON public.icoor_legacy_media FOR SELECT TO authenticated USING ((select public.icoor_can_edit()));
CREATE POLICY legacy_media_staff_update ON public.icoor_legacy_media FOR UPDATE TO authenticated USING ((select public.icoor_can_edit())) WITH CHECK ((select public.icoor_can_edit()));

-- Riordino atomico degli elementi selezionati; non cambia né genitore né pubblicazione.
CREATE OR REPLACE FUNCTION public.icoor_reorder_menu(p_ids uuid[])
RETURNS void LANGUAGE plpgsql SECURITY INVOKER SET search_path=''
AS $$
BEGIN
 IF NOT public.icoor_can_edit() THEN RAISE EXCEPTION 'Permesso negato'; END IF;
 IF p_ids IS NULL OR cardinality(p_ids)<1 OR cardinality(p_ids)>1000 OR
    (SELECT count(DISTINCT x) FROM unnest(p_ids) AS u(x))<>cardinality(p_ids) THEN
   RAISE EXCEPTION 'Lista non valida'; END IF;
 IF (SELECT count(*) FROM public.icoor_content WHERE id=ANY(p_ids))<>cardinality(p_ids) THEN RAISE EXCEPTION 'Contenuto non trovato'; END IF;
 UPDATE public.icoor_content c SET nav_order=u.ord::integer*10
 FROM unnest(p_ids) WITH ORDINALITY AS u(id,ord) WHERE c.id=u.id;
END $$;
REVOKE ALL ON FUNCTION public.icoor_reorder_menu(uuid[]) FROM public,anon;
GRANT EXECUTE ON FUNCTION public.icoor_reorder_menu(uuid[]) TO authenticated;
COMMIT;
