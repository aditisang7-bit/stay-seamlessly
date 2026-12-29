DROP POLICY "Profiles are viewable by everyone" ON public.profiles;

CREATE POLICY "Users can view own profile"
ON public.profiles
FOR SELECT
TO authenticated
USING ((select auth.uid()) = user_id);

CREATE VIEW public.public_seller_profiles
WITH (security_barrier = true)
AS
SELECT DISTINCT ON (p.seller_id)
  p.seller_id AS user_id,
  pr.name,
  pr.avatar_url,
  pr.created_at
FROM public.properties AS p
JOIN public.profiles AS pr ON pr.user_id = p.seller_id
WHERE p.verification_status = 'approved'
ORDER BY p.seller_id, pr.created_at DESC;

GRANT SELECT ON public.public_seller_profiles TO anon, authenticated, service_role;