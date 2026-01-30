import 'package:flutter/material.dart';
import 'package:glow/theme/app_theme.dart';
import 'package:glow/screens/settings/profile_screen.dart';
import 'package:glow/screens/settings/settings_screen.dart';
import 'package:glow/screens/delivery/delivery_help_screen.dart';
import 'package:glow/screens/delivery/drivers_list_screen.dart';
import 'package:glow/screens/settings/support_screen.dart';
import 'package:glow/screens/inventory/stock_screen.dart';
import 'package:glow/screens/finance/billing_screen.dart';
import 'package:glow/main.dart';
import 'package:glow/l10n/app_localizations.dart';
import 'package:glow/screens/auth/login_screen.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = MyAppState.of(context);
    final isDarkMode = appState?.isDarkMode ?? true;
    final l10n = AppLocalizations.of(context);

    // Keep drawer background dark even in light mode to ensure readability
    // of the white text and dark components.
    const darkBackgroundColor = Color(0xFF051923);

    // Define colors based on theme mode
    final textColor = isDarkMode ? Colors.white : Colors.black;
    final subTextColor = isDarkMode
        ? Colors.white.withOpacity(0.6)
        : Colors.black.withOpacity(0.6);
    final containerColor = isDarkMode
        ? const Color(0xFF0F2631)
        : Colors.white.withOpacity(0.9);
    final borderColor = isDarkMode
        ? Colors.white.withOpacity(0.05)
        : Colors.black.withOpacity(0.05);
    final iconColor = isDarkMode ? Colors.white : Colors.black;

    return Drawer(
      backgroundColor: isDarkMode ? darkBackgroundColor : Colors.transparent,
      child: Container(
        decoration: isDarkMode
            ? const BoxDecoration(color: darkBackgroundColor)
            : const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/light_bg.jpeg'),
                  fit: BoxFit.cover,
                ),
              ),
        child: Column(
          children: [
            // Custom Header
            Container(
              padding: const EdgeInsets.only(
                top: 50,
                bottom: 20,
                left: 20,
                right: 20,
              ),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: borderColor)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // App Title/Logo Area
                  Image.asset(
                    'assets/images/logogre.png',
                    height: 50,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 30),
                  // Profile Info
                  Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isDarkMode
                              ? Colors.white.withOpacity(0.1)
                              : Colors.black.withOpacity(0.05),
                          border: Border.all(color: borderColor),
                        ),
                        child: Icon(Icons.person, color: iconColor),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Ahmed Mansour",
                                  style: TextStyle(
                                    color: textColor,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppTheme.primaryColor.withOpacity(
                                      0.2,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: AppTheme.primaryColor,
                                    ),
                                  ),
                                  child: Text(
                                    l10n.t('drawer_status_active'),
                                    style: const TextStyle(
                                      color: AppTheme.primaryColor,
                                      fontSize: 10,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              l10n.t('drawer_role_senior_driver'),
                              style: TextStyle(
                                color: subTextColor,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Menu Items
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _buildDrawerItem(
                    isDarkMode: isDarkMode,
                    icon: Icons.person_outline,
                    label: l10n.t('profile'),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ProfileScreen(),
                        ),
                      );
                    },
                  ),
                  _buildDrawerItem(
                    isDarkMode: isDarkMode,
                    icon: Icons.settings_outlined,
                    label: l10n.t('drawer_account_settings'),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SettingsScreen(),
                        ),
                      );
                    },
                  ),
                  _buildDrawerItem(
                    isDarkMode: isDarkMode,
                    icon: Icons.menu_book_outlined,
                    label: l10n.t('drawer_delivery_help'),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DeliveryHelpScreen(),
                        ),
                      );
                    },
                  ),
                  _buildDrawerItem(
                    isDarkMode: isDarkMode,
                    icon: Icons.inventory_2_outlined,
                    label: l10n.t('drawer_pickup_and_stock'),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const StockScreen()),
                      );
                    },
                  ),
                  _buildDrawerItem(
                    isDarkMode: isDarkMode,
                    icon: Icons.group_outlined,
                    label: l10n.t('drivers_title'),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DriversListScreen(),
                        ),
                      );
                    },
                  ),
                  _buildDrawerItem(
                    isDarkMode: isDarkMode,
                    icon: Icons.receipt_long_outlined,
                    label: l10n.t('orders_fab_billing'),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const BillingScreen(),
                        ),
                      );
                    },
                  ),
                  _buildDrawerItem(
                    isDarkMode: isDarkMode,
                    icon: Icons.headset_mic_outlined,
                    label: l10n.t('drawer_contact_support'),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SupportScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            // Footer
            Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: containerColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: borderColor),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              isDarkMode
                                  ? Icons.dark_mode_outlined
                                  : Icons.light_mode_outlined,
                              color: AppTheme.primaryColor,
                              size: 22,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              isDarkMode
                                  ? l10n.t('mode_sombre')
                                  : l10n.t('mode_light'),
                              style: TextStyle(
                                color: textColor,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        Switch(
                          value: isDarkMode,
                          onChanged: (val) {
                            appState?.toggleTheme();
                          },
                          activeColor: AppTheme.primaryColor,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    decoration: BoxDecoration(
                      color: containerColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFFFF3B30).withOpacity(0.3),
                      ),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (_) => const LoginScreen(),
                            ),
                            (route) => false,
                          );
                        },
                        borderRadius: BorderRadius.circular(12),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.logout,
                                color: Color(0xFFFF3B30),
                                size: 22,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                l10n.t('deconnexion'),
                                style: const TextStyle(
                                  color: Color(0xFFFF3B30),
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required bool isDarkMode,
  }) {
    final containerColor = isDarkMode
        ? const Color(0xFF0F2631)
        : Colors.white.withOpacity(0.9);
    final borderColor = isDarkMode
        ? Colors.white.withOpacity(0.05)
        : Colors.black.withOpacity(0.05);
    final textColor = isDarkMode ? Colors.white : const Color(0xFF1D1E33);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              children: [
                Icon(icon, color: AppTheme.primaryColor, size: 22),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      color: textColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: isDarkMode ? Colors.white38 : Colors.black38,
                  size: 18,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
