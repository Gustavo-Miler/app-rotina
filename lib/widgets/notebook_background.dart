import 'package:flutter/material.dart';
import 'checklist_widget.dart';
import 'elements_layer.dart';
import 'diary_text_widget.dart';

class NotebookBackground extends StatefulWidget {
  final String dateLabel;
  final String dateKey;
  final GlobalKey<ElementsLayerState> layerKey;
  final VoidCallback onAddElement;

  const NotebookBackground({
    super.key,
    required this.dateLabel,
    required this.dateKey,
    required this.layerKey,
    required this.onAddElement,
  });

  @override
  State<NotebookBackground> createState() => _NotebookBackgroundState();
}

class _NotebookBackgroundState extends State<NotebookBackground> {
  final ScrollController _scrollController = ScrollController();
  double _scrollOffset = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      setState(() {
        _scrollOffset = _scrollController.offset;
      });
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Container(
        color: const Color(0xFFFFFDE7),
        child: SafeArea(
          child: Stack(
            children: [
              ScrollConfiguration(
                behavior: ScrollConfiguration.of(context)
                    .copyWith(scrollbars: false),
                child: ListView(
                  controller: _scrollController,
                  children: [
                    IntrinsicHeight(
                      child: CustomPaint(
                        painter: LinedPaperPainter(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.fromLTRB(72, 24, 16, 8),
                              child: Text(
                                widget.dateLabel,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF5D4037),
                                ),
                              ),
                            ),
                            ChecklistWidget(dateKey: widget.dateKey),
                            const SizedBox(height: 8),
                            DiaryTextWidget(dateKey: widget.dateKey),
                            const SizedBox(height: 600),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Camada de elementos com offset do scroll aplicado
              Positioned(
                top: -_scrollOffset,
                left: 0,
                right: 0,
                height: 2000,
                child: ElementsLayer(
                  key: widget.layerKey,
                  dateKey: widget.dateKey,
                ),
              ),
              // Botão fixo
              Positioned(
                bottom: 16,
                right: 80,
                child: FloatingActionButton(
                  heroTag: 'add_element_${widget.dateKey}',
                  backgroundColor: const Color(0xFF5D4037),
                  onPressed: widget.onAddElement,
                  child: const Icon(Icons.add, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LinedPaperPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = const Color(0xFFBBDEFB)
      ..strokeWidth = 1.0;

    final marginPaint = Paint()
      ..color = const Color(0xFFEF9A9A)
      ..strokeWidth = 1.5;

    canvas.drawLine(
      const Offset(60, 0),
      Offset(60, size.height),
      marginPaint,
    );

    const double lineSpacing = 32;
    for (double y = 80; y < size.height; y += lineSpacing) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        linePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}