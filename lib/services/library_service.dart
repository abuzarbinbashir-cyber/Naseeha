import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/library_book_model.dart';
import '../models/quran_item_model.dart';

class LibraryService {
  LibraryService({SupabaseClient? client})
    : _client = client ?? Supabase.instance.client;

  static const hadithSection = 'hadith';
  static const readBeforeMarriageSection = 'read_before_marriage';

  final SupabaseClient _client;

  Future<List<LibraryBook>> fetchBooks(String section) async {
    final rows = await _client
        .from('library_books')
        .select()
        .eq('section', section)
        .eq('is_published', true)
        .order('sort_order', ascending: true)
        .order('title_en', ascending: true);
    return List<Map<String, dynamic>>.from(
      rows,
    ).map(LibraryBook.fromMap).toList();
  }

  Future<List<QuranItem>> fetchQuranItems() async {
    final rows = await _client
        .from('quran_items')
        .select()
        .eq('is_published', true)
        .order('sort_order', ascending: true);
    return List<Map<String, dynamic>>.from(
      rows,
    ).map(QuranItem.fromMap).toList();
  }
}