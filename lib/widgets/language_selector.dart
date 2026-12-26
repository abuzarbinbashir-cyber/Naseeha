import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../l10n/app_localizations.dart';
import '../providers/language_provider.dart';

class LanguageSelector extends StatelessWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final language = context.watch<LanguageProvider>();
    return Semantics(
      label: strings.language,
      child: Align(
        alignment: AlignmentDirectional.centerEnd,
        child: DropdownButton<String>(
          value: language.locale.languageCode,
          icon: const Icon(Icons.language),
          underline: const SizedBox.shrink(),
          items: [
            DropdownMenuItem(value: 'ur', child: Text(strings.urdu)),
            DropdownMenuItem(value: 'en', child: Text(strings.english)),
          ],
          onChanged: (value) async {
            if (value == null) return;
            try {
              await language.setLanguage(value);
            } catch (error) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      error is AuthException ? error.message : error.toString(),
                    ),
                  ),
                );
              }
            }
          },
        ),
      ),
    );
  }
}
