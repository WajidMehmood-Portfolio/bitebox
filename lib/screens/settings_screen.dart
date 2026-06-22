// lib/screens/settings_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/routes/app_routes.dart';

/// Settings screen - app configuration and preferences
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen>
    with SingleTickerProviderStateMixin {
  // Settings State
  bool _isDarkMode = false;
  bool _isNotificationsEnabled = true;
  bool _isPushNotificationsEnabled = true;
  bool _isEmailNotificationsEnabled = true;
  bool _isSmsNotificationsEnabled = false;
  bool _isLocationEnabled = true;
  bool _isBiometricEnabled = false;
  bool _isAutoPlayEnabled = true;
  bool _isDataSaverEnabled = false;
  bool _isSoundEnabled = true;
  bool _isVibrationEnabled = true;

  String _selectedLanguage = 'English';
  String _selectedCurrency = 'USD (\$)';
  String _selectedMeasurement = 'Imperial';
  String _selectedQuality = 'High';

  late AnimationController _animationController;

  final List<Language> _languages = [
    Language(name: 'English', code: 'en'),
    Language(name: 'Spanish', code: 'es'),
    Language(name: 'French', code: 'fr'),
    Language(name: 'German', code: 'de'),
    Language(name: 'Chinese', code: 'zh'),
    Language(name: 'Arabic', code: 'ar'),
  ];

  final List<String> _currencies = ['USD (\$)', 'EUR (€)', 'GBP (£)', 'INR (₹)', 'CAD (\$)'];
  final List<String> _measurements = ['Imperial', 'Metric'];
  final List<String> _qualities = ['High', 'Medium', 'Low'];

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
            'Settings',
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
              onPressed: () {
                // Reset all settings
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    title: Text(
                      'Reset Settings?',
                      style: AppTextStyles.titleLarge,
                    ),
                    content: Text(
                      'This will reset all settings to default values.',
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
                          Navigator.pop(context);
                          _resetSettings();
                        },
                        child: Text(
                          'Reset',
                          style: AppTextStyles.labelLarge.copyWith(
                            color: AppColors.error,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
              child: Text(
                'Reset',
                style: AppTextStyles.labelMedium.copyWith(
                  color: AppColors.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        body: FadeTransition(
          opacity: _animationController,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // Appearance Section
                _buildSectionHeader('Appearance', isDark),
                _buildAppearanceSettings(isDark),
                const SizedBox(height: 24),

                // Notifications Section
                _buildSectionHeader('Notifications', isDark),
                _buildNotificationSettings(isDark),
                const SizedBox(height: 24),

                // Preferences Section
                _buildSectionHeader('Preferences', isDark),
                _buildPreferenceSettings(isDark),
                const SizedBox(height: 24),

                // Privacy Section
                _buildSectionHeader('Privacy', isDark),
                _buildPrivacySettings(isDark),
                const SizedBox(height: 24),

                // Other Section
                _buildSectionHeader('Other', isDark),
                _buildOtherSettings(isDark),
                const SizedBox(height: 24),

                // Account Section
                _buildSectionHeader('Account', isDark),
                _buildAccountSettings(isDark),
                const SizedBox(height: 32),

                // Version
                _buildVersionText(isDark),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: AppTextStyles.titleSmall.copyWith(
          color: isDark ? AppColors.darkTextSecondary : AppColors.gray600,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildAppearanceSettings(bool isDark) {
    return Container(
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
        children: [
          _buildSwitchTile(
            icon: isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
            title: 'Dark Mode',
            subtitle: 'Enable dark theme throughout the app',
            value: _isDarkMode,
            onChanged: (value) {
              setState(() {
                _isDarkMode = value;
                // Toggle theme
              });
            },
            isDark: isDark,
          ),
          _buildDivider(isDark),
          _buildDropdownTile(
            icon: Icons.language_rounded,
            title: 'Language',
            subtitle: 'Select your preferred language',
            value: _selectedLanguage,
            items: _languages.map((lang) => lang.name).toList(),
            onChanged: (value) {
              setState(() {
                _selectedLanguage = value!;
              });
            },
            isDark: isDark,
          ),
          _buildDivider(isDark),
          _buildDropdownTile(
            icon: Icons.attach_money_rounded,
            title: 'Currency',
            subtitle: 'Select your currency',
            value: _selectedCurrency,
            items: _currencies,
            onChanged: (value) {
              setState(() {
                _selectedCurrency = value!;
              });
            },
            isDark: isDark,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationSettings(bool isDark) {
    return Container(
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
        children: [
          _buildSwitchTile(
            icon: Icons.notifications_rounded,
            title: 'Notifications',
            subtitle: 'Enable all notifications',
            value: _isNotificationsEnabled,
            onChanged: (value) {
              setState(() {
                _isNotificationsEnabled = value;
                if (!value) {
                  _isPushNotificationsEnabled = false;
                  _isEmailNotificationsEnabled = false;
                  _isSmsNotificationsEnabled = false;
                }
              });
            },
            isDark: isDark,
          ),
          _buildDivider(isDark),
          _buildSwitchTile(
            icon: Icons.push_pin_rounded,
            title: 'Push Notifications',
            subtitle: 'Receive push notifications',
            value: _isPushNotificationsEnabled,
            onChanged: _isNotificationsEnabled
                ? (value) {
                    setState(() {
                      _isPushNotificationsEnabled = value;
                    });
                  }
                : null,
            isDark: isDark,
          ),
          _buildDivider(isDark),
          _buildSwitchTile(
            icon: Icons.email_rounded,
            title: 'Email Notifications',
            subtitle: 'Receive email updates',
            value: _isEmailNotificationsEnabled,
            onChanged: _isNotificationsEnabled
                ? (value) {
                    setState(() {
                      _isEmailNotificationsEnabled = value;
                    });
                  }
                : null,
            isDark: isDark,
          ),
          _buildDivider(isDark),
          _buildSwitchTile(
            icon: Icons.sms_rounded,
            title: 'SMS Notifications',
            subtitle: 'Receive SMS updates',
            value: _isSmsNotificationsEnabled,
            onChanged: _isNotificationsEnabled
                ? (value) {
                    setState(() {
                      _isSmsNotificationsEnabled = value;
                    });
                  }
                : null,
            isDark: isDark,
          ),
        ],
      ),
    );
  }

  Widget _buildPreferenceSettings(bool isDark) {
    return Container(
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
        children: [
          _buildDropdownTile(
            icon: Icons.straighten_rounded,
            title: 'Measurement',
            subtitle: 'Choose measurement system',
            value: _selectedMeasurement,
            items: _measurements,
            onChanged: (value) {
              setState(() {
                _selectedMeasurement = value!;
              });
            },
            isDark: isDark,
          ),
          _buildDivider(isDark),
          _buildDropdownTile(
            icon: Icons.high_quality_rounded, // ✅ FIXED: Changed from Icons.quality_rounded
            title: 'Image Quality',
            subtitle: 'Select image quality',
            value: _selectedQuality,
            items: _qualities,
            onChanged: (value) {
              setState(() {
                _selectedQuality = value!;
              });
            },
            isDark: isDark,
          ),
          _buildDivider(isDark),
          _buildSwitchTile(
            icon: Icons.play_circle_rounded,
            title: 'Auto-Play Videos',
            subtitle: 'Auto-play videos on Wi-Fi',
            value: _isAutoPlayEnabled,
            onChanged: (value) {
              setState(() {
                _isAutoPlayEnabled = value;
              });
            },
            isDark: isDark,
          ),
          _buildDivider(isDark),
          _buildSwitchTile(
            icon: Icons.data_saver_off_rounded,
            title: 'Data Saver',
            subtitle: 'Reduce data usage',
            value: _isDataSaverEnabled,
            onChanged: (value) {
              setState(() {
                _isDataSaverEnabled = value;
              });
            },
            isDark: isDark,
          ),
        ],
      ),
    );
  }

  Widget _buildPrivacySettings(bool isDark) {
    return Container(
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
        children: [
          _buildSwitchTile(
            icon: Icons.location_on_rounded,
            title: 'Location Services',
            subtitle: 'Allow app to access your location',
            value: _isLocationEnabled,
            onChanged: (value) {
              setState(() {
                _isLocationEnabled = value;
              });
            },
            isDark: isDark,
          ),
          _buildDivider(isDark),
          _buildSwitchTile(
            icon: Icons.fingerprint_rounded,
            title: 'Biometric Authentication',
            subtitle: 'Use fingerprint/face ID',
            value: _isBiometricEnabled,
            onChanged: (value) {
              setState(() {
                _isBiometricEnabled = value;
              });
            },
            isDark: isDark,
          ),
          _buildDivider(isDark),
          _buildMenuTile(
            icon: Icons.privacy_tip_rounded,
            title: 'Privacy Policy',
            subtitle: 'View our privacy policy',
            onTap: () {},
            isDark: isDark,
          ),
          _buildDivider(isDark),
          _buildMenuTile(
            icon: Icons.security_rounded,
            title: 'Security',
            subtitle: 'Manage security settings',
            onTap: () {},
            isDark: isDark,
          ),
        ],
      ),
    );
  }

  Widget _buildOtherSettings(bool isDark) {
    return Container(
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
        children: [
          _buildSwitchTile(
            icon: Icons.volume_up_rounded,
            title: 'Sound Effects',
            subtitle: 'Play sound effects',
            value: _isSoundEnabled,
            onChanged: (value) {
              setState(() {
                _isSoundEnabled = value;
              });
            },
            isDark: isDark,
          ),
          _buildDivider(isDark),
          _buildSwitchTile(
            icon: Icons.vibration_rounded,
            title: 'Vibration',
            subtitle: 'Enable vibration feedback',
            value: _isVibrationEnabled,
            onChanged: (value) {
              setState(() {
                _isVibrationEnabled = value;
              });
            },
            isDark: isDark,
          ),
          _buildDivider(isDark),
          _buildMenuTile(
            icon: Icons.delete_forever_rounded,
            title: 'Clear Cache',
            subtitle: 'Free up storage space',
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  title: Text(
                    'Clear Cache?',
                    style: AppTextStyles.titleLarge,
                  ),
                  content: Text(
                    'This will clear all cached data and free up storage space.',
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
                        Navigator.pop(context);
                        // Clear cache
                      },
                      child: Text(
                        'Clear',
                        style: AppTextStyles.labelLarge.copyWith(
                          color: AppColors.error,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
            isDark: isDark,
            isDestructive: true,
          ),
        ],
      ),
    );
  }

  Widget _buildAccountSettings(bool isDark) {
    return Container(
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
        children: [
          _buildMenuTile(
            icon: Icons.person_rounded,
            title: 'Manage Account',
            subtitle: 'Update your account information',
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.profile);
            },
            isDark: isDark,
          ),
          _buildDivider(isDark),
          _buildMenuTile(
            icon: Icons.shopping_bag_rounded,
            title: 'Order History',
            subtitle: 'View your past orders',
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.orderHistory);
            },
            isDark: isDark,
          ),
          _buildDivider(isDark),
          _buildMenuTile(
            icon: Icons.payment_rounded,
            title: 'Payment Methods',
            subtitle: 'Manage your payment methods',
            onTap: () {},
            isDark: isDark,
          ),
          _buildDivider(isDark),
          _buildMenuTile(
            icon: Icons.card_giftcard_rounded,
            title: 'Refer a Friend',
            subtitle: 'Earn rewards by referring friends',
            onTap: () {},
            isDark: isDark,
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool>? onChanged,
    required bool isDark,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: AppColors.primary,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: isDark ? AppColors.darkText : AppColors.onBackground,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  subtitle,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: isDark ? AppColors.darkTextSecondary : AppColors.gray500,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: AppColors.primary,
            activeTrackColor: AppColors.primary.withValues(alpha: 0.3),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    required bool isDark,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.secondary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: AppColors.secondary,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: isDark ? AppColors.darkText : AppColors.onBackground,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  subtitle,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: isDark ? AppColors.darkTextSecondary : AppColors.gray500,
                  ),
                ),
              ],
            ),
          ),
          DropdownButton<String>(
            value: value,
            onChanged: onChanged,
            underline: const SizedBox(),
            style: AppTextStyles.bodyMedium.copyWith(
              color: isDark ? AppColors.darkText : AppColors.onBackground,
            ),
            items: items.map((item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(item),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required bool isDark,
    bool isDestructive = false,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: (isDestructive ? AppColors.error : AppColors.info).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          color: isDestructive ? AppColors.error : AppColors.info,
          size: 20,
        ),
      ),
      title: Text(
        title,
        style: AppTextStyles.bodyMedium.copyWith(
          color: isDestructive
              ? AppColors.error
              : (isDark ? AppColors.darkText : AppColors.onBackground),
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: AppTextStyles.bodySmall.copyWith(
          color: isDark ? AppColors.darkTextSecondary : AppColors.gray500,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios_rounded,
        color: isDark ? AppColors.darkTextSecondary : AppColors.gray400,
        size: 16,
      ),
      onTap: onTap,
    );
  }

  Widget _buildDivider(bool isDark) {
    return Divider(
      color: isDark ? AppColors.darkSurface2 : AppColors.gray100,
      height: 1,
    );
  }

  Widget _buildVersionText(bool isDark) {
    return Center(
      child: Text(
        'BiteBox v1.0.0',
        style: AppTextStyles.bodySmall.copyWith(
          color: isDark ? AppColors.darkTextSecondary : AppColors.gray400,
        ),
      ),
    );
  }

  void _resetSettings() {
    setState(() {
      _isDarkMode = false;
      _isNotificationsEnabled = true;
      _isPushNotificationsEnabled = true;
      _isEmailNotificationsEnabled = true;
      _isSmsNotificationsEnabled = false;
      _isLocationEnabled = true;
      _isBiometricEnabled = false;
      _isAutoPlayEnabled = true;
      _isDataSaverEnabled = false;
      _isSoundEnabled = true;
      _isVibrationEnabled = true;
      _selectedLanguage = 'English';
      _selectedCurrency = 'USD (\$)';
      _selectedMeasurement = 'Imperial';
      _selectedQuality = 'High';
    });
    // Show success snackbar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_rounded, color: Colors.white),
            const SizedBox(width: 12),
            Text(
              'Settings reset successfully',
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
}

/// Models
class Language {
  final String name;
  final String code;

  Language({
    required this.name,
    required this.code,
  });
}