// lib/dummy_data/banners.dart

import '../models/banner_model.dart';

/// Dummy banner data
final List<Banner> dummyBanners = [
  Banner(
    id: '1',
    title: '🔥 50% Off on Pizza',
    subtitle: 'Get 50% discount on all pizzas this week',
    imageUrl: 'assets/images/banners/banner_offer_1.png',
    backgroundColor: '#FF6B35',
    textColor: '#FFFFFF',
    buttonText: 'Order Now →',
    buttonColor: '#FFFFFF',
    targetScreen: 'food_details',
    targetParams: {'foodId': '1'},
    priority: 1,
    isActive: true,
  ),
  Banner(
    id: '2',
    title: '🚀 Free Delivery',
    subtitle: 'Free delivery on orders above \$25',
    imageUrl: 'assets/images/banners/banner_offer_2.png',
    backgroundColor: '#2ECC71',
    textColor: '#FFFFFF',
    buttonText: 'Shop Now →',
    buttonColor: '#FFFFFF',
    targetScreen: 'home',
    targetParams: null,
    priority: 2,
    isActive: true,
  ),
];

/// Get active banners sorted by priority
List<Banner> getActiveBanners() {
  return dummyBanners
      .where((banner) => banner.isActive)
      .toList()
    ..sort((a, b) => a.priority.compareTo(b.priority));
}

/// Get banner by id
Banner? getBannerById(String id) {
  try {
    return dummyBanners.firstWhere((banner) => banner.id == id);
  } catch (e) {
    return null;
  }
}