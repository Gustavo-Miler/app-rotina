import 'package:flutter/material.dart';
import '../models/checklist_item.dart';
import '../models/checklist_service.dart';

class EditChecklistScreen extends StatefulWidget {
  const EditChecklistScreen({super.key});

  @override
  State<EditChecklistScreen> createState() => _EditChecklistScreenState();
}

class _EditChecklistScreenState extends State<EditChecklistScreen> {
  final ChecklistService _service = ChecklistService();
  late List<ChecklistItem> _items;

  @override
  void initState() {
    super.initState();
    _items = _service.getTemplates();
  }

  void _addItem() {
    setState(() {
      _items.add(ChecklistItem(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: '',
      ));
    });
  }

  void _removeItem(int index) {
    setState(() {
      _items.removeAt(index);
    });
    _service.saveTemplates(_items);
  }

  void _updateTitle(int index, String value) {
    _items[index].title = value;
    _service.saveTemplates(_items);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDE7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFFDE7),
        elevation: 0,
        title: const Text(
          'Editar Rotina',
          style: TextStyle(color: Color(0xFF5D4037)),
        ),
        iconTheme: const IconThemeData(color: Color(0xFF5D4037)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _items.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                const Icon(Icons.drag_handle, color: Colors.grey),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: TextEditingController(text: _items[index].title)
                      ..selection = TextSelection.collapsed(
                          offset: _items[index].title.length),
                    onChanged: (value) => _updateTitle(index, value),
                    decoration: InputDecoration(
                      hintText: 'Nome da tarefa',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                  onPressed: () => _removeItem(index),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF5D4037),
        onPressed: _addItem,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}