-- =========================================================
-- Naseeha 003: Quran (full + 30 paras) and book library
-- (Hadith books + "Read before marriage" books)
-- Includes the Hadith book list. Safe to run more than once.
-- =========================================================

-- 1) Quran: one row for the full Quran and one row per para
create table if not exists public.quran_items (
  id uuid primary key default gen_random_uuid(),
  item_type text not null check (item_type in ('full', 'para')),
  para_number int unique check (para_number between 1 and 30),
  name_ar text,
  name_en text,
  file_url text,                       -- link to the PDF/page (add later)
  sort_order int not null unique,      -- 0 = full Quran, 1..30 = paras
  is_published boolean not null default true,
  created_at timestamptz not null default now()
);

-- 2) Library books for the Hadith and Read-before-marriage sections
create table if not exists public.library_books (
  id uuid primary key default gen_random_uuid(),
  section text not null check (section in ('hadith', 'read_before_marriage')),
  title_en text not null,
  title_ur text not null,
  author_en text,
  author_ur text,
  description_en text,
  description_ur text,
  cover_url text,                      -- optional cover image link
  file_url text,                       -- link to the PDF/page (add later)
  sort_order int not null default 0,
  is_published boolean not null default true,
  created_at timestamptz not null default now()
);

create index if not exists library_books_section_idx
  on public.library_books (section, sort_order);

create unique index if not exists library_books_section_title_unique
  on public.library_books (section, title_en);

-- 3) Security: signed-in users can read published items; only admins change them
alter table public.quran_items enable row level security;
alter table public.library_books enable row level security;

drop policy if exists "Read published quran items" on public.quran_items;
create policy "Read published quran items" on public.quran_items
  for select to authenticated using (is_published = true);

drop policy if exists "Admin manages quran items" on public.quran_items;
create policy "Admin manages quran items" on public.quran_items
  for all to authenticated
  using ((auth.jwt() -> 'app_metadata' ->> 'role') = 'admin')
  with check ((auth.jwt() -> 'app_metadata' ->> 'role') = 'admin');

drop policy if exists "Read published library books" on public.library_books;
create policy "Read published library books" on public.library_books
  for select to authenticated using (is_published = true);

drop policy if exists "Admin manages library books" on public.library_books;
create policy "Admin manages library books" on public.library_books
  for all to authenticated
  using ((auth.jwt() -> 'app_metadata' ->> 'role') = 'admin')
  with check ((auth.jwt() -> 'app_metadata' ->> 'role') = 'admin');

-- 4) Seed the Quran list (names only; file links are added later)
insert into public.quran_items
  (item_type, para_number, name_ar, name_en, sort_order)
values
  ('full', null, 'القرآن الكريم', 'Full Quran', 0),
  ('para', 1,  'الم', 'Alif Lam Meem', 1),
  ('para', 2,  'سيقول', 'Sayaqool', 2),
  ('para', 3,  'تلك الرسل', 'Tilkal Rusul', 3),
  ('para', 4,  'لن تنالوا', 'Lan Tanaloo', 4),
  ('para', 5,  'والمحصنات', 'Wal Muhsanat', 5),
  ('para', 6,  'لا يحب الله', 'La Yuhibbullah', 6),
  ('para', 7,  'وإذا سمعوا', 'Wa Iza Samiu', 7),
  ('para', 8,  'ولو أننا', 'Wa Lau Annana', 8),
  ('para', 9,  'قال الملأ', 'Qalal Mala’u', 9),
  ('para', 10, 'واعلموا', 'Wa A’lamu', 10),
  ('para', 11, 'يعتذرون', 'Ya’taziroon', 11),
  ('para', 12, 'وما من دابة', 'Wa Ma Min Dabbah', 12),
  ('para', 13, 'وما أبرئ', 'Wa Ma Ubarri’u', 13),
  ('para', 14, 'ربما', 'Rubama', 14),
  ('para', 15, 'سبحان الذي', 'Subhanallazi', 15),
  ('para', 16, 'قال ألم', 'Qala Alam', 16),
  ('para', 17, 'اقترب', 'Iqtaraba', 17),
  ('para', 18, 'قد أفلح', 'Qad Aflaha', 18),
  ('para', 19, 'وقال الذين', 'Wa Qalallazina', 19),
  ('para', 20, 'أمن خلق', 'A’man Khalaqa', 20),
  ('para', 21, 'اتل ما أوحي', 'Utlu Ma Uhiya', 21),
  ('para', 22, 'ومن يقنت', 'Wa Man Yaqnut', 22),
  ('para', 23, 'ومالي', 'Wa Mali', 23),
  ('para', 24, 'فمن أظلم', 'Faman Azlamu', 24),
  ('para', 25, 'إليه يرد', 'Ilaihi Yuraddu', 25),
  ('para', 26, 'حم', 'Ha Meem', 26),
  ('para', 27, 'قال فما خطبكم', 'Qala Fama Khatbukum', 27),
  ('para', 28, 'قد سمع الله', 'Qad Sami Allah', 28),
  ('para', 29, 'تبارك الذي', 'Tabarakallazi', 29),
  ('para', 30, 'عم', 'Amma', 30)
on conflict (sort_order) do nothing;

-- 5) Seed the Hadith books list
insert into public.library_books
  (section, title_en, title_ur, author_en, author_ur, description_en, description_ur, sort_order)
values
('hadith', 'Sahih al-Bukhari', 'صحیح بخاری',
 'Imam Muhammad ibn Ismail al-Bukhari', 'امام محمد بن اسماعیل بخاریؒ',
 'One of the six major Hadith collections (Kutub al-Sittah), compiled by Imam al-Bukhari. Scholars widely regard it among the most authentic Hadith collections.',
 'حدیث کی چھ بڑی کتابوں (صحاحِ ستہ) میں سے ایک، جسے امام بخاریؒ نے مرتب کیا۔ علماء اسے احادیث کی مستند ترین کتابوں میں شمار کرتے ہیں۔', 1),

('hadith', 'Sahih Muslim', 'صحیح مسلم',
 'Imam Muslim ibn al-Hajjaj', 'امام مسلم بن حجاجؒ',
 'One of the six major Hadith collections, compiled by Imam Muslim. It is widely regarded, together with Sahih al-Bukhari, among the most authentic collections.',
 'حدیث کی چھ بڑی کتابوں میں سے ایک، جسے امام مسلمؒ نے مرتب کیا۔ صحیح بخاری کے ساتھ اسے مستند ترین مجموعوں میں شمار کیا جاتا ہے۔', 2),

('hadith', 'Sunan Abi Dawud', 'سنن ابی داؤد',
 'Imam Abu Dawud as-Sijistani', 'امام ابو داؤد سجستانیؒ',
 'One of the six major Hadith collections, compiled by Imam Abu Dawud. It is known for its focus on Hadith about rulings and everyday practice.',
 'حدیث کی چھ بڑی کتابوں میں سے ایک، جسے امام ابو داؤدؒ نے مرتب کیا۔ اس میں خاص طور پر احکام اور روزمرہ عمل سے متعلق احادیث ہیں۔', 3),

('hadith', 'Jami at-Tirmidhi', 'جامع ترمذی',
 'Imam Muhammad ibn Isa at-Tirmidhi', 'امام محمد بن عیسیٰ ترمذیؒ',
 'One of the six major Hadith collections, compiled by Imam at-Tirmidhi. It is known for noting the grade of many Hadith and the views of scholars.',
 'حدیث کی چھ بڑی کتابوں میں سے ایک، جسے امام ترمذیؒ نے مرتب کیا۔ اس میں کئی احادیث کا درجہ اور علماء کی آراء بھی بیان ہوئی ہیں۔', 4),

('hadith', 'Sunan an-Nasa’i', 'سنن نسائی',
 'Imam Ahmad ibn Shu’ayb an-Nasa’i', 'امام احمد بن شعیب نسائیؒ',
 'One of the six major Hadith collections, compiled by Imam an-Nasa’i. It is known for its careful standards in choosing narrators.',
 'حدیث کی چھ بڑی کتابوں میں سے ایک، جسے امام نسائیؒ نے مرتب کیا۔ راویوں کے انتخاب میں اس کا معیار سخت سمجھا جاتا ہے۔', 5),

('hadith', 'Sunan Ibn Majah', 'سنن ابن ماجہ',
 'Imam Ibn Majah al-Qazwini', 'امام ابن ماجہ قزوینیؒ',
 'One of the six major Hadith collections, compiled by Imam Ibn Majah.',
 'حدیث کی چھ بڑی کتابوں میں سے ایک، جسے امام ابن ماجہؒ نے مرتب کیا۔', 6),

('hadith', 'Muwatta Imam Malik', 'موطا امام مالک',
 'Imam Malik ibn Anas', 'امام مالک بن انسؒ',
 'One of the earliest surviving Hadith collections, compiled by Imam Malik. It combines Hadith with the practice of the people of Madinah.',
 'حدیث کے قدیم ترین دستیاب مجموعوں میں سے ایک، جسے امام مالکؒ نے مرتب کیا۔ اس میں احادیث کے ساتھ اہلِ مدینہ کا عمل بھی بیان ہے۔', 7),

('hadith', 'Musnad Ahmad', 'مسند احمد',
 'Imam Ahmad ibn Hanbal', 'امام احمد بن حنبلؒ',
 'A very large Hadith collection compiled by Imam Ahmad ibn Hanbal, arranged by the Companion who narrated each Hadith.',
 'امام احمد بن حنبلؒ کا مرتب کردہ احادیث کا بہت بڑا مجموعہ، جو ہر حدیث کے صحابی راوی کے مطابق ترتیب دیا گیا ہے۔', 8),

('hadith', 'Sunan ad-Darimi', 'سنن دارمی',
 'Imam Abdullah ad-Darimi', 'امام عبداللہ دارمیؒ',
 'A Hadith collection compiled by Imam ad-Darimi.',
 'امام دارمیؒ کا مرتب کردہ احادیث کا مجموعہ۔', 9),

('hadith', 'Riyad as-Salihin', 'ریاض الصالحین',
 'Imam Yahya ibn Sharaf an-Nawawi', 'امام یحییٰ بن شرف نوویؒ',
 'A popular collection of Hadith on character, worship and daily conduct, compiled by Imam an-Nawawi.',
 'امام نوویؒ کی مرتب کردہ مقبول کتاب، جس میں اخلاق، عبادت اور روزمرہ زندگی سے متعلق احادیث جمع ہیں۔', 10),

('hadith', 'Forty Hadith of Imam an-Nawawi', 'اربعین نووی',
 'Imam Yahya ibn Sharaf an-Nawawi', 'امام یحییٰ بن شرف نوویؒ',
 'A short collection of foundational Hadith, commonly called the Forty Hadith, compiled by Imam an-Nawawi.',
 'بنیادی احادیث کا مختصر مجموعہ، جو اربعین نووی کے نام سے معروف ہے اور امام نوویؒ نے مرتب کیا۔', 11),

('hadith', 'Al-Adab al-Mufrad', 'الادب المفرد',
 'Imam Muhammad ibn Ismail al-Bukhari', 'امام محمد بن اسماعیل بخاریؒ',
 'A collection of Hadith on manners and good character, compiled by Imam al-Bukhari.',
 'اخلاق اور آدابِ زندگی سے متعلق احادیث کا مجموعہ، جسے امام بخاریؒ نے مرتب کیا۔', 12),

('hadith', 'Bulugh al-Maram', 'بلوغ المرام',
 'Ibn Hajar al-Asqalani', 'حافظ ابن حجر عسقلانیؒ',
 'A concise collection of Hadith on rulings, compiled by Ibn Hajar al-Asqalani.',
 'احکام سے متعلق احادیث کا مختصر مجموعہ، جسے حافظ ابن حجر عسقلانیؒ نے مرتب کیا۔', 13),

('hadith', 'Mishkat al-Masabih', 'مشکوٰۃ المصابیح',
 'Waliyuddin al-Khatib at-Tabrizi', 'ولی الدین خطیب تبریزیؒ',
 'A widely studied collection of Hadith gathered from earlier books, compiled by al-Khatib at-Tabrizi.',
 'پہلی کتابوں سے جمع کی گئی احادیث کا وسیع پڑھا جانے والا مجموعہ، جسے خطیب تبریزیؒ نے مرتب کیا۔', 14)

on conflict (section, title_en) do nothing;

-- 6) Seed the "Read before marriage" books
insert into public.library_books
  (section, title_en, title_ur, author_en, author_ur, description_en, description_ur, sort_order)
values
('read_before_marriage', 'Kitaabun Nikah', 'کتاب النکاح',
 'Maulana Muhammad Ebrahim Palanpuri', 'مولانا محمد ابراہیم پالنپوری',
 'A guide for prospective spouses on matters of marriage, from puberty to raising children, in the light of the Qur’an and Hadith. This is the English version of the Urdu book Tuhfatun Nikah, published by Idara Impex.',
 'نکاح سے متعلق رہنمائی کی کتاب، جس میں بلوغت سے لے کر بچوں کی تربیت تک کے معاملات قرآن و حدیث کی روشنی میں بیان ہوئے ہیں۔ یہ اردو کتاب تحفۃ النکاح کا انگریزی ترجمہ ہے۔', 1),

('read_before_marriage', 'Khushgawar Izdawaji Talluqat', 'خوشگوار ازدواجی تعلقات',
 'Maulana Muhammad Jarjis Karimi', 'مولانا محمد جرجیس کریمی',
 'An Urdu book on marital relationships between husband and wife.',
 'میاں بیوی کے ازدواجی تعلقات کے موضوع پر اردو کتاب۔', 2),

('read_before_marriage', 'Misali Izdawaji Zindagi ke Sunehri Usool', 'مثالی ازدواجی زندگی کے سنہری اصول',
 'Hazrat Maulana Peer Zulfiqar Ahmad Naqshbandi', 'حضرت مولانا پیر ذوالفقار احمد نقشبندی',
 'An Urdu book on the golden principles of an ideal married life.',
 'مثالی ازدواجی زندگی کے سنہری اصولوں پر اردو کتاب۔', 3),

('read_before_marriage', 'Kitab-ut-Talaq', 'کتاب الطلاق',
 'Mufti Syed Mukhtaruddin Shah', 'مفتی سید مختار الدین شاہ',
 'An Urdu book explaining the rulings related to divorce (talaq) in Islam.',
 'اسلام میں طلاق سے متعلق مسائل اور احکام پر اردو کتاب۔', 4)

on conflict (section, title_en) do nothing;