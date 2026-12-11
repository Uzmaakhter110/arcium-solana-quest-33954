DROP POLICY IF EXISTS "Markets are viewable by everyone" ON public.markets;
CREATE POLICY "Signed-in users can view active markets"
ON public.markets
FOR SELECT
TO authenticated
USING (status = 'Active');