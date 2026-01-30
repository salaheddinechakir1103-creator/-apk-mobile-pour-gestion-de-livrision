import 'dart:ui' as ui;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:glow/l10n/app_localizations.dart';
import 'package:glow/providers/language_provider.dart';
import 'package:glow/screens/dashboard/main_screen.dart';
import 'package:glow/theme/app_theme.dart';
import 'package:glow/widgets/custom_date_range_picker.dart';
import 'package:glow/widgets/custom_drawer.dart';
import 'package:intl/intl.dart';

enum OrderStatus {
  delivered,
  cancelled,
  inProgress,
  pending,
  refused,
  noAnswer,
}

enum ReturnStatus { refused, noAnswer, cancelled }

class _DashboardNotification {
  final String title;
  final String message;
  final String time;
  final bool isUnread;

  _DashboardNotification({
    required this.title,
    required this.message,
    required this.time,
    this.isUnread = true,
  });
}

class _OrderTask {
  final String code;
  final String recipient;
  final String city;
  final int priceMad;
  final OrderStatus status;
  final List<String> tags;
  final String? driver;

  _OrderTask({
    required this.code,
    required this.recipient,
    required this.city,
    required this.priceMad,
    required this.status,
    this.tags = const [],
    this.driver,
  });
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  DateTimeRange? _selectedRange;
  String? _selectedDriver;

  final List<String> _drivers = [
    'Ahmed Benali',
    'Karim Tazi',
    'Sara Alami',
    'Omar Fassi',
    'Youssef Idrissi',
  ];

  final List<_DashboardNotification> _notifications = [
    _DashboardNotification(
      title: 'Nouvelle commande livrée',
      message: 'GX-458721 a été livrée avec succès.',
      time: '10:24',
      isUnread: false,
    ),
    _DashboardNotification(
      title: 'Colis reporté',
      message: 'GX-458725 a été reporté à demain.',
      time: '09:12',
    ),
    _DashboardNotification(
      title: 'Demande de suivi',
      message: 'Le client a demandé un suivi pour GX-458731.',
      time: 'Hier',
    ),
  ];

  int _selectedTodayTabIndex = 0;
  final ScrollController _scrollController = ScrollController();
  final ScrollController _tasksScrollController = ScrollController();
  final GlobalKey _tasksSectionKey = GlobalKey();
  OrderStatus? _selectedStatus;
  ReturnStatus? _selectedReturnStatus;

  final List<_OrderTask> _driverTasks = [
    _OrderTask(
      code: 'GX-458721',
      recipient: 'Ali',
      city: 'Casablanca',
      priceMad: 250,
      status: OrderStatus.delivered,
      tags: ['Urgent', 'Fragile'],
      driver: 'Omar Fassi',
    ),
    _OrderTask(
      code: 'GX-458722',
      recipient: 'Sara',
      city: 'Rabat',
      priceMad: 180,
      status: OrderStatus.inProgress,
      tags: ['Matin'],
      driver: 'Ahmed Benali',
    ),
    _OrderTask(
      code: 'GX-458723',
      recipient: 'Amine',
      city: 'Marrakech',
      priceMad: 320,
      status: OrderStatus.pending,
      driver: 'Sara Alami',
    ),
    _OrderTask(
      code: 'GX-458724',
      recipient: 'Hajar',
      city: 'Fès',
      priceMad: 210,
      status: OrderStatus.delivered,
      tags: ['Paid'],
      driver: 'Karim Tazi',
    ),
    _OrderTask(
      code: 'GX-458725',
      recipient: 'Karim',
      city: 'Tanger',
      priceMad: 150,
      status: OrderStatus.refused,
      driver: 'Youssef Idrissi',
    ),
    _OrderTask(
      code: 'GX-458726',
      recipient: 'Leila',
      city: 'Agadir',
      priceMad: 270,
      status: OrderStatus.inProgress,
      tags: ['Retard'],
      driver: 'Omar Fassi',
    ),
    _OrderTask(
      code: 'GX-458727',
      recipient: 'Omar',
      city: 'Meknès',
      priceMad: 190,
      status: OrderStatus.pending,
      driver: 'Ahmed Benali',
    ),
    _OrderTask(
      code: 'GX-458728',
      recipient: 'Nadia',
      city: 'Oujda',
      priceMad: 340,
      status: OrderStatus.delivered,
      tags: ['VIP'],
      driver: 'Sara Alami',
    ),
    _OrderTask(
      code: 'GX-458729',
      recipient: 'Tariq',
      city: 'Tétouan',
      priceMad: 220,
      status: OrderStatus.inProgress,
      driver: 'Karim Tazi',
    ),
    _OrderTask(
      code: 'GX-458730',
      recipient: 'Samira',
      city: 'El Jadida',
      priceMad: 160,
      status: OrderStatus.noAnswer,
      driver: 'Youssef Idrissi',
    ),
    _OrderTask(
      code: 'GX-458731',
      recipient: 'Rachid',
      city: 'Kénitra',
      priceMad: 280,
      status: OrderStatus.pending,
      driver: 'Omar Fassi',
    ),
    _OrderTask(
      code: 'GX-458732',
      recipient: 'Fatima',
      city: 'Safi',
      priceMad: 200,
      status: OrderStatus.delivered,
      driver: 'Ahmed Benali',
    ),
    // Additional tasks to ensure non-zero returns for all drivers
    _OrderTask(
      code: 'GX-458733',
      recipient: 'Yassine',
      city: 'Casablanca',
      priceMad: 120,
      status: OrderStatus.refused,
      driver: 'Omar Fassi',
    ),
    _OrderTask(
      code: 'GX-458734',
      recipient: 'Mouna',
      city: 'Rabat',
      priceMad: 300,
      status: OrderStatus.cancelled,
      driver: 'Ahmed Benali',
    ),
    _OrderTask(
      code: 'GX-458735',
      recipient: 'Khalid',
      city: 'Marrakech',
      priceMad: 180,
      status: OrderStatus.noAnswer,
      driver: 'Sara Alami',
    ),
    _OrderTask(
      code: 'GX-458736',
      recipient: 'Houda',
      city: 'Fès',
      priceMad: 250,
      status: OrderStatus.refused,
      driver: 'Karim Tazi',
    ),
  ];

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _selectedRange = DateTimeRange(
      start: DateTime(now.year, now.month, now.day),
      end: DateTime(now.year, now.month, now.day).add(const Duration(days: 6)),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _tasksScrollController.dispose();
    super.dispose();
  }

  Future<void> _selectDateRange(BuildContext context) async {
    final now = DateTime.now();
    final DateTimeRange? picked = await showDialog<DateTimeRange>(
      context: context,
      builder: (context) => CustomDateRangePicker(
        initialStartDate:
            _selectedRange?.start ?? DateTime(now.year, now.month, now.day),
        initialEndDate:
            _selectedRange?.end ??
            DateTime(now.year, now.month, now.day).add(const Duration(days: 6)),
        firstDate: DateTime(2020),
        lastDate: DateTime(2030),
      ),
    );

    if (picked != null && picked != _selectedRange) {
      setState(() {
        _selectedRange = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      drawer: const CustomDrawer(),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: isDark
            ? BoxDecoration(color: theme.scaffoldBackgroundColor)
            : const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/light_bg.jpeg'),
                  fit: BoxFit.cover,
                ),
              ),
        child: SafeArea(
          child: SingleChildScrollView(
            controller: _scrollController,
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(l10n),
                const SizedBox(height: 14),
                _buildDateRangeRow(),
                const SizedBox(height: 18),
                _buildStatCardsGrid(l10n),
                const SizedBox(height: 18),
                _buildDeliveryStatusSection(),

                const SizedBox(height: 18),
                _buildTodayParcelsButton(),
                const SizedBox(height: 18),
                _buildStatisticsChart(),
                const SizedBox(height: 18),
                _buildDriverTasksSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(AppLocalizations l10n) {
    return Row(
      children: [
        Image.asset(
          'assets/images/logogre.png',
          height: 60,
          width: 150,
          fit: BoxFit.contain,
        ),
        const Spacer(),
        _buildLanguageChip(onTap: () => _showLanguagePicker(context)),
        const SizedBox(width: 10),
        _buildIconButton(
          Icons.notifications_outlined,
          badge: _notifications.length,
          onTap: () => _showNotificationPanel(context),
        ),
        const SizedBox(width: 10),
        Builder(
          builder: (context) {
            return _buildIconButton(
              Icons.menu,
              onTap: () => Scaffold.of(context).openDrawer(),
            );
          },
        ),
      ],
    );
  }

  Widget _buildLanguageChip({VoidCallback? onTap}) {
    final code = Localizations.localeOf(context).languageCode.toUpperCase();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final decoration = isDark
        ? AppTheme.glassDecoration
        : AppTheme.glassDecorationLight;
    final textColor = isDark ? Colors.white : Colors.black;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: decoration.copyWith(
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(
          code,
          style: TextStyle(
            color: textColor,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  Widget _buildIconButton(IconData icon, {int? badge, VoidCallback? onTap}) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final decoration = isDark
        ? AppTheme.glassDecoration
        : AppTheme.glassDecorationLight;
    final iconColor = isDark ? Colors.white : Colors.black;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: decoration.copyWith(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          if (badge != null && badge > 0)
            Positioned(
              right: -4,
              top: -4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppTheme.errorColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppTheme.backgroundColor, width: 2),
                ),
                child: Text(
                  badge > 99 ? '99+' : '$badge',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _showNotificationPanel(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: l10n.t('notifications'),
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (ctx, anim1, anim2) {
        return Align(
          alignment: Alignment.topCenter,
          child: Material(
            color: Colors.transparent,
            child: StatefulBuilder(
              builder: (BuildContext context, StateSetter setModalState) {
                return Container(
                  height: MediaQuery.of(context).size.height * 0.85,
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1E1E2C) : Colors.white,
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(32),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 20,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Header
                      Padding(
                        padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
                        child: Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.t('notifications'),
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: isDark ? Colors.white : Colors.black,
                                    letterSpacing: -0.5,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${_notifications.length} ${l10n.t('notifications').toLowerCase()}',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: isDark
                                        ? Colors.white54
                                        : Colors.grey,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            Container(
                              decoration: BoxDecoration(
                                color: isDark
                                    ? Colors.white.withOpacity(0.1)
                                    : Colors.grey[100],
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: IconButton(
                                icon: Icon(
                                  Icons.close_rounded,
                                  size: 24,
                                  color: isDark
                                      ? Colors.white70
                                      : Colors.black54,
                                ),
                                onPressed: () => Navigator.pop(context),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const Divider(height: 1),

                      // List
                      Expanded(
                        child: _notifications.isEmpty
                            ? Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(24),
                                      decoration: BoxDecoration(
                                        color: isDark
                                            ? Colors.white.withOpacity(0.05)
                                            : Colors.grey[50],
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        Icons.notifications_off_outlined,
                                        size: 48,
                                        color: isDark
                                            ? Colors.white24
                                            : Colors.grey[300],
                                      ),
                                    ),
                                    const SizedBox(height: 24),
                                    Text(
                                      l10n.t('notifications'),
                                      style: TextStyle(
                                        color: isDark
                                            ? Colors.white38
                                            : Colors.grey[400],
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : ListView.builder(
                                padding: const EdgeInsets.all(24),
                                itemCount: _notifications.length,
                                itemBuilder: (context, index) {
                                  final notif = _notifications[index];
                                  return Dismissible(
                                    key: Key('${notif.title}_$index'),
                                    direction: DismissDirection.endToStart,
                                    background: Container(
                                      margin: const EdgeInsets.only(bottom: 16),
                                      alignment: Alignment.centerRight,
                                      padding: const EdgeInsets.only(right: 24),
                                      decoration: BoxDecoration(
                                        color: AppTheme.errorColor.withOpacity(
                                          0.9,
                                        ),
                                        borderRadius: BorderRadius.circular(24),
                                      ),
                                      child: const Icon(
                                        Icons.delete_outline_rounded,
                                        color: Colors.white,
                                        size: 28,
                                      ),
                                    ),
                                    onDismissed: (direction) {
                                      setModalState(() {
                                        _notifications.removeAt(index);
                                      });
                                      setState(() {});
                                    },
                                    child: Container(
                                      margin: const EdgeInsets.only(bottom: 16),
                                      decoration: BoxDecoration(
                                        color: isDark
                                            ? const Color(0xFF2C2D3A)
                                            : Colors.white,
                                        borderRadius: BorderRadius.circular(24),
                                        border: Border.all(
                                          color: isDark
                                              ? Colors.white.withOpacity(0.05)
                                              : const Color(0xFFF1F5F9),
                                        ),
                                        boxShadow: isDark
                                            ? []
                                            : [
                                                BoxShadow(
                                                  color: const Color(
                                                    0xFF64748B,
                                                  ).withOpacity(0.08),
                                                  blurRadius: 24,
                                                  offset: const Offset(0, 8),
                                                ),
                                              ],
                                      ),
                                      child: Material(
                                        color: Colors.transparent,
                                        child: InkWell(
                                          onTap: () {
                                            // Handle tap
                                          },
                                          borderRadius: BorderRadius.circular(
                                            24,
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(20),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  width: 52,
                                                  height: 52,
                                                  decoration: BoxDecoration(
                                                    color: isDark
                                                        ? Colors.white
                                                              .withOpacity(0.05)
                                                        : const Color(
                                                            0xFFF8FAFC,
                                                          ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          18,
                                                        ),
                                                  ),
                                                  child: Center(
                                                    child: Icon(
                                                      Icons
                                                          .notifications_active_outlined,
                                                      color:
                                                          AppTheme.primaryColor,
                                                      size: 24,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 16),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Row(
                                                        children: [
                                                          Expanded(
                                                            child: Text(
                                                              notif.title,
                                                              style: TextStyle(
                                                                fontSize: 16,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w700,
                                                                color: isDark
                                                                    ? Colors
                                                                          .white
                                                                    : const Color(
                                                                        0xFF1E293B,
                                                                      ),
                                                                letterSpacing:
                                                                    -0.3,
                                                              ),
                                                            ),
                                                          ),
                                                          const SizedBox(
                                                            width: 8,
                                                          ),
                                                          Text(
                                                            notif.time,
                                                            style: TextStyle(
                                                              fontSize: 12,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              color: isDark
                                                                  ? Colors
                                                                        .white38
                                                                  : const Color(
                                                                      0xFF94A3B8,
                                                                    ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      const SizedBox(height: 8),
                                                      Text(
                                                        notif.message,
                                                        style: TextStyle(
                                                          fontSize: 14,
                                                          height: 1.5,
                                                          color: isDark
                                                              ? Colors.white70
                                                              : const Color(
                                                                  0xFF64748B,
                                                                ),
                                                          fontWeight:
                                                              FontWeight.w400,
                                                        ),
                                                        maxLines: 2,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                      ),

                      // Bottom Handle bar
                      Center(
                        child: Container(
                          margin: const EdgeInsets.only(top: 8, bottom: 16),
                          width: 48,
                          height: 5,
                          decoration: BoxDecoration(
                            color: isDark ? Colors.white24 : Colors.grey[300],
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      },
      transitionBuilder: (ctx, anim1, anim2, child) {
        return SlideTransition(
          position: Tween(
            begin: const Offset(0, -1),
            end: const Offset(0, 0),
          ).animate(CurvedAnimation(parent: anim1, curve: Curves.easeOutCubic)),
          child: child,
        );
      },
    );
  }

  void _showLanguagePicker(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;
    final iconColor = isDark ? Colors.white70 : Colors.black54;

    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppTheme.surfaceColor : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.flag, color: iconColor),
              title: Text('Français', style: TextStyle(color: textColor)),
              onTap: () {
                LanguageScope.of(context).setLocale(const Locale('fr'));
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.flag, color: iconColor),
              title: Text('English', style: TextStyle(color: textColor)),
              onTap: () {
                LanguageScope.of(context).setLocale(const Locale('en'));
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.flag, color: iconColor),
              title: Text('العربية', style: TextStyle(color: textColor)),
              onTap: () {
                LanguageScope.of(context).setLocale(const Locale('ar'));
                Navigator.pop(context);
              },
            ),
            const SizedBox(height: 8),
          ],
        );
      },
    );
  }

  List<_OrderTask> get _tasksForDriver {
    if (_selectedDriver == null) return _driverTasks;
    return _driverTasks.where((t) => t.driver == _selectedDriver).toList();
  }

  Widget _buildStatCardsGrid(AppLocalizations l10n) {
    final tasks = _tasksForDriver;
    final deliveredTasks = tasks.where(
      (t) => t.status == OrderStatus.delivered,
    );
    final amountToPay = deliveredTasks.fold<int>(
      0,
      (sum, t) => sum + t.priceMad,
    );
    final deliveredCount = deliveredTasks.length;

    final pendingTasks = tasks.where((t) => t.status == OrderStatus.pending);
    final pendingAmount = pendingTasks.fold<int>(
      0,
      (sum, t) => sum + t.priceMad,
    );
    final pendingCount = pendingTasks.length;

    // Mock details matching the requested image
    final pendingDetails = [
      (label: l10n.t('status_prepared'), count: 15),
      (label: l10n.t('status_returned'), count: 6),
      (label: l10n.t('status_received_vendor'), count: 6),
      (label: l10n.t('status_received_hub_fes'), count: 5),
      (label: l10n.t('status_received_hub_casa'), count: 1),
    ];

    final paidDetails = [
      (label: l10n.t('stats_legend_cash'), count: deliveredCount),
      (label: l10n.t('stats_legend_check'), count: 0),
      (label: l10n.t('payment_method_transfer'), count: 0),
    ];

    return Row(
      children: [
        Expanded(
          child: _buildKpiCard(
            title: l10n.t('dashboard_kpi_paid_amount'),
            amountMad: amountToPay,
            count: deliveredCount,
            headerIcon: Icons.inventory_2_outlined,
            backgroundIcon: Icons.star_border,
            gradientColors: const [
              Color(0xFF00695C), // Teal 800
              Color(0xFF004D40), // Teal 900
            ],
            headerIconColor: const Color(0xFFFFD700), // Gold
            details: paidDetails,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildKpiCard(
            title: l10n.t('dashboard_kpi_pending_amount'),
            amountMad: pendingAmount,
            count: pendingCount,
            headerIcon: Icons.person_outline,
            backgroundIcon: Icons.schedule_outlined,
            gradientColors: const [
              Color(0xFFEF6C00), // Orange 800
              Color(0xFF3E2723), // Brown 900
            ],
            headerIconColor: const Color(0xFFFFD700), // Gold
            details: pendingDetails,
          ),
        ),
      ],
    );
  }

  Widget _buildKpiCard({
    required String title,
    required int amountMad,
    required int count,
    required IconData headerIcon,
    required IconData backgroundIcon,
    required List<Color> gradientColors,
    required Color headerIconColor,
    required List<({String label, int count})> details,
  }) {
    final l10n = AppLocalizations.of(context);
    return Container(
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradientColors,
        ),
        boxShadow: [
          BoxShadow(
            color: gradientColors.first.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Glass Header Background
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 40,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                border: Border(
                  bottom: BorderSide(
                    color: Colors.white.withOpacity(0.1),
                    width: 1,
                  ),
                ),
              ),
            ),
          ),
          // Large Background Icon (Bottom Right)
          Positioned(
            bottom: -15,
            right: -15,
            child: Icon(
              backgroundIcon,
              size: 80,
              color: Colors.white.withOpacity(0.15),
            ),
          ),
          // Content
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    Icon(headerIcon, color: headerIconColor, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              // Amount & Count
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Directionality(
                          textDirection: ui.TextDirection.ltr,
                          child: Text(
                            _formatAmount(amountMad),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              height: 1,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          l10n.t('common_currency'),
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 2,
                        vertical: 2,
                      ),
                      child: Text(
                        '$count ${l10n.t('billing_parcels_label').replaceAll(' : ', '')}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatAmount(int amount) {
    return amount.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]} ',
    );
  }

  Widget _buildDeliveryStatusSection() {
    final l10n = AppLocalizations.of(context);
    final tasks = _tasksForDriver;

    // Delivery Logic
    final deliveredCount = tasks
        .where((t) => t.status == OrderStatus.delivered)
        .length;
    final inProgressCount = tasks
        .where((t) => t.status == OrderStatus.inProgress)
        .length;
    final pendingCount = tasks
        .where((t) => t.status == OrderStatus.pending)
        .length;
    final cancelledCount = tasks
        .where((t) => t.status == OrderStatus.cancelled)
        .length;

    final total =
        deliveredCount + inProgressCount + pendingCount + cancelledCount;
    final selected = _selectedStatus;
    final selectedCount = switch (selected) {
      OrderStatus.delivered => deliveredCount,
      OrderStatus.inProgress => inProgressCount,
      OrderStatus.pending => pendingCount,
      OrderStatus.cancelled => cancelledCount,
      OrderStatus.refused => 0,
      OrderStatus.noAnswer => 0,
      null => total,
    };

    final sections = <({OrderStatus status, int count, Color color})>[
      (
        status: OrderStatus.pending,
        count: pendingCount,
        color: _statusColor(OrderStatus.pending),
      ),
      (
        status: OrderStatus.delivered,
        count: deliveredCount,
        color: _statusColor(OrderStatus.delivered),
      ),
      (
        status: OrderStatus.inProgress,
        count: inProgressCount,
        color: _statusColor(OrderStatus.inProgress),
      ),
    ];

    // Return Logic (Dynamic)
    final refusedCount = tasks
        .where((t) => t.status == OrderStatus.refused)
        .length;
    final noAnswerCount = tasks
        .where((t) => t.status == OrderStatus.noAnswer)
        .length;

    final returnCounts = {
      ReturnStatus.refused: refusedCount,
      ReturnStatus.noAnswer: noAnswerCount,
      ReturnStatus.cancelled: cancelledCount,
    };
    final returnTotal = refusedCount + noAnswerCount + cancelledCount;

    final selectedReturn = _selectedReturnStatus;
    final selectedReturnCount = selectedReturn != null
        ? returnCounts[selectedReturn]!
        : returnTotal;

    final returnSections = <({ReturnStatus status, int count, Color color})>[
      (
        status: ReturnStatus.refused,
        count: returnCounts[ReturnStatus.refused]!,
        color: _returnStatusColor(ReturnStatus.refused),
      ),
      (
        status: ReturnStatus.noAnswer,
        count: returnCounts[ReturnStatus.noAnswer]!,
        color: _returnStatusColor(ReturnStatus.noAnswer),
      ),
      (
        status: ReturnStatus.cancelled,
        count: returnCounts[ReturnStatus.cancelled]!,
        color: _returnStatusColor(ReturnStatus.cancelled),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.t('stats_section_orders_state'),
          style: TextStyle(
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.white
                : Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: Theme.of(context).brightness == Brightness.dark
              ? AppTheme.glassDecoration
              : AppTheme.glassDecorationLight,
          child: Column(
            children: [
              Row(
                children: [
                  // Delivery Chart
                  Expanded(
                    child: SizedBox(
                      height: 200,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          PieChart(
                            PieChartData(
                              sectionsSpace: 2,
                              centerSpaceRadius: 40,
                              startDegreeOffset: -90,
                              pieTouchData: PieTouchData(
                                touchCallback: (event, response) {
                                  if (!event.isInterestedForInteractions ||
                                      response == null ||
                                      response.touchedSection == null) {
                                    return;
                                  }
                                  if (event is FlTapDownEvent) {
                                    final touchedIndex = response
                                        .touchedSection!
                                        .touchedSectionIndex;
                                    final status =
                                        sections[touchedIndex].status;
                                    setState(() {
                                      if (_selectedStatus == status) {
                                        _selectedStatus = null;
                                      } else {
                                        _selectedStatus = status;
                                        _selectedTodayTabIndex = -1;
                                        _selectedReturnStatus = null;
                                      }
                                    });
                                  }
                                },
                              ),
                              sections: List.generate(sections.length, (i) {
                                final s = sections[i];
                                final isSelected = selected == s.status;
                                return PieChartSectionData(
                                  value: s.count.toDouble(),
                                  color: s.color,
                                  radius: isSelected ? 30 : 25,
                                  title: s.count.toString(),
                                  titleStyle: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w900,
                                  ),
                                );
                              }),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              MainScreenState.of(context)?.navigateToTab(
                                1,
                                orderInitialTabIndex: _getTabIndexForStatus(
                                  selected,
                                ),
                              );
                            },
                            borderRadius: BorderRadius.circular(100),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  selected == null
                                      ? l10n.t('stats_label_total')
                                      : _getStatusLabel(selected),
                                  style: TextStyle(
                                    color: selected == null
                                        ? (Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? Colors.white70
                                              : Colors.black)
                                        : _statusColor(selected),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  selectedCount.toString(),
                                  style: TextStyle(
                                    color: selected == null
                                        ? (Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? Colors.white
                                              : Colors.black)
                                        : _statusColor(selected),
                                    fontSize: 28,
                                    fontWeight: FontWeight.w900,
                                    height: 1,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Divider
                  Container(
                    width: 1,
                    height: 160,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.white10
                        : Colors.black12,
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                  ),

                  // Return Chart
                  Expanded(
                    child: SizedBox(
                      height: 200,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          PieChart(
                            PieChartData(
                              sectionsSpace: returnTotal == 0 ? 0 : 2,
                              centerSpaceRadius: 40,
                              startDegreeOffset: -90,
                              pieTouchData: PieTouchData(
                                touchCallback: (event, response) {
                                  if (!event.isInterestedForInteractions ||
                                      response == null ||
                                      response.touchedSection == null) {
                                    return;
                                  }
                                  if (returnTotal == 0) return;
                                  if (event is FlTapDownEvent) {
                                    final touchedIndex = response
                                        .touchedSection!
                                        .touchedSectionIndex;
                                    if (touchedIndex < 0 ||
                                        touchedIndex >= returnSections.length) {
                                      return;
                                    }
                                    final status =
                                        returnSections[touchedIndex].status;
                                    setState(() {
                                      if (_selectedReturnStatus == status) {
                                        _selectedReturnStatus = null;
                                      } else {
                                        _selectedReturnStatus = status;
                                        _selectedStatus = null;
                                        _selectedTodayTabIndex = -1;
                                      }
                                    });
                                  }
                                },
                              ),
                              sections: returnTotal == 0
                                  ? [
                                      PieChartSectionData(
                                        value: 1,
                                        color:
                                            (Theme.of(context).brightness ==
                                                        Brightness.dark
                                                    ? Colors.white
                                                    : Colors.black)
                                                .withOpacity(0.08),
                                        radius: 25,
                                        showTitle: false,
                                      ),
                                    ]
                                  : List.generate(returnSections.length, (i) {
                                      final s = returnSections[i];
                                      final isSelected =
                                          selectedReturn == s.status;
                                      return PieChartSectionData(
                                        value: s.count.toDouble(),
                                        color: s.color,
                                        radius: isSelected ? 30 : 25,
                                        title: s.count.toString(),
                                        titleStyle: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      );
                                    }),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              MainScreenState.of(context)?.navigateToTab(
                                1,
                                orderInitialTabIndex:
                                    _getTabIndexForReturnStatus(selectedReturn),
                              );
                            },
                            borderRadius: BorderRadius.circular(100),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  selectedReturn == null
                                      ? l10n.t('stats_label_return')
                                      : _getReturnStatusLabel(selectedReturn),
                                  style: TextStyle(
                                    color: selectedReturn == null
                                        ? (Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? Colors.white70
                                              : Colors.black)
                                        : _returnStatusColor(selectedReturn),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  selectedReturnCount.toString(),
                                  style: TextStyle(
                                    color: selectedReturn == null
                                        ? (Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? Colors.white
                                              : Colors.black)
                                        : _returnStatusColor(selectedReturn),
                                    fontSize: 24,
                                    fontWeight: FontWeight.w900,
                                    height: 1,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      alignment: WrapAlignment.center,
                      children: [
                        _buildLegendDot(
                          l10n.t('stats_label_delivered'),
                          _statusColor(OrderStatus.delivered),
                        ),
                        _buildLegendDot(
                          l10n.t('stats_label_in_delivery'),
                          _statusColor(OrderStatus.inProgress),
                        ),
                        _buildLegendDot(
                          l10n.t('stats_quick_pending'),
                          _statusColor(OrderStatus.pending),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      alignment: WrapAlignment.center,
                      children: [
                        _buildLegendDot(
                          l10n.t('stats_label_refused'),
                          _returnStatusColor(ReturnStatus.refused),
                        ),
                        _buildLegendDot(
                          l10n.t('stats_label_no_answer'),
                          _returnStatusColor(ReturnStatus.noAnswer),
                        ),
                        _buildLegendDot(
                          l10n.t('stats_label_cancelled'),
                          _returnStatusColor(ReturnStatus.cancelled),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDriverSelector(
    bool isDark,
    Color bgColor,
    Color borderColor,
    Color iconColor,
    Color textColor,
  ) {
    return PopupMenuButton<String>(
      onSelected: (value) {
        setState(() {
          if (value == 'clear') {
            _selectedDriver = null;
          } else {
            _selectedDriver = value;
          }
        });
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 'clear',
          child: Row(
            children: [
              Icon(
                Icons.clear,
                color: isDark ? Colors.white70 : Colors.black87,
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                AppLocalizations.of(context).t('orders_tab_all'),
                style: TextStyle(color: textColor),
              ),
            ],
          ),
        ),
        ..._drivers.map(
          (driver) => PopupMenuItem(
            value: driver,
            child: Text(driver, style: TextStyle(color: textColor)),
          ),
        ),
      ],
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF25263A) : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          Icons.person_outline,
          color: _selectedDriver != null ? AppTheme.primaryColor : iconColor,
          size: 20,
        ),
      ),
    );
  }

  Widget _buildDateRangeRow() {
    final l10n = AppLocalizations.of(context);
    final range = _selectedRange;
    final dateFmt = DateFormat.yMd(l10n.locale.languageCode);
    final startText = range == null
        ? l10n.t('date_format_placeholder')
        : dateFmt.format(range.start);
    final endText = range == null
        ? l10n.t('date_format_placeholder')
        : dateFmt.format(range.end);

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF151628) : Colors.white;
    final borderColor = isDark ? Colors.white10 : Colors.grey.shade300;
    final iconColor = isDark ? Colors.white70 : Colors.black54;
    final innerBgColor = isDark
        ? const Color(0xFF25263A)
        : Colors.grey.shade100;
    final textColor = isDark ? Colors.white70 : Colors.black87;
    final arrowColor = isDark ? Colors.white38 : Colors.black38;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: bgColor,
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: () => _selectDateRange(context),
              borderRadius: BorderRadius.circular(10),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        color: innerBgColor,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isDark
                              ? Colors.white.withOpacity(0.05)
                              : Colors.transparent,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.calendar_today_outlined,
                            color: arrowColor,
                            size: 14,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            startText,
                            style: TextStyle(
                              color: textColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Icon(
                      Icons.arrow_forward,
                      color: arrowColor,
                      size: 16,
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        color: innerBgColor,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isDark
                              ? Colors.white.withOpacity(0.05)
                              : Colors.transparent,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            endText,
                            style: TextStyle(
                              color: textColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            Icons.calendar_today_outlined,
                            color: arrowColor,
                            size: 14,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(width: 1, height: 24, color: borderColor),
          const SizedBox(width: 12),
          _buildDriverSelector(
            isDark,
            bgColor,
            borderColor,
            iconColor,
            textColor,
          ),
        ],
      ),
    );
  }

  Widget _buildTodayParcelsButton() {
    final l10n = AppLocalizations.of(context);

    return Column(
      children: [
        InkWell(
          onTap: () {
            MainScreenState.of(
              context,
            )?.navigateToTab(1, orderInitialTabIndex: 8);
          },
          borderRadius: BorderRadius.circular(30),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFD500F9), // Vibrant Purple/Magenta
                  Color(0xFF651FFF), // Deep Violet
                ],
              ),
              border: Border.all(color: Colors.white, width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFD500F9).withOpacity(0.4),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.local_shipping, color: Colors.white, size: 24),
                const SizedBox(width: 12),
                Text(
                  l10n.t('dashboard_today_parcels_button'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        InkWell(
          onTap: () {
            MainScreenState.of(
              context,
            )?.navigateToTab(1, orderInitialTabIndex: 9);
          },
          borderRadius: BorderRadius.circular(20),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: Theme.of(context).brightness == Brightness.dark
                ? AppTheme.glassDecoration
                : BoxDecoration(
                    color: Colors.black,
                    borderRadius: AppTheme.glassDecoration.borderRadius,
                    border: Border.all(
                      color: Colors.white.withOpacity(0.1),
                      width: 1,
                    ),
                    boxShadow: AppTheme.glassDecoration.boxShadow,
                  ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.category_outlined,
                  color: Colors.white,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Text(
                  l10n.t('dashboard_other_actions_button'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  int _getTabIndexForStatus(OrderStatus? status) {
    if (status == null) return 0; // All
    switch (status) {
      case OrderStatus.delivered:
        return 3;
      case OrderStatus.cancelled:
        return 4;
      case OrderStatus.inProgress:
        return 2;
      case OrderStatus.pending:
        return 19;
      case OrderStatus.refused:
        return 18;
      case OrderStatus.noAnswer:
        return 15;
    }
  }

  int _getTabIndexForReturnStatus(ReturnStatus? status) {
    if (status == null) return 0; // All
    switch (status) {
      case ReturnStatus.refused:
        return 18;
      case ReturnStatus.noAnswer:
        return 15;
      case ReturnStatus.cancelled:
        return 4;
    }
  }

  String _getStatusLabel(OrderStatus status) {
    final l10n = AppLocalizations.of(context);
    switch (status) {
      case OrderStatus.delivered:
        return l10n.t('stats_label_delivered');
      case OrderStatus.cancelled:
        return l10n.t('stats_label_cancelled');
      case OrderStatus.inProgress:
        return l10n.t('stats_label_in_delivery');
      case OrderStatus.pending:
        return l10n.t('stats_quick_pending');
      case OrderStatus.refused:
        return l10n.t('stats_label_refused');
      case OrderStatus.noAnswer:
        return l10n.t('stats_label_no_answer');
    }
  }

  Widget _buildStatisticsChart() {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final deliveredColor = AppTheme.successColor;
    final cancelledColor = AppTheme.errorColor;
    final inProgressColor = AppTheme.primaryColor;
    final returnedColor = AppTheme.warningColor;
    final scheduledColor = AppTheme.secondaryColor;

    final xLabels = const [
      '18',
      '19 Apr',
      '18 Apr',
      '19 Apr',
      '20 Apr',
      '21 Apr',
    ];
    List<FlSpot> spots(List<double> ys) =>
        List.generate(ys.length, (i) => FlSpot(i.toDouble(), ys[i]));

    final lineDelivered = spots([18, 22, 27, 30, 32, 38]);
    final lineCancelled = spots([6, 9, 12, 13, 18, 26]);
    final lineInProgress = spots([10, 14, 15, 21, 24, 33]);
    final lineReturned = spots([5, 8, 11, 13, 17, 25]);
    final lineScheduled = spots([0, 0, 0, 0, 0, 0]);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: isDark
          ? AppTheme.glassDecoration
          : AppTheme.glassDecorationLight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.t('stats_section_parcels_evolution'),
            style: TextStyle(
              color: isDark ? Colors.white : Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 14),
          AspectRatio(
            aspectRatio: 1.9,
            child: LineChart(
              LineChartData(
                minX: 0,
                maxX: (xLabels.length - 1).toDouble(),
                minY: 0,
                maxY: 40,
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (value) => FlLine(
                    color: isDark ? Colors.white10 : Colors.black12,
                    strokeWidth: 1,
                  ),
                ),
                borderData: FlBorderData(
                  show: true,
                  border: Border(
                    bottom: BorderSide(
                      color: isDark
                          ? Colors.white10
                          : Colors.black.withOpacity(0.12),
                    ),
                    left: BorderSide(
                      color: isDark
                          ? Colors.white10
                          : Colors.black.withOpacity(0.12),
                    ),
                    right: const BorderSide(color: Colors.transparent),
                    top: const BorderSide(color: Colors.transparent),
                  ),
                ),
                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 28,
                      interval: 10,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          value.toInt().toString(),
                          style: TextStyle(
                            color: isDark ? Colors.white54 : Colors.black54,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        );
                      },
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 1,
                      getTitlesWidget: (value, meta) {
                        final i = value.toInt();
                        if (i < 0 || i >= xLabels.length) {
                          return const SizedBox();
                        }
                        return SideTitleWidget(
                          axisSide: meta.axisSide,
                          space: 8,
                          child: Text(
                            xLabels[i],
                            style: TextStyle(
                              color: isDark ? Colors.white54 : Colors.black54,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                lineBarsData: [
                  _line(lineDelivered, deliveredColor),
                  _line(lineCancelled, cancelledColor),
                  _line(lineInProgress, inProgressColor),
                  _line(lineReturned, returnedColor),
                  _line(lineScheduled, scheduledColor, show: false),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 16,
            runSpacing: 10,
            children: [
              _buildLegendDot(l10n.t('stats_label_delivered'), deliveredColor),
              _buildLegendDot(l10n.t('stats_label_cancelled'), cancelledColor),
              _buildLegendDot(
                l10n.t('stats_label_in_delivery'),
                inProgressColor,
              ),
              _buildLegendDot(l10n.t('stats_label_return'), returnedColor),
              _buildLegendDot(l10n.t('stats_label_scheduled'), scheduledColor),
            ],
          ),
        ],
      ),
    );
  }

  LineChartBarData _line(List<FlSpot> spots, Color color, {bool show = true}) {
    return LineChartBarData(
      isCurved: true,
      color: color,
      barWidth: 3,
      dotData: FlDotData(
        show: show,
        getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(
          radius: 4,
          color: color,
          strokeWidth: 2,
          strokeColor: AppTheme.backgroundColor,
        ),
      ),
      belowBarData: BarAreaData(show: show, color: color.withOpacity(0.08)),
      spots: spots,
    );
  }

  Widget _buildLegendDot(String label, Color color) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            color: isDark ? Colors.white70 : Colors.black,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _buildDriverTasksSection() {
    final l10n = AppLocalizations.of(context);

    final tasks = _filteredTasks();
    final activeStatus = _activeStatusFilter();
    final statusLabel = activeStatus != null
        ? _getStatusLabel(activeStatus)
        : l10n.t('invoice_filter_all');

    return Container(
      key: _tasksSectionKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${l10n.t('orders')} : $statusLabel (${tasks.length})',
            style: TextStyle(
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            constraints: const BoxConstraints(maxHeight: 400),
            child: Scrollbar(
              controller: _tasksScrollController,
              thumbVisibility: true,
              child: ListView.builder(
                controller: _tasksScrollController,
                itemCount: tasks.length,
                physics: const AlwaysScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return _buildDriverTaskItem(tasks[index]);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<_OrderTask> _filteredTasks() {
    final tasks = _tasksForDriver;
    final filter = _activeStatusFilter();
    if (filter == null) return List<_OrderTask>.from(tasks);
    return tasks.where((t) => t.status == filter).toList();
  }

  OrderStatus? _activeStatusFilter() {
    if (_selectedStatus != null) return _selectedStatus;

    if (_selectedReturnStatus != null) {
      switch (_selectedReturnStatus!) {
        case ReturnStatus.refused:
          return OrderStatus.refused;
        case ReturnStatus.noAnswer:
          return OrderStatus.noAnswer;
        case ReturnStatus.cancelled:
          return OrderStatus.cancelled;
      }
    }

    if (_selectedTodayTabIndex == 0) return null; // All
    if (_selectedTodayTabIndex == 1) return OrderStatus.inProgress;
    if (_selectedTodayTabIndex == 2) return OrderStatus.pending;
    if (_selectedTodayTabIndex == 3) return OrderStatus.delivered;
    if (_selectedTodayTabIndex == 4) return OrderStatus.cancelled;
    return null;
  }

  Widget _buildDriverTaskItem(_OrderTask task) {
    final statusColor = _statusColor(task.status);
    final statusText = _getStatusLabel(task.status);
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final decoration = isDark
        ? AppTheme.glassDecoration
        : AppTheme.glassDecorationLight;
    final primaryTextColor = isDark ? Colors.white : Colors.black;
    final secondaryTextColor = isDark ? Colors.white70 : Colors.black54;
    final iconBgColor = isDark
        ? Colors.white.withOpacity(0.05)
        : Colors.black.withOpacity(0.05);
    final iconColor = isDark ? Colors.white70 : Colors.black54;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: decoration,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            // Navigate to order details
          },
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: iconBgColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(Icons.local_shipping_outlined, color: iconColor),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        task.code,
                        style: TextStyle(
                          color: primaryTextColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${task.recipient} • ${task.city}',
                        style: TextStyle(
                          color: secondaryTextColor,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${task.priceMad} ${l10n.t('common_currency')}',
                      style: TextStyle(
                        color: primaryTextColor,
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: statusColor.withOpacity(0.5),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        statusText,
                        style: TextStyle(
                          color: isDark ? statusColor : Colors.black,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _statusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.delivered:
        return AppTheme.successColor;
      case OrderStatus.cancelled:
        return Colors.red.shade900;
      case OrderStatus.inProgress:
        return AppTheme.primaryColor;
      case OrderStatus.pending:
        return AppTheme.warningColor;
      case OrderStatus.refused:
        return AppTheme.errorColor;
      case OrderStatus.noAnswer:
        return AppTheme.warningColor;
    }
  }

  Color _returnStatusColor(ReturnStatus status) {
    switch (status) {
      case ReturnStatus.refused:
        return AppTheme.errorColor;
      case ReturnStatus.noAnswer:
        return AppTheme.warningColor;
      case ReturnStatus.cancelled:
        return Colors.red.shade900;
    }
  }

  String _getReturnStatusLabel(ReturnStatus status) {
    final l10n = AppLocalizations.of(context);
    switch (status) {
      case ReturnStatus.refused:
        return l10n.t('stats_label_refused');
      case ReturnStatus.noAnswer:
        return l10n.t('stats_label_no_answer');
      case ReturnStatus.cancelled:
        return l10n.t('stats_label_cancelled');
    }
  }
}
