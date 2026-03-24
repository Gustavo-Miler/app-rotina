import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import 'page_element.dart';

class PageElementService {
  static const _prefix = 'elements_';
  final Box _box = Hive.box('diary');

  List<PageElement> getElementsForDate(String dateKey) {
    final raw = _box.get('$_prefix$dateKey');
    if (raw == null) return [];
    final List decoded = jsonDecode(raw);
    return decoded.map((e) => PageElement.fromMap(e)).toList();
  }

  void saveElementsForDate(String dateKey, List<PageElement> elements) {
    final encoded = jsonEncode(elements.map((e) => e.toMap()).toList());
    _box.put('$_prefix$dateKey', encoded);
  }
}