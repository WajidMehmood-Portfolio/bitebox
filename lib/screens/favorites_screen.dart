// lib/screens/favorites_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/routes/app_routes.dart';

/// Favorites screen - saved/bookmarked items
class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen>
    with SingleTickerProviderStateMixin {
  bool _isGridView = true;
  String _selectedFilter = 'All';
  late AnimationController _animationController;

  final List<String> _filters = ['All', 'Food', 'Restaurants', 'Recipes'];

  final List<FavoriteItem> _favorites = [
    FavoriteItem(
      id: '1',
      name: 'Classic Burger',
      price: 12.99,
      rating: 4.8,
      image: 'assets/images/foods/classic_burger.png', // ✅ .png
      restaurant: 'Burger House',
      category: 'Food',
      isFavorite: true,
      deliveryTime: '15-20 min',
    ),
    FavoriteItem(
      id: '2',
      name: 'Pepperoni Pizza',
      price: 14.99,
      rating: 4.9,
      image: 'assets/images/foods/pepperoni_pizza.png', // ✅ .png
      restaurant: 'Pizza Paradise',
      category: 'Food',
      isFavorite: true,
      deliveryTime: '20-25 min',
    ),
    FavoriteItem(
      id: '3',
      name: 'Sushi World',
      price: 0.0,
      rating: 4.7,
      image: 'assets/images/foods/sushi_world.png', // ✅ .png
      restaurant: 'Sushi World',
      category: 'Restaurants',
      isFavorite: true,
      deliveryTime: '25-30 min',
    ),
    FavoriteItem(
      id: '4',
      name: 'Chicken Wrap',
      price: 9.99,
      rating: 4.6,
      image: 'assets/images/foods/chicken_wrap.png', // ✅ .png
      restaurant: 'Wrap & Roll',
      category: 'Food',
      isFavorite: true,
      deliveryTime: '10-15 min',
    ),
    FavoriteItem(
      id: '5',
      name: 'Thai Spice',
      price: 0.0,
      rating: 4.8,
      image: 'assets/images/foods/thai_spice.png', // ✅ .png
      restaurant: 'Thai Spice',
      category: 'Restaurants',
      isFavorite: true,
      deliveryTime: '30-35 min',
    ),
    FavoriteItem(
      id: '6',
      name: 'Vegetarian Bowl',
      price: 11.99,
      rating: 4.5,
      image: 'assets/images/foods/vegetarian_bowl.png', // ✅ .png
      restaurant: 'Green Bites',
      category: 'Food',
      isFavorite: true,
      deliveryTime: '15-20 min',
    ),
    FavoriteItem(
      id: '7',
      name: 'BBQ Recipe',
      price: 0.0,
      rating: 4.9,
      image: 'assets/images/foods/bbq_recipe.png', // ✅ .png
      restaurant: 'Chef\'s Special',
      category: 'Recipes',
      isFavorite: true,
      deliveryTime: 'N/A',
    ),
    FavoriteItem(
      id: '8',
      name: 'Pasta Carbonara',
      price: 13.99,
      rating: 4.7,
      image: 'assets/images/foods/pasta_carbonara.png', // ✅ .png
      restaurant: 'Italian Delight',
      category: 'Food',
      isFavorite: true,
      deliveryTime: '20-25 min',
    ),
  ];

  List<FavoriteItem> get _filteredFavorites {
    if (_selectedFilter == 'All') {
      return _favorites;
    }
    return _favorites.where((item) => item.category == _selectedFilter).toList();
  }

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleFavorite(String id) {
    setState(() {
      final index = _favorites.indexWhere((item) => item.id == id);
      if (index != -1) {
        _favorites[index].isFavorite = !_favorites[index].isFavorite;
        if (!_favorites[index].isFavorite) {
          _showSnackBar('Removed from favorites');
        }
      }
    });
  }

  void _removeAllFavorites() {
    if (_favorites.isEmpty) return;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Remove All Favorites?',
          style: AppTextStyles.titleLarge,
        ),
        content: Text(
          'This will remove all items from your favorites list.',
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: AppTextStyles.labelLarge.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _favorites.clear();
              });
              Navigator.pop(context);
              _showSnackBar('All favorites removed');
            },
            child: Text(
              'Remove All',
              style: AppTextStyles.labelLarge.copyWith(
                color: AppColors.error,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_rounded, color: Colors.white),
            const SizedBox(width: 12),
            Text(
              message,
              style: AppTextStyles.bodyMedium.copyWith(color: Colors.white),
            ),
          ],
        ),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final filteredFavorites = _filteredFavorites;
    final favoriteCount = _favorites.length;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
        appBar: AppBar(
          backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
          foregroundColor: isDark ? AppColors.darkText : AppColors.onBackground,
          elevation: 0,
          title: Row(
            children: [
              Text(
                'Favorites',
                style: AppTextStyles.titleLarge.copyWith(
                  color: isDark ? AppColors.darkText : AppColors.onBackground,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (favoriteCount > 0) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    favoriteCount.toString(),
                    style: AppTextStyles.labelSmall.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                      fontSize: 10,
                    ),
                  ),
                ),
              ],
            ],
          ),
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_rounded,
              color: isDark ? AppColors.darkText : AppColors.onBackground,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          actions: [
            // View toggle
            IconButton(
              icon: Icon(
                _isGridView ? Icons.list_rounded : Icons.grid_view_rounded,
                color: isDark ? AppColors.darkText : AppColors.onBackground,
              ),
              onPressed: () {
                setState(() {
                  _isGridView = !_isGridView;
                });
              },
            ),
            if (favoriteCount > 0)
              IconButton(
                icon: Icon(
                  Icons.delete_outline_rounded,
                  color: isDark ? AppColors.darkText : AppColors.onBackground,
                ),
                onPressed: _removeAllFavorites,
                tooltip: 'Remove all favorites',
              ),
          ],
        ),
        body: FadeTransition(
          opacity: _animationController,
          child: Column(
            children: [
              // Filter Chips
              if (_favorites.isNotEmpty)
                _buildFilterChips(isDark),
              // Favorites List/Grid
              Expanded(
                child: filteredFavorites.isEmpty
                    ? _buildEmptyState(isDark)
                    : _isGridView
                        ? _buildGridView(filteredFavorites, isDark)
                        : _buildListView(filteredFavorites, isDark),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChips(bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: _filters.map((filter) {
            final isSelected = _selectedFilter == filter;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Text(
                  filter,
                  style: AppTextStyles.labelMedium.copyWith(
                    color: isSelected ? Colors.white : (isDark ? AppColors.darkText : AppColors.onBackground),
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
                selected: isSelected,
                onSelected: (selected) {
                  setState(() {
                    _selectedFilter = filter;
                  });
                },
                backgroundColor: isDark ? AppColors.darkSurface2 : AppColors.gray100,
                selectedColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                side: BorderSide(
                  color: isSelected
                      ? AppColors.primary
                      : (isDark ? AppColors.darkSurface2 : AppColors.gray200),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildGridView(List<FavoriteItem> items, bool isDark) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.75,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return _buildFavoriteCard(item, isDark);
      },
    );
  }

  Widget _buildListView(List<FavoriteItem> items, bool isDark) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return _buildFavoriteListItem(item, isDark);
      },
    );
  }

  Widget _buildFavoriteCard(FavoriteItem item, bool isDark) {
    return GestureDetector(
      onTap: () {
        if (item.category == 'Restaurants') {
          // Navigate to restaurant detail
        } else {
          Navigator.pushNamed(context, AppRoutes.foodDetails);
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: AppColors.overlay10,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Expanded(
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      color: AppColors.primary.withOpacity(0.1),
                    ),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      child: Image.asset(
                        item.image,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Center(
                            child: Icon(
                              item.category == 'Restaurants'
                                  ? Icons.restaurant_rounded
                                  : Icons.fastfood_rounded,
                              size: 40,
                              color: AppColors.primary,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  // Category Badge
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        item.category,
                        style: AppTextStyles.labelSmall.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),
                  ),
                  // Favorite Button
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () => _toggleFavorite(item.id),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          item.isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          color: item.isFavorite ? AppColors.error : Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                  // Delivery Time (if available)
                  if (item.deliveryTime != 'N/A')
                    Positioned(
                      bottom: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.delivery_dining_rounded,
                              color: Colors.white,
                              size: 12,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              item.deliveryTime,
                              style: AppTextStyles.labelSmall.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 9,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: AppTextStyles.titleSmall.copyWith(
                      color: isDark ? AppColors.darkText : AppColors.onBackground,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.restaurant,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: isDark ? AppColors.darkTextSecondary : AppColors.gray600,
                      fontSize: 11,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.success,
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              color: Colors.white,
                              size: 10,
                            ),
                            const SizedBox(width: 1),
                            Text(
                              item.rating.toString(),
                              style: AppTextStyles.labelSmall.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      if (item.price > 0)
                        Text(
                          '\$${item.price.toStringAsFixed(2)}',
                          style: AppTextStyles.titleMedium.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFavoriteListItem(FavoriteItem item, bool isDark) {
    return GestureDetector(
      onTap: () {
        if (item.category == 'Restaurants') {
          // Navigate to restaurant detail
        } else {
          Navigator.pushNamed(context, AppRoutes.foodDetails);
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: AppColors.overlay10,
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Image
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: AppColors.primary.withOpacity(0.1),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Stack(
                  children: [
                    Image.asset(
                      item.image,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Center(
                          child: Icon(
                            item.category == 'Restaurants'
                                ? Icons.restaurant_rounded
                                : Icons.fastfood_rounded,
                            size: 30,
                            color: AppColors.primary,
                          ),
                        );
                      },
                    ),
                    Positioned(
                      top: 4,
                      left: 4,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          item.category,
                          style: AppTextStyles.labelSmall.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 8,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.name,
                          style: AppTextStyles.titleSmall.copyWith(
                            color: isDark ? AppColors.darkText : AppColors.onBackground,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _toggleFavorite(item.id),
                        child: Icon(
                          item.isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          color: item.isFavorite ? AppColors.error : AppColors.gray400,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    item.restaurant,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: isDark ? AppColors.darkTextSecondary : AppColors.gray600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.success,
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              color: Colors.white,
                              size: 10,
                            ),
                            const SizedBox(width: 1),
                            Text(
                              item.rating.toString(),
                              style: AppTextStyles.labelSmall.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (item.deliveryTime != 'N/A') ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.info.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.delivery_dining_rounded,
                                color: AppColors.info,
                                size: 10,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                item.deliveryTime,
                                style: AppTextStyles.labelSmall.copyWith(
                                  color: AppColors.info,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 9,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      const Spacer(),
                      if (item.price > 0)
                        Text(
                          '\$${item.price.toStringAsFixed(2)}',
                          style: AppTextStyles.titleMedium.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface2 : AppColors.gray100,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.favorite_outline_rounded,
              size: 60,
              color: isDark ? AppColors.darkTextSecondary : AppColors.gray400,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'No Favorites Yet',
            style: AppTextStyles.headlineSmall.copyWith(
              color: isDark ? AppColors.darkText : AppColors.onBackground,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _favorites.isEmpty
                ? 'Save your favorite food and restaurants here'
                : 'No favorites match your filter',
            style: AppTextStyles.bodyMedium.copyWith(
              color: isDark ? AppColors.darkTextSecondary : AppColors.gray600,
            ),
          ),
          if (_favorites.isEmpty) ...[
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                'Explore Food',
                style: AppTextStyles.buttonLarge,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Models
class FavoriteItem {
  final String id;
  final String name;
  final double price;
  final double rating;
  final String image;
  final String restaurant;
  final String category;
  bool isFavorite;
  final String deliveryTime;

  FavoriteItem({
    required this.id,
    required this.name,
    required this.price,
    required this.rating,
    required this.image,
    required this.restaurant,
    required this.category,
    required this.isFavorite,
    required this.deliveryTime,
  });
}