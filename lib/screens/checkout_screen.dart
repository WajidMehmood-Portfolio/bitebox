// lib/screens/checkout_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/routes/app_routes.dart';

/// Checkout screen - payment and order confirmation
class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen>
    with SingleTickerProviderStateMixin {
  String _selectedAddress = 'Home';
  String _selectedPayment = 'Credit Card';
  // ignore: unused_field
  String _deliveryNote = '';
  bool _isLoading = false;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  final List<Address> _addresses = [
    Address(
      id: '1',
      label: 'Home',
      address: '123 Main Street, Apt 4B, New York, NY 10001',
      isDefault: true,
    ),
    Address(
      id: '2',
      label: 'Office',
      address: '456 Business Avenue, Floor 12, New York, NY 10002',
      isDefault: false,
    ),
    Address(
      id: '3',
      label: 'Cafe',
      address: '789 Coffee Lane, Brooklyn, NY 11201',
      isDefault: false,
    ),
  ];

  final List<PaymentMethod> _paymentMethods = [
    PaymentMethod(
      id: '1',
      label: 'Credit Card',
      icon: Icons.credit_card_rounded,
      subtitle: '•••• 4242',
      isDefault: true,
    ),
    PaymentMethod(
      id: '2',
      label: 'PayPal',
      icon: Icons.payment_rounded,
      subtitle: 'user@email.com',
      isDefault: false,
    ),
    PaymentMethod(
      id: '3',
      label: 'Cash on Delivery',
      icon: Icons.money_rounded,
      subtitle: 'Pay when you receive',
      isDefault: false,
    ),
  ];

  final List<CartSummaryItem> _orderItems = [
    CartSummaryItem(
      name: 'Classic Burger',
      quantity: 2,
      price: 12.99,
    ),
    CartSummaryItem(
      name: 'Pepperoni Pizza',
      quantity: 1,
      price: 14.99,
    ),
    CartSummaryItem(
      name: 'Fresh Lemonade',
      quantity: 3,
      price: 4.99,
    ),
  ];

  double get _subtotal {
    return _orderItems.fold(0, (sum, item) => sum + (item.price * item.quantity));
  }

  double get _deliveryFee {
    return _subtotal >= 30.0 ? 0.0 : 2.99;
  }

  double get _tax {
    return _subtotal * 0.08; // 8% tax
  }

  double get _total {
    return _subtotal + _deliveryFee + _tax;
  }

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOut,
      ),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _placeOrder() {
    setState(() {
      _isLoading = true;
    });

    // Simulate order placement
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _isLoading = false;
      });
      // Navigate to order success
      Navigator.pushReplacementNamed(context, AppRoutes.orderSuccess);
    });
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
        appBar: AppBar(
          backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
          foregroundColor: isDark ? AppColors.darkText : AppColors.onBackground,
          elevation: 0,
          title: Text(
            'Checkout',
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
            TextButton(
              onPressed: () {},
              child: Text(
                'Help',
                style: AppTextStyles.labelMedium.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        body: FadeTransition(
          opacity: _fadeAnimation,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Progress Steps
                _buildProgressSteps(isDark),
                const SizedBox(height: 24),

                // Delivery Address
                _buildDeliveryAddress(isDark),
                const SizedBox(height: 24),

                // Payment Method
                _buildPaymentMethod(isDark),
                const SizedBox(height: 24),

                // Delivery Notes
                _buildDeliveryNotes(isDark),
                const SizedBox(height: 24),

                // Order Items Summary
                _buildOrderSummary(isDark),
                const SizedBox(height: 24),

                // Price Breakdown
                _buildPriceBreakdown(isDark),
                const SizedBox(height: 32),

                // Place Order Button
                _buildPlaceOrderButton(isDark),
                const SizedBox(height: 20),

                // Terms
                _buildTermsText(isDark),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProgressSteps(bool isDark) {
    return Row(
      children: [
        _buildStep(1, 'Cart', true, isDark),
        _buildStepLine(true, isDark),
        _buildStep(2, 'Checkout', true, isDark),
        _buildStepLine(false, isDark),
        _buildStep(3, 'Confirm', false, isDark),
      ],
    );
  }

  Widget _buildStep(int number, String label, bool isActive, bool isDark) {
    return Column(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: isActive ? AppColors.primary : (isDark ? AppColors.darkSurface2 : AppColors.gray200),
            shape: BoxShape.circle,
            border: isActive
                ? null
                : Border.all(
                    color: isDark ? AppColors.darkSurface2 : AppColors.gray300,
                  ),
          ),
          child: Center(
            child: isActive
                ? Icon(
                    number == 1
                        ? Icons.shopping_cart_rounded
                        : number == 2
                            ? Icons.payment_rounded
                            : Icons.check_rounded,
                    color: Colors.white,
                    size: 16,
                  )
                : Text(
                    number.toString(),
                    style: AppTextStyles.labelSmall.copyWith(
                      color: isDark ? AppColors.darkTextSecondary : AppColors.gray500,
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppTextStyles.labelSmall.copyWith(
            color: isActive
                ? AppColors.primary
                : (isDark ? AppColors.darkTextSecondary : AppColors.gray500),
            fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildStepLine(bool isActive, bool isDark) {
    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        color: isActive
            ? AppColors.primary
            : (isDark ? AppColors.darkSurface2 : AppColors.gray200),
      ),
    );
  }

  Widget _buildDeliveryAddress(bool isDark) {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.location_on_rounded,
                      color: AppColors.primary,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Delivery Address',
                    style: AppTextStyles.titleMedium.copyWith(
                      color: isDark ? AppColors.darkText : AppColors.onBackground,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.address);
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                ),
                child: Text(
                  'Change',
                  style: AppTextStyles.labelMedium.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  _selectedAddress,
                  style: AppTextStyles.labelSmall.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 10,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _addresses.firstWhere((a) => a.label == _selectedAddress).address,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: isDark ? AppColors.darkTextSecondary : AppColors.gray600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Quick address chips
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _addresses.map((address) {
              final isSelected = _selectedAddress == address.label;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedAddress = address.label;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primary
                        : (isDark ? AppColors.darkSurface2 : AppColors.gray100),
                    borderRadius: BorderRadius.circular(20),
                    border: isSelected
                        ? null
                        : Border.all(
                            color: isDark ? AppColors.darkSurface2 : AppColors.gray200,
                          ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.home_rounded,
                        color: isSelected ? Colors.white : AppColors.primary,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        address.label,
                        style: AppTextStyles.labelSmall.copyWith(
                          color: isSelected ? Colors.white : (isDark ? AppColors.darkText : AppColors.onBackground),
                          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethod(bool isDark) {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.payment_rounded,
                  color: AppColors.secondary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Payment Method',
                style: AppTextStyles.titleMedium.copyWith(
                  color: isDark ? AppColors.darkText : AppColors.onBackground,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ..._paymentMethods.map((method) {
            final isSelected = _selectedPayment == method.label;
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedPayment = method.label;
                });
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary.withValues(alpha: 0.1)
                      : (isDark ? AppColors.darkSurface2 : AppColors.gray50),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.primary
                        : (isDark ? AppColors.darkSurface2 : AppColors.gray200),
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primary.withValues(alpha: 0.2)
                            : (isDark ? AppColors.darkSurface : Colors.white),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        method.icon,
                        color: isSelected ? AppColors.primary : AppColors.gray500,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            method.label,
                            style: AppTextStyles.titleSmall.copyWith(
                              color: isDark ? AppColors.darkText : AppColors.onBackground,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            method.subtitle,
                            style: AppTextStyles.bodySmall.copyWith(
                              color: isDark ? AppColors.darkTextSecondary : AppColors.gray500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (isSelected)
                      const Icon(
                        Icons.check_circle_rounded,
                        color: AppColors.primary,
                        size: 20,
                      ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildDeliveryNotes(bool isDark) {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.warning.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.note_add_rounded,
                  color: AppColors.warning,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Delivery Notes',
                style: AppTextStyles.titleMedium.copyWith(
                  color: isDark ? AppColors.darkText : AppColors.onBackground,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface2 : AppColors.gray50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isDark ? AppColors.darkSurface2 : AppColors.gray200,
              ),
            ),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _deliveryNote = value;
                });
              },
              maxLines: 3,
              style: AppTextStyles.bodyMedium.copyWith(
                color: isDark ? AppColors.darkText : AppColors.onBackground,
              ),
              decoration: InputDecoration(
                hintText: 'Add delivery instructions (e.g., gate code, landmarks)',
                hintStyle: AppTextStyles.bodyMedium.copyWith(
                  color: isDark ? AppColors.darkTextSecondary : AppColors.gray500,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.all(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderSummary(bool isDark) {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.shopping_bag_rounded,
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Order Summary',
                style: AppTextStyles.titleMedium.copyWith(
                  color: isDark ? AppColors.darkText : AppColors.onBackground,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Text(
                '${_orderItems.length} items',
                style: AppTextStyles.bodySmall.copyWith(
                  color: isDark ? AppColors.darkTextSecondary : AppColors.gray500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ..._orderItems.map((item) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Center(
                      child: Text(
                        '${item.quantity}',
                        style: AppTextStyles.labelSmall.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item.name,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: isDark ? AppColors.darkText : AppColors.onBackground,
                      ),
                    ),
                  ),
                  Text(
                    '\$${(item.price * item.quantity).toStringAsFixed(2)}',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: isDark ? AppColors.darkText : AppColors.onBackground,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildPriceBreakdown(bool isDark) {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Price Breakdown',
            style: AppTextStyles.titleMedium.copyWith(
              color: isDark ? AppColors.darkText : AppColors.onBackground,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          _buildPriceRow('Subtotal', '\$${_subtotal.toStringAsFixed(2)}', isDark),
          const SizedBox(height: 8),
          _buildPriceRow(
            'Delivery Fee',
            _deliveryFee == 0 ? 'Free' : '\$${_deliveryFee.toStringAsFixed(2)}',
            isDark,
            isHighlight: _deliveryFee == 0,
          ),
          const SizedBox(height: 8),
          _buildPriceRow('Tax (8%)', '\$${_tax.toStringAsFixed(2)}', isDark),
          const Divider(height: 16),
          _buildPriceRow(
            'Total',
            '\$${_total.toStringAsFixed(2)}',
            isDark,
            isTotal: true,
          ),
        ],
      ),
    );
  }

  Widget _buildPriceRow(String label, String value, bool isDark,
      {bool isHighlight = false, bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isTotal
              ? AppTextStyles.titleMedium.copyWith(
                  color: isDark ? AppColors.darkText : AppColors.onBackground,
                  fontWeight: FontWeight.w700,
                )
              : AppTextStyles.bodyMedium.copyWith(
                  color: isDark ? AppColors.darkTextSecondary : AppColors.gray600,
                ),
        ),
        Text(
          value,
          style: isTotal
              ? AppTextStyles.titleLarge.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                )
              : AppTextStyles.bodyMedium.copyWith(
                  color: isHighlight
                      ? AppColors.success
                      : isDark
                          ? AppColors.darkText
                          : AppColors.onBackground,
                  fontWeight: isHighlight ? FontWeight.w700 : FontWeight.w500,
                ),
        ),
      ],
    );
  }

  Widget _buildPlaceOrderButton(bool isDark) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: _isLoading ? null : _placeOrder,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
        ),
        child: _isLoading
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(
                    height: 24,
                    width: 24,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Placing Order...',
                    style: AppTextStyles.buttonLarge,
                  ),
                ],
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Place Order • \$${_total.toStringAsFixed(2)}',
                    style: AppTextStyles.buttonLarge,
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.check_circle_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildTermsText(bool isDark) {
    return Center(
      child: Text(
        'By placing this order, you agree to our Terms & Conditions',
        style: AppTextStyles.bodySmall.copyWith(
          color: isDark ? AppColors.darkTextSecondary : AppColors.gray500,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

/// Models
class Address {
  final String id;
  final String label;
  final String address;
  final bool isDefault;

  Address({
    required this.id,
    required this.label,
    required this.address,
    required this.isDefault,
  });
}

class PaymentMethod {
  final String id;
  final String label;
  final IconData icon;
  final String subtitle;
  final bool isDefault;

  PaymentMethod({
    required this.id,
    required this.label,
    required this.icon,
    required this.subtitle,
    required this.isDefault,
  });
}

class CartSummaryItem {
  final String name;
  final int quantity;
  final double price;

  CartSummaryItem({
    required this.name,
    required this.quantity,
    required this.price,
  });
}