CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA extensions;

DO $$
DECLARE
new_admin_id UUID := gen_random_uuid();
  admin_email TEXT := 'superadmin@kaizen.com';
  admin_password TEXT := 'KaizenAdmin123!';
BEGIN
DELETE FROM public.profiles WHERE id IN (SELECT id FROM auth.users WHERE email = admin_email);
DELETE FROM auth.identities WHERE user_id IN (SELECT id FROM auth.users WHERE email = admin_email);
DELETE FROM auth.users WHERE email = admin_email;

INSERT INTO auth.users (
    id,
    instance_id,
    aud,
    role,
    email,
    encrypted_password,
    email_confirmed_at,
    raw_app_meta_data,
    raw_user_meta_data,
    created_at,
    updated_at
) VALUES (
             new_admin_id,
             '00000000-0000-0000-0000-000000000000',
             'authenticated',
             'authenticated',
             admin_email,
             extensions.crypt(admin_password, extensions.gen_salt('bf', 10)), -- WAJIB COST 10
             NOW(),
             '{"provider": "email", "providers": ["email"]}'::jsonb,
             '{}'::jsonb,
             NOW(),
             NOW()
         );

INSERT INTO auth.identities (
    id,
    user_id,
    identity_data,
    provider,
    provider_id,
    last_sign_in_at,
    created_at,
    updated_at
) VALUES (
             new_admin_id,
             new_admin_id,
             format('{"sub":"%s","email":"%s"}', new_admin_id, admin_email)::jsonb,
             'email',
             admin_email,
             NOW(),
             NOW(),
             NOW()
         );

INSERT INTO public.profiles (id, full_name, role)
VALUES (
           new_admin_id,
           'Admin Kaizen',
           'admin'
       );
END $$;
