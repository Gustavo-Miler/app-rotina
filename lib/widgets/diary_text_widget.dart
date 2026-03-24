import 'package:flutter/material.dart';
import '../models/diary_entry_service.dart';

class DiaryTextWidget extends StatefulWidget {
  final String dateKey;

  const DiaryTextWidget({super.key, required this.dateKey});

  @override
  State<DiaryTextWidget> createState() => _DiaryTextWidgetState();
}

class _DiaryTextWidgetState extends State<DiaryTextWidget> {
  final DiaryEntryService _service = DiaryEntryService();
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: _service.getEntry(widget.dateKey));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(72, 0, 16, 16),
      child: TextField(
        controller: _controller,
        maxLines: null,
        keyboardType: TextInputType.multiline,
        style: const TextStyle(
          fontSize: 16,
          color: Color(0xFF3E2723),
          height: 2.0,
        ),
        decoration: const InputDecoration(
          border: InputBorder.none,
          hintText: 'Escreva sobre o seu dia...',
          hintStyle: TextStyle(
            color: Colors.grey,
            fontSize: 16,
            height: 2.0,
          ),
        ),
        onChanged: (value) {
          _service.saveEntry(widget.dateKey, value);
        },
      ),
    );
  }
}