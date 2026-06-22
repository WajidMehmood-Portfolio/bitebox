// lib/models/banner_model.dart

/// Banner model - represents promotional banners
class Banner {
  final String id;
  final String title;
  final String subtitle;
  final String imageUrl;
  final String backgroundColor;
  final String textColor;
  final String buttonText;
  final String buttonColor;
  final String targetScreen;
  final Map<String, dynamic>? targetParams;
  final int priority;
  final bool isActive;

  Banner({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.backgroundColor,
    required this.textColor,
    required this.buttonText,
    required this.buttonColor,
    required this.targetScreen,
    this.targetParams,
    this.priority = 0,
    this.isActive = true,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'imageUrl': imageUrl,
      'backgroundColor': backgroundColor,
      'textColor': textColor,
      'buttonText': buttonText,
      'buttonColor': buttonColor,
      'targetScreen': targetScreen,
      'targetParams': targetParams,
      'priority': priority,
      'isActive': isActive,
    };
  }

  factory Banner.fromJson(Map<String, dynamic> json) {
    return Banner(
      id: json['id'],
      title: json['title'],
      subtitle: json['subtitle'],
      imageUrl: json['imageUrl'],
      backgroundColor: json['backgroundColor'],
      textColor: json['textColor'],
      buttonText: json['buttonText'],
      buttonColor: json['buttonColor'],
      targetScreen: json['targetScreen'],
      targetParams: json['targetParams'],
      priority: json['priority'] ?? 0,
      isActive: json['isActive'] ?? true,
    );
  }
}

/// Promotional offer model
class Offer {
  final String id;
  final String title;
  final String description;
  final String code;
  final double discountPercentage;
  final double maxDiscount;
  final double minimumOrder;
  final DateTime validFrom;
  final DateTime validUntil;
  final bool isActive;

  Offer({
    required this.id,
    required this.title,
    required this.description,
    required this.code,
    required this.discountPercentage,
    required this.maxDiscount,
    required this.minimumOrder,
    required this.validFrom,
    required this.validUntil,
    this.isActive = true,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'code': code,
      'discountPercentage': discountPercentage,
      'maxDiscount': maxDiscount,
      'minimumOrder': minimumOrder,
      'validFrom': validFrom.toIso8601String(),
      'validUntil': validUntil.toIso8601String(),
      'isActive': isActive,
    };
  }

  factory Offer.fromJson(Map<String, dynamic> json) {
    return Offer(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      code: json['code'],
      discountPercentage: json['discountPercentage'],
      maxDiscount: json['maxDiscount'],
      minimumOrder: json['minimumOrder'],
      validFrom: DateTime.parse(json['validFrom']),
      validUntil: DateTime.parse(json['validUntil']),
      isActive: json['isActive'] ?? true,
    );
  }

  bool get isValid {
    final now = DateTime.now();
    return isActive && now.isAfter(validFrom) && now.isBefore(validUntil);
  }
}