enum ElementType { postIt, polaroid }

class PageElement {
  String id;
  ElementType type;
  double x;
  double y;
  String? text;      // para post-it
  String? imagePath; // para polaroid
  double rotation;

  PageElement({
    required this.id,
    required this.type,
    required this.x,
    required this.y,
    this.text,
    this.imagePath,
    this.rotation = 0.0,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'type': type.name,
        'x': x,
        'y': y,
        'text': text,
        'imagePath': imagePath,
        'rotation': rotation,
      };

  factory PageElement.fromMap(Map<String, dynamic> map) => PageElement(
        id: map['id'],
        type: ElementType.values.byName(map['type']),
        x: map['x'],
        y: map['y'],
        text: map['text'],
        imagePath: map['imagePath'],
        rotation: map['rotation'] ?? 0.0,
      );
}