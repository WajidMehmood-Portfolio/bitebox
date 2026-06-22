// lib/screens/order_history_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';

/// Order history screen - view past orders
class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen>
    with SingleTickerProviderStateMixin {
  String _selectedFilter = 'All';
  late AnimationController _animationController;

  final List<String> _filters = ['All', 'Active', 'Delivered', 'Cancelled'];

  final List<OrderHistory> _orders = [
    OrderHistory(
      id: 'ORD-2024-001234',
      restaurant: 'Burger House',
      items: ['Classic Burger x2', 'Cheese Fries x1'],
      total: 32.99,
      date: '2024-01-15',
      status: OrderStatus.delivered,
      image: 'assets/images/burger.jpg',
      rating: 4.8,
    ),
    OrderHistory(
      id: 'ORD-2024-001233',
      restaurant: 'Pizza Paradise',
      items: ['Pepperoni Pizza x1', 'Garlic Bread x1'],
      total: 24.99,
      date: '2024-01-14',
      status: OrderStatus.delivered,
      image: 'assets/images/pizza.jpg',
      rating: 4.5,
    ),
    OrderHistory(
      id: 'ORD-2024-001232',
      restaurant: 'Sushi World',
      items: ['California Roll x2', 'Miso Soup x1'],
      total: 28.50,
      date: '2024-01-12',
      status: OrderStatus.delivered,
      image: 'assets/images/sushi.jpg',
      rating: 4.9,
    ),
    OrderHistory(
      id: 'ORD-2024-001231',
      restaurant: 'Wrap & Roll',
      items: ['Chicken Wrap x2', 'Falafel Wrap x1'],
      total: 19.99,
      date: '2024-01-10',
      status: OrderStatus.delivered,
      image: 'assets/images/wrap.jpg',
      rating: 4.2,
    ),
    OrderHistory(
      id: 'ORD-2024-001230',
      restaurant: 'Burger House',
      items: ['Veggie Burger x1', 'Onion Rings x1'],
      total: 16.99,
      date: '2024-01-08',
      status: OrderStatus.cancelled,
      image: 'assets/images/veggie_burger.jpg',
      rating: 0.0,
    ),
    OrderHistory(
      id: 'ORD-2024-001229',
      restaurant: 'Thai Spice',
      items: ['Pad Thai x2', 'Spring Rolls x1'],
      total: 34.99,
      date: '2024-01-06',
      status: OrderStatus.active,
      image: 'assets/images/pad_thai.jpg',
      rating: 0.0,
    ),
  ];

  List<OrderHistory> get _filteredOrders {
    if (_selectedFilter == 'All') {
      return _orders;
    }
    return _orders.where((order) {
      switch (_selectedFilter) {
        case 'Active':
          return order.status == OrderStatus.active;
        case 'Delivered':
          return order.status == OrderStatus.delivered;
        case 'Cancelled':
          return order.status == OrderStatus.cancelled;
        default:
          return true;
      }
    }).toList();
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

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final filteredOrders = _filteredOrders;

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
          title: Text(
            'Order History',
            style: AppTextStyles.titleLarge.copyWith(
              color: isDark ? AppColors.darkText : AppColors.onBackground,
              fontWeight: FontWeight.w700,
            ),
          ),
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_rounded,
              color: isDark ? AppColors.darkText : AppColors.onBackground,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          actions: [
            IconButton(
              icon: Icon(
                Icons.filter_list_rounded,
                color: isDark ? AppColors.darkText : AppColors.onBackground,
              ),
              onPressed: () {
                // Show filter options
              },
            ),
          ],
        ),
        body: FadeTransition(
          opacity: _animationController,
          child: Column(
            children: [
              // Filter Chips
              _buildFilterChips(isDark),
              // Orders List
              Expanded(
                child: filteredOrders.isEmpty
                    ? _buildEmptyState(isDark)
                    : _buildOrdersList(filteredOrders, isDark),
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

  Widget _buildOrdersList(List<OrderHistory> orders, bool isDark) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];
        return _buildOrderCard(order, isDark);
      },
    );
  }

  Widget _buildOrderCard(OrderHistory order, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
          // Header
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Image
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: AppColors.primary.withValues(alpha: 0.1),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      order.image,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Center(
                          child: Icon(
                            Icons.restaurant_rounded,
                            color: AppColors.primary,
                            size: 24,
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
                      Text(
                        order.restaurant,
                        style: AppTextStyles.titleSmall.copyWith(
                          color: isDark ? AppColors.darkText : AppColors.onBackground,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'Order #${order.id}',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: isDark ? AppColors.darkTextSecondary : AppColors.gray500,
                        ),
                      ),
                      Text(
                        order.date,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: isDark ? AppColors.darkTextSecondary : AppColors.gray500,
                        ),
                      ),
                    ],
                  ),
                ),
                // Status Badge
                _buildStatusBadge(order.status, isDark),
              ],
            ),
          ),
          // Items
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: order.items.map((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    children: [
                      Container(
                        width: 4,
                        height: 4,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        item,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: isDark ? AppColors.darkTextSecondary : AppColors.gray600,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          // Rating (if delivered)
          if (order.status == OrderStatus.delivered && order.rating > 0)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Row(
                children: [
                  Text(
                    'Your Rating:',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: isDark ? AppColors.darkTextSecondary : AppColors.gray500,
                    ),
                  ),
                  const SizedBox(width: 8),
                  ...List.generate(5, (index) {
                    return Icon(
                      index < order.rating.floor()
                          ? Icons.star_rounded
                          : index < order.rating
                              ? Icons.star_half_rounded
                              : Icons.star_border_rounded,
                      color: AppColors.warning,
                      size: 16,
                    );
                  }),
                ],
              ),
            ),
          // Actions
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Text(
                  'Total: \$${order.total.toStringAsFixed(2)}',
                  style: AppTextStyles.titleSmall.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                if (order.status == OrderStatus.active)
                  _buildActionButton(
                    icon: Icons.track_changes_rounded,
                    label: 'Track',
                    onTap: () {
                      // Navigate to track order
                    },
                    isDark: isDark,
                  ),
                if (order.status == OrderStatus.delivered)
                  _buildActionButton(
                    icon: Icons.repeat_rounded,
                    label: 'Reorder',
                    onTap: () {
                      _showReorderConfirmation(order, isDark);
                    },
                    isDark: isDark,
                    isPrimary: true,
                  ),
                const SizedBox(width: 8),
                _buildActionButton(
                  icon: Icons.info_outline_rounded,
                  label: 'Details',
                  onTap: () {
                    _showOrderDetails(order, isDark);
                  },
                  isDark: isDark,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(OrderStatus status, bool isDark) {
    final Map<OrderStatus, (Color, String)> statusInfo = {
      OrderStatus.active: (AppColors.info, 'Active'),
      OrderStatus.delivered: (AppColors.success, 'Delivered'),
      OrderStatus.cancelled: (AppColors.error, 'Cancelled'),
    };

    final (color, label) = statusInfo[status]!;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: AppTextStyles.labelSmall.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required bool isDark,
    bool isPrimary = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isPrimary
              ? AppColors.primary
              : (isDark ? AppColors.darkSurface2 : AppColors.gray100),
          borderRadius: BorderRadius.circular(20),
          border: isPrimary
              ? null
              : Border.all(
                  color: isDark ? AppColors.darkSurface2 : AppColors.gray200,
                ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isPrimary ? Colors.white : (isDark ? AppColors.darkText : AppColors.onBackground),
              size: 16,
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: AppTextStyles.labelSmall.copyWith(
                color: isPrimary ? Colors.white : (isDark ? AppColors.darkText : AppColors.onBackground),
                fontWeight: FontWeight.w600,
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
              Icons.receipt_long_rounded,
              size: 60,
              color: isDark ? AppColors.darkTextSecondary : AppColors.gray400,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'No Orders Found',
            style: AppTextStyles.headlineSmall.copyWith(
              color: isDark ? AppColors.darkText : AppColors.onBackground,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'You haven\'t placed any orders yet',
            style: AppTextStyles.bodyMedium.copyWith(
              color: isDark ? AppColors.darkTextSecondary : AppColors.gray600,
            ),
          ),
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
              'Start Ordering',
              style: AppTextStyles.buttonLarge,
            ),
          ),
        ],
      ),
    );
  }

  void _showReorderConfirmation(OrderHistory order, bool isDark) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Reorder Items?',
          style: AppTextStyles.titleLarge,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Add these items to your cart?',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            ...order.items.map((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  children: [
                    Container(
                      width: 4,
                      height: 4,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      item,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: isDark ? AppColors.darkTextSecondary : AppColors.gray600,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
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
              Navigator.pop(context);
              // Add items to cart
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      const Icon(Icons.check_circle_rounded, color: Colors.white),
                      const SizedBox(width: 12),
                      Text(
                        'Items added to cart!',
                        style: AppTextStyles.bodyMedium.copyWith(color: Colors.white),
                      ),
                    ],
                  ),
                  backgroundColor: AppColors.success,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            child: Text(
              'Add to Cart',
              style: AppTextStyles.labelLarge.copyWith(
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showOrderDetails(OrderHistory order, bool isDark) {
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppColors.darkBackground : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkSurface2 : AppColors.gray300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Order Details',
                style: AppTextStyles.titleLarge.copyWith(
                  color: isDark ? AppColors.darkText : AppColors.onBackground,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              _buildDetailRow('Order ID', order.id, isDark),
              _buildDetailRow('Restaurant', order.restaurant, isDark),
              _buildDetailRow('Date', order.date, isDark),
              _buildDetailRow(
                'Status',
                order.status.toString().split('.').last,
                isDark,
                isStatus: true,
              ),
              _buildDetailRow('Total', '\$${order.total.toStringAsFixed(2)}', isDark),
              const SizedBox(height: 16),
              Text(
                'Items',
                style: AppTextStyles.titleSmall.copyWith(
                  color: isDark ? AppColors.darkText : AppColors.onBackground,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              ...order.items.map((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    '• $item',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: isDark ? AppColors.darkTextSecondary : AppColors.gray600,
                    ),
                  ),
                );
              }),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    'Close',
                    style: AppTextStyles.buttonLarge,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value, bool isDark,
      {bool isStatus = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyles.bodyMedium.copyWith(
              color: isDark ? AppColors.darkTextSecondary : AppColors.gray600,
            ),
          ),
          Text(
            value,
            style: AppTextStyles.bodyMedium.copyWith(
              color: isStatus ? AppColors.primary : (isDark ? AppColors.darkText : AppColors.onBackground),
              fontWeight: isStatus ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

/// Enums and Models
enum OrderStatus {
  active,
  delivered,
  cancelled,
}

class OrderHistory {
  final String id;
  final String restaurant;
  final List<String> items;
  final double total;
  final String date;
  final OrderStatus status;
  final String image;
  final double rating;

  OrderHistory({
    required this.id,
    required this.restaurant,
    required this.items,
    required this.total,
    required this.date,
    required this.status,
    required this.image,
    required this.rating,
  });
}