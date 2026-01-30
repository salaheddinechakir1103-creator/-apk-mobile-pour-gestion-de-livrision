import 'package:flutter/material.dart';
import 'package:glow/screens/dashboard/dashboard_screen.dart';
import 'package:glow/screens/orders/order_list_screen.dart';
import 'package:glow/screens/stats/statistics_screen.dart';
import 'package:glow/screens/delivery/delivery_notes_screen.dart';
import 'package:glow/screens/scanner/qr_scanner_screen.dart';
import 'package:glow/theme/app_theme.dart';
import 'package:glow/l10n/app_localizations.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => MainScreenState();
}

class MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  static MainScreenState? of(BuildContext context) =>
      context.findAncestorStateOfType<MainScreenState>();

  final List<Widget> _screens = [
    const DashboardScreen(), // Acceuil - Dashboard
    const OrderListScreen(), // Commandes - Order List
    const QRScannerScreen(showBackButton: false), // Scan QR
    const DeliveryNotesScreen(),
    const StatisticsScreen(),
  ];

  void navigateToTab(int index, {int? orderInitialTabIndex}) {
    setState(() {
      _currentIndex = index;
      if (index == 1 && orderInitialTabIndex != null) {
        _screens[1] = OrderListScreen(initialTabIndex: orderInitialTabIndex);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          border: Border(
            top: BorderSide(
              color: theme.colorScheme.onSurface.withOpacity(0.1),
            ),
          ),
        ),
        child: Theme(
          data: Theme.of(
            context,
          ).copyWith(canvasColor: theme.colorScheme.surface),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            type: BottomNavigationBarType.fixed,
            selectedItemColor: AppTheme.warningColor,
            unselectedItemColor: isDark
                ? Colors.white54
                : theme.colorScheme.onSurface.withOpacity(0.6),
            showUnselectedLabels: true,
            selectedFontSize: 12,
            unselectedFontSize: 12,
            elevation: 0,
            items: [
              BottomNavigationBarItem(
                icon: const Icon(Icons.home_outlined),
                label: l10n.t('home'),
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.inventory_2_outlined),
                label: l10n.t('orders'),
              ),
              BottomNavigationBarItem(
                icon: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppTheme.warningColor.withOpacity(0.2),
                    border: Border.all(color: AppTheme.warningColor),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.warningColor.withOpacity(0.3),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.qr_code_scanner,
                    color: AppTheme.warningColor,
                  ),
                ),
                label: l10n.t('scan_qr'),
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.receipt_outlined),
                label: l10n.t('bons'),
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.auto_graph_outlined),
                label: l10n.t('nav_statistics'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
