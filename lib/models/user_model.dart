// lib/models/user_model.dart

/// User model class
class User {
  final String id;
  final String name;
  final String email;
  final String phoneNumber;
  final String profileImageUrl;
  final List<String> addresses;
  final bool isGuest;
  final bool isVerified;
  final int loyaltyPoints;
  final DateTime joinedAt;
  final DateTime? lastLogin;
  final Map<String, dynamic>? preferences;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.profileImageUrl,
    required this.addresses,
    this.isGuest = false,
    this.isVerified = false,
    this.loyaltyPoints = 0,
    required this.joinedAt,
    this.lastLogin,
    this.preferences,
  });

  // Get user initials for avatar
  String get initials {
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.substring(0, 2).toUpperCase();
  }

  // Get total orders count (from preferences or default)
  int get totalOrders => preferences?['totalOrders'] ?? 0;

  // Convert User to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phoneNumber': phoneNumber,
      'profileImageUrl': profileImageUrl,
      'addresses': addresses,
      'isGuest': isGuest,
      'isVerified': isVerified,
      'loyaltyPoints': loyaltyPoints,
      'joinedAt': joinedAt.toIso8601String(),
      'lastLogin': lastLogin?.toIso8601String(),
      'preferences': preferences,
    };
  }

  // Create User from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      profileImageUrl: json['profileImageUrl'] ?? '',
      addresses: List<String>.from(json['addresses'] ?? []),
      isGuest: json['isGuest'] ?? false,
      isVerified: json['isVerified'] ?? false,
      loyaltyPoints: json['loyaltyPoints'] ?? 0,
      joinedAt: json['joinedAt'] != null
          ? DateTime.parse(json['joinedAt'])
          : DateTime.now(),
      lastLogin: json['lastLogin'] != null
          ? DateTime.parse(json['lastLogin'])
          : null,
      preferences: json['preferences'],
    );
  }

  // Create a copy with updated fields
  User copyWith({
    String? id,
    String? name,
    String? email,
    String? phoneNumber,
    String? profileImageUrl,
    List<String>? addresses,
    bool? isGuest,
    bool? isVerified,
    int? loyaltyPoints,
    DateTime? joinedAt,
    DateTime? lastLogin,
    Map<String, dynamic>? preferences,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      addresses: addresses ?? this.addresses,
      isGuest: isGuest ?? this.isGuest,
      isVerified: isVerified ?? this.isVerified,
      loyaltyPoints: loyaltyPoints ?? this.loyaltyPoints,
      joinedAt: joinedAt ?? this.joinedAt,
      lastLogin: lastLogin ?? this.lastLogin,
      preferences: preferences ?? this.preferences,
    );
  }
}

/// User preferences model
class UserPreferences {
  bool darkMode;
  bool notifications;
  bool pushNotifications;
  bool emailNotifications;
  bool smsNotifications;
  String language;
  String currency;
  String measurementSystem;
  String imageQuality;
  bool autoPlayVideos;
  bool dataSaver;
  bool soundEffects;
  bool vibration;
  bool locationServices;
  bool biometricAuth;
  int totalOrders;

  UserPreferences({
    this.darkMode = false,
    this.notifications = true,
    this.pushNotifications = true,
    this.emailNotifications = true,
    this.smsNotifications = false,
    this.language = 'English',
    this.currency = 'USD (\$)',
    this.measurementSystem = 'Imperial',
    this.imageQuality = 'High',
    this.autoPlayVideos = true,
    this.dataSaver = false,
    this.soundEffects = true,
    this.vibration = true,
    this.locationServices = true,
    this.biometricAuth = false,
    this.totalOrders = 0,
  });

  Map<String, dynamic> toJson() {
    return {
      'darkMode': darkMode,
      'notifications': notifications,
      'pushNotifications': pushNotifications,
      'emailNotifications': emailNotifications,
      'smsNotifications': smsNotifications,
      'language': language,
      'currency': currency,
      'measurementSystem': measurementSystem,
      'imageQuality': imageQuality,
      'autoPlayVideos': autoPlayVideos,
      'dataSaver': dataSaver,
      'soundEffects': soundEffects,
      'vibration': vibration,
      'locationServices': locationServices,
      'biometricAuth': biometricAuth,
      'totalOrders': totalOrders,
    };
  }

  factory UserPreferences.fromJson(Map<String, dynamic> json) {
    return UserPreferences(
      darkMode: json['darkMode'] ?? false,
      notifications: json['notifications'] ?? true,
      pushNotifications: json['pushNotifications'] ?? true,
      emailNotifications: json['emailNotifications'] ?? true,
      smsNotifications: json['smsNotifications'] ?? false,
      language: json['language'] ?? 'English',
      currency: json['currency'] ?? 'USD (\$)',
      measurementSystem: json['measurementSystem'] ?? 'Imperial',
      imageQuality: json['imageQuality'] ?? 'High',
      autoPlayVideos: json['autoPlayVideos'] ?? true,
      dataSaver: json['dataSaver'] ?? false,
      soundEffects: json['soundEffects'] ?? true,
      vibration: json['vibration'] ?? true,
      locationServices: json['locationServices'] ?? true,
      biometricAuth: json['biometricAuth'] ?? false,
      totalOrders: json['totalOrders'] ?? 0,
    );
  }
}