import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import 'checklist_item.dart';

class ChecklistService {
  static const _templatesKey = 'checklist_templates';
  static const _statesPrefix = 'checklist_state_';

  final Box _box = Hive.box('diary');

  // Retorna as tarefas modelo (sem estado de check)
  List<ChecklistItem> getTemplates() {
    final raw = _box.get(_templatesKey);
    if (raw == null) return _defaultTasks();
    final List decoded = jsonDecode(raw);
    return decoded.map((e) => ChecklistItem.fromMap(e)).toList();
  }

  // Salva as tarefas modelo
  void saveTemplates(List<ChecklistItem> items) {
    final encoded = jsonEncode(items.map((e) => e.toMap()).toList());
    _box.put(_templatesKey, encoded);
  }

  // Retorna o estado do checklist para um dia específico
  List<ChecklistItem> getStateForDate(String dateKey) {
    final raw = _box.get('$_statesPrefix$dateKey');
    if (raw == null) {
      // Primeiro acesso do dia: copia os templates sem check
      return getTemplates().map((e) => ChecklistItem(
            id: e.id,
            title: e.title,
            isDone: false,
          )).toList();
    }
    final List decoded = jsonDecode(raw);
    return decoded.map((e) => ChecklistItem.fromMap(e)).toList();
  }

  // Salva o estado do checklist para um dia específico
  void saveStateForDate(String dateKey, List<ChecklistItem> items) {
    final encoded = jsonEncode(items.map((e) => e.toMap()).toList());
    _box.put('$_statesPrefix$dateKey', encoded);
  }

  List<ChecklistItem> _defaultTasks() => [
        ChecklistItem(id: '1', title: 'Beber água'),
        ChecklistItem(id: '2', title: 'Fazer exercício'),
        ChecklistItem(id: '3', title: 'Ler por 15 minutos'),
      ];
}