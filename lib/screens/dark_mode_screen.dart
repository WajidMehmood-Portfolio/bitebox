// lib/screens/dark_mode_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';

/// Dark mode screen - theme selection and dark mode settings
class DarkModeScreen extends StatefulWidget {
  const DarkModeScreen({super.key});

  @override
  State<DarkModeScreen> createState() => _DarkModeScreenState();
}

class _DarkModeScreenState extends State<DarkModeScreen>
    with SingleTickerProviderStateMixin {
  ThemeMode _selectedTheme = ThemeMode.system;
  String _selectedDarkModeStyle = 'Tokyo Night';
  bool _isPureBlack = false;
  bool _isAutoBrightness = true;
  double _brightnessLevel = 0.5;
  late AnimationController _animationController;

  final List<DarkModeStyle> _darkStyles = [
    DarkModeStyle(
      name: 'Tokyo Night',
      description: 'Modern dark theme with blue undertones',
      primaryColor: AppColors.primary,
      backgroundColor: AppColors.darkBackground,
      surfaceColor: AppColors.darkSurface,
      textColor: AppColors.darkText,
      isPopular: true,
    ),
    DarkModeStyle(
      name: 'Midnight Blue',
      description: 'Deep blue dark theme for night owls',
      primaryColor: Colors.blue,
      backgroundColor: const Color(0xFF0A0E1A),
      surfaceColor: const Color(0xFF121828),
      textColor: const Color(0xFFE8EDFF),
      isPopular: false,
    ),
    DarkModeStyle(
      name: 'Amoled Black',
      description: 'True black theme for AMOLED displays',
      primaryColor: AppColors.primary,
      backgroundColor: Colors.black,
      surfaceColor: const Color(0xFF1A1A1A),
      textColor: Colors.white,
      isPopular: true,
    ),
    DarkModeStyle(
      name: 'Sepia Dark',
      description: 'Warm dark theme with sepia tones',
      primaryColor: Colors.orange,
      backgroundColor: const Color(0xFF1A140E),
      surfaceColor: const Color(0xFF2A2018),
      textColor: const Color(0xFFF5E6D3),
      isPopular: false,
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

  void _applyTheme(ThemeMode themeMode) {
    setState(() {
      _selectedTheme = themeMode;
    });
    // Apply theme logic here
    _showSnackBar(
      themeMode == ThemeMode.light
          ? 'Light mode applied'
          : themeMode == ThemeMode.dark
              ? 'Dark mode applied'
              : 'System theme applied',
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
          title: Text(
            'Dark Mode',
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
        ),
        body: FadeTransition(
          opacity: _animationController,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Theme Selection
                _buildSectionHeader('Theme Mode', isDark),
                _buildThemeSelector(isDark),
                const SizedBox(height: 24),

                // Dark Mode Style
                _buildSectionHeader('Dark Mode Style', isDark),
                _buildDarkModeStyles(isDark),
                const SizedBox(height: 24),

                // Dark Mode Settings
                _buildSectionHeader('Customization', isDark),
                _buildDarkModeSettings(isDark),
                const SizedBox(height: 24),

                // Preview
                _buildSectionHeader('Preview', isDark),
                _buildPreviewCard(isDark),
                const SizedBox(height: 32),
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

  Widget _buildThemeSelector(bool isDark) {
    return Container(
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
        children: [
          _buildThemeOption(
            icon: Icons.brightness_auto_rounded,
            title: 'System Default',
            subtitle: 'Follow system theme',
            isSelected: _selectedTheme == ThemeMode.system,
            onTap: () => _applyTheme(ThemeMode.system),
            isDark: isDark,
          ),
          _buildDivider(isDark),
          _buildThemeOption(
            icon: Icons.brightness_high_rounded,
            title: 'Light Mode',
            subtitle: 'Always use light theme',
            isSelected: _selectedTheme == ThemeMode.light,
            onTap: () => _applyTheme(ThemeMode.light),
            isDark: isDark,
          ),
          _buildDivider(isDark),
          _buildThemeOption(
            icon: Icons.brightness_2_rounded,
            title: 'Dark Mode',
            subtitle: 'Always use dark theme',
            isSelected: _selectedTheme == ThemeMode.dark,
            onTap: () => _applyTheme(ThemeMode.dark),
            isDark: isDark,
          ),
        ],
      ),
    );
  }

  Widget _buildThemeOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary.withValues(alpha: 0.1)
                    : (isDark ? AppColors.darkSurface2 : AppColors.gray100),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: isSelected ? AppColors.primary : (isDark ? AppColors.darkTextSecondary : AppColors.gray500),
                size: 24,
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
                      color: isSelected
                          ? AppColors.primary
                          : (isDark ? AppColors.darkText : AppColors.onBackground),
                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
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
            if (isSelected)
              const Icon(
                Icons.check_circle_rounded,
                color: AppColors.primary,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDarkModeStyles(bool isDark) {
    return SizedBox(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _darkStyles.length,
        itemBuilder: (context, index) {
          final style = _darkStyles[index];
          final isSelected = _selectedDarkModeStyle == style.name;
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedDarkModeStyle = style.name;
              });
              _showSnackBar('${style.name} style applied');
            },
            child: Container(
              width: 160,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                color: isSelected
                    ? style.backgroundColor
                    : (isDark ? AppColors.darkSurface2 : AppColors.gray100),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected
                      ? style.primaryColor
                      : (isDark ? AppColors.darkSurface2 : AppColors.gray200),
                  width: isSelected ? 3 : 1,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: style.primaryColor.withValues(alpha: 0.3),
                          blurRadius: 12,
                          spreadRadius: 2,
                        ),
                      ]
                    : null,
              ),
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Color preview
                        Row(
                          children: [
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: style.backgroundColor,
                                borderRadius: BorderRadius.circular(4),
                                border: Border.all(
                                  color: style.primaryColor,
                                  width: 2,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: style.primaryColor,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          style.name,
                          style: AppTextStyles.titleSmall.copyWith(
                            color: style.textColor,
                            fontWeight: FontWeight.w700,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          style.description,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: style.textColor.withValues(alpha: 0.6),
                            fontSize: 10,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  if (style.isPopular)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.warning,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'POPULAR',
                          style: AppTextStyles.labelSmall.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 7,
                          ),
                        ),
                      ),
                    ),
                  if (isSelected)
                    Positioned(
                      bottom: 8,
                      right: 8,
                      child: Icon(
                        Icons.check_circle_rounded,
                        color: style.primaryColor,
                        size: 20,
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

  Widget _buildDarkModeSettings(bool isDark) {
    return Container(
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
        children: [
          _buildSwitchTile(
            icon: Icons.circle_rounded,
            title: 'Pure Black Mode',
            subtitle: 'Use true black for AMOLED screens',
            value: _isPureBlack,
            onChanged: (value) {
              setState(() {
                _isPureBlack = value;
              });
              _showSnackBar(value ? 'Pure black mode enabled' : 'Pure black mode disabled');
            },
            isDark: isDark,
          ),
          _buildDivider(isDark),
          _buildSwitchTile(
            icon: Icons.brightness_auto_rounded,
            title: 'Auto Brightness',
            subtitle: 'Automatically adjust brightness',
            value: _isAutoBrightness,
            onChanged: (value) {
              setState(() {
                _isAutoBrightness = value;
              });
            },
            isDark: isDark,
          ),
          _buildDivider(isDark),
          _buildBrightnessSlider(isDark),
        ],
      ),
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    required bool isDark,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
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

  Widget _buildBrightnessSlider(bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.brightness_low_rounded,
                color: isDark ? AppColors.darkTextSecondary : AppColors.gray500,
                size: 20,
              ),
              Expanded(
                child: Slider(
                  value: _brightnessLevel,
                  onChanged: _isAutoBrightness
                      ? null
                      : (value) {
                          setState(() {
                            _brightnessLevel = value;
                          });
                        },
                  activeColor: AppColors.primary,
                  inactiveColor: isDark ? AppColors.darkSurface2 : AppColors.gray200,
                  min: 0.0,
                  max: 1.0,
                ),
              ),
              Icon(
                Icons.brightness_high_rounded,
                color: isDark ? AppColors.darkTextSecondary : AppColors.gray500,
                size: 20,
              ),
            ],
          ),
          if (_isAutoBrightness)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                'Auto brightness is enabled',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPreviewCard(bool isDark) {
    final selectedStyle = _darkStyles.firstWhere(
      (style) => style.name == _selectedDarkModeStyle,
    );

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: selectedStyle.backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: selectedStyle.primaryColor.withValues(alpha: 0.3),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Preview Header
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: selectedStyle.primaryColor.withValues(alpha: 0.3),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    'B',
                    style: AppTextStyles.titleMedium.copyWith(
                      color: selectedStyle.primaryColor,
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
                      'BiteBox',
                      style: AppTextStyles.titleMedium.copyWith(
                        color: selectedStyle.textColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'Premium Food Delivery',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: selectedStyle.textColor.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: selectedStyle.primaryColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.favorite_rounded,
                  color: selectedStyle.textColor,
                  size: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Preview Cards
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: selectedStyle.surfaceColor,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: selectedStyle.textColor.withValues(alpha: 0.1),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 60,
                        decoration: BoxDecoration(
                          color: selectedStyle.primaryColor.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        height: 8,
                        width: 60,
                        decoration: BoxDecoration(
                          color: selectedStyle.textColor.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        height: 6,
                        width: 40,
                        decoration: BoxDecoration(
                          color: selectedStyle.textColor.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: selectedStyle.surfaceColor,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: selectedStyle.textColor.withValues(alpha: 0.1),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 60,
                        decoration: BoxDecoration(
                          color: selectedStyle.primaryColor.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        height: 8,
                        width: 60,
                        decoration: BoxDecoration(
                          color: selectedStyle.textColor.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        height: 6,
                        width: 40,
                        decoration: BoxDecoration(
                          color: selectedStyle.textColor.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Preview Buttons
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: selectedStyle.primaryColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      'ORDER NOW',
                      style: AppTextStyles.labelMedium.copyWith(
                        color: selectedStyle.textColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: selectedStyle.surfaceColor,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: selectedStyle.textColor.withValues(alpha: 0.2),
                  ),
                ),
                child: Text(
                  'CANCEL',
                  style: AppTextStyles.labelMedium.copyWith(
                    color: selectedStyle.textColor.withValues(alpha: 0.6),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              '${selectedStyle.name} Style Preview',
              style: AppTextStyles.bodySmall.copyWith(
                color: selectedStyle.textColor.withValues(alpha: 0.5),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider(bool isDark) {
    return Divider(
      color: isDark ? AppColors.darkSurface2 : AppColors.gray100,
      height: 1,
    );
  }
}

/// Models
class DarkModeStyle {
  final String name;
  final String description;
  final Color primaryColor;
  final Color backgroundColor;
  final Color surfaceColor;
  final Color textColor;
  final bool isPopular;

  DarkModeStyle({
    required this.name,
    required this.description,
    required this.primaryColor,
    required this.backgroundColor,
    required this.surfaceColor,
    required this.textColor,
    required this.isPopular,
  });
}