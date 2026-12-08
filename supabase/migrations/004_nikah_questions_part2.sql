-- =========================================================
-- Naseeha 004: readiness questions, part 2 (Q11-Q50)
-- Run AFTER 002_nikah_questions_part1.sql
-- Categories: money (11-15), career_education (16-19),
--   children_parenting (20-24), home_living (25-28),
--   communication (29-33), conflict (34-38),
--   privacy_boundaries (39-42), health_wellbeing (43-45),
--   long_term_goals (46-48), deal_breakers (49-50)
-- Safe to run more than once (existing sort_order rows are skipped).
-- =========================================================

insert into public.questions
  (category, sort_order, question_en, question_ur, options,
   why_it_matters_en, why_it_matters_ur, follow_up_prompt, follow_up_prompt_ur)
values

-- ---------- Money and finances ----------
('money', 11,
 'How would you like to manage household money as a couple?',
 'گھر کے مالی معاملات آپ میاں بیوی کے طور پر کیسے سنبھالنا چاہیں گے؟',
 '[
   {"id":"a","en":"Plan a shared budget together","ur":"مل کر مشترکہ بجٹ بنانا"},
   {"id":"b","en":"One person manages it, with regular updates for both","ur":"ایک فرد سنبھالے، اور دونوں کو باقاعدہ آگاہ رکھا جائے"},
   {"id":"c","en":"Each person manages their own income and we share household costs","ur":"ہر فرد اپنی آمدنی خود سنبھالے اور گھر کے اخراجات مل کر اٹھائیں"},
   {"id":"d","en":"Decide together once we know our situation better","ur":"اپنے حالات واضح ہونے پر مل کر طے کرنا"}
 ]'::jsonb,
 'Clear habits around money prevent many misunderstandings and help both people feel respected.',
 'پیسے کے بارے میں واضح طریقہ بہت سی غلط فہمیوں سے بچاتا ہے اور دونوں کو عزت کا احساس دیتا ہے۔',
 'What did money management look like in your home growing up?',
 'آپ کے بچپن کے گھر میں مالی معاملات کیسے چلتے تھے؟'),

('money', 12,
 'How do you feel about saving versus spending?',
 'بچت اور خرچ کے بارے میں آپ کا مزاج کیسا ہے؟',
 '[
   {"id":"a","en":"Save first and spend carefully","ur":"پہلے بچت کرنا اور احتیاط سے خرچ کرنا"},
   {"id":"b","en":"A balance of saving and enjoying life","ur":"بچت اور زندگی سے لطف اٹھانے میں توازن"},
   {"id":"c","en":"Spend more freely once needs are met","ur":"ضروریات پوری ہوں تو کھل کر خرچ کرنا"},
   {"id":"d","en":"It changes depending on the situation","ur":"یہ حالات کے مطابق بدلتا رہتا ہے"}
 ]'::jsonb,
 'Different habits are normal. Knowing them early helps you plan together without blame.',
 'مختلف عادات معمول کی بات ہیں؛ پہلے سے جان لینے سے بغیر الزام تراشی کے مل کر منصوبہ بنانا آسان ہوتا ہے۔',
 'What is one thing you would like to save for together?',
 'ایسی کون سی چیز ہے جس کے لیے آپ مل کر بچت کرنا چاہیں گے؟'),

('money', 13,
 'How would you like to handle debt or loans, if they ever arise?',
 'اگر قرض لینے کی ضرورت پیش آئے تو آپ اسے کیسے دیکھتے ہیں؟',
 '[
   {"id":"a","en":"Avoid it as much as possible","ur":"جہاں تک ممکن ہو قرض سے بچنا"},
   {"id":"b","en":"Take it only for real needs, with a clear plan to repay","ur":"صرف حقیقی ضرورت پر اور ادائیگی کے واضح منصوبے کے ساتھ لینا"},
   {"id":"c","en":"Discuss every loan together before deciding","ur":"ہر قرض کا فیصلہ مل کر مشورے سے کرنا"},
   {"id":"d","en":"Ask a qualified scholar what is permissible","ur":"جائز و ناجائز کے بارے میں کسی مستند عالم سے رہنمائی لینا"}
 ]'::jsonb,
 'Attitudes to debt affect peace of mind. Agreeing on a plan early reduces stress later.',
 'قرض کے بارے میں رویہ ذہنی سکون پر اثر ڈالتا ہے؛ پہلے سے منصوبہ طے ہو تو بعد میں دباؤ کم ہوتا ہے۔',
 'What makes you feel financially secure?',
 'کس چیز سے آپ کو مالی تحفظ کا احساس ہوتا ہے؟'),

('money', 14,
 'How do you feel about supporting extended family financially?',
 'وسیع خاندان کی مالی مدد کے بارے میں آپ کا کیا خیال ہے؟',
 '[
   {"id":"a","en":"It matters to me, and we should decide the amount together","ur":"میرے لیے اہم ہے، اور رقم مل کر طے ہونی چاہیے"},
   {"id":"b","en":"Help when there is real need, within our means","ur":"حقیقی ضرورت پر اپنی استطاعت کے مطابق مدد کرنا"},
   {"id":"c","en":"Our own household should come first","ur":"پہلے اپنے گھر کی ضروریات کو ترجیح دینا"},
   {"id":"d","en":"There are existing commitments we should talk about","ur":"پہلے سے موجود کچھ ذمہ داریوں پر بات ہونی چاہیے"}
 ]'::jsonb,
 'Many families support relatives. Talking openly prevents surprises and resentment.',
 'بہت سے خاندانوں میں رشتہ داروں کی مدد کی جاتی ہے؛ کھل کر بات کرنے سے اچانک پن اور شکوے سے بچا جا سکتا ہے۔',
 'Are there family responsibilities you would like your partner to understand?',
 'کیا خاندان کی کوئی ایسی ذمہ داری ہے جو آپ چاہتے ہیں کہ آپ کا ساتھی سمجھے؟'),

('money', 15,
 'How should major purchases be decided?',
 'بڑی خریداری کا فیصلہ کیسے ہونا چاہیے؟',
 '[
   {"id":"a","en":"Together, for any amount above a figure we agree on","ur":"ایک طے شدہ رقم سے اوپر ہو تو مل کر"},
   {"id":"b","en":"Each person decides freely within their own budget","ur":"ہر فرد اپنے بجٹ کے اندر خود فیصلہ کرے"},
   {"id":"c","en":"Discuss first, then decide after some time to think","ur":"پہلے بات کرنا، پھر کچھ وقت سوچ کر فیصلہ کرنا"},
   {"id":"d","en":"We will work it out as the need comes up","ur":"ضرورت پیش آنے پر مل کر طے کر لینا"}
 ]'::jsonb,
 'Agreeing on how to decide avoids hurt feelings about unexpected spending.',
 'فیصلے کا طریقہ طے ہو تو اچانک خرچ پر دل آزاری سے بچا جا سکتا ہے۔',
 'What amount would you want to talk about before spending?',
 'کتنی رقم خرچ کرنے سے پہلے آپ بات کرنا چاہیں گے؟'),

-- ---------- Career and education ----------
('career_education', 16,
 'How do you see work and career after marriage?',
 'شادی کے بعد ملازمت یا کاروبار کے بارے میں آپ کی سوچ کیا ہے؟',
 '[
   {"id":"a","en":"Both of us working or earning, if it suits our family","ur":"اگر خاندان کے لیے مناسب ہو تو دونوں کا کمانا"},
   {"id":"b","en":"One person earns while the other focuses on home and family","ur":"ایک کمائے اور دوسرا گھر اور خاندان پر توجہ دے"},
   {"id":"c","en":"Flexible, changing as our circumstances change","ur":"لچک رکھنا؛ حالات کے ساتھ فیصلہ بدل سکتا ہے"},
   {"id":"d","en":"Still thinking, and glad to listen to my partner’s hopes","ur":"ابھی سوچ بچار جاری ہے اور ساتھی کی امیدیں سننا اچھا لگے گا"}
 ]'::jsonb,
 'Hopes about work shape time, income and family life. Respectful sharing prevents later surprises.',
 'ملازمت کے بارے میں توقعات وقت، آمدنی اور گھریلو زندگی پر اثر ڈالتی ہیں؛ احترام سے بات کرنا بعد کی حیرت سے بچاتا ہے۔',
 'What kind of work feels meaningful to you?',
 'کس طرح کا کام آپ کو بامعنی لگتا ہے؟'),

('career_education', 17,
 'How do you feel about continuing education or learning after marriage?',
 'شادی کے بعد تعلیم یا سیکھنے کا سلسلہ جاری رکھنے کے بارے میں آپ کا کیا خیال ہے؟',
 '[
   {"id":"a","en":"I would like to continue and hope for my partner’s support","ur":"جاری رکھنا اور ساتھی کا تعاون ملنا اچھا لگے گا"},
   {"id":"b","en":"I would like to continue, with a plan that fits our household","ur":"جاری رکھنا، مگر ایسے منصوبے کے ساتھ جو گھر کے لیے موزوں ہو"},
   {"id":"c","en":"Learning matters to me, but it can wait","ur":"سیکھنا اہم ہے، مگر کچھ انتظار کیا جا سکتا ہے"},
   {"id":"d","en":"My studies are complete and I would like to support my partner’s","ur":"اپنی تعلیم مکمل ہو چکی ہے اور ساتھی کے تعلیمی مقاصد میں تعاون کرنا"}
 ]'::jsonb,
 'Supporting each other’s growth is part of a strong partnership.',
 'ایک دوسرے کی ترقی میں معاونت مضبوط ساتھ کا حصہ ہے۔',
 'How could you support each other’s learning goals?',
 'آپ ایک دوسرے کے سیکھنے کے مقاصد میں کیسے تعاون کر سکتے ہیں؟'),

('career_education', 18,
 'How would you like to share the pressure of work and home?',
 'کام اور گھر کی مصروفیت کے دباؤ کو آپ کیسے بانٹنا چاہیں گے؟',
 '[
   {"id":"a","en":"Share household tasks fairly, according to who has more time","ur":"گھر کے کام جس کے پاس وقت ہو اس کے مطابق منصفانہ بانٹنا"},
   {"id":"b","en":"Divide tasks by roles we both agree on","ur":"باہمی طے شدہ ذمہ داریوں کے مطابق تقسیم کرنا"},
   {"id":"c","en":"Help each other when one of us is very busy","ur":"جب ایک بہت مصروف ہو تو دوسرے کا ہاتھ بٹانا"},
   {"id":"d","en":"Get outside help where possible and affordable","ur":"جہاں ممکن اور مناسب ہو وہاں بیرونی مدد لینا"}
 ]'::jsonb,
 'Feeling that effort is fair and appreciated protects a marriage from burnout.',
 'جب محنت منصفانہ اور قابلِ قدر محسوس ہو تو رشتہ تھکن اور بیزاری سے بچا رہتا ہے۔',
 'What small act of help would mean a lot to you after a long day?',
 'لمبے دن کے بعد کون سی چھوٹی سی مدد آپ کے لیے بہت معنی رکھتی ہے؟'),

('career_education', 19,
 'If a job opportunity needs a move or very long hours, how would you decide?',
 'اگر ملازمت کے لیے منتقل ہونا پڑے یا کام کے اوقات بہت لمبے ہوں تو آپ فیصلہ کیسے کریں گے؟',
 '[
   {"id":"a","en":"Decide together after weighing the effect on family","ur":"خاندان پر اثرات دیکھ کر مل کر فیصلہ کرنا"},
   {"id":"b","en":"Also ask the advice of trusted elders","ur":"قابلِ اعتماد بزرگوں سے بھی مشورہ لینا"},
   {"id":"c","en":"Look for a middle path, such as a temporary arrangement","ur":"درمیانی راستہ نکالنا، مثلاً عارضی انتظام"},
   {"id":"d","en":"Put family time first","ur":"خاندان کے وقت کو ترجیح دینا"}
 ]'::jsonb,
 'Career decisions often affect both people. Planning how to decide helps you stay united.',
 'ملازمت کے فیصلے اکثر دونوں پر اثر ڈالتے ہیں؛ فیصلے کا طریقہ طے ہو تو ساتھ رہنا آسان ہوتا ہے۔',
 'What would you need from your partner during a demanding work period?',
 'مصروف دور میں آپ کو اپنے ساتھی سے کس چیز کی ضرورت ہوگی؟'),

-- ---------- Children and parenting ----------
('children_parenting', 20,
 'How do you feel about having children, and when?',
 'اولاد اور اس کے وقت کے بارے میں آپ کی سوچ کیا ہے؟',
 '[
   {"id":"a","en":"Hope to have children soon after marriage","ur":"شادی کے کچھ ہی عرصے بعد اولاد کی خواہش"},
   {"id":"b","en":"Hope to wait a little to settle first","ur":"پہلے سنبھلنے کے لیے تھوڑا انتظار کرنا"},
   {"id":"c","en":"Leave it to Allah’s will and our circumstances","ur":"اللہ کی مشیت اور اپنے حالات پر چھوڑنا"},
   {"id":"d","en":"Talk it through together, and with a doctor if needed","ur":"ساتھی سے اور ضرورت ہو تو معالج سے مشورے کے ساتھ بات کرنا"}
 ]'::jsonb,
 'Hopes about children are among the most important to share honestly and gently.',
 'اولاد کے بارے میں امیدیں ایمانداری اور نرمی سے بتانا بہت اہم ہے۔',
 'How many children do you imagine, and what are your hopes for them?',
 'آپ کتنے بچوں کا تصور کرتے ہیں اور ان کے لیے آپ کی کیا امیدیں ہیں؟'),

('children_parenting', 21,
 'What matters most to you in raising children?',
 'بچوں کی تربیت میں آپ کے نزدیک سب سے اہم بات کیا ہے؟',
 '[
   {"id":"a","en":"Teaching faith and good character","ur":"دین اور اچھے کردار کی تعلیم"},
   {"id":"b","en":"Good education and skills","ur":"اچھی تعلیم اور مہارتیں"},
   {"id":"c","en":"A loving, safe and open home","ur":"محبت بھرا، محفوظ اور کھلے دل کا گھر"},
   {"id":"d","en":"Teaching responsibility and independence","ur":"ذمہ داری اور خود اعتمادی سکھانا"}
 ]'::jsonb,
 'Parents often hold different priorities. Sharing them early helps you raise children as a team.',
 'والدین کی ترجیحات مختلف ہو سکتی ہیں؛ پہلے بتانے سے بچوں کی تربیت ٹیم کی طرح کرنا آسان ہوتا ہے۔',
 'Which memory from your own childhood shaped how you want to parent?',
 'بچپن کی کون سی یاد آپ کے والدین بننے کے انداز پر اثر ڈالتی ہے؟'),

('children_parenting', 22,
 'How would you like to guide children when they make mistakes?',
 'بچوں سے غلطی ہو تو آپ اصلاح کا کون سا انداز اپنانا چاہیں گے؟',
 '[
   {"id":"a","en":"Calm conversation and explaining why","ur":"پُرسکون بات چیت اور وجہ سمجھانا"},
   {"id":"b","en":"Clear rules with fair, consistent consequences","ur":"واضح اصول اور منصفانہ، مستقل نتائج"},
   {"id":"c","en":"Leading by example and gentle reminders","ur":"اپنی مثال سے سکھانا اور نرمی سے یاد دہانی"},
   {"id":"d","en":"Agree on one approach together, and avoid harsh or hurtful methods","ur":"مل کر ایک طریقہ طے کرنا، اور سخت یا تکلیف دہ طریقوں سے بچنا"}
 ]'::jsonb,
 'Children do best when parents are consistent and kind. Agreeing early avoids mixed messages.',
 'جب والدین مستقل مزاج اور نرم ہوں تو بچے بہتر پروان چڑھتے ہیں؛ پہلے طے کرنے سے الجھن نہیں ہوتی۔',
 'How were you corrected as a child, and what would you keep or change?',
 'بچپن میں آپ کی اصلاح کیسے کی جاتی تھی، اور آپ کیا رکھنا یا بدلنا چاہیں گے؟'),

('children_parenting', 23,
 'How involved would you like mother and father to be in daily childcare?',
 'بچوں کی روزمرہ دیکھ بھال میں آپ ماں اور باپ کی کتنی شمولیت چاہیں گے؟',
 '[
   {"id":"a","en":"Both fully involved and sharing tasks","ur":"دونوں مکمل شریک ہوں اور کام بانٹیں"},
   {"id":"b","en":"One parent does more day to day, the other supports","ur":"ایک زیادہ ذمہ داری اٹھائے اور دوسرا ساتھ دے"},
   {"id":"c","en":"Ask grandparents or family for help sometimes","ur":"کبھی کبھی دادا دادی یا خاندان سے مدد لینا"},
   {"id":"d","en":"It will depend on work and circumstances","ur":"یہ کام اور حالات پر منحصر ہوگا"}
 ]'::jsonb,
 'Parenting is demanding. Fair expectations help both parents feel supported.',
 'والدین بننا محنت طلب کام ہے؛ منصفانہ توقعات سے دونوں کو سہارا ملتا ہے۔',
 'What support would you want most in the first year with a baby?',
 'بچے کے پہلے سال میں آپ کو سب سے زیادہ کس مدد کی ضرورت ہوگی؟'),

('children_parenting', 24,
 'How would you like children to learn about faith and values at home?',
 'آپ چاہتے ہیں کہ بچے گھر میں دین اور اقدار کیسے سیکھیں؟',
 '[
   {"id":"a","en":"Through daily example and family routines","ur":"روزمرہ مثال اور خاندانی معمولات کے ذریعے"},
   {"id":"b","en":"Through a mosque, madrasa or class, together with home","ur":"گھر کے ساتھ مسجد، مدرسے یا کلاس کے ذریعے"},
   {"id":"c","en":"Through stories, conversation and questions","ur":"کہانیوں، گفتگو اور سوالات کے ذریعے"},
   {"id":"d","en":"A mix, adjusted to each child","ur":"ملا جلا طریقہ جو ہر بچے کے مطابق ہو"}
 ]'::jsonb,
 'Families express faith in many ways. Sharing your hopes helps you teach children together.',
 'خاندان دین کو مختلف طریقوں سے اپناتے ہیں؛ امیدیں بتانے سے مل کر تربیت کرنا آسان ہوتا ہے۔',
 'Which religious memory from your childhood would you like to pass on?',
 'بچپن کی کون سی دینی یاد آپ آگے منتقل کرنا چاہیں گے؟'),

-- ---------- Home and living arrangements ----------
('home_living', 25,
 'What kind of home environment helps you feel at ease?',
 'کیسا گھریلو ماحول آپ کو سکون دیتا ہے؟',
 '[
   {"id":"a","en":"Quiet, tidy and orderly","ur":"خاموش، صاف ستھرا اور منظم"},
   {"id":"b","en":"Warm and lively, with guests and family often","ur":"گرم جوش اور رونق والا، مہمانوں اور خاندان کے ساتھ"},
   {"id":"c","en":"Simple and relaxed, not too strict about routines","ur":"سادہ اور آرام دہ، معمولات میں زیادہ سختی نہیں"},
   {"id":"d","en":"A balance of these","ur":"ان سب میں توازن"}
 ]'::jsonb,
 'Small habits at home shape daily happiness. Talking about them early avoids small irritations.',
 'گھر کی چھوٹی چھوٹی عادات روزمرہ خوشی پر اثر ڈالتی ہیں؛ پہلے بات کرنے سے چھوٹی چڑچڑاہٹوں سے بچا جا سکتا ہے۔',
 'What is one home habit that matters a lot to you?',
 'گھر کی کون سی ایک عادت آپ کے لیے بہت اہم ہے؟'),

('home_living', 26,
 'Where would you like to live after marriage?',
 'شادی کے بعد آپ کہاں رہنا چاہیں گے؟',
 '[
   {"id":"a","en":"In our own separate home","ur":"اپنے الگ گھر میں"},
   {"id":"b","en":"With one family for some time, then separately","ur":"کچھ عرصہ کسی ایک خاندان کے ساتھ، پھر الگ"},
   {"id":"c","en":"With extended family in a joint arrangement","ur":"مشترکہ خاندانی نظام میں"},
   {"id":"d","en":"Whatever suits our situation best, decided together","ur":"جو ہمارے حالات کے لیے بہتر ہو، مل کر طے کرنا"}
 ]'::jsonb,
 'Living arrangements affect privacy, comfort and relationships with family. Clear agreement matters.',
 'رہائش کا انتظام رازداری، سکون اور خاندانی تعلقات پر اثر ڈالتا ہے؛ واضح اتفاق ضروری ہے۔',
 'What would make a shared home comfortable for everyone?',
 'مشترکہ گھر سب کے لیے آرام دہ کیسے ہو سکتا ہے؟'),

('home_living', 27,
 'How do you feel about hosting guests and relatives at home?',
 'گھر میں مہمانوں اور رشتہ داروں کی میزبانی کے بارے میں آپ کا کیا خیال ہے؟',
 '[
   {"id":"a","en":"I enjoy having guests often","ur":"مہمانوں کا اکثر آنا اچھا لگتا ہے"},
   {"id":"b","en":"Occasionally, with some notice","ur":"کبھی کبھی، پہلے سے اطلاع کے ساتھ"},
   {"id":"c","en":"I prefer meeting relatives outside or at their homes","ur":"رشتہ داروں سے باہر یا ان کے گھروں میں ملنا پسند ہے"},
   {"id":"d","en":"It depends on the time and our energy","ur":"وقت اور ہماری ہمت پر منحصر ہے"}
 ]'::jsonb,
 'Hospitality is valued in many families. Agreeing on the pace avoids tiredness and tension.',
 'بہت سے خاندانوں میں مہمان نوازی کی بڑی قدر ہے؛ رفتار طے ہو تو تھکن اور کشیدگی کم ہوتی ہے۔',
 'How can you both make hosting easier?',
 'میزبانی کو آپ دونوں مل کر کیسے آسان بنا سکتے ہیں؟'),

('home_living', 28,
 'How would you like to share household chores?',
 'گھر کے کاموں کی تقسیم آپ کیسے چاہیں گے؟',
 '[
   {"id":"a","en":"Shared equally, as much as possible","ur":"جہاں تک ممکن ہو برابر تقسیم"},
   {"id":"b","en":"Based on strengths and available time","ur":"صلاحیت اور دستیاب وقت کے مطابق"},
   {"id":"c","en":"Traditional roles that we both agree on","ur":"روایتی ذمہ داریاں جن پر دونوں متفق ہوں"},
   {"id":"d","en":"Flexible, helping each other when needed","ur":"لچکدار، ضرورت پر ایک دوسرے کی مدد"}
 ]'::jsonb,
 'Housework can cause tension if expectations differ. Open agreement shows respect.',
 'گھر کے کاموں پر توقعات مختلف ہوں تو کشیدگی ہو سکتی ہے؛ کھلی بات چیت احترام کی علامت ہے۔',
 'Which chore do you enjoy, and which would you like help with?',
 'کون سا کام آپ کو اچھا لگتا ہے اور کس میں مدد چاہیں گے؟'),

-- ---------- Communication style ----------
('communication', 29,
 'How do you prefer to talk about important matters?',
 'اہم معاملات پر آپ کس طرح بات کرنا پسند کرتے ہیں؟',
 '[
   {"id":"a","en":"Face to face, in a calm setting","ur":"آمنے سامنے، پُرسکون ماحول میں"},
   {"id":"b","en":"After thinking it over, sometimes in writing","ur":"سوچ لینے کے بعد، کبھی تحریری صورت میں"},
   {"id":"c","en":"A little at a time, over several conversations","ur":"تھوڑا تھوڑا کر کے، کئی نشستوں میں"},
   {"id":"d","en":"With a trusted person present for sensitive topics","ur":"حساس موضوع ہو تو کسی قابلِ اعتماد شخص کی موجودگی میں"}
 ]'::jsonb,
 'People communicate differently. Knowing each other’s style helps conversations go well.',
 'ہر شخص کا بات کرنے کا انداز مختلف ہوتا ہے؛ ایک دوسرے کا انداز جاننے سے گفتگو بہتر ہوتی ہے۔',
 'What helps you feel heard in a conversation?',
 'گفتگو میں آپ کو یہ محسوس کرنے میں کیا مدد دیتا ہے کہ آپ کو سنا گیا؟'),

('communication', 30,
 'When you feel upset, what do you usually need?',
 'جب آپ پریشان یا ناراض ہوں تو عموماً آپ کو کس چیز کی ضرورت ہوتی ہے؟',
 '[
   {"id":"a","en":"Some quiet time alone first","ur":"پہلے کچھ وقت تنہائی میں"},
   {"id":"b","en":"To talk about it soon","ur":"جلد بات کر لینا"},
   {"id":"c","en":"Reassurance and a kind word","ur":"تسلی اور نرمی کی بات"},
   {"id":"d","en":"Practical help with the problem","ur":"مسئلے میں عملی مدد"}
 ]'::jsonb,
 'Understanding what each person needs when upset helps you comfort one another instead of hurting by accident.',
 'پریشانی میں ہر شخص کی ضرورت جاننے سے تسلی دینا آسان ہوتا ہے اور انجانے میں دکھ نہیں پہنچتا۔',
 'If it is hard to say, how could your partner tell what you need?',
 'اگر آپ کہہ نہ سکیں تو آپ کا ساتھی کیسے جان سکتا ہے کہ آپ کو کیا چاہیے؟'),

('communication', 31,
 'How often would you like to check in with each other during the day?',
 'دن میں آپ ایک دوسرے سے کتنی بار بات یا خیریت پوچھنا چاہیں گے؟',
 '[
   {"id":"a","en":"A few times, with short messages or calls","ur":"دن میں چند بار مختصر پیغام یا کال"},
   {"id":"b","en":"Once or twice, with a longer talk in the evening","ur":"ایک دو بار، اور شام کو تفصیلی بات"},
   {"id":"c","en":"Whenever there is something to share","ur":"جب کچھ بتانے کو ہو"},
   {"id":"d","en":"It depends on our schedules","ur":"ہماری مصروفیات پر منحصر ہے"}
 ]'::jsonb,
 'Different needs for contact are normal. Agreeing on a rhythm helps nobody feel ignored or crowded.',
 'رابطے کی ضرورت مختلف ہو سکتی ہے؛ رفتار طے ہو تو کسی کو نظرانداز یا دباؤ کا احساس نہیں ہوتا۔',
 'What small gesture makes you feel cared for?',
 'کون سا چھوٹا سا عمل آپ کو یہ احساس دلاتا ہے کہ آپ کی فکر کی جاتی ہے؟'),

('communication', 32,
 'How do you like to show appreciation and affection?',
 'آپ قدر دانی اور محبت کا اظہار کیسے کرنا پسند کرتے ہیں؟',
 '[
   {"id":"a","en":"Kind words and thanks","ur":"نرم الفاظ اور شکریہ"},
   {"id":"b","en":"Helpful actions and acts of service","ur":"مدد اور خدمت کے عمل"},
   {"id":"c","en":"Thoughtful gifts or small surprises","ur":"سوچ سمجھ کر تحفے یا چھوٹے سرپرائز"},
   {"id":"d","en":"Quality time and attention","ur":"معیاری وقت اور توجہ"}
 ]'::jsonb,
 'Spouses often show care in different ways. Learning each other’s way helps love be recognised.',
 'میاں بیوی اکثر مختلف انداز سے خیال رکھتے ہیں؛ ایک دوسرے کا انداز جاننے سے محبت کی پہچان آسان ہوتی ہے۔',
 'When did you last feel truly appreciated, and what happened?',
 'آخری بار آپ نے حقیقی قدر محسوس کب کی، اور کیا ہوا تھا؟'),

('communication', 33,
 'How comfortable are you asking for help or saying what you need?',
 'مدد مانگنا یا اپنی ضرورت بتانا آپ کے لیے کتنا آسان ہے؟',
 '[
   {"id":"a","en":"Quite comfortable","ur":"کافی آسان"},
   {"id":"b","en":"Comfortable with people I trust","ur":"قابلِ اعتماد لوگوں کے ساتھ آسان"},
   {"id":"c","en":"Hard for me, but I am learning","ur":"مشکل لگتا ہے، مگر سیکھنے کی کوشش جاری ہے"},
   {"id":"d","en":"I usually wait to be asked","ur":"عموماً کسی کے پوچھنے کا انتظار رہتا ہے"}
 ]'::jsonb,
 'Clear, kind requests prevent resentment. Knowing this helps partners offer support gently.',
 'واضح اور نرم انداز میں بات کہنا شکوے سے بچاتا ہے؛ یہ جاننے سے ساتھی نرمی سے مدد پیش کر سکتا ہے۔',
 'How could your partner invite you to share what you need?',
 'آپ کا ساتھی آپ کو اپنی ضرورت بتانے کی ترغیب کیسے دے سکتا ہے؟'),

-- ---------- Handling disagreements ----------
('conflict', 34,
 'When a disagreement starts, what is your usual reaction?',
 'اختلاف شروع ہو تو آپ کا عام ردِعمل کیا ہوتا ہے؟',
 '[
   {"id":"a","en":"Stay calm and try to understand first","ur":"پُرسکون رہنا اور پہلے سمجھنے کی کوشش کرنا"},
   {"id":"b","en":"Take a pause, then return to talk","ur":"کچھ وقفہ لینا اور پھر بات کے لیے لوٹنا"},
   {"id":"c","en":"Speak strongly, then try to calm down afterwards","ur":"جوش میں بات کر دینا، مگر بعد میں نرم ہونے کی کوشش"},
   {"id":"d","en":"Withdraw or stay silent","ur":"خاموشی یا کنارہ کشی"}
 ]'::jsonb,
 'Everyone reacts differently. Honest awareness of your pattern helps you handle disagreements with care.',
 'ہر شخص کا ردِعمل مختلف ہوتا ہے؛ اپنے انداز کو ایمانداری سے سمجھنا اختلاف کو نرمی سے سنبھالنے میں مدد دیتا ہے۔',
 'What helps you calm down when you are upset?',
 'غصے یا پریشانی میں سکون پانے کے لیے آپ کو کیا مدد دیتا ہے؟'),

('conflict', 35,
 'What helps most to resolve a disagreement?',
 'اختلاف حل کرنے میں سب سے زیادہ کیا مدد دیتا ہے؟',
 '[
   {"id":"a","en":"Listening fully before responding","ur":"جواب دینے سے پہلے پوری بات سننا"},
   {"id":"b","en":"Apologising sincerely when wrong","ur":"غلطی ہو تو خلوص سے معذرت کرنا"},
   {"id":"c","en":"Focusing on the problem, not the person","ur":"شخص کے بجائے مسئلے پر توجہ دینا"},
   {"id":"d","en":"Finding a fair compromise","ur":"منصفانہ درمیانی راستہ نکالنا"}
 ]'::jsonb,
 'Healthy habits in disagreement keep respect and trust strong.',
 'اختلاف میں صحت مند عادات احترام اور اعتماد کو مضبوط رکھتی ہیں۔',
 'Which of these could you practise more?',
 'ان میں سے کس پر آپ مزید عمل کر سکتے ہیں؟'),

('conflict', 36,
 'If you cannot resolve something together, what would you prefer to do?',
 'اگر آپ آپس میں کوئی مسئلہ حل نہ کر سکیں تو آپ کیا کرنا پسند کریں گے؟',
 '[
   {"id":"a","en":"Take more time and talk again later","ur":"مزید وقت لے کر بعد میں دوبارہ بات کرنا"},
   {"id":"b","en":"Ask a trusted, fair elder or friend to help","ur":"کسی قابلِ اعتماد، منصف بزرگ یا دوست سے مدد لینا"},
   {"id":"c","en":"Seek a professional counselor","ur":"کسی ماہر مشیر سے رجوع کرنا"},
   {"id":"d","en":"Ask a qualified scholar about religious questions","ur":"دینی سوالات پر مستند عالم سے پوچھنا"}
 ]'::jsonb,
 'Knowing where to turn for help is a sign of maturity, and it protects the relationship.',
 'مدد کہاں سے لینی ہے یہ جاننا سمجھداری کی علامت ہے اور رشتے کی حفاظت کرتا ہے۔',
 'Who is someone you both trust enough to turn to?',
 'ایسا کون ہے جس پر آپ دونوں اتنا اعتماد کرتے ہوں کہ مدد مانگ سکیں؟'),

('conflict', 37,
 'How do you feel about forgiving and moving on after an argument?',
 'جھگڑے کے بعد معاف کرنے اور آگے بڑھنے کے بارے میں آپ کا کیا خیال ہے؟',
 '[
   {"id":"a","en":"Forgive quickly once things are resolved","ur":"مسئلہ حل ہو جائے تو جلد معاف کر دینا"},
   {"id":"b","en":"It takes me time, but I want to move on","ur":"وقت درکار ہوتا ہے، مگر آگے بڑھنے کی خواہش رہتی ہے"},
   {"id":"c","en":"I find it hard to let go and am working on it","ur":"چھوڑنا مشکل لگتا ہے اور اس پر کام جاری ہے"},
   {"id":"d","en":"I want to understand what will change before moving on","ur":"آگے بڑھنے سے پہلے یہ سمجھنا کہ کیا بدلے گا"}
 ]'::jsonb,
 'Forgiveness and repair are central to lasting marriages, and they are easier with honest talk.',
 'معافی اور اصلاح دیرپا رشتے کی بنیاد ہیں، اور کھلی بات چیت سے آسان ہوتی ہیں۔',
 'What helps you feel the matter is truly settled?',
 'آپ کو کب محسوس ہوتا ہے کہ بات واقعی ختم ہو گئی؟'),

('conflict', 38,
 'What would help you feel safe and respected during a hard conversation?',
 'مشکل گفتگو میں کون سی باتیں آپ کو تحفظ اور احترام کا احساس دلاتی ہیں؟',
 '[
   {"id":"a","en":"No shouting, insults or threats","ur":"چیخنا، توہین یا دھمکی نہ ہو"},
   {"id":"b","en":"The freedom to take a break and return later","ur":"وقفہ لے کر بعد میں لوٹنے کی آزادی"},
   {"id":"c","en":"Staying on one topic at a time","ur":"ایک وقت میں ایک موضوع پر رہنا"},
   {"id":"d","en":"Knowing outside help can be asked for if things feel unsafe","ur":"یہ جاننا کہ غیر محفوظ محسوس ہو تو بیرونی مدد لی جا سکتی ہے"}
 ]'::jsonb,
 'Everyone deserves respect and safety in marriage. Agreeing on ground rules protects both people.',
 'نکاح میں ہر شخص احترام اور تحفظ کا حق دار ہے؛ بنیادی اصول طے ہوں تو دونوں محفوظ رہتے ہیں۔',
 'What is one ground rule you would like for difficult talks?',
 'مشکل بات چیت کے لیے آپ کون سا ایک بنیادی اصول چاہیں گے؟'),

-- ---------- Privacy and boundaries ----------
('privacy_boundaries', 39,
 'How much of your married life would you like to keep private from others?',
 'اپنی ازدواجی زندگی کا کتنا حصہ آپ دوسروں سے نجی رکھنا چاہیں گے؟',
 '[
   {"id":"a","en":"Most things, shared only between the two of us","ur":"زیادہ تر باتیں صرف ہم دونوں کے درمیان"},
   {"id":"b","en":"Some things can be shared with close family for advice","ur":"کچھ باتیں مشورے کے لیے قریبی خاندان سے بانٹی جا سکتی ہیں"},
   {"id":"c","en":"Private matters stay private, but daily life can be shared","ur":"نجی معاملات نجی رہیں مگر روزمرہ زندگی بانٹی جا سکتی ہے"},
   {"id":"d","en":"We should decide together what stays private","ur":"کیا نجی رہے گا یہ مل کر طے کرنا"}
 ]'::jsonb,
 'Privacy protects trust and dignity. Agreeing on what stays between you avoids hurt.',
 'رازداری اعتماد اور عزت کی حفاظت کرتی ہے؛ طے ہو تو دل آزاری سے بچا جا سکتا ہے۔',
 'Is there anything you would like to keep strictly between the two of you?',
 'کیا کوئی بات ہے جو آپ سختی سے صرف اپنے درمیان رکھنا چاہیں گے؟'),

('privacy_boundaries', 40,
 'How would you like to handle family photos and personal details on social media?',
 'سوشل میڈیا پر خاندان کی تصاویر اور ذاتی معلومات کے بارے میں آپ کیا طریقہ اپنانا چاہیں گے؟',
 '[
   {"id":"a","en":"Avoid sharing family photos publicly","ur":"خاندان کی تصاویر عوامی طور پر شیئر نہ کرنا"},
   {"id":"b","en":"Share only with trusted people, with both partners’ permission","ur":"صرف قابلِ اعتماد لوگوں سے، دونوں کی اجازت کے ساتھ"},
   {"id":"c","en":"Share occasionally, always asking first","ur":"کبھی کبھی، ہمیشہ پہلے پوچھ کر"},
   {"id":"d","en":"Decide together as the need comes up","ur":"ضرورت پر مل کر طے کرنا"}
 ]'::jsonb,
 'Online sharing is hard to undo. Agreed boundaries protect modesty, safety and dignity.',
 'آن لائن شیئر کی ہوئی چیز واپس لینا مشکل ہوتا ہے؛ طے شدہ حدود حیا، تحفظ اور عزت کی حفاظت کرتی ہیں۔',
 'What would make you uncomfortable if it were shared online?',
 'کون سی چیز آن لائن شیئر ہونے پر آپ کو بے چینی ہوگی؟'),

('privacy_boundaries', 41,
 'How do you feel about phones, messages and personal space between spouses?',
 'میاں بیوی کے درمیان فون، پیغامات اور ذاتی جگہ کے بارے میں آپ کا کیا خیال ہے؟',
 '[
   {"id":"a","en":"Each person has reasonable privacy, built on trust","ur":"ہر فرد کو معقول رازداری ملے، جو اعتماد پر مبنی ہو"},
   {"id":"b","en":"Open and transparent with each other","ur":"ایک دوسرے سے کھلے اور شفاف رہنا"},
   {"id":"c","en":"Private by default, shared when asked","ur":"عام طور پر نجی، مانگنے پر بتانا"},
   {"id":"d","en":"Discuss comfort levels openly and revisit them over time","ur":"آرام کی حدود پر کھل کر بات کرنا اور وقت کے ساتھ جائزہ لینا"}
 ]'::jsonb,
 'Trust and personal space can mean different things to each person. Honest talk avoids suspicion.',
 'اعتماد اور ذاتی جگہ کا مطلب ہر شخص کے لیے مختلف ہو سکتا ہے؛ کھلی بات چیت شک سے بچاتی ہے۔',
 'What makes you feel trusted?',
 'کس بات سے آپ کو لگتا ہے کہ آپ پر اعتماد کیا جاتا ہے؟'),

('privacy_boundaries', 42,
 'How would you like to set boundaries with friends and colleagues of the opposite gender?',
 'مخالف جنس کے دوستوں اور ساتھیوں کے ساتھ آپ حدود کیسے طے کرنا چاہیں گے؟',
 '[
   {"id":"a","en":"Keep interactions professional and limited to need","ur":"تعلقات پیشہ ورانہ اور ضرورت تک محدود رکھنا"},
   {"id":"b","en":"Be open with each other about such interactions","ur":"ایسے رابطوں کے بارے میں ایک دوسرے سے کھلی بات رکھنا"},
   {"id":"c","en":"Follow the guidance of faith and our shared comfort levels","ur":"دینی رہنمائی اور باہمی آرام کے مطابق چلنا"},
   {"id":"d","en":"Talk it through together before deciding","ur":"فیصلے سے پہلے مل کر بات کرنا"}
 ]'::jsonb,
 'Boundaries help protect trust and modesty. Shared understanding matters more than assumptions.',
 'حدود اعتماد اور حیا کی حفاظت کرتی ہیں؛ مفروضوں کے بجائے مشترکہ سمجھ زیادہ اہم ہے۔',
 'What boundaries would help you feel secure?',
 'کون سی حدود آپ کو تحفظ کا احساس دیں گی؟'),

-- ---------- Health and wellbeing ----------
('health_wellbeing', 43,
 'How would you like to support each other when one of you is unwell or tired?',
 'جب آپ میں سے کوئی بیمار یا تھکا ہوا ہو تو ایک دوسرے کا ساتھ کیسے دینا چاہیں گے؟',
 '[
   {"id":"a","en":"Offer care and practical help at home","ur":"دیکھ بھال اور گھر میں عملی مدد"},
   {"id":"b","en":"Give rest and space, while checking in kindly","ur":"آرام اور جگہ دینا، اور نرمی سے خبر لیتے رہنا"},
   {"id":"c","en":"Help arrange medical care when needed","ur":"ضرورت پر علاج معالجے کے انتظام میں مدد"},
   {"id":"d","en":"Pray for each other and stay patient together","ur":"ایک دوسرے کے لیے دعا کرنا اور مل کر صبر کرنا"}
 ]'::jsonb,
 'Care in hard times builds deep trust. Knowing what helps makes support easier.',
 'مشکل وقت میں خیال رکھنا گہرا اعتماد بناتا ہے؛ یہ جاننے سے کہ کیا چیز مدد دیتی ہے، ساتھ دینا آسان ہوتا ہے۔',
 'What kind of care would make you feel most supported when unwell?',
 'بیماری میں کس طرح کی دیکھ بھال آپ کو سب سے زیادہ سہارا دے گی؟'),

('health_wellbeing', 44,
 'How do you feel about seeking help from doctors or counselors when needed?',
 'ضرورت پڑنے پر معالج یا مشیر سے مدد لینے کے بارے میں آپ کا کیا خیال ہے؟',
 '[
   {"id":"a","en":"Seek help early, without hesitation","ur":"بلا ہچکچاہٹ جلد مدد لینا"},
   {"id":"b","en":"Seek help when it becomes necessary","ur":"جب ضرورت ہو تو مدد لینا"},
   {"id":"c","en":"I feel hesitant, but I am open to learning","ur":"ہچکچاہٹ ہے مگر سیکھنے کے لیے آمادگی ہے"},
   {"id":"d","en":"I would like to talk about this together first","ur":"پہلے اس پر مل کر بات کرنا"}
 ]'::jsonb,
 'Caring for body and mind is part of caring for family. Shared attitudes help you act in time.',
 'جسم اور ذہن کی دیکھ بھال خاندان کی دیکھ بھال کا حصہ ہے؛ مشترکہ سوچ وقت پر قدم اٹھانے میں مدد دیتی ہے۔',
 'How can you encourage each other to look after your health?',
 'آپ ایک دوسرے کو صحت کا خیال رکھنے کی ترغیب کیسے دے سکتے ہیں؟'),

('health_wellbeing', 45,
 'What daily habits help you stay well?',
 'کون سی روزمرہ عادات آپ کو صحت مند رکھنے میں مدد دیتی ہیں؟',
 '[
   {"id":"a","en":"Regular sleep and rest","ur":"باقاعدہ نیند اور آرام"},
   {"id":"b","en":"Healthy meals and moderate eating","ur":"صحت بخش اور معتدل خوراک"},
   {"id":"c","en":"Exercise or time outdoors","ur":"ورزش یا کھلی فضا میں وقت"},
   {"id":"d","en":"Prayer, reflection and time with loved ones","ur":"نماز، غور و فکر اور اپنوں کے ساتھ وقت"}
 ]'::jsonb,
 'Shared healthy routines support energy, mood and patience in daily life.',
 'مشترکہ صحت مند معمولات توانائی، مزاج اور صبر میں مدد دیتے ہیں۔',
 'Which habit could you build together?',
 'کون سی عادت آپ مل کر اپنا سکتے ہیں؟'),

-- ---------- Long-term goals ----------
('long_term_goals', 46,
 'Where do you hope to be in five years as a couple?',
 'پانچ سال بعد آپ بطور جوڑا خود کو کہاں دیکھنا چاہتے ہیں؟',
 '[
   {"id":"a","en":"Settled at home with stable work and a growing family","ur":"مستحکم گھر اور کام کے ساتھ، بڑھتے ہوئے خاندان کے ساتھ"},
   {"id":"b","en":"Growing in faith and knowledge together","ur":"ایمان اور علم میں مل کر آگے بڑھتے ہوئے"},
   {"id":"c","en":"Building something, such as a business or a project","ur":"کچھ بناتے ہوئے، جیسے کاروبار یا کوئی منصوبہ"},
   {"id":"d","en":"Serving others and giving back","ur":"دوسروں کی خدمت اور معاشرے کے لیے کچھ کرتے ہوئے"}
 ]'::jsonb,
 'Sharing long-term hopes helps you walk in the same direction.',
 'طویل مدتی امیدیں بتانے سے آپ ایک ہی سمت میں چل سکتے ہیں۔',
 'What is one goal you would like to achieve together?',
 'ایسا کون سا ایک مقصد ہے جو آپ مل کر حاصل کرنا چاہتے ہیں؟'),

('long_term_goals', 47,
 'Do you hope to perform Hajj or Umrah, or travel together someday?',
 'کیا آپ کسی دن حج، عمرہ یا مل کر سفر کی خواہش رکھتے ہیں؟',
 '[
   {"id":"a","en":"Yes, it is an important goal for us","ur":"جی، یہ ہمارے لیے اہم مقصد ہے"},
   {"id":"b","en":"Yes, when we are able to","ur":"جی، جب استطاعت ہو"},
   {"id":"c","en":"I would like to travel for other reasons, such as visiting family","ur":"دوسرے مقاصد کے لیے سفر کی خواہش ہے، جیسے خاندان سے ملنا"},
   {"id":"d","en":"Not a priority right now","ur":"فی الحال ترجیح نہیں"}
 ]'::jsonb,
 'Dreams and travel plans show what each person values and can bring you closer.',
 'خواب اور سفر کے منصوبے بتاتے ہیں کہ ہر شخص کے لیے کیا اہم ہے اور آپ کو قریب لا سکتے ہیں۔',
 'Is there a place you would love to visit together?',
 'کیا کوئی ایسی جگہ ہے جسے آپ مل کر دیکھنا چاہیں گے؟'),

('long_term_goals', 48,
 'How would you like to grow together as the years pass?',
 'وقت گزرنے کے ساتھ آپ ایک ساتھ کیسے آگے بڑھنا چاہیں گے؟',
 '[
   {"id":"a","en":"Learning together, such as classes or books","ur":"مل کر سیکھنا، جیسے کلاسیں یا کتابیں"},
   {"id":"b","en":"Regular family time and traditions","ur":"باقاعدہ خاندانی وقت اور روایات"},
   {"id":"c","en":"Regular check-ins about how we are doing","ur":"باقاعدہ جائزہ کہ ہم کیسا چل رہے ہیں"},
   {"id":"d","en":"Supporting each other’s separate interests","ur":"ایک دوسرے کی الگ دلچسپیوں میں تعاون"}
 ]'::jsonb,
 'Marriage grows through small, regular efforts. Choosing habits together keeps it alive.',
 'نکاح چھوٹی، باقاعدہ کوششوں سے پروان چڑھتا ہے؛ مل کر عادات طے کرنے سے رشتہ تازہ رہتا ہے۔',
 'What small habit could you start this month?',
 'اس مہینے آپ کون سی چھوٹی عادت شروع کر سکتے ہیں؟'),

-- ---------- Important limits ----------
('deal_breakers', 49,
 'Which of these would you most want clear agreement on before marriage?',
 'نکاح سے پہلے آپ کس بات پر سب سے زیادہ واضح اتفاق چاہیں گے؟',
 '[
   {"id":"a","en":"How faith will be practised at home","ur":"گھر میں دین پر عمل کا طریقہ"},
   {"id":"b","en":"Money and financial responsibilities","ur":"مال اور مالی ذمہ داریاں"},
   {"id":"c","en":"Where and how we will live","ur":"ہم کہاں اور کیسے رہیں گے"},
   {"id":"d","en":"Children and family plans","ur":"اولاد اور خاندانی منصوبے"}
 ]'::jsonb,
 'Knowing which topics matter most to each of you helps you focus your conversations.',
 'یہ جاننا کہ آپ دونوں کے لیے کون سے موضوعات سب سے اہم ہیں، بات چیت کو درست سمت دیتا ہے۔',
 'Why is this topic so important to you?',
 'یہ موضوع آپ کے لیے اتنا اہم کیوں ہے؟'),

('deal_breakers', 50,
 'If you find you do not agree on an important matter, what would you prefer to do?',
 'اگر کسی اہم معاملے پر اتفاق نہ ہو تو آپ کیا کرنا پسند کریں گے؟',
 '[
   {"id":"a","en":"Talk calmly and give it time","ur":"پُرسکون بات چیت اور کچھ وقت دینا"},
   {"id":"b","en":"Seek guidance from a trusted elder, counselor or scholar","ur":"کسی قابلِ اعتماد بزرگ، مشیر یا عالم سے رہنمائی لینا"},
   {"id":"c","en":"Look for a compromise that respects both of us","ur":"ایسا حل ڈھونڈنا جو دونوں کا احترام کرے"},
   {"id":"d","en":"Take more time before making any decision","ur":"کوئی فیصلہ کرنے سے پہلے مزید وقت لینا"}
 ]'::jsonb,
 'Disagreement before marriage is normal and useful. How you handle it shows how you will handle the future.',
 'نکاح سے پہلے اختلاف معمول کی اور مفید بات ہے؛ آپ اسے جیسے سنبھالتے ہیں وہ مستقبل کی جھلک دیتا ہے۔',
 'What would you need to feel confident about moving forward?',
 'آگے بڑھنے کے لیے آپ کو کس چیز سے اطمینان ملے گا؟')

on conflict (sort_order) do nothing;