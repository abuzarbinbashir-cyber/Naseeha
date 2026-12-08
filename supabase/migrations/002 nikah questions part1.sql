-- =========================================================
-- Naseeha 002: question columns + readiness questions, part 1 (Q1-Q10)
-- Categories in this part: deen_character (1-5), family (6-10)
-- Safe to run more than once (questions are skipped if sort_order exists).
-- =========================================================

-- 1) Extra columns the app needs
alter table public.questions
  add column if not exists sort_order int,
  add column if not exists why_it_matters_en text,
  add column if not exists why_it_matters_ur text,
  add column if not exists follow_up_prompt_ur text;
-- (follow_up_prompt already exists and holds the English prompt)

create unique index if not exists questions_sort_order_unique
  on public.questions (sort_order);

-- 2) Questions
-- options format: [{"id":"a","en":"...","ur":"..."}, ...]
-- The app saves only the id (a/b/c/d), so answers survive a language change.
insert into public.questions
  (category, sort_order, question_en, question_ur, options,
   why_it_matters_en, why_it_matters_ur, follow_up_prompt, follow_up_prompt_ur)
values

-- ---------- Faith and character ----------
('deen_character', 1,
 'How do you hope faith will be part of everyday life in your home?',
 'آپ چاہتے ہیں کہ آپ کے گھر کی روزمرہ زندگی میں دین کس طرح شامل ہو؟',
 '[
   {"id":"a","en":"Praying and worshipping together as much as possible","ur":"جہاں تک ممکن ہو نماز اور عبادت مل کر ادا کرنا"},
   {"id":"b","en":"Each person worships personally, with shared moments on special occasions","ur":"ہر فرد اپنی عبادت خود کرے، اور خاص مواقع پر مل کر کریں"},
   {"id":"c","en":"Learning together slowly, at a pace that feels comfortable","ur":"آرام دہ رفتار سے آہستہ آہستہ مل کر سیکھنا"},
   {"id":"d","en":"Still thinking about this, and it feels better to talk it through together","ur":"ابھی اس بارے میں سوچ بچار جاری ہے اور مل کر بات کرنا بہتر لگتا ہے"}
 ]'::jsonb,
 'Shared expectations about faith in daily life shape routines, celebrations and how you support each other.',
 'روزمرہ زندگی میں دین کے بارے میں مشترکہ توقعات معمولات، تقریبات اور ایک دوسرے کی مدد کے انداز کو سہارا دیتی ہیں۔',
 'What does a peaceful day of worship look like for you?',
 'آپ کے لیے عبادت کے لحاظ سے ایک پُرسکون دن کیسا ہوتا ہے؟'),

('deen_character', 2,
 'What helps your faith grow the most?',
 'آپ کے ایمان میں اضافے کا سب سے بڑا ذریعہ کیا ہے؟',
 '[
   {"id":"a","en":"Learning from books, talks or courses","ur":"کتابوں، دروس یا کورسز سے سیکھنا"},
   {"id":"b","en":"Spending time with supportive, righteous people","ur":"نیک اور معاون لوگوں کی صحبت"},
   {"id":"c","en":"Quiet personal reflection and worship","ur":"خاموشی میں ذاتی غور و فکر اور عبادت"},
   {"id":"d","en":"Serving others and helping the community","ur":"دوسروں کی خدمت اور معاشرے کی مدد"}
 ]'::jsonb,
 'Knowing what nourishes each other’s faith makes it easier to support one another.',
 'ایمان کو کیا چیز تقویت دیتی ہے، یہ جاننے سے ایک دوسرے کا ساتھ دینا آسان ہوتا ہے۔',
 'How could your partner best support your spiritual growth?',
 'آپ کا ساتھی آپ کی روحانی ترقی میں کس طرح بہترین مدد کر سکتا ہے؟'),

('deen_character', 3,
 'If you and your partner differ in religious practice or understanding, how would you like to handle it?',
 'اگر آپ دونوں کے درمیان دینی عمل یا سمجھ میں فرق ہو تو آپ اسے کیسے سنبھالنا پسند کریں گے؟',
 '[
   {"id":"a","en":"Listen with respect and learn from each other","ur":"احترام سے سننا اور ایک دوسرے سے سیکھنا"},
   {"id":"b","en":"Seek guidance together from a trusted, qualified scholar","ur":"کسی قابلِ اعتماد مستند عالم سے مل کر رہنمائی لینا"},
   {"id":"c","en":"Respect each other’s way where there is room for different views","ur":"جہاں اختلافِ رائے کی گنجائش ہو وہاں ایک دوسرے کے طریقے کا احترام کرنا"},
   {"id":"d","en":"Talk openly before deciding anything","ur":"فیصلے سے پہلے اس پر کھل کر بات کرنا بہتر لگتا ہے"}
 ]'::jsonb,
 'Every couple meets differences sooner or later. A respectful plan made early builds trust.',
 'ہر جوڑے کو کبھی نہ کبھی اختلاف کا سامنا ہوتا ہے؛ پہلے سے احترام پر مبنی طریقہ طے ہو تو اعتماد بڑھتا ہے۔',
 'Can you recall a time you disagreed respectfully with someone? What helped?',
 'کیا آپ کو کوئی ایسا موقع یاد ہے جب آپ نے احترام کے ساتھ اختلاف کیا؟ اس میں کس چیز نے مدد کی؟'),

('deen_character', 4,
 'Which qualities matter most to you in a life partner’s character?',
 'شریکِ حیات کے کردار میں آپ کے نزدیک کون سی خوبیاں سب سے اہم ہیں؟',
 '[
   {"id":"a","en":"Honesty and trustworthiness","ur":"سچائی اور قابلِ اعتماد ہونا"},
   {"id":"b","en":"Kindness and patience","ur":"مہربانی اور صبر"},
   {"id":"c","en":"Responsibility and reliability","ur":"ذمہ داری اور بھروسا"},
   {"id":"d","en":"Humility and willingness to learn","ur":"عاجزی اور سیکھنے کی آمادگی"}
 ]'::jsonb,
 'Character shows most in ordinary and difficult moments. Naming your priorities helps you understand each other.',
 'کردار عام اور مشکل لمحوں میں سب سے زیادہ ظاہر ہوتا ہے؛ ترجیحات بتانے سے ایک دوسرے کو سمجھنا آسان ہوتا ہے۔',
 'Can you share an example of someone who shows this quality well?',
 'کیا آپ کسی ایسے شخص کی مثال دے سکتے ہیں جس میں یہ خوبی نمایاں ہو؟'),

('deen_character', 5,
 'When you realise you have made a mistake, what is your usual response?',
 'جب آپ کو احساس ہو کہ آپ سے غلطی ہوئی ہے تو آپ عموماً کیا کرتے ہیں؟',
 '[
   {"id":"a","en":"Admit it quickly and try to make things right","ur":"فوراً غلطی مان لینا اور اصلاح کی کوشش کرنا"},
   {"id":"b","en":"Take a little time first, then talk about it","ur":"پہلے کچھ وقت لینا، پھر اس پر بات کرنا"},
   {"id":"c","en":"Find it hard to say, but I am working on it","ur":"مان لینا مشکل لگتا ہے، مگر اس پر کام جاری ہے"},
   {"id":"d","en":"Prefer to be reminded gently and given the chance to correct it","ur":"نرمی سے یاد دلایا جانا اور اصلاح کا موقع ملنا بہتر لگتا ہے"}
 ]'::jsonb,
 'Understanding our own habits honestly helps couples stay patient and repair things after mistakes.',
 'اپنی عادات کو ایمانداری سے سمجھنے سے میاں بیوی غلطی کے بعد صبر اور نرمی سے اصلاح کر سکتے ہیں۔',
 'How would you like your partner to raise a mistake with you gently?',
 'آپ چاہیں گے کہ آپ کا ساتھی کسی غلطی کی طرف نرمی سے کیسے توجہ دلائے؟'),

-- ---------- Family expectations ----------
('family', 6,
 'How involved would you like extended family to be in your married-life decisions?',
 'شادی شدہ زندگی کے فیصلوں میں آپ وسیع خاندان کی کتنی شمولیت چاہیں گے؟',
 '[
   {"id":"a","en":"Ask their advice on major decisions","ur":"بڑے فیصلوں میں ان سے مشورہ لینا"},
   {"id":"b","en":"Keep them informed, but decide as a couple","ur":"انہیں آگاہ رکھنا، مگر فیصلہ میاں بیوی خود کریں"},
   {"id":"c","en":"Keep most matters between the two of us","ur":"زیادہ تر معاملات اپنے درمیان رکھنا"},
   {"id":"d","en":"It depends on the situation and the family","ur":"یہ صورتحال اور خاندان کے مزاج پر منحصر ہے"}
 ]'::jsonb,
 'Expectations about family involvement are a common source of stress. Clarity early on prevents hurt feelings.',
 'خاندان کی شمولیت کے بارے میں توقعات اکثر دباؤ کا سبب بنتی ہیں؛ شروع میں وضاحت سے دل آزاری سے بچا جا سکتا ہے۔',
 'What kind of family involvement has felt supportive to you in the past?',
 'ماضی میں خاندان کی کس طرح کی شمولیت آپ کو مددگار لگی؟'),

('family', 7,
 'How often would you like to spend time with each side of the family?',
 'آپ دونوں خاندانوں کے ساتھ کتنی بار وقت گزارنا چاہیں گے؟',
 '[
   {"id":"a","en":"Regular visits, for example weekly","ur":"باقاعدہ ملاقاتیں، مثلاً ہر ہفتے"},
   {"id":"b","en":"A few times a month","ur":"مہینے میں چند بار"},
   {"id":"c","en":"Mainly on occasions and holidays","ur":"زیادہ تر خاص مواقع اور تعطیلات پر"},
   {"id":"d","en":"Decide together, based on distance and circumstances","ur":"فاصلے اور حالات دیکھ کر مل کر طے کرنا"}
 ]'::jsonb,
 'Fair, agreed time with both families reduces misunderstandings and the feeling of being left out.',
 'دونوں خاندانوں کے ساتھ منصفانہ اور باہمی طے شدہ وقت غلط فہمیوں اور نظرانداز ہونے کے احساس کو کم کرتا ہے۔',
 'What makes time with family feel enjoyable rather than draining for you?',
 'خاندان کے ساتھ وقت تھکا دینے کے بجائے خوشگوار کب لگتا ہے؟'),

('family', 8,
 'How do you feel about caring for parents or elders as they grow older?',
 'والدین یا بزرگوں کی بڑھتی عمر میں ان کی دیکھ بھال کے بارے میں آپ کا کیا خیال ہے؟',
 '[
   {"id":"a","en":"A shared family responsibility that we plan together","ur":"اسے مشترکہ خاندانی ذمہ داری سمجھ کر مل کر منصوبہ بنانا"},
   {"id":"b","en":"I hope to help, within the limits of our own household’s needs","ur":"ان کی مدد کرنا، مگر اپنے گھر کی ضروریات کی حدود کے ساتھ"},
   {"id":"c","en":"I already have specific responsibilities I would like to discuss","ur":"کچھ مخصوص ذمہ داریاں پہلے سے ہیں جن پر بات ہونی چاہیے"},
   {"id":"d","en":"I have not thought much about it yet","ur":"ابھی اس بارے میں زیادہ نہیں سوچا"}
 ]'::jsonb,
 'Caring for parents is an important value in many families, and it affects time, money and living arrangements.',
 'والدین کی دیکھ بھال بہت سے خاندانوں کی اہم قدر ہے اور اس کا اثر وقت، پیسے اور رہائش پر پڑتا ہے۔',
 'How could this responsibility be shared fairly between the two of you?',
 'آپ کے خیال میں یہ ذمہ داری دونوں کے درمیان کس طرح منصفانہ طور پر بانٹی جا سکتی ہے؟'),

('family', 9,
 'If there is tension between you or your spouse and a family member, how would you like to handle it?',
 'اگر آپ یا آپ کے ساتھی اور کسی رشتہ دار کے درمیان کشیدگی ہو تو آپ اسے کیسے سنبھالنا پسند کریں گے؟',
 '[
   {"id":"a","en":"Listen privately first, then speak with respect","ur":"پہلے تنہائی میں بات سننا، پھر احترام سے بات کرنا"},
   {"id":"b","en":"Stand together as a couple while staying respectful to everyone","ur":"میاں بیوی ایک دوسرے کے ساتھ رہیں اور سب کا احترام بھی قائم رکھیں"},
   {"id":"c","en":"Ask a respected elder or neutral person to help","ur":"کسی معزز بزرگ یا غیر جانبدار شخص سے مدد لینا"},
   {"id":"d","en":"Talk about what has worked in our own families","ur":"اپنے خاندان میں جو طریقہ کارآمد رہا اس پر بات کرنا"}
 ]'::jsonb,
 'Couples who agree early on how to handle family tension can protect both their marriage and family ties.',
 'جو جوڑے پہلے سے طے کر لیں کہ خاندانی کشیدگی کو کیسے سنبھالنا ہے، وہ اپنے رشتے اور خاندانی تعلقات دونوں کو بچا سکتے ہیں۔',
 'When family tension affects you, how would you like your partner to support you?',
 'خاندانی کشیدگی آپ پر اثر انداز ہو تو آپ چاہیں گے کہ آپ کا ساتھی کس طرح آپ کا ساتھ دے؟'),

('family', 10,
 'How important is it that your family and your partner’s family get to know each other?',
 'آپ کے اور آپ کے ساتھی کے خاندانوں کا ایک دوسرے سے واقف ہونا کتنا اہم ہے؟',
 '[
   {"id":"a","en":"Very important; I would enjoy close relationships","ur":"بہت اہم؛ قریبی تعلقات اچھے لگیں گے"},
   {"id":"b","en":"Important to stay respectful and friendly","ur":"اہم ہے کہ احترام اور خوش اخلاقی رہے"},
   {"id":"c","en":"Not essential; each of us can keep our own family circle","ur":"ضروری نہیں؛ ہر کوئی اپنا خاندانی دائرہ رکھ سکتا ہے"},
   {"id":"d","en":"It will depend on how things develop naturally","ur":"یہ حالات کے ساتھ قدرتی طور پر طے ہوگا"}
 ]'::jsonb,
 'Families have different customs around closeness. Knowing each other’s hopes early helps set kind, clear expectations.',
 'ہر خاندان میں قربت کے اپنے رواج ہوتے ہیں؛ امیدوں کا پہلے علم ہونے سے نرم اور واضح توقعات طے ہو سکتی ہیں۔',
 'Which traditions in your family are most important to you?',
 'آپ کے خاندان کی کون سی روایات آپ کے لیے سب سے اہم ہیں؟')

on conflict (sort_order) do nothing;