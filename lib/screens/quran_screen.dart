import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/quran_item_model.dart';
import '../providers/library_provider.dart';
import '../utils/open_link.dart';
import '../widgets/info_panel.dart';
import '../widgets/localized_copy.dart';
import '../widgets/naseeha_app_bar.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_header.dart';

class QuranScreen extends StatefulWidget {
  const QuranScreen({super.key});

  @override
  State<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends State<QuranScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<LibraryProvider>().loadQuran(force: true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final library = context.watch<LibraryProvider>();
    const key = LibraryProvider.quranKey;

    QuranItem? full;
    final paras = <QuranItem>[];
    for (final item in library.quranItems) {
      if (item.isFull) {
        full ??= item;
      } else {
        paras.add(item);
      }
    }

    final children = <Widget>[
      ScreenHeader(
        icon: Icons.menu_book,
        title: localizedCopy(context, 'Qur’an', 'قرآنِ پاک'),
        subtitle: localizedCopy(
          context,
          'Read the full Qur’an, or one para at a time.',
          'پورا قرآن پڑھیں، یا ایک ایک پارہ۔',
        ),
      ),
      const SizedBox(height: 22),
    ];

    if (library.isLoading(key) && !library.hasLoaded(key)) {
      children.add(
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 48),
          child: Center(child: CircularProgressIndicator()),
        ),
      );
    } else if (library.hasError(key) && !library.hasLoaded(key)) {
      children.addAll([
        InfoPanel(
          icon: Icons.cloud_off_outlined,
          title: strings.somethingWentWrong,
          message: localizedCopy(
            context,
            'We could not load the list. Please check your connection and try again.',
            'فہرست لوڈ نہیں ہو سکی۔ اپنا انٹرنیٹ دیکھیں اور دوبارہ کوشش کریں۔',
          ),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: localizedCopy(context, 'Try again', 'دوبارہ کوشش کریں'),
          onPressed: () => library.loadQuran(force: true),
        ),
      ]);
    } else if (full == null && paras.isEmpty) {
      children.add(
        InfoPanel(
          icon: Icons.pending_outlined,
          title: localizedCopy(
            context,
            'Coming soon',
            'جلد دستیاب ہوگا',
          ),
          message: localizedCopy(
            context,
            'The Qur’an list is not available yet.',
            'قرآن کی فہرست ابھی دستیاب نہیں۔',
          ),
        ),
      );
    } else {
      if (full != null) {
        children
          ..add(_FullQuranCard(item: full))
          ..add(const SizedBox(height: 24));
      }
      if (paras.isNotEmpty) {
        children
          ..add(
            Text(
              localizedCopy(context, 'Para 1 to 30', 'پارہ ۱ تا ۳۰'),
              style: Theme.of(context).textTheme.titleLarge,
            ),
          )
          ..add(const SizedBox(height: 12));
        for (final para in paras) {
          children
            ..add(_ParaTile(item: para))
            ..add(const SizedBox(height: 10));
        }
      }
    }

    return Scaffold(
      appBar: NaseehaAppBar(
        title: Text(localizedCopy(context, 'Qur’an', 'قرآنِ پاک')),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
          children: children,
        ),
      ),
    );
  }
}

class _FullQuranCard extends StatelessWidget {
  const _FullQuranCard({required this.item});

  final QuranItem item;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final theme = Theme.of(context);
    return Card(
      color: colors.primary,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => openExternalLink(context, item.fileUrl),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Row(
            children: [
              Icon(Icons.menu_book, color: colors.onPrimary, size: 38),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      localizedCopy(context, 'Full Qur’an', 'مکمل قرآنِ پاک'),
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: colors.onPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (item.nameAr.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        item.nameAr,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: colors.onPrimary.withValues(alpha: 0.9),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Icon(
                item.hasFile ? Icons.open_in_new : Icons.hourglass_empty,
                color: colors.onPrimary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ParaTile extends StatelessWidget {
  const _ParaTile({required this.item});

  final QuranItem item;

  @override
  Widget build(BuildContext context) {
    final number = item.paraNumber ?? 0;
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';
    final subtitle = isUrdu || item.nameEn.isEmpty
        ? item.nameAr
        : '${item.nameEn} · ${item.nameAr}';
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        leading: CircleAvatar(
          backgroundColor: Theme.of(
            context,
          ).colorScheme.primary.withValues(alpha: 0.1),
          foregroundColor: Theme.of(context).colorScheme.primary,
          child: Text('$number'),
        ),
        title: Text(localizedCopy(context, 'Para $number', 'پارہ $number')),
        subtitle: subtitle.isEmpty ? null : Text(subtitle),
        trailing: Icon(
          item.hasFile ? Icons.open_in_new : Icons.hourglass_empty,
        ),
        onTap: () => openExternalLink(context, item.fileUrl),
      ),
    );
  }
}