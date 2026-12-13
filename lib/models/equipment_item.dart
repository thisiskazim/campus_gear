class EquipmentItem {
  final int id;
  final String name;
  final String category;
  final String description;
  final String imagePath;
  final Map<String, String> specifications;

  EquipmentItem({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.imagePath,
    required Map<String, String> specifications,
  }) : specifications = Map<String, String>.unmodifiable(specifications);

  factory EquipmentItem.fromJson(Map<String, Object?> json) {
    return EquipmentItem(
      id: json['id'] as int,
      name: json['name'] as String,
      category: json['category'] as String,
      description: json['description'] as String,
      imagePath: json['imagePath'] as String,
      specifications: Map<String, String>.from(
        json['specifications'] as Map<String, Object?>,
      ),
    );
  }

  Map<String, Object?> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'description': description,
      'imagePath': imagePath,
      'specifications': Map<String, String>.of(specifications),
    };
  }
}
