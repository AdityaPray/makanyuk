class CategoryModel {
  final String id;
  final String name;
  final String icon;

  const CategoryModel({
    required this.id,
    required this.name,
    this.icon = 'restaurant',
  });

  factory CategoryModel.fromMap(Map<String, dynamic> map) {
    return CategoryModel(
      id: map['id'] as String,
      name: map['name'] as String? ?? '',
      icon: map['icon'] as String? ?? 'restaurant',
    );
  }

  Map<String, dynamic> toInsertMap() => {'name': name, 'icon': icon};
}
