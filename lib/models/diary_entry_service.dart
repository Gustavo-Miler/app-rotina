import 'package:hive_flutter/hive_flutter.dart';

class DiaryEntryService {
  static const _prefix = 'entry_';
  final Box _box = Hive.box('diary');

  String getEntry(String dateKey) {
    return _box.get('$_prefix$dateKey') ?? '';
  }

  void saveEntry(String dateKey, String text) {
    _box.put('$_prefix$dateKey', text);
  }
}