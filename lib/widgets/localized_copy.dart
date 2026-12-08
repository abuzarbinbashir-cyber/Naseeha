import 'package:flutter/widgets.dart';

String localizedCopy(BuildContext context, String english, String urdu) {
  return Localizations.localeOf(context).languageCode == 'ur' ? urdu : english;
}
