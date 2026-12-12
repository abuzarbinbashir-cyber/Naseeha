-- =========================================================
-- Naseeha 005: Articles, 30-day course, daily check-in
-- Run after 001-004. Safe to run more than once.
-- =========================================================

-- 1) Daily check-in: add the "how close do you feel" score (1-5)
alter table public.daily_checkins
  add column if not exists connection_level int
  check (connection_level between 1 and 5);

-- 2) Course and lessons: draft switch + Urdu practical step
alter table public.courses
  add column if not exists is_published boolean not null default true;
alter table public.lessons
  add column if not exists is_published boolean not null default true,
  add column if not exists practical_action_ur text;

create unique index if not exists courses_title_unique
  on public.courses (title_en);
create unique index if not exists lessons_course_order_unique
  on public.lessons (course_id, order_number);

-- Only published courses and lessons are visible to users
drop policy if exists "Read courses" on public.courses;
drop policy if exists "Read published courses" on public.courses;
create policy "Read published courses" on public.courses
  for select to authenticated using (is_published = true);

drop policy if exists "Read lessons" on public.lessons;
drop policy if exists "Read published lessons" on public.lessons;
create policy "Read published lessons" on public.lessons
  for select to authenticated using (is_published = true);

-- 3) Lesson progress (which days each user has completed)
create table if not exists public.lesson_progress (
  user_id uuid not null references auth.users on delete cascade,
  lesson_id uuid not null references public.lessons on delete cascade,
  completed_at timestamptz not null default now(),
  primary key (user_id, lesson_id)
);

alter table public.lesson_progress enable row level security;

drop policy if exists "Users read own progress" on public.lesson_progress;
create policy "Users read own progress" on public.lesson_progress
  for select to authenticated using (auth.uid() = user_id);

drop policy if exists "Users add own progress" on public.lesson_progress;
create policy "Users add own progress" on public.lesson_progress
  for insert to authenticated with check (auth.uid() = user_id);

drop policy if exists "Users update own progress" on public.lesson_progress;
create policy "Users update own progress" on public.lesson_progress
  for update to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "Users remove own progress" on public.lesson_progress;
create policy "Users remove own progress" on public.lesson_progress
  for delete to authenticated using (auth.uid() = user_id);

-- 4) The 30-day course (practical steps only; lesson text and any Qur'an or
--    Hadith references are added later after scholar review)
insert into public.courses
  (title_en, title_ur, description_en, description_ur, level, total_lessons)
values
  ('30-Day Marriage Preparation Course',
   'تیس دن کا شادی کی تیاری کا کورس',
   'Small daily steps to prepare for married life.',
   'ازدواجی زندگی کی تیاری کے لیے روزانہ چھوٹے قدم۔',
   'beginner', 30)
on conflict (title_en) do nothing;

insert into public.lessons
  (course_id, order_number, title_en, title_ur, practical_action, practical_action_ur)
select c.id, v.n, v.t_en, v.t_ur, v.a_en, v.a_ur
from public.courses c
cross join (values
  (1, 'Welcome and your hopes', 'خوش آمدید اور آپ کی امیدیں',
      'Write three sentences about what you hope for in your future home.',
      'اپنے مستقبل کے گھر سے متعلق اپنی امیدوں پر تین جملے لکھیں۔'),
  (2, 'Clear intentions', 'نیت کی وضاحت',
      'Write down why you want to marry and what kind of home you hope to build.',
      'لکھیں کہ آپ شادی کیوں کرنا چاہتے ہیں اور کیسا گھر بنانے کی امید رکھتے ہیں۔'),
  (3, 'Knowing yourself', 'اپنے آپ کو جاننا',
      'List three strengths and three habits you would like to improve.',
      'اپنی تین خوبیاں اور تین عادات لکھیں جنہیں آپ بہتر بنانا چاہتے ہیں۔'),
  (4, 'The habit of listening', 'سننے کی عادت',
      'In one conversation today, listen for five minutes without interrupting.',
      'آج کسی ایک بات چیت میں پانچ منٹ بغیر ٹوکے غور سے سنیں۔'),
  (5, 'Speaking with kindness', 'نرمی سے بات کرنا',
      'Take one harsh sentence you have said and rewrite it kindly.',
      'اپنا کوئی سخت جملہ لیں اور اسے نرمی سے دوبارہ لکھیں۔'),
  (6, 'Roles and expectations', 'ذمہ داریاں اور توقعات',
      'List three expectations you have of married life and think how to share them calmly.',
      'ازدواجی زندگی سے اپنی تین توقعات لکھیں اور سوچیں کہ انہیں پُرسکون انداز میں کیسے بیان کریں گے۔'),
  (7, 'Gratitude', 'شکر گزاری',
      'Write three things you are grateful for in your family.',
      'اپنے خاندان کی تین باتیں لکھیں جن کے لیے آپ شکر گزار ہیں۔'),
  (8, 'Money basics', 'مالی معاملات کی بنیاد',
      'Write down your monthly income and main needs, somewhere only you can see.',
      'اپنی ماہانہ آمدنی اور اہم ضروریات ایسی جگہ لکھیں جو صرف آپ دیکھ سکیں۔'),
  (9, 'Planning a simple budget', 'سادہ بجٹ بنانا',
      'Draw up a simple one-month budget with needs, savings and giving.',
      'ضروریات، بچت اور صدقہ و خیرات کے ساتھ ایک ماہ کا سادہ بجٹ بنائیں۔'),
  (10, 'Family relationships', 'خاندانی تعلقات',
      'Call or visit a relative with kindness and note how it felt.',
      'کسی رشتہ دار کو نرمی کے ساتھ فون کریں یا ملیں اور اپنا احساس لکھیں۔'),
  (11, 'Respect and boundaries with in-laws', 'سسرال کے ساتھ احترام اور حدود',
      'Write two boundaries and how you would explain them politely.',
      'دو حدود لکھیں اور سوچیں کہ انہیں ادب سے کیسے سمجھائیں گے۔'),
  (12, 'Calming anger', 'غصے کو ٹھنڈا کرنا',
      'Next time you feel frustrated, take a ten-minute pause with slow breathing.',
      'اگلی بار جھنجھلاہٹ ہو تو دس منٹ کا وقفہ لیں اور آہستہ سانس لیں۔'),
  (13, 'Apologising and forgiving', 'معذرت اور معافی',
      'Write a sincere apology for something, even a small one, and think about sharing it.',
      'کسی بھی بات پر، چاہے چھوٹی ہو، خلوص بھری معذرت لکھیں اور اسے پہنچانے پر غور کریں۔'),
  (14, 'Patience in hard times', 'مشکل وقت میں صبر',
      'Recall a hard time and write what helped you get through it.',
      'کوئی مشکل وقت یاد کریں اور لکھیں کہ اسے گزارنے میں کس چیز نے مدد کی۔'),
  (15, 'Sharing home tasks', 'گھر کے کام بانٹنا',
      'List the household tasks you do well and those you would like help with.',
      'گھر کے وہ کام لکھیں جو آپ اچھی طرح کر سکتے ہیں اور وہ جن میں مدد چاہیں گے۔'),
  (16, 'Caring for health', 'صحت کا خیال',
      'Choose one health habit, such as sleep or a short walk, and keep it today.',
      'نیند یا مختصر چہل قدمی جیسی کوئی ایک صحت مند عادت چنیں اور آج اس پر عمل کریں۔'),
  (17, 'Mindful screen use', 'اسکرین کا باشعور استعمال',
      'Set aside one hour today without your phone for people or reflection.',
      'آج ایک گھنٹہ فون کے بغیر اپنوں یا غور و فکر کے لیے رکھیں۔'),
  (18, 'Privacy and trust', 'رازداری اور اعتماد',
      'Write what you would want kept private in marriage, and why.',
      'لکھیں کہ ازدواجی زندگی میں آپ کیا نجی رکھنا چاہیں گے اور کیوں۔'),
  (19, 'Showing appreciation', 'قدر دانی کا اظہار',
      'Thank someone sincerely today, in words or a small kind act.',
      'آج کسی کا خلوص سے شکریہ ادا کریں، الفاظ یا کسی چھوٹے نیک عمل سے۔'),
  (20, 'Repairing after an argument', 'جھگڑے کے بعد صلح',
      'Write a three-step plan for making peace: pause, listen, make amends.',
      'صلح کے لیے تین قدم لکھیں: وقفہ، سننا، اور اصلاح۔'),
  (21, 'Deciding together', 'مل کر فیصلہ کرنا',
      'Make one small decision with someone by hearing both views first.',
      'کسی کے ساتھ ایک چھوٹا فیصلہ پہلے دونوں رائے سن کر کرنے کی مشق کریں۔'),
  (22, 'Hopes for children', 'اولاد کے بارے میں امیدیں',
      'Write three values you hope to teach children.',
      'وہ تین اقدار لکھیں جو آپ بچوں کو سکھانا چاہتے ہیں۔'),
  (23, 'Family time', 'خاندان کے ساتھ وقت',
      'Plan one simple regular activity for family time, such as a shared meal.',
      'خاندانی وقت کے لیے ایک سادہ باقاعدہ سرگرمی طے کریں، جیسے مل کر کھانا۔'),
  (24, 'Different customs and cultures', 'مختلف رسم و رواج',
      'List two customs from your family and think how you would respect those of another family.',
      'اپنے خاندان کے دو رواج لکھیں اور سوچیں کہ دوسرے خاندان کے رواج کا احترام کیسے کریں گے۔'),
  (25, 'Knowing when to ask for help', 'مدد کب مانگیں',
      'Write the names of two or three trusted people or professionals you could turn to.',
      'دو یا تین قابلِ اعتماد افراد یا ماہرین کے نام لکھیں جن سے آپ مدد لے سکیں۔'),
  (26, 'Safety and respect', 'تحفظ اور احترام',
      'Save the numbers of local emergency services and one trusted person, and learn the signs of unsafe behaviour.',
      'مقامی ہنگامی خدمات اور کسی قابلِ اعتماد شخص کے نمبر محفوظ کریں اور غیر محفوظ رویے کی علامات جانیں۔'),
  (27, 'Shared routines of faith', 'دینی معمولات میں شراکت',
      'Think of one faith routine you would like to share at home and how to invite it kindly.',
      'کوئی ایک دینی معمول سوچیں جو آپ گھر میں مل کر اپنانا چاہیں اور اس کی دعوت نرمی سے کیسے دیں گے۔'),
  (28, 'Planning the first year', 'پہلے سال کی منصوبہ بندی',
      'Write three goals for the first year of marriage.',
      'شادی کے پہلے سال کے تین مقاصد لکھیں۔'),
  (29, 'Looking back', 'جائزہ',
      'Review your notes from this course and mark what to keep working on.',
      'اس کورس کے اپنے نوٹس دیکھیں اور وہ باتیں نشان زد کریں جن پر مزید کام کرنا ہے۔'),
  (30, 'Moving forward', 'آگے کا سفر',
      'Write a short letter to your future self about the home you hope to build.',
      'اپنے مستقبل کے آپ کے نام مختصر خط لکھیں کہ آپ کیسا گھر بنانے کی امید رکھتے ہیں۔')
) as v(n, t_en, t_ur, a_en, a_ur)
where c.title_en = '30-Day Marriage Preparation Course'
on conflict (course_id, order_number) do nothing;

-- =========================================================
-- ARTICLES: add them in Supabase (Table Editor > articles > Insert row).
-- Users only see an article when scholar_review_status = 'approved'.
-- Example (do NOT run as is):
--
-- insert into public.articles
--   (category, title_en, title_ur, summary_en, summary_ur,
--    content_en, content_ur, quran_reference, hadith_reference,
--    scholar_review_status)
-- values
--   ('Communication', 'EXAMPLE title', 'مثال عنوان',
--    'Short summary.', 'مختصر خلاصہ۔',
--    E'First paragraph.\n\nSecond paragraph.', E'پہلا پیراگراف۔\n\nدوسرا پیراگراف۔',
--    null, null, 'approved');
-- =========================================================