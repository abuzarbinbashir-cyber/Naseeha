import 'package:flutter/foundation.dart';

import '../models/article_model.dart';
import '../services/article_service.dart';

class ArticleProvider extends ChangeNotifier {
  ArticleProvider(this._service);

  final ArticleService _service;
  List<ArticleModel> _items = [];
  String? _category;
  bool _loading = false;
  bool _loaded = false;
  bool _disposed = false;
  Object? _error;

  bool get isLoading => _loading;
  bool get hasLoaded => _loaded;
  bool get hasError => _error != null;
  String? get selectedCategory => _category;
  List<ArticleModel> get all => _items;

  List<String> get categories {
    final set = _items.map((a) => a.category).where((c) => c.isNotEmpty).toSet();
    return set.toList()..sort();
  }

  List<ArticleModel> get visible => _category == null
      ? _items
      : _items.where((a) => a.category == _category).toList();

  void selectCategory(String? category) {
    _category = category;
    _notify();
  }

  Future<void> load({bool force = false}) async {
    if (_loading) return;
    if (!force && _loaded) return;
    _loading = true;
    _error = null;
    _notify();
    try {
      _items = await _service.fetchApproved();
      _loaded = true;
      if (_category != null && !categories.contains(_category)) {
        _category = null;
      }
    } catch (error) {
      _error = error;
    } finally {
      _loading = false;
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