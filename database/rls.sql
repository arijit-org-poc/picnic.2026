ALTER TABLE public."picnic_TCS" ENABLE ROW LEVEL SECURITY;
ALTER TABLE public."picnic_TCS_root" ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.notes ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.cashbook_picnic_2026 ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "public_read_picnic_tcs" ON public."picnic_TCS";
DROP POLICY IF EXISTS "public_insert_picnic_tcs" ON public."picnic_TCS";
DROP POLICY IF EXISTS "public_update_picnic_tcs" ON public."picnic_TCS";
DROP POLICY IF EXISTS "admin_all_picnic_tcs" ON public."picnic_TCS";

CREATE POLICY "public_read_picnic_tcs"
ON public."picnic_TCS"
FOR SELECT
TO anon, authenticated
USING (true);

CREATE POLICY "public_insert_picnic_tcs"
ON public."picnic_TCS"
FOR INSERT
TO anon, authenticated
WITH CHECK (
    char_length(trim(name)) BETWEEN 1 AND 100
    AND head_count > 0
);

CREATE POLICY "admin_all_picnic_tcs"
ON public."picnic_TCS"
FOR ALL
TO authenticated
USING (true)
WITH CHECK (true);

DROP POLICY IF EXISTS "public_read_picnic_root" ON public."picnic_TCS_root";
DROP POLICY IF EXISTS "admin_all_picnic_root" ON public."picnic_TCS_root";

CREATE POLICY "public_read_picnic_root"
ON public."picnic_TCS_root"
FOR SELECT
TO anon, authenticated
USING (true);

CREATE POLICY "admin_all_picnic_root"
ON public."picnic_TCS_root"
FOR ALL
TO authenticated
USING (true)
WITH CHECK (true);

DROP POLICY IF EXISTS "public_read_public_notes" ON public.notes;
DROP POLICY IF EXISTS "admin_all_notes" ON public.notes;

CREATE POLICY "public_read_public_notes"
ON public.notes
FOR SELECT
TO anon
USING (title IN ('Notifications', 'UI_Enabler', 'Route_Plan', 'Bus_Assignments', 'Bus_Details', 'Bus_Assignments_Data'));

CREATE POLICY "admin_all_notes"
ON public.notes
FOR ALL
TO authenticated
USING (true)
WITH CHECK (true);

DROP POLICY IF EXISTS "public_read_cashbook" ON public.cashbook_picnic_2026;
DROP POLICY IF EXISTS "admin_all_cashbook" ON public.cashbook_picnic_2026;

CREATE POLICY "public_read_cashbook"
ON public.cashbook_picnic_2026
FOR SELECT
TO anon, authenticated
USING (true);

CREATE POLICY "admin_all_cashbook"
ON public.cashbook_picnic_2026
FOR ALL
TO authenticated
USING (true)
WITH CHECK (true);