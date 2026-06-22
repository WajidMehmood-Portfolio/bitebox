// lib/screens/search_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/routes/app_routes.dart';

/// Search screen - find foods and restaurants
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  String _searchQuery = '';
  // ignore: unused_field
  bool _isSearching = false;

  final List<String> _recentSearches = [
    'Burger',
    'Pizza',
    'Chicken Wrap',
    'Sushi',
    'Pasta',
  ];

  final List<CategoryChip> _popularCategories = [
    CategoryChip(name: '🍔 Burgers', color: AppColors.primary),
    CategoryChip(name: '🍕 Pizza', color: Colors.red),
    CategoryChip(name: '🌯 Wraps', color: Colors.green),
    CategoryChip(name: '🥤 Drinks', color: Colors.blue),
    CategoryChip(name: '🍰 Desserts', color: Colors.purple),
    CategoryChip(name: '🍣 Sushi', color: Colors.orange),
    CategoryChip(name: '🥗 Salads', color: Colors.teal),
    CategoryChip(name: '🍜 Noodles', color: Colors.brown),
  ];

  final List<FoodResult> _searchResults = [
    FoodResult(
      name: 'Classic Burger',
      price: 12.99,
      rating: 4.8,
      image: 'assets/images/foods/classic_burger.png', // ✅ .png
      restaurant: 'Burger House',
      deliveryTime: '15-20 min',
    ),
    FoodResult(
      name: 'Pepperoni Pizza',
      price: 14.99,
      rating: 4.9,
      image: 'assets/images/foods/pepperoni_pizza.png', // ✅ .png
      restaurant: 'Pizza Paradise',
      deliveryTime: '20-25 min',
    ),
    FoodResult(
      name: 'Chicken Wrap',
      price: 9.99,
      rating: 4.7,
      image: 'assets/images/foods/chicken_wrap.png', // ✅ .png
      restaurant: 'Wrap & Roll',
      deliveryTime: '10-15 min',
    ),
    FoodResult(
      name: 'Veggie Burger',
      price: 11.99,
      rating: 4.6,
      image: 'assets/images/foods/veggie_burger.png', // ✅ .png
      restaurant: 'Green Bites',
      deliveryTime: '15-20 min',
    ),
    FoodResult(
      name: 'Margherita Pizza',
      price: 13.99,
      rating: 4.8,
      image: 'assets/images/foods/margherita_pizza.png', // ✅ .png
      restaurant: 'Pizza Paradise',
      deliveryTime: '20-25 min',
    ),
    FoodResult(
      name: 'Falafel Wrap',
      price: 8.99,
      rating: 4.5,
      image: 'assets/images/foods/falafel_wrap.png', // ✅ .png
      restaurant: 'Mediterranean Delights',
      deliveryTime: '10-15 min',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {
        _isSearching = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _clearSearch() {
    setState(() {
      _searchController.clear();
      _searchQuery = '';
      _focusNode.unfocus();
    });
  }

  void _performSearch(String query) {
    setState(() {
      _searchQuery = query;
    });
    // Add to recent searches if not empty
    if (query.isNotEmpty && !_recentSearches.contains(query)) {
      setState(() {
        _recentSearches.insert(0, query);
      });
    }
  }

  void _removeRecentSearch(String search) {
    setState(() {
      _recentSearches.remove(search);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hasResults = _searchQuery.isNotEmpty;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
        body: SafeArea(
          child: Column(
            children: [
              // Search Bar with Back Button
              _buildSearchBar(isDark),
              
              // Content
              Expanded(
                child: hasResults
                    ? _buildSearchResults(isDark)
                    : _buildEmptyState(isDark),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar(bool isDark) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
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
          // Back Button
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface2 : AppColors.gray100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.arrow_back_rounded,
                color: isDark ? AppColors.darkText : AppColors.onBackground,
                size: 24,
              ),
            ),
          ),
          const SizedBox(width: 12),
          
          // Search Field
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface2 : AppColors.gray100,
                borderRadius: BorderRadius.circular(16),
              ),
              child: TextField(
                controller: _searchController,
                focusNode: _focusNode,
                onChanged: _performSearch,
                style: AppTextStyles.bodyLarge.copyWith(
                  color: isDark ? AppColors.darkText : AppColors.onBackground,
                ),
                decoration: InputDecoration(
                  hintText: 'Search for food...',
                  hintStyle: AppTextStyles.bodyMedium.copyWith(
                    color: isDark ? AppColors.darkTextSecondary : AppColors.gray500,
                  ),
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: AppColors.primary,
                    size: 24,
                  ),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: Icon(
                            Icons.close_rounded,
                            color: isDark ? AppColors.darkTextSecondary : AppColors.gray500,
                            size: 20,
                          ),
                          onPressed: _clearSearch,
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Recent Searches
          if (_recentSearches.isNotEmpty) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Searches',
                  style: AppTextStyles.titleMedium.copyWith(
                    color: isDark ? AppColors.darkText : AppColors.onBackground,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _recentSearches.clear();
                    });
                  },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                  ),
                  child: Text(
                    'Clear All',
                    style: AppTextStyles.labelMedium.copyWith(
                      color: AppColors.error,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _recentSearches.map((search) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkSurface2 : AppColors.gray100,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isDark ? AppColors.darkSurface2 : AppColors.gray200,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.access_time_rounded,
                        color: isDark ? AppColors.darkTextSecondary : AppColors.gray500,
                        size: 16,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        search,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: isDark ? AppColors.darkText : AppColors.onBackground,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 4),
                      GestureDetector(
                        onTap: () => _removeRecentSearch(search),
                        child: Icon(
                          Icons.close_rounded,
                          color: isDark ? AppColors.darkTextSecondary : AppColors.gray500,
                          size: 16,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 32),
          ],

          // Popular Categories
          Text(
            'Popular Categories',
            style: AppTextStyles.titleMedium.copyWith(
              color: isDark ? AppColors.darkText : AppColors.onBackground,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _popularCategories.map((category) {
              return GestureDetector(
                onTap: () {
                  _searchController.text = category.name.replaceAll(' ', '');
                  _performSearch(category.name.replaceAll(' ', ''));
                  _focusNode.unfocus();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        category.color.withOpacity(0.15),
                        category.color.withOpacity(0.05),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: category.color.withOpacity(0.2),
                    ),
                  ),
                  child: Text(
                    category.name,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: category.color,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 32),

          // Quick Tips
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.primary.withOpacity(0.2),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.lightbulb_rounded,
                    color: AppColors.primary,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '💡 Pro Tip',
                        style: AppTextStyles.labelLarge.copyWith(
                          color: isDark ? AppColors.darkText : AppColors.onBackground,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'Try searching by cuisine or restaurant name',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: isDark ? AppColors.darkTextSecondary : AppColors.gray600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults(bool isDark) {
    final filteredResults = _searchResults.where((food) {
      return food.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          food.restaurant.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    if (filteredResults.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 80,
              color: isDark ? AppColors.darkTextSecondary : AppColors.gray400,
            ),
            const SizedBox(height: 16),
            Text(
              'No results found',
              style: AppTextStyles.headlineSmall.copyWith(
                color: isDark ? AppColors.darkText : AppColors.onBackground,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try adjusting your search terms',
              style: AppTextStyles.bodyMedium.copyWith(
                color: isDark ? AppColors.darkTextSecondary : AppColors.gray600,
              ),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.75,
      ),
      itemCount: filteredResults.length,
      itemBuilder: (context, index) {
        final food = filteredResults[index];
        return GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, AppRoutes.foodDetails);
          },
          child: Container(
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : Colors.white,
              borderRadius: BorderRadius.circular(20),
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
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                      color: AppColors.primary.withOpacity(0.1),
                    ),
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                          child: Image.asset(
                            food.image,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Center(
                                child: Icon(
                                  Icons.fastfood_rounded,
                                  size: 40,
                                  color: AppColors.primary,
                                ),
                              );
                            },
                          ),
                        ),
                        // Delivery time badge
                        Positioned(
                          bottom: 8,
                          left: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.7),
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
                                  food.deliveryTime,
                                  style: AppTextStyles.labelSmall.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        food.name,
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
                        food.restaurant,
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
                                  food.rating.toString(),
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
                          Text(
                            '\$${food.price.toStringAsFixed(2)}',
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
      },
    );
  }
}

/// Models
class CategoryChip {
  final String name;
  final Color color;

  CategoryChip({
    required this.name,
    required this.color,
  });
}

class FoodResult {
  final String name;
  final double price;
  final double rating;
  final String image;
  final String restaurant;
  final String deliveryTime;

  FoodResult({
    required this.name,
    required this.price,
    required this.rating,
    required this.image,
    required this.restaurant,
    required this.deliveryTime,
  });
}