// lib/models/food_model.dart

/// Food model - represents a food item
class Food {
  final String id;
  final String name;
  final String description;
  final double price;
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final String categoryId;
  final String restaurantId;
  final String restaurantName;
  final bool isAvailable;
  final bool isVegetarian;
  final bool isVegan;
  final bool isGlutenFree;
  final bool isPopular;
  final bool isRecommended;
  final int calories;
  final String protein;
  final String carbs;
  final String fat;
  final List<String> ingredients;
  final List<String> sizes;
  final List<String> extras;
  final int preparationTime; // in minutes
  final double? discountPrice;

  Food({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
    required this.categoryId,
    required this.restaurantId,
    required this.restaurantName,
    this.isAvailable = true,
    this.isVegetarian = false,
    this.isVegan = false,
    this.isGlutenFree = false,
    this.isPopular = false,
    this.isRecommended = false,
    this.calories = 0,
    this.protein = '0g',
    this.carbs = '0g',
    this.fat = '0g',
    this.ingredients = const [],
    this.sizes = const [],
    this.extras = const [],
    this.preparationTime = 15,
    this.discountPrice,
  });

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'rating': rating,
      'reviewCount': reviewCount,
      'imageUrl': imageUrl,
      'categoryId': categoryId,
      'restaurantId': restaurantId,
      'restaurantName': restaurantName,
      'isAvailable': isAvailable,
      'isVegetarian': isVegetarian,
      'isVegan': isVegan,
      'isGlutenFree': isGlutenFree,
      'isPopular': isPopular,
      'isRecommended': isRecommended,
      'calories': calories,
      'protein': protein,
      'carbs': carbs,
      'fat': fat,
      'ingredients': ingredients,
      'sizes': sizes,
      'extras': extras,
      'preparationTime': preparationTime,
      'discountPrice': discountPrice,
    };
  }

  /// Create from JSON
  factory Food.fromJson(Map<String, dynamic> json) {
    return Food(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: json['price'],
      rating: json['rating'],
      reviewCount: json['reviewCount'],
      imageUrl: json['imageUrl'],
      categoryId: json['categoryId'],
      restaurantId: json['restaurantId'],
      restaurantName: json['restaurantName'],
      isAvailable: json['isAvailable'] ?? true,
      isVegetarian: json['isVegetarian'] ?? false,
      isVegan: json['isVegan'] ?? false,
      isGlutenFree: json['isGlutenFree'] ?? false,
      isPopular: json['isPopular'] ?? false,
      isRecommended: json['isRecommended'] ?? false,
      calories: json['calories'] ?? 0,
      protein: json['protein'] ?? '0g',
      carbs: json['carbs'] ?? '0g',
      fat: json['fat'] ?? '0g',
      ingredients: List<String>.from(json['ingredients'] ?? []),
      sizes: List<String>.from(json['sizes'] ?? []),
      extras: List<String>.from(json['extras'] ?? []),
      preparationTime: json['preparationTime'] ?? 15,
      discountPrice: json['discountPrice'],
    );
  }

  /// Copy with changes
  Food copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    double? rating,
    int? reviewCount,
    String? imageUrl,
    String? categoryId,
    String? restaurantId,
    String? restaurantName,
    bool? isAvailable,
    bool? isVegetarian,
    bool? isVegan,
    bool? isGlutenFree,
    bool? isPopular,
    bool? isRecommended,
    int? calories,
    String? protein,
    String? carbs,
    String? fat,
    List<String>? ingredients,
    List<String>? sizes,
    List<String>? extras,
    int? preparationTime,
    double? discountPrice,
  }) {
    return Food(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      imageUrl: imageUrl ?? this.imageUrl,
      categoryId: categoryId ?? this.categoryId,
      restaurantId: restaurantId ?? this.restaurantId,
      restaurantName: restaurantName ?? this.restaurantName,
      isAvailable: isAvailable ?? this.isAvailable,
      isVegetarian: isVegetarian ?? this.isVegetarian,
      isVegan: isVegan ?? this.isVegan,
      isGlutenFree: isGlutenFree ?? this.isGlutenFree,
      isPopular: isPopular ?? this.isPopular,
      isRecommended: isRecommended ?? this.isRecommended,
      calories: calories ?? this.calories,
      protein: protein ?? this.protein,
      carbs: carbs ?? this.carbs,
      fat: fat ?? this.fat,
      ingredients: ingredients ?? this.ingredients,
      sizes: sizes ?? this.sizes,
      extras: extras ?? this.extras,
      preparationTime: preparationTime ?? this.preparationTime,
      discountPrice: discountPrice ?? this.discountPrice,
    );
  }

  /// Get discounted price if available
  double get finalPrice => discountPrice ?? price;

  /// Check if item has discount
  bool get hasDiscount => discountPrice != null && discountPrice! < price;

  /// Get discount percentage
  int get discountPercentage {
    if (!hasDiscount) return 0;
    return ((price - discountPrice!) / price * 100).round();
  }
}

/// Review model for food
class FoodReview {
  final String id;
  final String userId;
  final String userName;
  final String userAvatar;
  final int rating;
  final String comment;
  final DateTime date;
  final List<String> images;

  FoodReview({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userAvatar,
    required this.rating,
    required this.comment,
    required this.date,
    this.images = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'userName': userName,
      'userAvatar': userAvatar,
      'rating': rating,
      'comment': comment,
      'date': date.toIso8601String(),
      'images': images,
    };
  }

  factory FoodReview.fromJson(Map<String, dynamic> json) {
    return FoodReview(
      id: json['id'],
      userId: json['userId'],
      userName: json['userName'],
      userAvatar: json['userAvatar'],
      rating: json['rating'],
      comment: json['comment'],
      date: DateTime.parse(json['date']),
      images: List<String>.from(json['images'] ?? []),
    );
  }
}