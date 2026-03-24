import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../widgets/notebook_background.dart';
import '../widgets/elements_layer.dart';
import 'edit_checklist_screen.dart';

class DiaryScreen extends StatefulWidget {
  const DiaryScreen({super.key});

  @override
  State<DiaryScreen> createState() => _DiaryScreenState();
}

class _DiaryScreenState extends State<DiaryScreen> {
  late PageController _pageController;
  late DateTime _today;
  late int _initialPage;
  int _currentPage = 0;

  final DateTime _startDate = DateTime(2025, 1, 1);
  final Map<String, GlobalKey<ElementsLayerState>> _layerKeys = {};

  GlobalKey<ElementsLayerState> _getLayerKey(String dateKey) {
    _layerKeys[dateKey] ??= GlobalKey<ElementsLayerState>();
    return _layerKeys[dateKey]!;
  }

  @override
  void initState() {
    super.initState();
    _today = DateTime.now();
    _initialPage = _today.difference(_startDate).inDays;
    _currentPage = _initialPage;
    _pageController = PageController(initialPage: _initialPage);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  DateTime _pageToDate(int page) {
    return _startDate.add(Duration(days: page));
  }

  String _dateKey(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  void _showAddMenu(String dateKey) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFFFFFDE7),
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.sticky_note_2, color: Color(0xFF5D4037)),
              title: const Text('Adicionar Post-it'),
              onTap: () {
                Navigator.pop(context);
                _layerKeys[dateKey]?.currentState?.addPostIt();
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera, color: Color(0xFF5D4037)),
              title: const Text('Adicionar Foto (Polaroid)'),
              onTap: () {
                Navigator.pop(context);
                _layerKeys[dateKey]?.currentState?.addPolaroid();
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: _pageController,
        onPageChanged: (page) => setState(() => _currentPage = page),
        itemBuilder: (context, index) {
          final date = _pageToDate(index);
          final dateLabel =
              DateFormat("EEEE, d 'de' MMMM 'de' yyyy", 'pt_BR').format(date);
          final key = _dateKey(date);
          final layerKey = _getLayerKey(key);
          return NotebookBackground(
            dateLabel: dateLabel,
            dateKey: key,
            layerKey: layerKey,
            onAddElement: () => _showAddMenu(key),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'edit_checklist',
        backgroundColor: const Color(0xFF5D4037),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const EditChecklistScreen(),
            ),
          );
          setState(() {});
        },
        child: const Icon(Icons.edit, color: Colors.white),
      ),
    );
  }
}