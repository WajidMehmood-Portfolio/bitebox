// lib/models/category_model.dart

/// Category model class
class Category {
  final String id;
  final String name;
  final String iconUrl;
  final String imageUrl;
  final String description;
  final String colorHex;
  final int itemCount;
  final bool isPopular;
  final List<SubCategory> subCategories;

  Category({
    required this.id,
    required this.name,
    required this.iconUrl,
    required this.imageUrl,
    required this.description,
    this.colorHex = '#FF6B35',
    this.itemCount = 0,
    this.isPopular = false,
    this.subCategories = const [],
  });

  // Convert Category to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'iconUrl': iconUrl,
      'imageUrl': imageUrl,
      'description': description,
      'colorHex': colorHex,
      'itemCount': itemCount,
      'isPopular': isPopular,
      'subCategories': subCategories.map((sub) => sub.toJson()).toList(),
    };
  }

  // Create Category from JSON
  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      iconUrl: json['iconUrl'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      description: json['description'] ?? '',
      colorHex: json['colorHex'] ?? '#FF6B35',
      itemCount: json['itemCount'] ?? 0,
      isPopular: json['isPopular'] ?? false,
      subCategories: (json['subCategories'] as List?)
          ?.map((sub) => SubCategory.fromJson(sub))
          .toList() ?? [],
    );
  }

  // Create a copy with updated fields
  Category copyWith({
    String? id,
    String? name,
    String? iconUrl,
    String? imageUrl,
    String? description,
    String? colorHex,
    int? itemCount,
    bool? isPopular,
    List<SubCategory>? subCategories,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      iconUrl: iconUrl ?? this.iconUrl,
      imageUrl: imageUrl ?? this.imageUrl,
      description: description ?? this.description,
      colorHex: colorHex ?? this.colorHex,
      itemCount: itemCount ?? this.itemCount,
      isPopular: isPopular ?? this.isPopular,
      subCategories: subCategories ?? this.subCategories,
    );
  }
}

/// Sub-category model
class SubCategory {
  final String id;
  final String name;
  final String categoryId;
  final String imageUrl;
  final int itemCount;

  SubCategory({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.imageUrl,
    this.itemCount = 0,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'categoryId': categoryId,
      'imageUrl': imageUrl,
      'itemCount': itemCount,
    };
  }

  factory SubCategory.fromJson(Map<String, dynamic> json) {
    return SubCategory(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      categoryId: json['categoryId'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      itemCount: json['itemCount'] ?? 0,
    );
  }
}