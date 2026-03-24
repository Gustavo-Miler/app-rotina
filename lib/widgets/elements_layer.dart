import 'dart:math';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/page_element.dart';
import '../models/page_element_service.dart';
import 'draggable_element.dart';

class ElementsLayer extends StatefulWidget {
  final String dateKey;

  const ElementsLayer({super.key, required this.dateKey});

  @override
  State<ElementsLayer> createState() => ElementsLayerState();
}

class ElementsLayerState extends State<ElementsLayer> {
  final PageElementService _service = PageElementService();
  late List<PageElement> _elements;
  final Random _random = Random();
  String? _selectedId;

  @override
  void initState() {
    super.initState();
    _elements = _service.getElementsForDate(widget.dateKey);
  }

  void _save() {
    _service.saveElementsForDate(widget.dateKey, _elements);
  }

  double _randomRotation() => (_random.nextDouble() - 0.5) * 0.3;

  void addPostIt() async {
    final controller = TextEditingController();
    final text = await showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFFFFFDE7),
        title: const Text('Novo Post-it'),
        content: TextField(
          controller: controller,
          maxLines: 4,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Escreva aqui...'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('Colar'),
          ),
        ],
      ),
    );

    if (text != null && text.isNotEmpty) {
      setState(() {
        _elements.add(PageElement(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          type: ElementType.postIt,
          x: 60 + _random.nextDouble() * 150,
          y: 100 + _random.nextDouble() * 100,
          text: text,
          rotation: _randomRotation(),
        ));
      });
      _save();
    }
  }

  void addPolaroid() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _elements.add(PageElement(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          type: ElementType.polaroid,
          x: 60 + _random.nextDouble() * 150,
          y: 100 + _random.nextDouble() * 100,
          imagePath: picked.path,
          rotation: _randomRotation(),
        ));
      });
      _save();
    }
  }

  void _moveElement(String id, double x, double y) {
    setState(() {
      final el = _elements.firstWhere((e) => e.id == id);
      el.x = x;
      el.y = y;
    });
    _save();
  }

  void _deleteElement(String id) {
    setState(() {
      _elements.removeWhere((e) => e.id == id);
      _selectedId = null;
    });
    _save();
  }

  void _deselect() {
    setState(() => _selectedId = null);
  }

  @override
Widget build(BuildContext context) {
  return Stack(
    children: [
      // Área de deselecionar — só ativa quando há elemento selecionado
      if (_selectedId != null)
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _deselect,
            child: Container(color: Colors.transparent),
          ),
        ),
      // Elementos não selecionados
      ..._elements
          .where((el) => el.id != _selectedId)
          .map((el) => DraggableElement(
                key: ValueKey(el.id),
                element: el,
                isSelected: false,
                onSelect: () => setState(() => _selectedId = el.id),
                onDeselect: _deselect,
                onMove: (x, y) => _moveElement(el.id, x, y),
                onDelete: () => _deleteElement(el.id),
              )),
      // Elemento selecionado sempre na frente
      if (_selectedId != null)
        ..._elements
            .where((el) => el.id == _selectedId)
            .map((el) => DraggableElement(
                  key: ValueKey(el.id),
                  element: el,
                  isSelected: true,
                  onSelect: () => setState(() => _selectedId = el.id),
                  onDeselect: _deselect,
                  onMove: (x, y) => _moveElement(el.id, x, y),
                  onDelete: () => _deleteElement(el.id),
                )),
    ],
  );
}
}