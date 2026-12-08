import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/routes.dart';
import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../widgets/geometric_motif.dart';
import '../widgets/localized_copy.dart';
import '../widgets/safety_banner.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(strings.appTitle),
        actions: [
          IconButton(
            tooltip: strings.profile,
            onPressed: () => context.push(Routes.profile),
            icon: const Icon(Icons.person_outline),
          ),
          IconButton(
            tooltip: strings.settings,
            onPressed: () => context.push(Routes.settings),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
          children: [
            _WelcomeCard(
              title: strings.welcomeTitle,
              subtitle: localizedCopy(
                context,
                'Small, thoughtful steps toward a more peaceful home.',
                'پُرسکون گھر کی طرف چھوٹے، سوچے سمجھے قدم۔',
              ),
            ),
            const SizedBox(height: 18),
            SafetyBanner(
              message: strings.emergencyTitle,
              onTap: () => context.push(Routes.emergency),
            ),
            const SizedBox(height: 24),
            _SectionLabel(
              title: localizedCopy(
                context,
                'Your guidance space',
                'آپ کی رہنمائی',
              ),
              subtitle: localizedCopy(
                context,
                'Explore at your own pace',
                'اپنی رفتار سے دیکھیں',
              ),
            ),
            const SizedBox(height: 12),

            // 1) Qur'an: first in the list
            _FeatureTile(
              icon: Icons.menu_book,
              title: localizedCopy(context, 'Qur’an', 'قرآنِ پاک'),
              subtitle: localizedCopy(
                context,
                'Full Qur’an and Para 1 to 30',
                'مکمل قرآن اور پارہ ۱ تا ۳۰',
              ),
              onTap: () => context.push(Routes.quran),
            ),
            const SizedBox(height: 10),

            // 2) Read before marriage
            _FeatureTile(
              icon: Icons.local_library_outlined,
              title: localizedCopy(
                context,
                'Read before marriage',
                'شادی سے پہلے پڑھیں',
              ),
              subtitle: localizedCopy(
                context,
                'Books to prepare for married life',
                'ازدواجی زندگی کی تیاری کے لیے کتابیں',
              ),
              onTap: () => context.push(Routes.readBeforeMarriage),
            ),
            const SizedBox(height: 10),

            _FeatureTile(
              icon: Icons.balance_outlined,
              title: localizedCopy(context, 'Nikah readiness', 'نکاح کی تیاری'),
              subtitle: strings.openAssessment,
              onTap: () => context.go(Routes.nikahReadiness),
            ),
            const SizedBox(height: 10),
            _FeatureTile(
              icon: Icons.article_outlined,
              title: strings.articles,
              subtitle: strings.openArticles,
              onTap: () => context.go(Routes.articles),
            ),
            const SizedBox(height: 10),
            _FeatureTile(
              icon: Icons.calendar_month_outlined,
              title: strings.course,
              subtitle: localizedCopy(
                context,
                'A 30-day learning journey',
                '۳۰ دن کا سیکھنے کا سفر',
              ),
              onTap: () => context.push(Routes.course),
            ),
            const SizedBox(height: 10),
            _FeatureTile(
              icon: Icons.chat_bubble_outline,
              title: strings.chat,
              subtitle: strings.openChat,
              onTap: () => context.go(Routes.chat),
            ),
            const SizedBox(height: 10),
            _FeatureTile(
              icon: Icons.wb_sunny_outlined,
              title: localizedCopy(
                context,
                'Daily couple check-in',
                'روزانہ حال احوال',
              ),
              subtitle: localizedCopy(
                context,
                'A quiet moment to reflect',
                'غور و فکر کا ایک پُرسکون لمحہ',
              ),
              onTap: () => context.push(Routes.checkIn),
            ),
            const SizedBox(height: 10),
            _FeatureTile(
              icon: Icons.phonelink_erase_outlined,
              title: localizedCopy(
                context,
                'Mindful screen time',
                'اسکرین کا باشعور استعمال',
              ),
              subtitle: localizedCopy(
                context,
                'Take a gentle digital pause',
                'ڈیجیٹل دنیا سے نرم وقفہ لیں',
              ),
              onTap: () => context.push(Routes.socialDetox),
            ),
            const SizedBox(height: 10),
            _FeatureTile(
              icon: Icons.groups_2_outlined,
              title: strings.community,
              subtitle: localizedCopy(
                context,
                'A respectful shared space',
                'احترام پر مبنی مشترکہ جگہ',
              ),
              onTap: () => context.push(Routes.community),
            ),
            const SizedBox(height: 10),
            _FeatureTile(
              icon: Icons.person_outline,
              title: strings.profile,
              subtitle: localizedCopy(
                context,
                'Your profile and privacy',
                'آپ کا پروفائل اور رازداری',
              ),
              onTap: () => context.push(Routes.profile),
            ),
            const SizedBox(height: 22),
            Text(
              strings.safetyNote,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 18),
            OutlinedButton.icon(
              onPressed: () async {
                try {
                  await context.read<AuthProvider>().signOut();
                } on AuthException catch (error) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(error.message)));
                  }
                }
              },
              icon: const Icon(Icons.logout),
              label: Text(strings.signOut),
            ),
          ],
        ),
      ),
    );
  }
}

class _WelcomeCard extends StatelessWidget {
  const _WelcomeCard({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: colors.primary,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Stack(
        children: [
          const PositionedDirectional(
            end: -26,
            top: -25,
            child: GeometricMotif(size: 170, color: Colors.white),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.spa_outlined, color: colors.onPrimary, size: 28),
                const SizedBox(height: 24),
                Text(
                  title,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: colors.onPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: colors.onPrimary.withValues(alpha: 0.9),
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 4),
        Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}