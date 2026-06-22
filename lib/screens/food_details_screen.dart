// lib/screens/food_details_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/routes/app_routes.dart';

/// Food details screen - detailed food information and review
class FoodDetailsScreen extends StatefulWidget {
  const FoodDetailsScreen({super.key});

  @override
  State<FoodDetailsScreen> createState() => _FoodDetailsScreenState();
}

class _FoodDetailsScreenState extends State<FoodDetailsScreen>
    with SingleTickerProviderStateMixin {
  int _quantity = 1;
  bool _isFavorite = false;
  String _selectedSize = 'Medium';
  String _selectedCrust = 'Thin';
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  final List<String> _sizes = ['Small', 'Medium', 'Large', 'XL'];
  final List<String> _crusts = ['Thin', 'Thick', 'Stuffed'];
  final List<String> _extras = ['Extra Cheese', 'Olives', 'Mushrooms', 'Pepperoni'];

  final FoodDetail _foodDetail = FoodDetail(
    name: 'Pepperoni Pizza',
    price: 14.99,
    rating: 4.9,
    image: 'assets/images/foods/pepperoni_pizza.png', // ✅ .png
    restaurant: 'Pizza Paradise',
    description:
        'A classic pepperoni pizza with mozzarella cheese, tomato sauce, and premium pepperoni slices. Baked to perfection with a crispy crust and loaded with flavor.',
    calories: 350,
    protein: '18g',
    carbs: '42g',
    fat: '12g',
    reviews: [
      Review(
        user: 'John D.',
        rating: 5,
        comment: 'Best pizza in town! The crust is perfect and the toppings are fresh.',
        date: '2 days ago',
      ),
      Review(
        user: 'Sarah M.',
        rating: 4,
        comment: 'Great taste but delivery took a bit longer than expected.',
        date: '5 days ago',
      ),
      Review(
        user: 'Mike R.',
        rating: 5,
        comment: 'Absolutely delicious! Will order again for sure.',
        date: '1 week ago',
      ),
    ],
  );

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutBack,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _incrementQuantity() {
    setState(() {
      _quantity++;
    });
    _animateButton();
  }

  void _decrementQuantity() {
    if (_quantity > 1) {
      setState(() {
        _quantity--;
      });
      _animateButton();
    }
  }

  void _animateButton() {
    _animationController.reset();
    _animationController.forward();
  }

  void _toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
    });
  }

  void _addToCart() {
    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_rounded, color: Colors.white),
            const SizedBox(width: 12),
            Text(
              'Added $_quantity item(s) to cart!',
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

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
        body: CustomScrollView(
          slivers: [
            // App Bar
            SliverAppBar(
              expandedHeight: 300,
              pinned: true,
              backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
              foregroundColor: isDark ? AppColors.darkText : AppColors.onBackground,
              elevation: 0,
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Food Image
                    Image.asset(
                      _foodDetail.image,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: AppColors.primary.withOpacity(0.1),
                          child: const Center(
                            child: Icon(
                              Icons.fastfood_rounded,
                              size: 80,
                              color: AppColors.primary,
                            ),
                          ),
                        );
                      },
                    ),
                    // Gradient Overlay
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            isDark
                                ? AppColors.darkBackground.withOpacity(0.8)
                                : Colors.white.withOpacity(0.9),
                          ],
                          stops: const [0.5, 1.0],
                        ),
                      ),
                    ),
                    // Favorite Button
                    Positioned(
                      top: 50,
                      right: 20,
                      child: GestureDetector(
                        onTap: _toggleFavorite,
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.9),
                            shape: BoxShape.circle,
                            boxShadow: const [
                              BoxShadow(
                                color: AppColors.overlay20,
                                blurRadius: 10,
                              ),
                            ],
                          ),
                          child: Icon(
                            _isFavorite
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            color: _isFavorite ? AppColors.error : AppColors.gray600,
                            size: 24,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              leading: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  shape: BoxShape.circle,
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.overlay20,
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_rounded),
                  color: AppColors.onBackground,
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              actions: [
                Container(
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    shape: BoxShape.circle,
                    boxShadow: const [
                      BoxShadow(
                        color: AppColors.overlay20,
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: IconButton(
                    icon: Stack(
                      children: [
                        const Icon(Icons.shopping_cart_rounded),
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
                    color: AppColors.onBackground,
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.cart);
                    },
                  ),
                ),
              ],
            ),

            // Content
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Restaurant Name
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            _foodDetail.restaurant,
                            style: AppTextStyles.labelMedium.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.success.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.star_rounded,
                                color: AppColors.success,
                                size: 14,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                _foodDetail.rating.toString(),
                                style: AppTextStyles.labelMedium.copyWith(
                                  color: AppColors.success,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // Food Name
                    Text(
                      _foodDetail.name,
                      style: AppTextStyles.headlineMedium.copyWith(
                        color: isDark ? AppColors.darkText : AppColors.onBackground,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Description
                    Text(
                      _foodDetail.description,
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: isDark ? AppColors.darkTextSecondary : AppColors.gray600,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Nutritional Info
                    _buildNutritionSection(isDark),
                    const SizedBox(height: 24),

                    // Size Selection
                    _buildSizeSelection(isDark),
                    const SizedBox(height: 20),

                    // Crust Selection
                    _buildCrustSelection(isDark),
                    const SizedBox(height: 20),

                    // Extras
                    _buildExtrasSection(isDark),
                    const SizedBox(height: 24),

                    // Reviews
                    _buildReviewsSection(isDark),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: _buildBottomBar(isDark),
      ),
    );
  }

  Widget _buildNutritionSection(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNutritionItem('🔥', _foodDetail.calories.toString(), 'Calories', isDark),
          _buildNutritionItem('💪', _foodDetail.protein, 'Protein', isDark),
          _buildNutritionItem('🌾', _foodDetail.carbs, 'Carbs', isDark),
          _buildNutritionItem('🥑', _foodDetail.fat, 'Fat', isDark),
        ],
      ),
    );
  }

  Widget _buildNutritionItem(String emoji, String value, String label, bool isDark) {
    return Column(
      children: [
        Text(
          emoji,
          style: const TextStyle(fontSize: 24),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppTextStyles.titleSmall.copyWith(
            color: isDark ? AppColors.darkText : AppColors.onBackground,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          label,
          style: AppTextStyles.labelSmall.copyWith(
            color: isDark ? AppColors.darkTextSecondary : AppColors.gray500,
          ),
        ),
      ],
    );
  }

  Widget _buildSizeSelection(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Size',
          style: AppTextStyles.titleMedium.copyWith(
            color: isDark ? AppColors.darkText : AppColors.onBackground,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: _sizes.map((size) {
            final isSelected = _selectedSize == size;
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedSize = size;
                  });
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primary
                        : isDark
                            ? AppColors.darkSurface2
                            : AppColors.gray100,
                    borderRadius: BorderRadius.circular(12),
                    border: isSelected
                        ? null
                        : Border.all(
                            color: isDark ? AppColors.darkSurface2 : AppColors.gray200,
                          ),
                  ),
                  child: Center(
                    child: Text(
                      size,
                      style: AppTextStyles.labelMedium.copyWith(
                        color: isSelected ? Colors.white : (isDark ? AppColors.darkText : AppColors.onBackground),
                        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildCrustSelection(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Choose Crust',
          style: AppTextStyles.titleMedium.copyWith(
            color: isDark ? AppColors.darkText : AppColors.onBackground,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: _crusts.map((crust) {
            final isSelected = _selectedCrust == crust;
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedCrust = crust;
                  });
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.secondary
                        : isDark
                            ? AppColors.darkSurface2
                            : AppColors.gray100,
                    borderRadius: BorderRadius.circular(12),
                    border: isSelected
                        ? null
                        : Border.all(
                            color: isDark ? AppColors.darkSurface2 : AppColors.gray200,
                          ),
                  ),
                  child: Center(
                    child: Text(
                      crust,
                      style: AppTextStyles.labelMedium.copyWith(
                        color: isSelected ? Colors.white : (isDark ? AppColors.darkText : AppColors.onBackground),
                        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildExtrasSection(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Add Extras',
          style: AppTextStyles.titleMedium.copyWith(
            color: isDark ? AppColors.darkText : AppColors.onBackground,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _extras.map((extra) {
            return FilterChip(
              label: Text(
                extra,
                style: AppTextStyles.labelMedium.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              selected: false,
              onSelected: (selected) {
                // Toggle extra selection
              },
              backgroundColor: isDark ? AppColors.darkSurface2 : AppColors.gray100,
              selectedColor: AppColors.primary.withOpacity(0.2),
              checkmarkColor: AppColors.primary,
              labelStyle: AppTextStyles.labelMedium,
              side: BorderSide(
                color: isDark ? AppColors.darkSurface2 : AppColors.gray200,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildReviewsSection(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Reviews',
              style: AppTextStyles.titleMedium.copyWith(
                color: isDark ? AppColors.darkText : AppColors.onBackground,
                fontWeight: FontWeight.w600,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                'See All',
                style: AppTextStyles.labelMedium.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ..._foodDetail.reviews.map((review) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          review.user[0],
                          style: AppTextStyles.titleMedium.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            review.user,
                            style: AppTextStyles.titleSmall.copyWith(
                              color: isDark ? AppColors.darkText : AppColors.onBackground,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Row(
                            children: [
                              ...List.generate(5, (index) {
                                return Icon(
                                  index < review.rating
                                      ? Icons.star_rounded
                                      : Icons.star_border_rounded,
                                  color: AppColors.warning,
                                  size: 14,
                                );
                              }),
                              const SizedBox(width: 8),
                              Text(
                                review.date,
                                style: AppTextStyles.labelSmall.copyWith(
                                  color: isDark ? AppColors.darkTextSecondary : AppColors.gray500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  review.comment,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: isDark ? AppColors.darkTextSecondary : AppColors.gray700,
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildBottomBar(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        boxShadow: const [
          BoxShadow(
            color: AppColors.overlay10,
            blurRadius: 10,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            // Quantity Selector
            Container(
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface2 : AppColors.gray100,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: _decrementQuantity,
                    icon: const Icon(
                      Icons.remove_rounded,
                      color: AppColors.primary,
                      size: 20,
                    ),
                    padding: const EdgeInsets.all(8),
                    constraints: const BoxConstraints(),
                  ),
                  ScaleTransition(
                    scale: _scaleAnimation,
                    child: SizedBox(
                      width: 30,
                      child: Text(
                        '$_quantity',
                        style: AppTextStyles.titleMedium.copyWith(
                          color: isDark ? AppColors.darkText : AppColors.onBackground,
                          fontWeight: FontWeight.w700,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: _incrementQuantity,
                    icon: const Icon(
                      Icons.add_rounded,
                      color: AppColors.primary,
                      size: 20,
                    ),
                    padding: const EdgeInsets.all(8),
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Add to Cart
            Expanded(
              child: ElevatedButton(
                onPressed: _addToCart,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Add to Cart',
                      style: AppTextStyles.buttonLarge,
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '\$${(_foodDetail.price * _quantity).toStringAsFixed(2)}',
                        style: AppTextStyles.labelMedium.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Models
class FoodDetail {
  final String name;
  final double price;
  final double rating;
  final String image;
  final String restaurant;
  final String description;
  final int calories;
  final String protein;
  final String carbs;
  final String fat;
  final List<Review> reviews;

  FoodDetail({
    required this.name,
    required this.price,
    required this.rating,
    required this.image,
    required this.restaurant,
    required this.description,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.reviews,
  });
}

class Review {
  final String user;
  final int rating;
  final String comment;
  final String date;

  Review({
    required this.user,
    required this.rating,
    required this.comment,
    required this.date,
  });
}