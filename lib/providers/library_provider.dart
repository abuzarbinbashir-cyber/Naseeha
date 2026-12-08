import 'package:flutter/foundation.dart';

import '../models/library_book_model.dart';
import '../models/quran_item_model.dart';
import '../services/library_service.dart';

class LibraryProvider extends ChangeNotifier {
  LibraryProvider(this._service);

  static const quranKey = 'quran';

  final LibraryService _service;
  final Map<String, List<LibraryBook>> _books = {};
  final Set<String> _loading = {};
  final Set<String> _loaded = {};
  final Map<String, Object> _errors = {};
  List<QuranItem> _quranItems = [];
  bool _disposed = false;

  List<LibraryBook> booksFor(String section) => _books[section] ?? const [];
  List<QuranItem> get quranItems => _quranItems;

  bool isLoading(String key) => _loading.contains(key);
  bool hasLoaded(String key) => _loaded.contains(key);
  bool hasError(String key) => _errors.containsKey(key);

  Future<void> loadBooks(String section, {bool force = false}) async {
    if (_loading.contains(section)) return;
    if (!force && _loaded.contains(section)) return;
    _loading.add(section);
    _errors.remove(section);
    _notify();
    try {
      _books[section] = await _service.fetchBooks(section);
      _loaded.add(section);
    } catch (error) {
      _errors[section] = error;
    } finally {
      _loading.remove(section);
      _notify();
    }
  }

  Future<void> loadQuran({bool force = false}) async {
    if (_loading.contains(quranKey)) return;
    if (!force && _loaded.contains(quranKey)) return;
    _loading.add(quranKey);
    _errors.remove(quranKey);
    _notify();
    try {
      _quranItems = await _service.fetchQuranItems();
      _loaded.add(quranKey);
    } catch (error) {
      _errors[quranKey] = error;
    } finally {
      _loading.remove(quranKey);
      _notify();
    }
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}