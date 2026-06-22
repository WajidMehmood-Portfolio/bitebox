// lib/screens/address_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';

/// Address screen - manage delivery addresses
class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  final List<Address> _addresses = [
    Address(
      id: '1',
      label: 'Home',
      fullAddress: '123 Main Street, Apt 4B, New York, NY 10001',
      phone: '+1 234 567 8900',
      isDefault: true,
      type: AddressType.home,
      notes: 'Ring bell twice',
    ),
    Address(
      id: '2',
      label: 'Office',
      fullAddress: '456 Business Avenue, Floor 12, New York, NY 10002',
      phone: '+1 234 567 8901',
      isDefault: false,
      type: AddressType.work,
      notes: 'Building B, 12th floor',
    ),
    Address(
      id: '3',
      label: 'Cafe',
      fullAddress: '789 Coffee Lane, Brooklyn, NY 11201',
      phone: '+1 234 567 8902',
      isDefault: false,
      type: AddressType.other,
      notes: 'Near the park',
    ),
  ];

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

  void _setDefaultAddress(String id) {
    setState(() {
      for (var address in _addresses) {
        address.isDefault = address.id == id;
      }
    });
    _showSnackBar('Default address updated');
  }

  void _deleteAddress(String id) {
    final address = _addresses.firstWhere((a) => a.id == id);
    final isDefault = address.isDefault;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Delete Address?',
          style: AppTextStyles.titleLarge,
        ),
        content: Text(
          'Are you sure you want to delete "${address.label}" address?',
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
                _addresses.removeWhere((a) => a.id == id);
                if (isDefault && _addresses.isNotEmpty) {
                  _addresses[0].isDefault = true;
                }
              });
              Navigator.pop(context);
              _showSnackBar('Address deleted');
            },
            child: Text(
              'Delete',
              style: AppTextStyles.labelLarge.copyWith(
                color: AppColors.error,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddAddressDialog({Address? addressToEdit}) {
    final isEditing = addressToEdit != null;
    final nameController = TextEditingController(text: isEditing ? addressToEdit.label : '');
    final addressController = TextEditingController(text: isEditing ? addressToEdit.fullAddress : '');
    final phoneController = TextEditingController(text: isEditing ? addressToEdit.phone : '');
    final notesController = TextEditingController(text: isEditing ? addressToEdit.notes : '');
    AddressType selectedType = isEditing ? addressToEdit.type : AddressType.home;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).brightness == Brightness.dark
          ? AppColors.darkBackground
          : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Container(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Handle
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? AppColors.darkSurface2
                              : AppColors.gray300,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      isEditing ? 'Edit Address' : 'Add New Address',
                      style: AppTextStyles.titleLarge.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Address Label
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Address Label',
                        hintText: 'e.g., Home, Office',
                        prefixIcon: Icon(Icons.label_rounded),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Full Address
                    TextField(
                      controller: addressController,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: 'Full Address',
                        hintText: 'Street, City, State, Zip',
                        prefixIcon: Icon(Icons.location_on_rounded),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Phone
                    TextField(
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'Phone Number',
                        hintText: '+1 234 567 8900',
                        prefixIcon: Icon(Icons.phone_rounded),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Address Type
                    DropdownButtonFormField<AddressType>(
                      initialValue: selectedType,
                      decoration: const InputDecoration(
                        labelText: 'Address Type',
                        prefixIcon: Icon(Icons.category_rounded),
                      ),
                      items: AddressType.values.map((type) {
                        return DropdownMenuItem(
                          value: type,
                          child: Row(
                            children: [
                              Icon(
                                type == AddressType.home
                                    ? Icons.home_rounded
                                    : type == AddressType.work
                                        ? Icons.work_rounded
                                        : Icons.place_rounded,
                                color: type == AddressType.home
                                    ? AppColors.primary
                                    : type == AddressType.work
                                        ? AppColors.info
                                        : AppColors.warning,
                                size: 18,
                              ),
                              const SizedBox(width: 8),
                              Text(type.toString().split('.').last.toUpperCase()),
                            ],
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedType = value!;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    // Delivery Notes
                    TextField(
                      controller: notesController,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: 'Delivery Notes',
                        hintText: 'Gate code, landmarks, etc.',
                        prefixIcon: Icon(Icons.note_rounded),
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        onPressed: () {
                          if (nameController.text.isEmpty ||
                              addressController.text.isEmpty ||
                              phoneController.text.isEmpty) {
                            _showSnackBar('Please fill all required fields');
                            return;
                          }

                          if (isEditing) {
                            // Edit existing address
                            setState(() {
                              final index = _addresses.indexWhere(
                                  (a) => a.id == addressToEdit.id);
                              if (index != -1) {
                                _addresses[index] = Address(
                                  id: addressToEdit.id,
                                  label: nameController.text,
                                  fullAddress: addressController.text,
                                  phone: phoneController.text,
                                  isDefault: addressToEdit.isDefault,
                                  type: selectedType,
                                  notes: notesController.text,
                                );
                              }
                            });
                            _showSnackBar('Address updated successfully');
                          } else {
                            // Add new address
                            final newAddress = Address(
                              id: DateTime.now().millisecondsSinceEpoch.toString(),
                              label: nameController.text,
                              fullAddress: addressController.text,
                              phone: phoneController.text,
                              isDefault: _addresses.isEmpty,
                              type: selectedType,
                              notes: notesController.text,
                            );
                            setState(() {
                              _addresses.add(newAddress);
                            });
                            _showSnackBar('Address added successfully');
                          }
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text(
                          isEditing ? 'Update Address' : 'Add Address',
                          style: AppTextStyles.buttonLarge,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            );
          },
        );
      },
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
                'My Addresses',
                style: AppTextStyles.titleLarge.copyWith(
                  color: isDark ? AppColors.darkText : AppColors.onBackground,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (_addresses.isNotEmpty) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _addresses.length.toString(),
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
        ),
        body: FadeTransition(
          opacity: _animationController,
          child: _addresses.isEmpty
              ? _buildEmptyState(isDark)
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _addresses.length,
                  itemBuilder: (context, index) {
                    final address = _addresses[index];
                    return _buildAddressCard(address, isDark);
                  },
                ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _showAddAddressDialog(),
          backgroundColor: AppColors.primary,
          elevation: 4,
          icon: const Icon(Icons.add_rounded, color: Colors.white),
          label: Text(
            'Add Address',
            style: AppTextStyles.buttonMedium,
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      ),
    );
  }

  Widget _buildAddressCard(Address address, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: address.isDefault
            ? Border.all(
                color: AppColors.primary,
                width: 2,
              )
            : null,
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
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: address.type == AddressType.home
                      ? AppColors.primary.withValues(alpha: 0.1)
                      : address.type == AddressType.work
                          ? AppColors.info.withValues(alpha: 0.1)
                          : AppColors.warning.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  address.type == AddressType.home
                      ? Icons.home_rounded
                      : address.type == AddressType.work
                          ? Icons.work_rounded
                          : Icons.place_rounded,
                  color: address.type == AddressType.home
                      ? AppColors.primary
                      : address.type == AddressType.work
                          ? AppColors.info
                          : AppColors.warning,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Row(
                  children: [
                    Text(
                      address.label,
                      style: AppTextStyles.titleMedium.copyWith(
                        color: isDark ? AppColors.darkText : AppColors.onBackground,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (address.isDefault) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'DEFAULT',
                          style: AppTextStyles.labelSmall.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 8,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              // Actions
              Row(
                children: [
                  GestureDetector(
                    onTap: () => _showAddAddressDialog(addressToEdit: address),
                    child: Icon(
                      Icons.edit_rounded,
                      color: isDark ? AppColors.darkTextSecondary : AppColors.gray500,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () => _deleteAddress(address.id),
                    child: Icon(
                      Icons.delete_outline_rounded,
                      color: isDark ? AppColors.darkTextSecondary : AppColors.gray500,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Address Details
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.location_on_rounded,
                color: isDark ? AppColors.darkTextSecondary : AppColors.gray400,
                size: 16,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  address.fullAddress,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: isDark ? AppColors.darkTextSecondary : AppColors.gray600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                Icons.phone_rounded,
                color: isDark ? AppColors.darkTextSecondary : AppColors.gray400,
                size: 16,
              ),
              const SizedBox(width: 8),
              Text(
                address.phone,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: isDark ? AppColors.darkTextSecondary : AppColors.gray600,
                ),
              ),
            ],
          ),
          if (address.notes.isNotEmpty) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Icons.note_rounded,
                  color: isDark ? AppColors.darkTextSecondary : AppColors.gray400,
                  size: 16,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '📝 ${address.notes}',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: isDark ? AppColors.darkTextSecondary : AppColors.gray500,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 12),
          // Set Default Button
          if (!address.isDefault)
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => _setDefaultAddress(address.id),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.primary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.check_circle_outline_rounded,
                      color: AppColors.primary,
                      size: 16,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Set as Default',
                      style: AppTextStyles.labelMedium.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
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
              Icons.location_off_rounded,
              size: 60,
              color: isDark ? AppColors.darkTextSecondary : AppColors.gray400,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'No Addresses Saved',
            style: AppTextStyles.headlineSmall.copyWith(
              color: isDark ? AppColors.darkText : AppColors.onBackground,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Add your first delivery address to get started',
            style: AppTextStyles.bodyMedium.copyWith(
              color: isDark ? AppColors.darkTextSecondary : AppColors.gray600,
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () => _showAddAddressDialog(),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Text(
              'Add Address',
              style: AppTextStyles.buttonLarge,
            ),
          ),
        ],
      ),
    );
  }
}

/// Enums and Models
enum AddressType {
  home,
  work,
  other,
}

class Address {
  final String id;
  final String label;
  final String fullAddress;
  final String phone;
  bool isDefault;
  final AddressType type;
  final String notes;

  Address({
    required this.id,
    required this.label,
    required this.fullAddress,
    required this.phone,
    required this.isDefault,
    required this.type,
    required this.notes,
  });
}