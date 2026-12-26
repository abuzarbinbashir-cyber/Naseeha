import 'package:material_ui/material_ui.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  ThemeMode get themeMode => _themeMode;

  /// Calm cross-fade timing used by MaterialApp when switching light/dark mode.
  Duration get themeAnimationDuration => const Duration(milliseconds: 380);
  Curve get themeAnimationCurve => Curves.easeInOutCubic;

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
  }
}
