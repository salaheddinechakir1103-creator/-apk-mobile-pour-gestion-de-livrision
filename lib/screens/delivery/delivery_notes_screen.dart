import 'package:flutter/material.dart';
import 'package:glow/screens/scanner/qr_scanner_screen.dart';
import 'package:glow/widgets/custom_date_range_picker.dart';
import 'package:intl/intl.dart';
import 'dart:ui';
import 'package:glow/screens/orders/order_details_screen.dart';
import 'package:glow/theme/app_theme.dart';
import 'package:glow/l10n/app_localizations.dart';
import 'package:glow/models/order.dart';
import 'package:glow/widgets/order_card.dart';

class DeliveryNotesScreen extends StatefulWidget {
  const DeliveryNotesScreen({super.key});

  @override
  State<DeliveryNotesScreen> createState() => _DeliveryNotesScreenState();
}

class _DeliveryNotesScreenState extends State<DeliveryNotesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  DateTimeRange? _selectedRange;
  String _search = '';

  final List<_DeliveryNote> _expeditionNotes = [
    _DeliveryNote(
      id: 'DL-5940731826',
      validation: 'pending',
      status: 'sent',
      colisTotal: 51,
      enCours: 0,
      echec: 0,
      livree: 0,
      dateTime: DateTime(2025, 12, 24, 21, 40),
    ),
    _DeliveryNote(
      id: 'DL-5614802379',
      validation: 'validated',
      status: 'sent',
      colisTotal: 42,
      enCours: 21,
      echec: 20,
      livree: 20,
      dateTime: DateTime(2025, 12, 23, 21, 17),
    ),
    _DeliveryNote(
      id: 'DL-7351480269',
      validation: 'validated',
      status: 'sent',
      colisTotal: 88,
      enCours: 38,
      echec: 44,
      livree: 44,
      dateTime: DateTime(2025, 12, 22, 22, 19),
    ),
    _DeliveryNote(
      id: 'DL-0176823945',
      validation: 'validated',
      status: 'sent',
      colisTotal: 41,
      enCours: 13,
      echec: 24,
      livree: 24,
      dateTime: DateTime(2025, 12, 20, 19, 54),
    ),
    _DeliveryNote(
      id: 'DL-6920378514',
      validation: 'validated',
      status: 'sent',
      colisTotal: 38,
      enCours: 10,
      echec: 19,
      livree: 19,
      dateTime: DateTime(2025, 12, 19, 18, 12),
    ),
  ];

  final List<_DeliveryNote> _returnNotes = [
    _DeliveryNote(
      id: 'BR-230123123',
      validation: 'validated',
      status: 'sent',
      colisTotal: 25,
      enCours: 5,
      echec: 10,
      livree: 10,
      dateTime: DateTime(2025, 12, 24, 21, 10),
    ),
    _DeliveryNote(
      id: 'BR-987654321',
      validation: 'pending',
      status: 'pending',
      colisTotal: 12,
      enCours: 12,
      echec: 0,
      livree: 0,
      dateTime: DateTime(2025, 12, 23, 15, 30),
    ),
    _DeliveryNote(
      id: 'BR-456789123',
      validation: 'refused',
      status: 'cancelled',
      colisTotal: 5,
      enCours: 0,
      echec: 5,
      livree: 0,
      dateTime: DateTime(2025, 12, 22, 10, 00),
    ),
  ];

  final List<_DeliveryNote> _bookNotes = [
    _DeliveryNote(
      id: 'BL-2025-001',
      validation: 'validated',
      status: 'sent',
      colisTotal: 30,
      enCours: 5,
      echec: 2,
      livree: 23,
      dateTime: DateTime(2025, 12, 24, 09, 00),
    ),
    _DeliveryNote(
      id: 'BL-2025-002',
      validation: 'pending',
      status: 'processing',
      colisTotal: 45,
      enCours: 45,
      echec: 0,
      livree: 0,
      dateTime: DateTime(2025, 12, 24, 14, 30),
    ),
    _DeliveryNote(
      id: 'BL-2025-003',
      validation: 'waiting',
      status: 'pending',
      colisTotal: 20,
      enCours: 0,
      echec: 0,
      livree: 0,
      dateTime: DateTime(2025, 12, 23, 11, 15),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(_handleTabSelection);
  }

  void _handleTabSelection() {
    setState(() {});
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabSelection);
    _tabController.dispose();
    super.dispose();
  }

  String _getLocalizedValidation(String validation) {
    final l10n = AppLocalizations.of(context);
    switch (validation) {
      case 'validated':
        return l10n.t('delivery_note_validation_validated');
      case 'pending':
        return l10n.t('delivery_note_validation_pending');
      case 'refused':
        return l10n.t('delivery_note_validation_refused');
      case 'waiting':
        return l10n.t('delivery_note_validation_waiting');
      default:
        return validation;
    }
  }

  String _getLocalizedStatus(String status) {
    final l10n = AppLocalizations.of(context);
    switch (status) {
      case 'sent':
        return l10n.t('delivery_note_status_sent');
      case 'pending':
        return l10n.t('delivery_note_status_pending');
      case 'cancelled':
        return l10n.t('delivery_note_status_cancelled');
      case 'processing':
        return l10n.t('delivery_note_status_processing');
      default:
        return status;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final topPadding = MediaQuery.of(context).padding.top;

    return Scaffold(
      body: Stack(
        children: [
          // Background
          Container(
            decoration: isDark
                ? const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF1A1A2E),
                        Color(0xFF16213E),
                        Color(0xFF050510),
                      ],
                    ),
                  )
                : const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/light_bg.jpeg'),
                      fit: BoxFit.cover,
                    ),
                  ),
          ),

          // Content
          Padding(
            padding: EdgeInsets.only(top: topPadding + 240),
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildNotesList(_expeditionNotes),
                _buildNotesList(_bookNotes),
                _buildNotesList(_returnNotes),
              ],
            ),
          ),

          // Custom Header
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(30),
              ),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  padding: EdgeInsets.fromLTRB(16, topPadding + 16, 16, 24),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF1A1A2E).withOpacity(0.95)
                        : Colors.white.withOpacity(0.95),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                    border: Border(
                      bottom: BorderSide(
                        color: isDark
                            ? Colors.white.withOpacity(0.05)
                            : Colors.black.withOpacity(0.05),
                        width: 1,
                      ),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.t('bons'),
                        style: TextStyle(
                          color: isDark ? Colors.white : Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 28,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Search Bar
                      _buildFilterBar(),

                      const SizedBox(height: 30),

                      // Tabs
                      Container(
                        height: 48,
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.white.withOpacity(0.05)
                              : Colors.black.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: isDark
                                ? Colors.white.withOpacity(0.05)
                                : Colors.black.withOpacity(0.05),
                          ),
                        ),
                        child: TabBar(
                          controller: _tabController,
                          indicator: BoxDecoration(
                            color: AppTheme.primaryColor,
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.primaryColor.withOpacity(0.4),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          labelColor: Colors.black,
                          labelStyle: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                          unselectedLabelColor: isDark
                              ? Colors.white60
                              : Colors.black54,
                          dividerColor: Colors.transparent,
                          padding: const EdgeInsets.all(2),
                          tabs: [
                            Tab(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(l10n.t('bon_expedition')),
                              ),
                            ),
                            Tab(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(l10n.t('bon_livre')),
                              ),
                            ),
                            Tab(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(l10n.t('bons_retour_liv')),
                              ),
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
        ],
      ),
      floatingActionButton:
          (_tabController.index == 1 || _tabController.index == 2)
          ? FloatingActionButton(
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: Colors.black,
              onPressed: () {
                if (_tabController.index == 1) {
                  _showAddBookNoteForm();
                } else if (_tabController.index == 2) {
                  _showAddReturnNoteForm();
                }
              },
              child: const Icon(Icons.add),
            )
          : null,
    );
  }

  void _showAddBookNoteForm() {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primaryTextColor = isDark ? Colors.white : Colors.black;
    final secondaryTextColor = isDark
        ? Colors.white.withOpacity(0.5)
        : Colors.black54;

    // List to store scanned parcels
    List<Map<String, dynamic>> scannedItems = [
      {
        'code': 'GX-458721',
        'time': TimeOfDay.now().format(context),
        'client': 'Ali',
        'city': 'Casablanca',
        'price': '250',
        'status': 'Livré',
      },
      {
        'code': 'GX-928374',
        'time': TimeOfDay.now().format(context),
        'client': 'Mohammed',
        'city': 'Rabat',
        'price': '150',
        'status': 'Livré',
      },
      {
        'code': 'GX-564738',
        'time': TimeOfDay.now().format(context),
        'client': 'Sara',
        'city': 'Marrakech',
        'price': '300',
        'status': 'Livré',
      },
    ];
    String? selectedDriver;
    final List<String> drivers = [
      'Ahmed Benali',
      'Karim Tazi',
      'Youssef Idrissi',
      'Omar Fassi',
    ];
    final searchController = TextEditingController();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) {
        String searchQuery = '';
        return StatefulBuilder(
          builder: (context, setState) {
            void addParcel(String code) {
              setState(() {
                scannedItems.insert(0, {
                  'code': code,
                  'time': TimeOfDay.now().format(context),
                  'client': 'Client Inconnu',
                  'city': 'Ville',
                  'price': '0',
                  'status': 'Livré',
                });
                searchQuery = '';
              });
              searchController.clear();
            }

            return DraggableScrollableSheet(
              initialChildSize: 0.85,
              minChildSize: 0.5,
              maxChildSize: 0.95,
              builder: (_, controller) {
                final filteredItems = scannedItems.where((item) {
                  if (searchQuery.isEmpty) return true;
                  final q = searchQuery.toLowerCase().trim();
                  // Prioritize code search if query starts with typical code prefixes
                  if (q.startsWith('gx-') || q.startsWith('dl-')) {
                    return item['code'].toString().toLowerCase().contains(q);
                  }
                  return item['code'].toString().toLowerCase().contains(q) ||
                      (item['client']?.toString().toLowerCase().contains(q) ??
                          false) ||
                      (item['city']?.toString().toLowerCase().contains(q) ??
                          false);
                }).toList();

                return Container(
                  decoration: BoxDecoration(
                    color: isDark ? AppTheme.surfaceColor : Colors.white,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(32),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 30,
                        offset: const Offset(0, -10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Handle
                      Center(
                        child: Container(
                          margin: const EdgeInsets.only(top: 12, bottom: 20),
                          width: 48,
                          height: 5,
                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.white.withOpacity(0.2)
                                : Colors.grey[300],
                            borderRadius: BorderRadius.circular(2.5),
                          ),
                        ),
                      ),

                      // Header Section
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppTheme.primaryColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.inventory_2_rounded,
                                color: AppTheme.primaryColor,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.t('delivery_note_new_book'),
                                    style: TextStyle(
                                      color: primaryTextColor,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: -0.5,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    "Ajoutez des colis au bon",
                                    style: TextStyle(
                                      color: secondaryTextColor,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: isDark
                                    ? Colors.white.withOpacity(0.05)
                                    : Colors.grey[100],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: IconButton(
                                icon: Icon(
                                  Icons.close,
                                  color: secondaryTextColor,
                                ),
                                onPressed: () => Navigator.pop(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Search and Scan Area
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 56,
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? Colors.white.withOpacity(0.05)
                                      : Colors.grey[100],
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: isDark
                                        ? Colors.white.withOpacity(0.1)
                                        : Colors.transparent,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        left: 16,
                                        right: 12,
                                      ),
                                      child: Icon(
                                        Icons.search,
                                        color: secondaryTextColor,
                                      ),
                                    ),
                                    Expanded(
                                      child: TextField(
                                        controller: searchController,
                                        style: TextStyle(
                                          color: primaryTextColor,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        decoration: InputDecoration(
                                          hintText: 'Rechercher un colis...',
                                          hintStyle: TextStyle(
                                            color: secondaryTextColor
                                                .withOpacity(0.7),
                                          ),
                                          border: InputBorder.none,
                                          contentPadding: EdgeInsets.zero,
                                        ),
                                        onChanged: (value) {
                                          setState(() {
                                            searchQuery = value;
                                          });
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Modern QR Button
                            GestureDetector(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => QRScannerScreen(
                                      onScan: (code) {
                                        addParcel(code);
                                      },
                                    ),
                                  ),
                                );
                              },
                              child: Container(
                                height: 56,
                                width: 56,
                                decoration: BoxDecoration(
                                  color: AppTheme.primaryColor,
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppTheme.primaryColor.withOpacity(
                                        0.4,
                                      ),
                                      blurRadius: 12,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.qr_code_scanner_rounded,
                                  color: Colors.black,
                                  size: 26,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Driver Selection Button
                            GestureDetector(
                              onTap: () {
                                showModalBottomSheet(
                                  context: context,
                                  backgroundColor: isDark
                                      ? AppTheme.surfaceColor
                                      : Colors.white,
                                  shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(20),
                                    ),
                                  ),
                                  builder: (context) => Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(16),
                                        child: Text(
                                          'Choisir un livreur',
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: primaryTextColor,
                                          ),
                                        ),
                                      ),
                                      ...drivers.map(
                                        (driver) => ListTile(
                                          leading: CircleAvatar(
                                            backgroundColor: AppTheme
                                                .primaryColor
                                                .withOpacity(0.1),
                                            child: Text(
                                              driver[0],
                                              style: const TextStyle(
                                                color: AppTheme.primaryColor,
                                              ),
                                            ),
                                          ),
                                          title: Text(
                                            driver,
                                            style: TextStyle(
                                              color: primaryTextColor,
                                            ),
                                          ),
                                          trailing: selectedDriver == driver
                                              ? const Icon(
                                                  Icons.check_circle,
                                                  color: AppTheme.primaryColor,
                                                )
                                              : null,
                                          onTap: () {
                                            setState(() {
                                              selectedDriver = driver;
                                            });
                                            Navigator.pop(context);
                                          },
                                        ),
                                      ),
                                      const SizedBox(height: 16),
                                    ],
                                  ),
                                );
                              },
                              child: Container(
                                height: 56,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? Colors.white.withOpacity(0.1)
                                      : Colors.grey[200],
                                  borderRadius: BorderRadius.circular(16),
                                  border: selectedDriver != null
                                      ? Border.all(
                                          color: AppTheme.primaryColor,
                                          width: 1.5,
                                        )
                                      : null,
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.person_outline_rounded,
                                      color: selectedDriver != null
                                          ? AppTheme.primaryColor
                                          : secondaryTextColor,
                                      size: 26,
                                    ),
                                    if (selectedDriver != null) ...[
                                      const SizedBox(width: 8),
                                      ConstrainedBox(
                                        constraints: const BoxConstraints(
                                          maxWidth: 80,
                                        ),
                                        child: Text(
                                          selectedDriver!.split(' ')[0],
                                          style: TextStyle(
                                            color: primaryTextColor,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 13,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // List Header with count badge
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Colis scannés',
                              style: TextStyle(
                                color: primaryTextColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? Colors.white.withOpacity(0.1)
                                    : Colors.grey[200],
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '${scannedItems.length} éléments',
                                style: TextStyle(
                                  color: secondaryTextColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      // List
                      Expanded(
                        child: filteredItems.isEmpty
                            ? Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(24),
                                      decoration: BoxDecoration(
                                        color: isDark
                                            ? Colors.white.withOpacity(0.02)
                                            : Colors.grey[50],
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        Icons.inventory_2_outlined,
                                        size: 48,
                                        color: secondaryTextColor.withOpacity(
                                          0.3,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      searchQuery.isEmpty
                                          ? 'Aucun colis scanné'
                                          : 'Aucun résultat trouvé',
                                      style: TextStyle(
                                        color: secondaryTextColor,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      searchQuery.isEmpty
                                          ? 'Utilisez la recherche ou le scan QR'
                                          : 'Essayez un autre terme de recherche',
                                      style: TextStyle(
                                        color: secondaryTextColor.withOpacity(
                                          0.5,
                                        ),
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : ListView.builder(
                                controller: controller,
                                padding: const EdgeInsets.fromLTRB(
                                  24,
                                  8,
                                  24,
                                  100,
                                ), // Extra padding for FAB
                                itemCount: filteredItems.length,
                                itemBuilder: (context, index) {
                                  final item = filteredItems[index];
                                  return Dismissible(
                                    key: Key(item['code'] + index.toString()),
                                    direction: DismissDirection.endToStart,
                                    onDismissed: (_) {
                                      setState(() {
                                        scannedItems.removeWhere(
                                          (i) => i['code'] == item['code'],
                                        );
                                      });
                                    },
                                    background: Container(
                                      alignment: Alignment.centerRight,
                                      padding: const EdgeInsets.only(right: 20),
                                      margin: const EdgeInsets.only(bottom: 12),
                                      decoration: BoxDecoration(
                                        color: Colors.red.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: const Icon(
                                        Icons.delete_outline,
                                        color: Colors.red,
                                      ),
                                    ),
                                    child: Container(
                                      margin: const EdgeInsets.only(bottom: 12),
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color: isDark
                                            ? const Color(0xFF2A2A3D)
                                            : Colors.white,
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(
                                          color: isDark
                                              ? Colors.white.withOpacity(0.05)
                                              : Colors.grey[200]!,
                                        ),
                                        boxShadow: isDark
                                            ? [
                                                BoxShadow(
                                                  color: Colors.black
                                                      .withOpacity(0.2),
                                                  blurRadius: 8,
                                                  offset: const Offset(0, 4),
                                                ),
                                              ]
                                            : [
                                                BoxShadow(
                                                  color: Colors.black
                                                      .withOpacity(0.02),
                                                  blurRadius: 10,
                                                  offset: const Offset(0, 4),
                                                ),
                                              ],
                                      ),
                                      child: Row(
                                        children: [
                                          // Icon Container
                                          Container(
                                            padding: const EdgeInsets.all(12),
                                            decoration: BoxDecoration(
                                              color: AppTheme.primaryColor
                                                  .withOpacity(0.1),
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                            ),
                                            child: const Icon(
                                              Icons.local_shipping_outlined,
                                              color: AppTheme.primaryColor,
                                              size: 24,
                                            ),
                                          ),
                                          const SizedBox(width: 16),

                                          // Center Info
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  item['code'],
                                                  style: TextStyle(
                                                    color: primaryTextColor,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 16,
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  '${item['client'] ?? 'Client'} · ${item['city'] ?? 'Ville'}',
                                                  style: TextStyle(
                                                    color: secondaryTextColor,
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ),
                                          ),

                                          // Right Info
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              Text(
                                                '${item['price'] ?? '0'} MAD',
                                                style: TextStyle(
                                                  color: primaryTextColor,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 15,
                                                ),
                                              ),
                                              const SizedBox(height: 6),
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 4,
                                                    ),
                                                decoration: BoxDecoration(
                                                  color:
                                                      (item['status'] ==
                                                          'Livré')
                                                      ? Colors.green
                                                            .withOpacity(0.15)
                                                      : Colors.orange
                                                            .withOpacity(0.15),
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                                child: Text(
                                                  item['status'] ?? 'En cours',
                                                  style: TextStyle(
                                                    color:
                                                        (item['status'] ==
                                                            'Livré')
                                                        ? Colors.green
                                                        : Colors.orange,
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                      ),

                      // Footer Button
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: isDark ? AppTheme.surfaceColor : Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                              offset: const Offset(0, -5),
                            ),
                          ],
                        ),
                        child: SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: scannedItems.isEmpty
                                ? null
                                : () {
                                    Navigator.pop(context);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          '${scannedItems.length} colis enregistrés dans le bon de livraison',
                                        ),
                                        backgroundColor: Colors.green,
                                      ),
                                    );
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.primaryColor,
                              foregroundColor: Colors.black,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              textStyle: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                              ),
                              disabledBackgroundColor: isDark
                                  ? Colors.white.withOpacity(0.1)
                                  : Colors.grey[300],
                              disabledForegroundColor: isDark
                                  ? Colors.white.withOpacity(0.3)
                                  : Colors.grey[500],
                            ),
                            child: Text(
                              'Enregistrer le bon (${scannedItems.length})',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  void _showAddReturnNoteForm() {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primaryTextColor = isDark ? Colors.white : Colors.black;
    final secondaryTextColor = isDark
        ? Colors.white.withOpacity(0.5)
        : Colors.black54;

    // List to store scanned parcels
    List<Map<String, dynamic>> scannedItems = [
      {
        'code': 'RET-998877',
        'time': TimeOfDay.now().format(context),
        'client': 'Karim',
        'city': 'Tanger',
        'price': '450',
        'status': 'Refusé',
      },
      {
        'code': 'RET-665544',
        'time': TimeOfDay.now().format(context),
        'client': 'Laila',
        'city': 'Fes',
        'price': '200',
        'status': 'Refusé',
      },
    ];
    String? selectedDriver;
    final List<String> drivers = [
      'Ahmed Benali',
      'Karim Tazi',
      'Youssef Idrissi',
      'Omar Fassi',
    ];
    final searchController = TextEditingController();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) {
        String searchQuery = '';
        return StatefulBuilder(
          builder: (context, setState) {
            void addParcel(String code) {
              setState(() {
                scannedItems.insert(0, {
                  'code': code,
                  'time': TimeOfDay.now().format(context),
                  'client': 'Client Inconnu',
                  'city': 'Ville',
                  'price': '0',
                  'status': 'Refusé',
                });
                searchQuery = '';
              });
              searchController.clear();
            }

            return DraggableScrollableSheet(
              initialChildSize: 0.9,
              minChildSize: 0.5,
              maxChildSize: 0.95,
              builder: (_, controller) {
                final filteredItems = scannedItems.where((item) {
                  if (searchQuery.isEmpty) return true;
                  final q = searchQuery.toLowerCase();
                  return item['code'].toString().toLowerCase().contains(q) ||
                      (item['client']?.toString().toLowerCase().contains(q) ??
                          false) ||
                      (item['city']?.toString().toLowerCase().contains(q) ??
                          false);
                }).toList();

                return Container(
                  decoration: BoxDecoration(
                    color: isDark ? AppTheme.surfaceColor : Colors.white,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(32),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 30,
                        offset: const Offset(0, -10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Handle
                      Center(
                        child: Container(
                          margin: const EdgeInsets.only(top: 12, bottom: 20),
                          width: 48,
                          height: 5,
                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.white.withOpacity(0.2)
                                : Colors.grey[300],
                            borderRadius: BorderRadius.circular(2.5),
                          ),
                        ),
                      ),

                      // Header Section
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.orange.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.assignment_return_rounded,
                                color: Colors.orange,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.t('delivery_note_new_return'),
                                    style: TextStyle(
                                      color: primaryTextColor,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: -0.5,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    "Retour de marchandises",
                                    style: TextStyle(
                                      color: secondaryTextColor,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: isDark
                                    ? Colors.white.withOpacity(0.05)
                                    : Colors.grey[100],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: IconButton(
                                icon: Icon(
                                  Icons.close,
                                  color: secondaryTextColor,
                                ),
                                onPressed: () => Navigator.pop(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Search and Scan Area
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 56,
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? Colors.white.withOpacity(0.05)
                                      : Colors.grey[100],
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: isDark
                                        ? Colors.white.withOpacity(0.1)
                                        : Colors.transparent,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        left: 16,
                                        right: 12,
                                      ),
                                      child: Icon(
                                        Icons.search,
                                        color: secondaryTextColor,
                                      ),
                                    ),
                                    Expanded(
                                      child: TextField(
                                        controller: searchController,
                                        style: TextStyle(
                                          color: primaryTextColor,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        decoration: InputDecoration(
                                          hintText: 'Rechercher un colis...',
                                          hintStyle: TextStyle(
                                            color: secondaryTextColor
                                                .withOpacity(0.7),
                                          ),
                                          border: InputBorder.none,
                                          contentPadding: EdgeInsets.zero,
                                        ),
                                        onChanged: (value) {
                                          setState(() {
                                            searchQuery = value;
                                          });
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Modern QR Button
                            GestureDetector(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => QRScannerScreen(
                                      onScan: (code) {
                                        addParcel(code);
                                      },
                                    ),
                                  ),
                                );
                              },
                              child: Container(
                                height: 56,
                                width: 56,
                                decoration: BoxDecoration(
                                  color: Colors.orange,
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.orange.withOpacity(0.4),
                                      blurRadius: 12,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.qr_code_scanner_rounded,
                                  color: Colors.black,
                                  size: 26,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Driver Selection Button
                            GestureDetector(
                              onTap: () {
                                showModalBottomSheet(
                                  context: context,
                                  backgroundColor: isDark
                                      ? AppTheme.surfaceColor
                                      : Colors.white,
                                  shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(20),
                                    ),
                                  ),
                                  builder: (context) => Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(16),
                                        child: Text(
                                          'Choisir un livreur',
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: primaryTextColor,
                                          ),
                                        ),
                                      ),
                                      ...drivers.map(
                                        (driver) => ListTile(
                                          leading: CircleAvatar(
                                            backgroundColor: Colors.orange
                                                .withOpacity(0.1),
                                            child: Text(
                                              driver[0],
                                              style: const TextStyle(
                                                color: Colors.orange,
                                              ),
                                            ),
                                          ),
                                          title: Text(
                                            driver,
                                            style: TextStyle(
                                              color: primaryTextColor,
                                            ),
                                          ),
                                          trailing: selectedDriver == driver
                                              ? const Icon(
                                                  Icons.check_circle,
                                                  color: Colors.orange,
                                                )
                                              : null,
                                          onTap: () {
                                            setState(() {
                                              selectedDriver = driver;
                                            });
                                            Navigator.pop(context);
                                          },
                                        ),
                                      ),
                                      const SizedBox(height: 16),
                                    ],
                                  ),
                                );
                              },
                              child: Container(
                                height: 56,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? Colors.white.withOpacity(0.1)
                                      : Colors.grey[200],
                                  borderRadius: BorderRadius.circular(16),
                                  border: selectedDriver != null
                                      ? Border.all(
                                          color: Colors.orange,
                                          width: 1.5,
                                        )
                                      : null,
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.person_outline_rounded,
                                      color: selectedDriver != null
                                          ? Colors.orange
                                          : secondaryTextColor,
                                      size: 26,
                                    ),
                                    if (selectedDriver != null) ...[
                                      const SizedBox(width: 8),
                                      ConstrainedBox(
                                        constraints: const BoxConstraints(
                                          maxWidth: 80,
                                        ),
                                        child: Text(
                                          selectedDriver!.split(' ')[0],
                                          style: TextStyle(
                                            color: primaryTextColor,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 13,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // List Header with count badge
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Colis à retourner',
                              style: TextStyle(
                                color: primaryTextColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? Colors.white.withOpacity(0.1)
                                    : Colors.grey[200],
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '${scannedItems.length} éléments',
                                style: TextStyle(
                                  color: secondaryTextColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      // List
                      Expanded(
                        child: filteredItems.isEmpty
                            ? Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(24),
                                      decoration: BoxDecoration(
                                        color: isDark
                                            ? Colors.white.withOpacity(0.02)
                                            : Colors.grey[50],
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        Icons.assignment_return_outlined,
                                        size: 48,
                                        color: secondaryTextColor.withOpacity(
                                          0.3,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      searchQuery.isEmpty
                                          ? 'Aucun colis scanné'
                                          : 'Aucun résultat trouvé',
                                      style: TextStyle(
                                        color: secondaryTextColor,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      searchQuery.isEmpty
                                          ? 'Scannez les colis à retourner'
                                          : 'Essayez un autre terme de recherche',
                                      style: TextStyle(
                                        color: secondaryTextColor.withOpacity(
                                          0.5,
                                        ),
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : ListView.builder(
                                controller: controller,
                                padding: const EdgeInsets.fromLTRB(
                                  24,
                                  8,
                                  24,
                                  100,
                                ), // Extra padding for FAB
                                itemCount: filteredItems.length,
                                itemBuilder: (context, index) {
                                  final item = filteredItems[index];
                                  return Dismissible(
                                    key: Key(item['code'] + index.toString()),
                                    direction: DismissDirection.endToStart,
                                    onDismissed: (_) {
                                      setState(() {
                                        scannedItems.removeWhere(
                                          (i) => i['code'] == item['code'],
                                        );
                                      });
                                    },
                                    background: Container(
                                      alignment: Alignment.centerRight,
                                      padding: const EdgeInsets.only(right: 20),
                                      margin: const EdgeInsets.only(bottom: 12),
                                      decoration: BoxDecoration(
                                        color: Colors.red.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: const Icon(
                                        Icons.delete_outline,
                                        color: Colors.red,
                                      ),
                                    ),
                                    child: Container(
                                      margin: const EdgeInsets.only(bottom: 12),
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color: isDark
                                            ? const Color(0xFF2A2A3D)
                                            : Colors.white,
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(
                                          color: isDark
                                              ? Colors.white.withOpacity(0.05)
                                              : Colors.grey[200]!,
                                        ),
                                        boxShadow: isDark
                                            ? [
                                                BoxShadow(
                                                  color: Colors.black
                                                      .withOpacity(0.2),
                                                  blurRadius: 8,
                                                  offset: const Offset(0, 4),
                                                ),
                                              ]
                                            : [
                                                BoxShadow(
                                                  color: Colors.black
                                                      .withOpacity(0.02),
                                                  blurRadius: 10,
                                                  offset: const Offset(0, 4),
                                                ),
                                              ],
                                      ),
                                      child: Row(
                                        children: [
                                          // Icon Container
                                          Container(
                                            padding: const EdgeInsets.all(12),
                                            decoration: BoxDecoration(
                                              color: Colors.orange.withOpacity(
                                                0.1,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                            ),
                                            child: const Icon(
                                              Icons.assignment_return_outlined,
                                              color: Colors.orange,
                                              size: 24,
                                            ),
                                          ),
                                          const SizedBox(width: 16),

                                          // Center Info
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  item['code'],
                                                  style: TextStyle(
                                                    color: primaryTextColor,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 16,
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  '${item['client'] ?? 'Client'} · ${item['city'] ?? 'Ville'}',
                                                  style: TextStyle(
                                                    color: secondaryTextColor,
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ),
                                          ),

                                          // Right Info
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              Text(
                                                '${item['price'] ?? '0'} MAD',
                                                style: TextStyle(
                                                  color: primaryTextColor,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 15,
                                                ),
                                              ),
                                              const SizedBox(height: 6),
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 4,
                                                    ),
                                                decoration: BoxDecoration(
                                                  color: Colors.red.withOpacity(
                                                    0.15,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                                child: Text(
                                                  item['status'] ?? 'Refusé',
                                                  style: const TextStyle(
                                                    color: Colors.red,
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                      ),

                      // Footer Button
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: isDark ? AppTheme.surfaceColor : Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                              offset: const Offset(0, -5),
                            ),
                          ],
                        ),
                        child: SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: scannedItems.isEmpty
                                ? null
                                : () {
                                    Navigator.pop(context);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Bon de retour créé avec ${scannedItems.length} colis',
                                        ),
                                        backgroundColor: Colors.green,
                                      ),
                                    );
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              textStyle: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                              ),
                              disabledBackgroundColor: isDark
                                  ? Colors.white.withOpacity(0.1)
                                  : Colors.grey[300],
                              disabledForegroundColor: isDark
                                  ? Colors.white.withOpacity(0.3)
                                  : Colors.grey[500],
                            ),
                            child: Text(
                              'Créer le Bon de Retour (${scannedItems.length})',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildFilterBar() {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final inputTextColor = isDark ? Colors.white : Colors.black;
    final hintTextColor = isDark ? Colors.white38 : Colors.black45;
    final iconColor = isDark ? Colors.white70 : Colors.black54;
    final arrowColor = isDark ? Colors.white38 : Colors.black45;
    final borderColor = isDark
        ? Colors.white.withOpacity(0.1)
        : Colors.black.withOpacity(0.08);
    final backgroundColor = isDark
        ? Colors.white.withOpacity(0.05)
        : Colors.black.withOpacity(0.03);

    final range = _selectedRange;
    final dateFmt = DateFormat.yMd(l10n.locale.languageCode);
    final startText = range == null
        ? l10n.t('date_format_placeholder')
        : dateFmt.format(range.start);
    final endText = range == null
        ? l10n.t('date_format_placeholder')
        : dateFmt.format(range.end);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withOpacity(0.05)
                  : Colors.black.withOpacity(0.05),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.search, color: iconColor, size: 18),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              onChanged: (v) => setState(() => _search = v.trim()),
              style: TextStyle(color: inputTextColor, fontSize: 13),
              decoration: InputDecoration(
                hintText: l10n.t('delivery_note_search_hint'),
                hintStyle: TextStyle(color: hintTextColor, fontSize: 13),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 1,
            height: 20,
            color: isDark ? Colors.white12 : Colors.black12,
          ),
          const SizedBox(width: 8),
          InkWell(
            onTap: () => _selectDateRange(context),
            borderRadius: BorderRadius.circular(12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildDateBox(startText, isDark),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2.0),
                  child: Icon(
                    Icons.arrow_forward_rounded,
                    color: arrowColor,
                    size: 12,
                  ),
                ),
                _buildDateBox(endText, isDark),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateBox(String text, bool isDark) {
    final bgColor = isDark
        ? const Color(0xFF25263A)
        : Colors.black.withOpacity(0.05);
    final borderColor = isDark
        ? Colors.white.withOpacity(0.05)
        : Colors.black.withOpacity(0.05);
    final textColor = isDark ? Colors.white70 : Colors.black87;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          Icon(
            Icons.calendar_today_outlined,
            color: isDark ? Colors.white38 : Colors.black54,
            size: 12,
          ),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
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
        lastDate: DateTime(2035),
      ),
    );

    if (picked != null && picked != _selectedRange) {
      setState(() {
        _selectedRange = picked;
      });
    }
  }

  Widget _buildNotesList(List<_DeliveryNote> notes) {
    final filtered = notes.where((n) {
      final matchesSearch =
          _search.isEmpty || n.id.toLowerCase().contains(_search.toLowerCase());
      final matchesDate =
          _selectedRange == null ||
          (n.dateTime.isAfter(
                _selectedRange!.start.subtract(const Duration(days: 1)),
              ) &&
              n.dateTime.isBefore(
                _selectedRange!.end.add(const Duration(days: 1)),
              ));
      return matchesSearch && matchesDate;
    }).toList();

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      itemCount: filtered.length,
      itemBuilder: (_, i) => _buildNoteCard(filtered[i]),
    );
  }

  Widget _buildNoteCard(_DeliveryNote note) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final subtleTextColor = isDark ? Colors.white54 : Colors.black54;
    final cardColor = isDark ? Colors.white.withOpacity(0.05) : Colors.white;
    final borderColor = isDark
        ? Colors.white.withOpacity(0.05)
        : Colors.black.withOpacity(0.05);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.description_outlined,
                  color: AppTheme.primaryColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      note.id,
                      style: const TextStyle(
                        color: Color(0xFF5E81AC),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      DateFormat.yMMMd(
                        l10n.locale.languageCode,
                      ).add_Hm().format(note.dateTime),
                      style: TextStyle(color: subtleTextColor, fontSize: 12),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _statusBadge(
                    label: _getLocalizedValidation(note.validation),
                    color: note.validation == 'validated'
                        ? AppTheme.successColor
                        : note.validation == 'pending'
                        ? AppTheme.warningColor
                        : AppTheme.errorColor,
                    onTap:
                        (note.validation == 'pending' &&
                            (note.id.startsWith('DL') ||
                                note.id.startsWith('BL')))
                        ? () => _showValidationDialog(note)
                        : null,
                  ),
                  const SizedBox(height: 8),
                  _statusBadge(
                    label: _getLocalizedStatus(note.status),
                    color: AppTheme.primaryColor,
                    isOutlined: true,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _metricItem(
                l10n.t('delivery_note_card_colis'),
                '${note.colisTotal}',
                Icons.inventory_2,
                onTap: () => _showFilteredOrders(
                  note,
                  l10n.t('delivery_note_card_colis'),
                ),
              ),
              _metricItem(
                l10n.t('delivery_note_card_encours'),
                '${note.enCours}',
                Icons.local_shipping,
                onTap: () => _showFilteredOrders(
                  note,
                  l10n.t('delivery_note_card_encours'),
                ),
              ),
              _metricItem(
                l10n.t('delivery_note_card_livree'),
                '${note.livree}',
                Icons.check_circle_outline,
                color: AppTheme.successColor,
                onTap: () => _showFilteredOrders(
                  note,
                  l10n.t('delivery_note_card_livree'),
                ),
              ),
              if (note.echec > 0)
                _metricItem(
                  l10n.t('delivery_note_card_echec'),
                  '${note.echec}',
                  Icons.error_outline,
                  color: AppTheme.errorColor,
                  onTap: () => _showFilteredOrders(
                    note,
                    l10n.t('delivery_note_card_echec'),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              _actionButton(Icons.qr_code, () => _showNoteQrCode(note)),
              const SizedBox(width: 8),
              _actionButton(Icons.share_outlined, () => _shareNote(note)),
              const SizedBox(width: 8),
              _actionButton(Icons.print_outlined, () => _printNote(note)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statusBadge({
    required String label,
    required Color color,
    bool isOutlined = false,
    VoidCallback? onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isOutlined ? Colors.transparent : color.withOpacity(0.2),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isOutlined ? color.withOpacity(0.5) : Colors.transparent,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isDark ? color : Colors.black,
            fontSize: 11,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }

  Widget _metricItem(
    String label,
    String value,
    IconData icon, {
    Color? color,
    VoidCallback? onTap,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primaryTextColor = isDark ? Colors.white : Colors.black;
    final secondaryTextColor = isDark ? Colors.white54 : Colors.black54;
    final surfaceColor = isDark
        ? Colors.white.withOpacity(0.03)
        : Colors.black.withOpacity(0.02);
    final borderColor = isDark
        ? Colors.white.withOpacity(0.05)
        : Colors.black12;
    final itemColor = color ?? primaryTextColor;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                color: itemColor,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(color: secondaryTextColor, fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionButton(IconData icon, VoidCallback onPressed) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final backgroundColor = isDark
        ? Colors.white.withOpacity(0.06)
        : Colors.black.withOpacity(0.05);
    final borderColor = isDark ? Colors.white12 : Colors.black12;
    final iconColor = isDark ? Colors.white : Colors.black87;
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
        border: Border.all(color: borderColor),
      ),
      child: IconButton(
        icon: Icon(icon, color: iconColor, size: 18),
        onPressed: onPressed,
        splashColor: AppTheme.primaryColor.withOpacity(0.3),
        highlightColor: AppTheme.primaryColor.withOpacity(0.1),
        padding: EdgeInsets.zero,
      ),
    );
  }

  void _showFilteredOrders(_DeliveryNote note, String statusFilter) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final List<Order> mockOrders = _getMockOrdersForNote(note, statusFilter);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? AppTheme.surfaceColor : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return DraggableScrollableSheet(
          initialChildSize: 0.8,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          expand: false,
          builder: (_, controller) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Text(
                        '${l10n.t('orders')} - $statusFilter',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    controller: controller,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: mockOrders.length,
                    itemBuilder: (_, i) => OrderCard(
                      order: mockOrders[i],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                OrderDetailsScreen(order: mockOrders[i]),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  List<Order> _getMockOrdersForNote(_DeliveryNote note, String statusFilter) {
    final l10n = AppLocalizations.of(context);

    Order createOrder(String id, OrderStatus status, double amount) {
      return Order(
        id: id,
        customerName: 'Client $id',
        address: 'Adresse de test $id',
        amount: amount,
        status: status,
        time: DateTime.now(),
        productName: 'Produit Test',
      );
    }

    List<Order> orders = [];

    if (statusFilter == l10n.t('delivery_note_card_colis')) {
      orders.add(createOrder('RET-998877', OrderStatus.newOrder, 450));
      orders.add(createOrder('RET-665544', OrderStatus.delivered, 200));
      orders.add(createOrder('RET-112233', OrderStatus.returned, 150));
      orders.add(createOrder('RET-123456', OrderStatus.inProgress, 300));
    } else if (statusFilter == l10n.t('delivery_note_card_encours')) {
      orders.add(createOrder('RET-123456', OrderStatus.inProgress, 300));
      orders.add(createOrder('RET-789012', OrderStatus.distributing, 250));
    } else if (statusFilter == l10n.t('delivery_note_card_livree')) {
      orders.add(createOrder('RET-665544', OrderStatus.delivered, 200));
      orders.add(createOrder('RET-334455', OrderStatus.delivered, 500));
    } else if (statusFilter == l10n.t('delivery_note_card_echec')) {
      orders.add(createOrder('RET-112233', OrderStatus.returned, 150));
      orders.add(createOrder('RET-998800', OrderStatus.refused, 100));
    }

    return orders;
  }

  void _showValidationDialog(_DeliveryNote note) {
    final l10n = AppLocalizations.of(context);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          l10n.t('delivery_note_validation_label').replaceAll(':', ''),
        ),
        content: Text('${l10n.t('delivery_note_reference')}: ${note.id}'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: TextButton.styleFrom(foregroundColor: AppTheme.errorColor),
            child: Text(l10n.t('action_no')),
          ),
          ElevatedButton(
            onPressed: () {
              _updateNoteValidation(note, 'validated');
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 103, 108, 106),
            ),
            child: Text(l10n.t('delivery_note_validation_validated')),
          ),
        ],
      ),
    );
  }

  void _updateNoteValidation(_DeliveryNote note, String newValidation) {
    setState(() {
      final indexExp = _expeditionNotes.indexWhere((n) => n.id == note.id);
      if (indexExp != -1) {
        _expeditionNotes[indexExp] = _expeditionNotes[indexExp].copyWith(
          validation: newValidation,
        );
      } else {
        final indexBook = _bookNotes.indexWhere((n) => n.id == note.id);
        if (indexBook != -1) {
          _bookNotes[indexBook] = _bookNotes[indexBook].copyWith(
            validation: newValidation,
          );
        } else {
          final indexRet = _returnNotes.indexWhere((n) => n.id == note.id);
          if (indexRet != -1) {
            _returnNotes[indexRet] = _returnNotes[indexRet].copyWith(
              validation: newValidation,
            );
          }
        }
      }
    });
  }

  void _showNoteQrCode(_DeliveryNote note) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const QRScannerScreen()),
    );
  }

  void _shareNote(_DeliveryNote note) {
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.share_outlined, color: Colors.white),
            const SizedBox(width: 8),
            Text(l10n.t('delivery_note_shared', {'id': note.id})),
          ],
        ),
        backgroundColor: AppTheme.primaryColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _printNote(_DeliveryNote note) {
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.print, color: Colors.white),
            const SizedBox(width: 8),
            Text(l10n.t('delivery_note_printing', {'id': note.id})),
          ],
        ),
        backgroundColor: AppTheme.primaryColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}

class _DeliveryNote {
  final String id;
  final String validation;
  final String status;
  final int colisTotal;
  final int enCours;
  final int echec;
  final int livree;
  final DateTime dateTime;

  _DeliveryNote({
    required this.id,
    required this.validation,
    required this.status,
    required this.colisTotal,
    required this.enCours,
    required this.echec,
    required this.livree,
    required this.dateTime,
  });

  _DeliveryNote copyWith({
    String? id,
    String? validation,
    String? status,
    int? colisTotal,
    int? enCours,
    int? echec,
    int? livree,
    DateTime? dateTime,
  }) {
    return _DeliveryNote(
      id: id ?? this.id,
      validation: validation ?? this.validation,
      status: status ?? this.status,
      colisTotal: colisTotal ?? this.colisTotal,
      enCours: enCours ?? this.enCours,
      echec: echec ?? this.echec,
      livree: livree ?? this.livree,
      dateTime: dateTime ?? this.dateTime,
    );
  }
}
