// lib/screens/category_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/routes/app_routes.dart';

/// Category screen - browse food by category
class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  String _selectedCategory = 'All';
  bool _isGridView = true;

  final List<Category> _categories = [
    Category(
      name: 'All',
      icon: Icons.grid_view_rounded,
      color: AppColors.primary,
      count: 24,
    ),
    Category(
      name: 'Burgers',
      icon: Icons.fastfood_rounded,
      color: const Color(0xFFFF6B35),
      count: 12,
    ),
    Category(
      name: 'Pizza',
      icon: Icons.local_pizza_rounded,
      color: const Color(0xFFE74C3C),
      count: 8,
    ),
    Category(
      name: 'Wraps',
      icon: Icons.takeout_dining_rounded,
      color: const Color(0xFF2ECC71),
      count: 6,
    ),
    Category(
      name: 'Drinks',
      icon: Icons.local_drink_rounded,
      color: const Color(0xFF3498DB),
      count: 10,
    ),
    Category(
      name: 'Desserts',
      icon: Icons.cake_rounded,
      color: const Color(0xFF9B59B6),
      count: 7,
    ),
    Category(
      name: 'Sushi',
      icon: Icons.set_meal_rounded,
      color: const Color(0xFFE67E22),
      count: 5,
    ),
    Category(
      name: 'Salads',
      icon: Icons.emoji_food_beverage_rounded,
      color: const Color(0xFF1ABC9C),
      count: 9,
    ),
    Category(
      name: 'Noodles',
      icon: Icons.ramen_dining_rounded,
      color: const Color(0xFF795548),
      count: 4,
    ),
    Category(
      name: 'Seafood',
      icon: Icons.sailing_rounded,
      color: const Color(0xFF00BCD4),
      count: 6,
    ),
  ];

  final List<FoodItem> _allFoods = [
    FoodItem(
      name: 'Classic Burger',
      price: 12.99,
      rating: 4.8,
      image: 'assets/images/foods/classic_burger.png', // ✅ .png
      restaurant: 'Burger House',
      category: 'Burgers',
      isFavorite: false,
    ),
    FoodItem(
      name: 'Cheese Burger',
      price: 14.99,
      rating: 4.9,
      image: 'assets/images/foods/cheese_burger.png', // ✅ .png
      restaurant: 'Burger House',
      category: 'Burgers',
      isFavorite: true,
    ),
    FoodItem(
      name: 'Pepperoni Pizza',
      price: 14.99,
      rating: 4.9,
      image: 'assets/images/foods/pepperoni_pizza.png', // ✅ .png
      restaurant: 'Pizza Paradise',
      category: 'Pizza',
      isFavorite: false,
    ),
    FoodItem(
      name: 'Margherita Pizza',
      price: 13.99,
      rating: 4.8,
      image: 'assets/images/foods/margherita_pizza.png', // ✅ .png
      restaurant: 'Pizza Paradise',
      category: 'Pizza',
      isFavorite: false,
    ),
    FoodItem(
      name: 'Chicken Wrap',
      price: 9.99,
      rating: 4.7,
      image: 'assets/images/foods/chicken_wrap.png', // ✅ .png
      restaurant: 'Wrap & Roll',
      category: 'Wraps',
      isFavorite: true,
    ),
    FoodItem(
      name: 'Falafel Wrap',
      price: 8.99,
      rating: 4.5,
      image: 'assets/images/foods/falafel_wrap.png', // ✅ .png
      restaurant: 'Mediterranean Delights',
      category: 'Wraps',
      isFavorite: false,
    ),
    FoodItem(
      name: 'Fresh Lemonade',
      price: 4.99,
      rating: 4.6,
      image: 'assets/images/foods/fresh_lemonade.png', // ✅ .png
      restaurant: 'Juice Bar',
      category: 'Drinks',
      isFavorite: false,
    ),
    FoodItem(
      name: 'Iced Coffee',
      price: 5.99,
      rating: 4.7,
      image: 'assets/images/foods/iced_coffee.png', // ✅ .png
      restaurant: 'Coffee Shop',
      category: 'Drinks',
      isFavorite: false,
    ),
    FoodItem(
      name: 'Chocolate Cake',
      price: 7.99,
      rating: 4.9,
      image: 'assets/images/foods/chocolate_cake.png', // ✅ .png
      restaurant: 'Sweet Treats',
      category: 'Desserts',
      isFavorite: true,
    ),
    FoodItem(
      name: 'Cheesecake',
      price: 8.99,
      rating: 4.8,
      image: 'assets/images/foods/cheesecake.png', // ✅ .png
      restaurant: 'Sweet Treats',
      category: 'Desserts',
      isFavorite: false,
    ),
  ];

  List<FoodItem> get _filteredFoods {
    if (_selectedCategory == 'All') {
      return _allFoods;
    }
    return _allFoods.where((food) => food.category == _selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
              // App Bar
              _buildAppBar(isDark),
              
              // Category Chips
              _buildCategoryChips(isDark),
              
              // View Toggle & Count
              _buildViewToggle(isDark),
              
              // Food Grid/List
              Expanded(
                child: _buildFoodItems(isDark),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(bool isDark) {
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
          Expanded(
            child: Text(
              'Categories',
              style: AppTextStyles.titleLarge.copyWith(
                color: isDark ? AppColors.darkText : AppColors.onBackground,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          // Cart Button
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.cart);
            },
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface2 : AppColors.gray100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Stack(
                children: [
                  Icon(
                    Icons.shopping_cart_rounded,
                    color: isDark ? AppColors.darkText : AppColors.onBackground,
                    size: 24,
                  ),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: const BoxDecoration(
                        color: AppColors.error,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '3',
                          style: AppTextStyles.labelSmall.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 8,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChips(bool isDark) {
    return Container(
      height: 120,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = _selectedCategory == category.name;
          
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategory = category.name;
              });
            },
            child: Container(
              width: 80,
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: isSelected
                    ? category.color
                    : isDark
                        ? AppColors.darkSurface2
                        : AppColors.gray100,
                borderRadius: BorderRadius.circular(16),
                border: isSelected
                    ? null
                    : Border.all(
                        color: isDark ? AppColors.darkSurface2 : AppColors.gray200,
                      ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: category.color.withOpacity(0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : null,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    category.icon,
                    color: isSelected ? Colors.white : category.color,
                    size: 28,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    category.name,
                    style: AppTextStyles.labelSmall.copyWith(
                      color: isSelected ? Colors.white : (isDark ? AppColors.darkText : AppColors.onBackground),
                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (!isSelected)
                    Text(
                      '${category.count}',
                      style: AppTextStyles.labelSmall.copyWith(
                        color: isDark ? AppColors.darkTextSecondary : AppColors.gray500,
                        fontSize: 9,
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildViewToggle(bool isDark) {
    final filteredCount = _filteredFoods.length;
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$_selectedCategory • $filteredCount items',
            style: AppTextStyles.bodyMedium.copyWith(
              color: isDark ? AppColors.darkTextSecondary : AppColors.gray600,
              fontWeight: FontWeight.w500,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface2 : AppColors.gray100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      _isGridView = true;
                    });
                  },
                  icon: Icon(
                    Icons.grid_view_rounded,
                    color: _isGridView
                        ? AppColors.primary
                        : (isDark ? AppColors.darkTextSecondary : AppColors.gray500),
                    size: 20,
                  ),
                  padding: const EdgeInsets.all(8),
                  constraints: const BoxConstraints(),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      _isGridView = false;
                    });
                  },
                  icon: Icon(
                    Icons.list_rounded,
                    color: !_isGridView
                        ? AppColors.primary
                        : (isDark ? AppColors.darkTextSecondary : AppColors.gray500),
                    size: 20,
                  ),
                  padding: const EdgeInsets.all(8),
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFoodItems(bool isDark) {
    final foods = _filteredFoods;
    
    if (foods.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.restaurant_menu_rounded,
              size: 80,
              color: isDark ? AppColors.darkTextSecondary : AppColors.gray400,
            ),
            const SizedBox(height: 16),
            Text(
              'No items found',
              style: AppTextStyles.headlineSmall.copyWith(
                color: isDark ? AppColors.darkText : AppColors.onBackground,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try selecting a different category',
              style: AppTextStyles.bodyMedium.copyWith(
                color: isDark ? AppColors.darkTextSecondary : AppColors.gray600,
              ),
            ),
          ],
        ),
      );
    }

    if (_isGridView) {
      return GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.75,
        ),
        itemCount: foods.length,
        itemBuilder: (context, index) {
          return _buildFoodCard(foods[index], isDark);
        },
      );
    } else {
      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: foods.length,
        itemBuilder: (context, index) {
          return _buildFoodListItem(foods[index], isDark);
        },
      );
    }
  }

  Widget _buildFoodCard(FoodItem food, bool isDark) {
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
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                      color: AppColors.primary.withOpacity(0.1),
                    ),
                    child: ClipRRect(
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
                  ),
                  // Favorite Button
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          // Toggle favorite
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          food.isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          color: food.isFavorite ? AppColors.error : Colors.white,
                          size: 18,
                        ),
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
  }

  Widget _buildFoodListItem(FoodItem food, bool isDark) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.foodDetails);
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
                child: Image.asset(
                  food.image,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Icon(
                        Icons.fastfood_rounded,
                        size: 30,
                        color: AppColors.primary,
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          food.name,
                          style: AppTextStyles.titleSmall.copyWith(
                            color: isDark ? AppColors.darkText : AppColors.onBackground,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            // Toggle favorite
                          });
                        },
                        child: Icon(
                          food.isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          color: food.isFavorite ? AppColors.error : AppColors.gray400,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    food.restaurant,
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
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          food.category,
                          style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w500,
                            fontSize: 10,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '\$${food.price.toStringAsFixed(2)}',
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
}

/// Models
class Category {
  final String name;
  final IconData icon;
  final Color color;
  final int count;

  Category({
    required this.name,
    required this.icon,
    required this.color,
    required this.count,
  });
}

class FoodItem {
  final String name;
  final double price;
  final double rating;
  final String image;
  final String restaurant;
  final String category;
  final bool isFavorite;

  FoodItem({
    required this.name,
    required this.price,
    required this.rating,
    required this.image,
    required this.restaurant,
    required this.category,
    required this.isFavorite,
  });
}