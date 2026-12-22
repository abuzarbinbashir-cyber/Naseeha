-- =========================================================
-- Naseeha 007: emergency contacts (editable from the Admin panel)
-- Run after 006. Safe to run more than once.
-- =========================================================

create table if not exists public.emergency_contacts (
  id uuid primary key default gen_random_uuid(),
  country_code text not null default 'PK',
  category text not null default 'emergency'
    check (category in ('emergency','women_safety','child','mental_health','legal','cyber','counseling')),
  name_en text not null,
  name_ur text not null,
  phone text not null,
  description_en text,
  description_ur text,
  sort_order int not null default 0,
  is_published boolean not null default true,
  created_at timestamptz not null default now()
);

create unique index if not exists emergency_contacts_country_phone_unique
  on public.emergency_contacts (country_code, phone);

alter table public.emergency_contacts enable row level security;

drop policy if exists "Read published emergency contacts" on public.emergency_contacts;
create policy "Read published emergency contacts" on public.emergency_contacts
  for select to authenticated using (is_published = true);

drop policy if exists "Admin manages emergency contacts" on public.emergency_contacts;
create policy "Admin manages emergency contacts" on public.emergency_contacts
  for all to authenticated
  using ((auth.jwt() -> 'app_metadata' ->> 'role') = 'admin')
  with check ((auth.jwt() -> 'app_metadata' ->> 'role') = 'admin');

-- Pakistan numbers (each one was checked against more than one public source).
-- Please re-check them yourself before launch. You can edit them any time
-- in the Admin panel.
insert into public.emergency_contacts
  (country_code, category, name_en, name_ur, phone, description_en, description_ur, sort_order)
values
  ('PK', 'emergency', 'Police', 'پولیس', '15',
   'For immediate danger or a crime in progress.',
   'فوری خطرے یا جرم کی صورت میں۔', 1),
  ('PK', 'emergency', 'Rescue 1122', 'ریسکیو 1122', '1122',
   'Ambulance, fire and rescue. Available in many cities, but not everywhere.',
   'ایمبولینس، آگ اور ریسکیو۔ کئی شہروں میں دستیاب، ہر جگہ نہیں۔', 2),
  ('PK', 'emergency', 'Edhi Ambulance', 'ایدھی ایمبولینس', '115',
   'Ambulance service.',
   'ایمبولینس کی خدمت۔', 3),
  ('PK', 'child', 'Child Protection Helpline', 'بچوں کے تحفظ کی ہیلپ لائن', '1121',
   'For concerns about the safety of a child.',
   'کسی بچے کے تحفظ سے متعلق مدد کے لیے۔', 10),
  ('PK', 'cyber', 'FIA Cyber Crime Helpline', 'ایف آئی اے سائبر کرائم ہیلپ لائن', '1991',
   'Report online blackmail, threats or harassment.',
   'آن لائن بلیک میلنگ، دھمکی یا ہراسانی کی رپورٹ کے لیے۔', 20),
  ('PK', 'cyber', 'Cyber Harassment Helpline (Digital Rights Foundation)', 'سائبر ہراسانی ہیلپ لائن (ڈیجیٹل رائٹس فاؤنڈیشن)', '0800 39393',
   'Support for online harassment. Office hours only.',
   'آن لائن ہراسانی میں مدد۔ صرف دفتری اوقات۔', 21),
  ('PK', 'counseling', 'Rozan Helpline', 'روزن ہیلپ لائن', '0800 22444',
   'Counselling support.',
   'مشاورت اور مدد۔', 30)
on conflict (country_code, phone) do nothing;

-- =========================================================
-- HOW TO MAKE SOMEONE AN ADMIN (run once, replace the email):
--
-- update auth.users
-- set raw_app_meta_data = coalesce(raw_app_meta_data, '{}'::jsonb)
--                         || '{"role":"admin"}'::jsonb
-- where email = 'YOUR-EMAIL@example.com';
--
-- Then sign out of the app and sign in again.
-- =========================================================