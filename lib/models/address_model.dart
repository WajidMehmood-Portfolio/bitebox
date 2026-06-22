// lib/models/address_model.dart

/// Address type enum
enum AddressType {
  home,
  work,
  other,
}

/// Address model - represents a delivery address
class Address {
  final String id;
  final String label;
  final String fullAddress;
  final String phone;
  bool isDefault;
  final AddressType type;
  final String notes;
  final double? latitude;
  final double? longitude;

  Address({
    required this.id,
    required this.label,
    required this.fullAddress,
    required this.phone,
    this.isDefault = false,
    this.type = AddressType.home,
    this.notes = '',
    this.latitude,
    this.longitude,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'label': label,
      'fullAddress': fullAddress,
      'phone': phone,
      'isDefault': isDefault,
      'type': type.toString().split('.').last,
      'notes': notes,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      id: json['id'],
      label: json['label'],
      fullAddress: json['fullAddress'],
      phone: json['phone'],
      isDefault: json['isDefault'] ?? false,
      type: AddressType.values.firstWhere(
        (e) => e.toString().split('.').last == json['type'],
        orElse: () => AddressType.home,
      ),
      notes: json['notes'] ?? '',
      latitude: json['latitude'],
      longitude: json['longitude'],
    );
  }

  Address copyWith({
    String? id,
    String? label,
    String? fullAddress,
    String? phone,
    bool? isDefault,
    AddressType? type,
    String? notes,
    double? latitude,
    double? longitude,
  }) {
    return Address(
      id: id ?? this.id,
      label: label ?? this.label,
      fullAddress: fullAddress ?? this.fullAddress,
      phone: phone ?? this.phone,
      isDefault: isDefault ?? this.isDefault,
      type: type ?? this.type,
      notes: notes ?? this.notes,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }

  String get formattedAddress {
    return '$label: $fullAddress';
  }

  String get typeIcon {
    switch (type) {
      case AddressType.home:
        return '🏠';
      case AddressType.work:
        return '💼';
      case AddressType.other:
        return '📍';
    }
  }
}