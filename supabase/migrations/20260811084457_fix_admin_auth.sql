CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA extensions;

DO $$
DECLARE
admin_id_1 UUID := gen_random_uuid();
  email_1 TEXT := 'admin@kaizen.com';

  admin_id_2 UUID := gen_random_uuid();
  email_2 TEXT := 'superadmin@kaizen.com';

  pass_hash TEXT := extensions.crypt('KaizenAdmin123!', extensions.gen_salt('bf', 10));
BEGIN
DELETE FROM public.profiles WHERE id IN (SELECT id FROM auth.users WHERE email IN (email_1, email_2));
DELETE FROM auth.identities WHERE user_id IN (SELECT id FROM auth.users WHERE email IN (email_1, email_2));
DELETE FROM auth.users WHERE email IN (email_1, email_2);

INSERT INTO auth.users (
    id, instance_id, aud, role, email, encrypted_password,
    email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user
) VALUES (
             admin_id_1, '00000000-0000-0000-0000-000000000000',
             'authenticated', 'authenticated', email_1, pass_hash,
             NOW(), '{"provider": "email", "providers": ["email"]}'::jsonb, '{}'::jsonb,
             NOW(), NOW(), FALSE
         );

INSERT INTO auth.identities (
    id, user_id, identity_data, provider, provider_id,
    last_sign_in_at, created_at, updated_at
) VALUES (
             admin_id_1, admin_id_1,
             format('{"sub":"%s","email":"%s","email_verified":true}', admin_id_1, email_1)::jsonb,
             'email',
             admin_id_1::text,
             NOW(), NOW(), NOW()
         );

INSERT INTO public.profiles (id, full_name, role)
VALUES (admin_id_1, 'Admin Kaizen', 'admin');

INSERT INTO auth.users (
    id, instance_id, aud, role, email, encrypted_password,
    email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user
) VALUES (
             admin_id_2, '00000000-0000-0000-0000-000000000000',
             'authenticated', 'authenticated', email_2, pass_hash,
             NOW(), '{"provider": "email", "providers": ["email"]}'::jsonb, '{}'::jsonb,
             NOW(), NOW(), FALSE
         );

INSERT INTO auth.identities (
    id, user_id, identity_data, provider, provider_id,
    last_sign_in_at, created_at, updated_at
) VALUES (
             admin_id_2, admin_id_2,
             format('{"sub":"%s","email":"%s","email_verified":true}', admin_id_2, email_2)::jsonb,
             'email',
             admin_id_2::text,
             NOW(), NOW(), NOW()
         );

INSERT INTO public.profiles (id, full_name, role)
VALUES (admin_id_2, 'Super Admin Kaizen', 'admin');

END $$;