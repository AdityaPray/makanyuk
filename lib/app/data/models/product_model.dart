class ProductModel {
  final String id;
  final String? categoryId;
  final String categoryName;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final double rating;
  final int reviewCount;
  final bool isActive;
  final bool isFavorite;
  final String prepTime;

  const ProductModel({
    required this.id,
    this.categoryId,
    this.categoryName = '',
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.rating,
    required this.reviewCount,
    this.isActive = true,
    this.isFavorite = false,
    this.prepTime = '20-30 mnt',
  });

  /// Dipakai untuk filter kategori di layar customer tanpa join tambahan di UI.
  String get category => categoryName;

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'] as String,
      categoryId: map['category_id'] as String?,
      categoryName: (map['categories'] is Map)
          ? (map['categories']['name'] as String? ?? '')
          : (map['category_name'] as String? ?? ''),
      name: map['name'] as String? ?? '',
      description: map['description'] as String? ?? '',
      price: (map['price'] as num?)?.toDouble() ?? 0,
      imageUrl: map['image_url'] as String? ?? '',
      rating: (map['rating'] as num?)?.toDouble() ?? 5.0,
      reviewCount: (map['review_count'] as num?)?.toInt() ?? 0,
      isActive: map['is_active'] as bool? ?? true,
      prepTime: map['prep_time'] as String? ?? '20-30 mnt',
    );
  }

  Map<String, dynamic> toInsertMap() {
    return {
      'category_id': categoryId,
      'name': name,
      'description': description,
      'price': price,
      'image_url': imageUrl,
      'is_active': isActive,
      'prep_time': prepTime,
    };
  }

  ProductModel copyWith({bool? isFavorite}) {
    return ProductModel(
      id: id,
      categoryId: categoryId,
      categoryName: categoryName,
      name: name,
      description: description,
      price: price,
      imageUrl: imageUrl,
      rating: rating,
      reviewCount: reviewCount,
      isActive: isActive,
      isFavorite: isFavorite ?? this.isFavorite,
      prepTime: prepTime,
    );
  }
}
