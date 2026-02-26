class Category {
  final int? id;
  final String name;
  final String description;
  final String icon;
  final int? parentId;

  Category({
    this.id,
    required this.name,
    required this.description,
    required this.icon,
    this.parentId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'icon': icon,
      'parent_id': parentId,
    };
  }

  factory Category.fromMap(Map<String, dynamic> map) {
    return Category(
      id: map['id'] as int?,
      name: map['name'] as String,
      description: map['description'] as String,
      icon: map['icon'] as String,
      parentId: map['parent_id'] as int?,
    );
  }

  Category copyWith({
    int? id,
    String? name,
    String? description,
    String? icon,
    int? parentId,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      parentId: parentId ?? this.parentId,
    );
  }
}
