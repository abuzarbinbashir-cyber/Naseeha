import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/app_localizations.dart';
import '../models/emergency_contact_model.dart';
import '../services/emergency_service.dart';
import '../widgets/info_panel.dart';
import '../widgets/localized_copy.dart';
import '../widgets/naseeha_app_bar.dart';
import '../widgets/safety_banner.dart';

class EmergencyScreen extends StatefulWidget {
  const EmergencyScreen({super.key});

  @override
  State<EmergencyScreen> createState() => _EmergencyScreenState();
}

class _EmergencyScreenState extends State<EmergencyScreen> {
  static const _categoryOrder = [
    'emergency',
    'women_safety',
    'child',
    'mental_health',
    'legal',
    'cyber',
    'counseling',
  ];

  List<EmergencyContact> _contacts = EmergencyService.fallbackContacts;
  bool _usingFallback = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final list = await EmergencyService().fetchContacts();
      if (!mounted || list.isEmpty) return;
      setState(() {
        _contacts = list;
        _usingFallback = false;
      });
    } catch (_) {
      // Keep the saved basic numbers.
    }
  }

  Future<void> _call(EmergencyContact contact) async {
    final messenger = ScaffoldMessenger.of(context);
    final failed = localizedCopy(
      context,
      'Could not open the phone. Please dial ${contact.phone}.',
      'فون نہیں کھل سکا۔ براہِ کرم ${contact.phone} ڈائل کریں۔',
    );
    try {
      final opened = await launchUrl(
        Uri(scheme: 'tel', path: contact.dialNumber),
      );
      if (!opened) messenger.showSnackBar(SnackBar(content: Text(failed)));
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(failed)));
    }
  }

  String _categoryTitle(BuildContext context, String key) {
    switch (key) {
      case 'emergency':
        return localizedCopy(context, 'Emergency: call now', 'ہنگامی: ابھی کال کریں');
      case 'women_safety':
        return localizedCopy(context, 'Women’s safety', 'خواتین کا تحفظ');
      case 'child':
        return localizedCopy(context, 'Child protection', 'بچوں کا تحفظ');
      case 'mental_health':
        return localizedCopy(context, 'Mental health', 'ذہنی صحت');
      case 'legal':
        return localizedCopy(context, 'Legal help', 'قانونی مدد');
      case 'cyber':
        return localizedCopy(context, 'Online safety', 'آن لائن تحفظ');
      case 'counseling':
        return localizedCopy(context, 'Counselling', 'مشاورت');
      default:
        return key;
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final languageCode = Localizations.localeOf(context).languageCode;

    final grouped = <String, List<EmergencyContact>>{};
    for (final contact in _contacts) {
      grouped.putIfAbsent(contact.category, () => []).add(contact);
    }
    final keys = [
      ..._categoryOrder.where(grouped.containsKey),
      ...grouped.keys.where((k) => !_categoryOrder.contains(k)),
    ];
    final showCountry = _contacts.map((c) => c.countryCode).toSet().length > 1;

    return Scaffold(
      appBar: NaseehaAppBar(title: Text(strings.emergency)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
              children: [
                InfoPanel(
                  icon: Icons.health_and_safety_outlined,
                  title: strings.emergencyTitle,
                  message: strings.emergencyBody,
                ),
                const SizedBox(height: 20),
                for (final key in keys) ...[
                  Text(
                    _categoryTitle(context, key),
                    style: theme.textTheme.titleLarge,
                  ),
                  const SizedBox(height: 10),
                  for (final contact in grouped[key]!) ...[
                    _ContactCard(
                      contact: contact,
                      urgent: key == 'emergency',
                      languageCode: languageCode,
                      showCountry: showCountry,
                      onCall: () => _call(contact),
                    ),
                    const SizedBox(height: 10),
                  ],
                  const SizedBox(height: 10),
                ],
                if (_usingFallback)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Text(
                      localizedCopy(
                        context,
                        'Showing the saved basic numbers. Connect to the internet to see the full list.',
                        'محفوظ شدہ بنیادی نمبر دکھائے جا رہے ہیں۔ مکمل فہرست کے لیے انٹرنیٹ سے جڑیں۔',
                      ),
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                _ExpandCard(
                  icon: Icons.shield_outlined,
                  title: localizedCopy(
                    context,
                    'Make a safety plan',
                    'حفاظتی منصوبہ بنائیں',
                  ),
                  items: [
                    localizedCopy(
                      context,
                      'Decide on a safe place you can go quickly, such as the home of a trusted relative or friend.',
                      'کوئی محفوظ جگہ پہلے سے طے رکھیں جہاں آپ جلدی پہنچ سکیں، جیسے کسی قابلِ اعتماد رشتہ دار یا دوست کا گھر۔',
                    ),
                    localizedCopy(
                      context,
                      'Keep your phone charged and the emergency numbers on this page saved.',
                      'اپنا فون چارج رکھیں اور اس صفحے کے ہنگامی نمبر محفوظ کر لیں۔',
                    ),
                    localizedCopy(
                      context,
                      'Keep copies of important papers (CNIC, nikah nama, medical papers) and some money with someone you trust.',
                      'اہم کاغذات (شناختی کارڈ، نکاح نامہ، طبی کاغذات) کی نقول اور کچھ رقم کسی قابلِ اعتماد شخص کے پاس رکھیں۔',
                    ),
                    localizedCopy(
                      context,
                      'Agree a code word with a trusted person that means "I need help".',
                      'کسی قابلِ اعتماد شخص کے ساتھ ایک خفیہ لفظ طے کریں جس کا مطلب ہو "مجھے مدد چاہیے"۔',
                    ),
                    localizedCopy(
                      context,
                      'If you can, tell a trusted family member, scholar or counselor what is happening. You do not have to face it alone.',
                      'ممکن ہو تو کسی قابلِ اعتماد رشتہ دار، عالم یا مشیر کو بتائیں کہ کیا ہو رہا ہے۔ آپ کو اکیلے سہنے کی ضرورت نہیں۔',
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _ExpandCard(
                  icon: Icons.warning_amber_outlined,
                  title: localizedCopy(
                    context,
                    'Signs of unsafe behaviour',
                    'غیر محفوظ رویے کی علامات',
                  ),
                  items: [
                    localizedCopy(
                      context,
                      'Hitting, pushing, or threatening to hurt you or others.',
                      'مارنا، دھکا دینا، یا آپ کو یا دوسروں کو نقصان پہنچانے کی دھمکی دینا۔',
                    ),
                    localizedCopy(
                      context,
                      'Controlling your phone, money, movement or who you can meet.',
                      'آپ کے فون، پیسوں، آنے جانے یا ملنے جلنے پر قابو رکھنا۔',
                    ),
                    localizedCopy(
                      context,
                      'Forcing you to do something against your will.',
                      'آپ کی مرضی کے خلاف کوئی کام کروانا۔',
                    ),
                    localizedCopy(
                      context,
                      'Constant insults, humiliation or making you afraid.',
                      'مسلسل توہین، تذلیل یا خوف میں رکھنا۔',
                    ),
                    localizedCopy(
                      context,
                      'Keeping you away from your family and friends.',
                      'آپ کو خاندان اور دوستوں سے دور رکھنا۔',
                    ),
                  ],
                  footer: localizedCopy(
                    context,
                    'None of this is acceptable, and it is not your fault. Asking for help is right.',
                    'ان میں سے کوئی بات قابلِ قبول نہیں، اور یہ آپ کی غلطی نہیں۔ مدد مانگنا درست ہے۔',
                  ),
                ),
                const SizedBox(height: 16),
                InfoPanel(
                  icon: Icons.volunteer_activism_outlined,
                  title: localizedCopy(
                    context,
                    'Talk to someone you trust',
                    'کسی قابلِ اعتماد شخص سے بات کریں',
                  ),
                  message: localizedCopy(
                    context,
                    'A trusted scholar or counselor can support you spiritually and practically. Your safety comes first.',
                    'کوئی قابلِ اعتماد عالم یا مشیر روحانی اور عملی طور پر آپ کا ساتھ دے سکتا ہے۔ آپ کی حفاظت سب سے پہلے ہے۔',
                  ),
                ),
                const SizedBox(height: 16),
                SafetyBanner(message: strings.safetyNote),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard({
    required this.contact,
    required this.urgent,
    required this.languageCode,
    required this.showCountry,
    required this.onCall,
  });

  final EmergencyContact contact;
  final bool urgent;
  final String languageCode;
  final bool showCountry;
  final VoidCallback onCall;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final description = contact.description(languageCode);
    final name = showCountry
        ? '${contact.name(languageCode)} (${contact.countryCode})'
        : contact.name(languageCode);
    return Card(
      color: urgent ? colors.errorContainer : null,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: urgent ? colors.onErrorContainer : null,
                    ),
                  ),
                  if (description.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        height: 1.5,
                        color: urgent ? colors.onErrorContainer : null,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 12),
            FilledButton.icon(
              onPressed: onCall,
              style: urgent
                  ? FilledButton.styleFrom(
                      backgroundColor: colors.error,
                      foregroundColor: colors.onError,
                    )
                  : null,
              icon: const Icon(Icons.call),
              label: Directionality(
                textDirection: TextDirection.ltr,
                child: Text(contact.phone),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExpandCard extends StatelessWidget {
  const _ExpandCard({
    required this.icon,
    required this.title,
    required this.items,
    this.footer,
  });

  final IconData icon;
  final String title;
  final List<String> items;
  final String? footer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        shape: const Border(),
        collapsedShape: const Border(),
        leading: Icon(icon, color: theme.colorScheme.primary),
        title: Text(title, style: theme.textTheme.titleMedium),
        childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final item in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Icon(
                      Icons.circle,
                      size: 6,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      item,
                      style: theme.textTheme.bodyMedium?.copyWith(height: 1.6),
                    ),
                  ),
                ],
              ),
            ),
          if (footer != null)
            Text(
              footer!,
              style: theme.textTheme.bodyMedium?.copyWith(
                height: 1.6,
                fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    );
  }
}