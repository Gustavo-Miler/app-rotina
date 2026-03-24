import 'package:flutter/material.dart';
import '../models/checklist_item.dart';
import '../models/checklist_service.dart';

class ChecklistWidget extends StatefulWidget {
  final String dateKey;

  const ChecklistWidget({super.key, required this.dateKey});

  @override
  State<ChecklistWidget> createState() => _ChecklistWidgetState();
}

class _ChecklistWidgetState extends State<ChecklistWidget> {
  final ChecklistService _service = ChecklistService();
  late List<ChecklistItem> _items;

  @override
  void initState() {
    super.initState();
    _items = _service.getStateForDate(widget.dateKey);
  }

  void _toggle(int index) {
    setState(() {
      _items[index].isDone = !_items[index].isDone;
    });
    _service.saveStateForDate(widget.dateKey, _items);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(64, 8, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Rotina do dia',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Color(0xFF5D4037),
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 4),
          ..._items.map((item) => GestureDetector(
                onTap: () => _toggle(_items.indexOf(item)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Icon(
                        item.isDone
                            ? Icons.check_box
                            : Icons.check_box_outline_blank,
                        color: item.isDone
                            ? const Color(0xFF5D4037)
                            : Colors.grey,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        item.title,
                        style: TextStyle(
                          fontSize: 15,
                          color: const Color(0xFF3E2723),
                          decoration: item.isDone
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}