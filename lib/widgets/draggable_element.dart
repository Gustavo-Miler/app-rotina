import 'dart:io';
import 'package:flutter/material.dart';
import '../models/page_element.dart';

class DraggableElement extends StatefulWidget {
  final PageElement element;
  final bool isSelected;
  final VoidCallback onDelete;
  final VoidCallback onSelect;
  final VoidCallback onDeselect;
  final Function(double x, double y) onMove;

  const DraggableElement({
    super.key,
    required this.element,
    required this.isSelected,
    required this.onDelete,
    required this.onSelect,
    required this.onDeselect,
    required this.onMove,
  });

  @override
  State<DraggableElement> createState() => _DraggableElementState();
}

class _DraggableElementState extends State<DraggableElement> {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: widget.element.x,
      top: widget.element.y,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          LongPressDraggable(
            feedback: Material(
              color: Colors.transparent,
              child: Opacity(
                opacity: 0.85,
                child: Transform.rotate(
                  angle: widget.element.rotation,
                  child: _buildContent(floating: true),
                ),
              ),
            ),
            childWhenDragging: Opacity(
              opacity: 0.3,
              child: Transform.rotate(
                angle: widget.element.rotation,
                child: _buildContent(floating: false),
              ),
            ),
            onDragStarted: widget.onSelect,
            onDragEnd: (details) {
              final box = context.findRenderObject() as RenderBox?;
              if (box != null) {
                final local = box.globalToLocal(details.offset);
                widget.onMove(
                  widget.element.x + local.dx,
                  widget.element.y + local.dy,
                );
              }
            },
            child: GestureDetector(
              onTap: widget.isSelected ? widget.onDeselect : widget.onSelect,
              child: Transform.rotate(
                angle: widget.element.rotation,
                child: _buildContent(floating: false),
              ),
            ),
          ),
          if (widget.isSelected)
            Positioned(
              top: -12,
              right: -12,
              child: GestureDetector(
                onTap: widget.onDelete,
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildContent({required bool floating}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      decoration: BoxDecoration(
        boxShadow: floating
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.35),
                  blurRadius: 20,
                  offset: const Offset(4, 8),
                ),
              ]
            : [],
      ),
      child: widget.element.type == ElementType.postIt
          ? _buildPostIt()
          : _buildPolaroid(),
    );
  }

  Widget _buildPostIt() {
    return Container(
      width: 120,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF176),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 4,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: Text(
        widget.element.text ?? '',
        style: const TextStyle(
          fontSize: 13,
          color: Color(0xFF3E2723),
        ),
      ),
    );
  }

  Widget _buildPolaroid() {
    return Container(
      width: 130,
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 6,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: widget.element.imagePath != null
          ? Image.file(
              File(widget.element.imagePath!),
              width: 114,
              height: 114,
              fit: BoxFit.cover,
            )
          : Container(
              width: 114,
              height: 114,
              color: Colors.grey[300],
              child: const Icon(Icons.image, color: Colors.grey),
            ),
    );
  }
}