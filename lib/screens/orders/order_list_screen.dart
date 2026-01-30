import 'package:flutter/material.dart';
import 'package:glow/models/order.dart';
import 'package:glow/screens/orders/order_details_screen.dart';
import 'package:glow/theme/app_theme.dart';
import 'package:glow/widgets/order_card.dart';
import 'package:glow/l10n/app_localizations.dart';
import 'package:glow/widgets/custom_drawer.dart';

class OrderListScreen extends StatefulWidget {
  final int initialTabIndex;
  const OrderListScreen({super.key, this.initialTabIndex = 0});

  @override
  State<OrderListScreen> createState() => _OrderListScreenState();
}

class _OrderListScreenState extends State<OrderListScreen>
    with SingleTickerProviderStateMixin {
  late int _selectedTabIndex;
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _selectedTabIndex = widget.initialTabIndex;
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  final List<Order> _orders = [
    Order(
      id: 'CL-99876',
      customerName: 'Sarah Benali',
      address: '12 Rue des Fleurs, Maârif, Casablanca',
      amount: 250.00,
      status: OrderStatus.newOrder,
      time: DateTime.now().subtract(const Duration(hours: 1)),
      customerPhone: '+212661123456',
      vendorName: 'Tech Store Maârif',
      vendorPhone: '+212 661 123 456',
      vendorAddress: '12 Bd Al Massira, Casablanca',
      productName: 'Smartphone Samsung Galaxy S21',
    ),
    Order(
      id: 'CL-99875',
      customerName: 'Youssef Idrissi',
      address: 'Aïn Sebaâ, Bloc D',
      amount: 120.50,
      status: OrderStatus.inProgress,
      time: DateTime.now().subtract(const Duration(hours: 2)),
      customerPhone: '+212663987654',
      vendorName: 'Moda Casa',
      vendorPhone: '+212 663 987 654',
      vendorAddress: '55 Rue de Paris, Casablanca',
      productName: 'Chemise Homme XL',
    ),
    Order(
      id: 'CL-99874',
      customerName: 'Amina Tazi',
      address: 'Rabat, Centre Ville',
      amount: 0.0,
      status: OrderStatus.ready,
      time: DateTime.now().subtract(const Duration(hours: 3)),
      customerPhone: '+212661000000',
      productName: 'Pack Cosmétiques Bio',
    ),
    Order(
      id: 'CL-99873',
      customerName: 'Hajar El Fassi',
      address: 'Quartier Agdal, Rabat',
      amount: 330.80,
      status: OrderStatus.delivered,
      time: DateTime.now().subtract(const Duration(hours: 4)),
      customerPhone: '+212662111111',
      productName: 'Chaussures Sport Nike',
    ),
    // Commandes importées du Dashboard
    Order(
      id: 'GX-458721',
      customerName: 'Ali',
      address: 'Casablanca',
      amount: 250.0,
      status: OrderStatus.delivered,
      time: DateTime.now().subtract(const Duration(days: 1)),
      customerPhone: '+212600000001',
      productName: 'Montre Connectée',
    ),
    Order(
      id: 'GX-458722',
      customerName: 'Sara',
      address: 'Rabat',
      amount: 180.0,
      status: OrderStatus.inProgress,
      time: DateTime.now().subtract(const Duration(days: 1)),
      customerPhone: '+212600000002',
    ),
    Order(
      id: 'GX-458723',
      customerName: 'Amine',
      address: 'Marrakech',
      amount: 320.0,
      status: OrderStatus.pending,
      time: DateTime.now().subtract(const Duration(days: 1)),
      customerPhone: '+212600000003',
    ),
    Order(
      id: 'GX-458724',
      customerName: 'Hajar',
      address: 'Fès',
      amount: 210.0,
      status: OrderStatus.delivered,
      time: DateTime.now().subtract(const Duration(days: 2)),
      customerPhone: '+212600000004',
    ),
    Order(
      id: 'GX-458725',
      customerName: 'Karim',
      address: 'Tanger',
      amount: 150.0,
      status: OrderStatus.cancelled,
      time: DateTime.now().subtract(const Duration(days: 2)),
      customerPhone: '+212600000005',
    ),
    Order(
      id: 'GX-458726',
      customerName: 'Leila',
      address: 'Agadir',
      amount: 270.0,
      status: OrderStatus.inProgress,
      time: DateTime.now().subtract(const Duration(days: 3)),
      customerPhone: '+212600000006',
    ),
    Order(
      id: 'GX-458727',
      customerName: 'Omar',
      address: 'Meknès',
      amount: 190.0,
      status: OrderStatus.pending,
      time: DateTime.now().subtract(const Duration(days: 3)),
      customerPhone: '+212600000007',
    ),
    Order(
      id: 'GX-458728',
      customerName: 'Nadia',
      address: 'Oujda',
      amount: 340.0,
      status: OrderStatus.delivered,
      time: DateTime.now().subtract(const Duration(days: 4)),
      customerPhone: '+212600000008',
    ),
    Order(
      id: 'GX-458729',
      customerName: 'Tariq',
      address: 'Tétouan',
      amount: 220.0,
      status: OrderStatus.inProgress,
      time: DateTime.now().subtract(const Duration(days: 4)),
      customerPhone: '+212600000009',
    ),
    Order(
      id: 'GX-458730',
      customerName: 'Samira',
      address: 'El Jadida',
      amount: 160.0,
      status: OrderStatus.cancelled,
      time: DateTime.now().subtract(const Duration(days: 5)),
      customerPhone: '+212600000010',
    ),
    Order(
      id: 'GX-458731',
      customerName: 'Rachid',
      address: 'Kénitra',
      amount: 280.0,
      status: OrderStatus.pending,
      time: DateTime.now().subtract(const Duration(days: 5)),
      customerPhone: '+212600000011',
    ),
    Order(
      id: 'GX-458732',
      customerName: 'Fatima',
      address: 'Safi',
      amount: 200.0,
      status: OrderStatus.delivered,
      time: DateTime.now().subtract(const Duration(days: 6)),
      customerPhone: '+212600000012',
    ),
    // Dummy Data for New Statuses
    Order(
      id: 'GX-458733',
      customerName: 'Khalid',
      address: 'Agadir',
      amount: 150.0,
      status: OrderStatus.distributing,
      time: DateTime.now().subtract(const Duration(hours: 5)),
      customerPhone: '+212600000013',
    ),
    Order(
      id: 'GX-458734',
      customerName: 'Mouna',
      address: 'Tanger',
      amount: 220.0,
      status: OrderStatus.distributing,
      time: DateTime.now().subtract(const Duration(hours: 6)),
      customerPhone: '+212600000014',
    ),
    Order(
      id: 'GX-458735',
      customerName: 'Yassine',
      address: 'Rabat',
      amount: 180.0,
      status: OrderStatus.postponed,
      time: DateTime.now().subtract(const Duration(days: 1)),
      customerPhone: '+212600000015',
    ),
    Order(
      id: 'GX-458736',
      customerName: 'Houda',
      address: 'Casablanca',
      amount: 300.0,
      status: OrderStatus.postponed,
      time: DateTime.now().subtract(const Duration(days: 1)),
      customerPhone: '+212600000016',
    ),
    Order(
      id: 'GX-458737',
      customerName: 'Anas',
      address: 'Marrakech',
      amount: 250.0,
      status: OrderStatus.scheduled,
      time: DateTime.now().subtract(const Duration(days: 2)),
      customerPhone: '+212600000017',
    ),
    Order(
      id: 'GX-458738',
      customerName: 'Zineb',
      address: 'Fès',
      amount: 190.0,
      status: OrderStatus.scheduled,
      time: DateTime.now().subtract(const Duration(days: 2)),
      customerPhone: '+212600000018',
    ),
    Order(
      id: 'GX-458739',
      customerName: 'Yassine',
      address: 'Casablanca',
      amount: 400.0,
      status: OrderStatus.interested,
      time: DateTime.now().subtract(const Duration(hours: 5)),
      customerPhone: '+212600000019',
    ),
    Order(
      id: 'GX-458740',
      customerName: 'Mouna',
      address: 'Rabat',
      amount: 150.0,
      status: OrderStatus.addressChange,
      time: DateTime.now().subtract(const Duration(days: 1)),
      customerPhone: '+212600000020',
    ),
    // Additional Dummy Orders for All Statuses
    Order(
      id: 'GX-NEW-001',
      customerName: 'Yasmine',
      address: 'Rabat Agdal',
      amount: 450.0,
      status: OrderStatus.newOrder,
      time: DateTime.now().subtract(const Duration(minutes: 30)),
      customerPhone: '+212600000021',
      productName: 'Sac à main',
    ),
    Order(
      id: 'GX-INP-001',
      customerName: 'Brahim',
      address: 'Casa Port',
      amount: 120.0,
      status: OrderStatus.inProgress,
      time: DateTime.now().subtract(const Duration(hours: 2)),
      customerPhone: '+212600000022',
    ),
    Order(
      id: 'GX-RDY-001',
      customerName: 'Salma',
      address: 'Marrakech Guéliz',
      amount: 890.0,
      status: OrderStatus.ready,
      time: DateTime.now().subtract(const Duration(hours: 4)),
      customerPhone: '+212600000023',
    ),
    Order(
      id: 'GX-DEL-001',
      customerName: 'Mourad',
      address: 'Tanger Centre',
      amount: 340.0,
      status: OrderStatus.delivered,
      time: DateTime.now().subtract(const Duration(days: 1)),
      customerPhone: '+212600000024',
    ),
    Order(
      id: 'GX-CNL-001',
      customerName: 'Khadija',
      address: 'Fès Ville Nouvelle',
      amount: 210.0,
      status: OrderStatus.cancelled,
      time: DateTime.now().subtract(const Duration(days: 2)),
      customerPhone: '+212600000025',
    ),
    Order(
      id: 'GX-DST-001',
      customerName: 'Hassan',
      address: 'Meknès Hamria',
      amount: 180.0,
      status: OrderStatus.distributing,
      time: DateTime.now().subtract(const Duration(hours: 3)),
      customerPhone: '+212600000026',
    ),
    Order(
      id: 'GX-PST-001',
      customerName: 'Noura',
      address: 'Oujda Centre',
      amount: 500.0,
      status: OrderStatus.postponed,
      time: DateTime.now().subtract(const Duration(days: 1)),
      customerPhone: '+212600000027',
    ),
    Order(
      id: 'GX-SCH-001',
      customerName: 'Mehdi',
      address: 'Agadir Talborjt',
      amount: 260.0,
      status: OrderStatus.scheduled,
      time: DateTime.now().subtract(const Duration(days: 3)),
      customerPhone: '+212600000028',
    ),
    Order(
      id: 'GX-INT-001',
      customerName: 'Sofia',
      address: 'Kenitra Centre',
      amount: 150.0,
      status: OrderStatus.interested,
      time: DateTime.now().subtract(const Duration(hours: 1)),
      customerPhone: '+212600000029',
    ),
    Order(
      id: 'GX-ADC-001',
      customerName: 'Walid',
      address: 'Sale Tabriquet',
      amount: 200.0,
      status: OrderStatus.addressChange,
      time: DateTime.now().subtract(const Duration(hours: 5)),
      customerPhone: '+212600000030',
    ),
    Order(
      id: 'GX-FOL-001',
      customerName: 'Reda',
      address: 'Mohammedia Parc',
      amount: 300.0,
      status: OrderStatus.followUp,
      time: DateTime.now().subtract(const Duration(days: 1)),
      customerPhone: '+212600000031',
    ),
    Order(
      id: 'GX-DBL-001',
      customerName: 'Imane',
      address: 'Temara Centre',
      amount: 400.0,
      status: OrderStatus.doubleOrder,
      time: DateTime.now().subtract(const Duration(hours: 2)),
      customerPhone: '+212600000032',
    ),
    Order(
      id: 'GX-DMG-001',
      customerName: 'Taha',
      address: 'El Jadida Plage',
      amount: 120.0,
      status: OrderStatus.damaged,
      time: DateTime.now().subtract(const Duration(days: 2)),
      customerPhone: '+212600000033',
    ),
    Order(
      id: 'GX-WRL-001',
      customerName: 'Laila',
      address: 'Safi Centre',
      amount: 280.0,
      status: OrderStatus.wrongLocation,
      time: DateTime.now().subtract(const Duration(days: 1)),
      customerPhone: '+212600000034',
    ),
    Order(
      id: 'GX-OOZ-001',
      customerName: 'Hamza',
      address: 'Beni Mellal',
      amount: 190.0,
      status: OrderStatus.outOfZone,
      time: DateTime.now().subtract(const Duration(days: 3)),
      customerPhone: '+212600000035',
    ),
    Order(
      id: 'GX-UNR-001',
      customerName: 'Sanae',
      address: 'Nador Ville',
      amount: 350.0,
      status: OrderStatus.unreachable,
      time: DateTime.now().subtract(const Duration(hours: 4)),
      customerPhone: '+212600000036',
    ),
    Order(
      id: 'GX-NOA-001',
      customerName: 'Bilal',
      address: 'Tetouan Martil',
      amount: 220.0,
      status: OrderStatus.noAnswer,
      time: DateTime.now().subtract(const Duration(hours: 2)),
      customerPhone: '+212600000037',
    ),
    Order(
      id: 'GX-RET-001',
      customerName: 'Rania',
      address: 'Errachidia',
      amount: 170.0,
      status: OrderStatus.returned,
      time: DateTime.now().subtract(const Duration(days: 4)),
      customerPhone: '+212600000038',
    ),
    Order(
      id: 'GX-REF-001',
      customerName: 'Kamal',
      address: 'Khouribga',
      amount: 130.0,
      status: OrderStatus.refused,
      time: DateTime.now().subtract(const Duration(days: 2)),
      customerPhone: '+212600000039',
    ),
    Order(
      id: 'GX-PND-001',
      customerName: 'Karima',
      address: 'Sidi Maarouf',
      amount: 140.0,
      status: OrderStatus.pending,
      time: DateTime.now().subtract(const Duration(hours: 3)),
      customerPhone: '+212600000040',
    ),
  ];

  List<Order> _getOrdersForTab(int tabIndex) {
    if (tabIndex == 1) {
      return _orders.where((o) => o.status == OrderStatus.newOrder).toList();
    } else if (tabIndex == 2) {
      return _orders
          .where(
            (o) =>
                o.status == OrderStatus.inProgress ||
                o.status == OrderStatus.ready,
          )
          .toList();
    } else if (tabIndex == 3) {
      return _orders.where((o) => o.status == OrderStatus.delivered).toList();
    } else if (tabIndex == 4) {
      return _orders.where((o) => o.status == OrderStatus.cancelled).toList();
    } else if (tabIndex == 5) {
      return _orders
          .where((o) => o.status == OrderStatus.distributing)
          .toList();
    } else if (tabIndex == 6) {
      return _orders.where((o) => o.status == OrderStatus.postponed).toList();
    } else if (tabIndex == 7) {
      return _orders.where((o) => o.status == OrderStatus.scheduled).toList();
    } else if (tabIndex == 8) {
      return _orders
          .where(
            (o) =>
                o.status == OrderStatus.distributing ||
                o.status == OrderStatus.postponed ||
                o.status == OrderStatus.scheduled,
          )
          .toList();
    } else if (tabIndex == 9) {
      return _orders.where((o) => o.status == OrderStatus.followUp).toList();
    } else if (tabIndex == 10) {
      return _orders.where((o) => o.status == OrderStatus.doubleOrder).toList();
    } else if (tabIndex == 11) {
      return _orders.where((o) => o.status == OrderStatus.damaged).toList();
    } else if (tabIndex == 12) {
      return _orders
          .where((o) => o.status == OrderStatus.wrongLocation)
          .toList();
    } else if (tabIndex == 13) {
      return _orders.where((o) => o.status == OrderStatus.outOfZone).toList();
    } else if (tabIndex == 14) {
      return _orders.where((o) => o.status == OrderStatus.unreachable).toList();
    } else if (tabIndex == 15) {
      return _orders.where((o) => o.status == OrderStatus.noAnswer).toList();
    } else if (tabIndex == 16) {
      return _orders
          .where(
            (o) =>
                o.status == OrderStatus.interested ||
                o.status == OrderStatus.addressChange,
          )
          .toList();
    } else if (tabIndex == 17) {
      return _orders.where((o) => o.status == OrderStatus.returned).toList();
    } else if (tabIndex == 18) {
      return _orders.where((o) => o.status == OrderStatus.refused).toList();
    } else if (tabIndex == 19) {
      return _orders.where((o) => o.status == OrderStatus.pending).toList();
    }
    return _orders;
  }

  List<Order> get _filteredOrders {
    List<Order> filteredList = _getOrdersForTab(_selectedTabIndex);

    if (_searchQuery.isEmpty) {
      return filteredList;
    }

    return filteredList.where((o) {
      final query = _searchQuery.toLowerCase();
      return o.id.toLowerCase().contains(query) ||
          o.customerName.toLowerCase().contains(query) ||
          o.address.toLowerCase().contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      drawer: const CustomDrawer(),
      appBar: AppBar(
        title: Image.asset(
          'assets/images/logogre.png',
          height: 40,
          fit: BoxFit.contain,
        ),
      ),
      body: Container(
        decoration: AppTheme.appBackgroundDecoration(context),
        child: Column(
          children: [
            const SizedBox(height: 100), // Space for AppBar
            // Status Filter Button & Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.5,
                    ),
                    child: _buildStatusFilterButton(),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: _buildSearchBar()),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // List
            Expanded(
              child: Scrollbar(
                thumbVisibility: true,
                controller: _scrollController,
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: _filteredOrders.length,
                  itemBuilder: (context, index) {
                    return OrderCard(
                      order: _filteredOrders[index],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => OrderDetailsScreen(
                              order: _filteredOrders[index],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final bgColor = isDark ? Colors.black.withOpacity(0.3) : Colors.white;
    final borderColor = isDark ? Colors.white.withOpacity(0.1) : Colors.black12;
    final textColor = isDark ? Colors.white : Colors.black;
    final hintColor = isDark ? Colors.white.withOpacity(0.5) : Colors.black54;
    final iconColor = isDark ? Colors.white.withOpacity(0.5) : Colors.black54;
    final clearIconColor = isDark ? Colors.white54 : Colors.black54;

    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor),
      ),
      child: TextField(
        controller: _searchController,
        style: TextStyle(color: textColor, fontSize: 14),
        decoration: InputDecoration(
          hintText: 'Rechercher...',
          hintStyle: TextStyle(color: hintColor, fontSize: 14),
          prefixIcon: Icon(Icons.search, color: iconColor, size: 20),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 10,
          ),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: Icon(Icons.clear, color: clearIconColor, size: 18),
                  onPressed: () {
                    _searchController.clear();
                  },
                )
              : null,
        ),
      ),
    );
  }

  Widget _buildStatusFilterButton() {
    final l10n = AppLocalizations.of(context);
    final count = _getOrdersForTab(_selectedTabIndex).length;
    final currentLabel = '${_statusTabLabel(_selectedTabIndex, l10n)} ($count)';
    return GestureDetector(
      onTap: _showStatusSelector,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
          ),
          boxShadow: [
            BoxShadow(
              color: AppTheme.primaryColor.withOpacity(0.35),
              blurRadius: 14,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Container(
          margin: const EdgeInsets.all(2),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            color: Colors.black.withOpacity(0.35),
            border: Border.all(color: Colors.white.withOpacity(0.12)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.filter_list, color: Colors.white, size: 18),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  currentLabel,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.arrow_drop_down,
                color: Colors.white70,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showStatusSelector() {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final bgColor = isDark ? Colors.black : Colors.white;
    final borderColor = isDark
        ? Colors.white.withOpacity(0.08)
        : Colors.black12;
    final handleColor = isDark ? Colors.white24 : Colors.black12;
    final textColor = isDark ? Colors.white : Colors.black;
    final subtleTextColor = isDark ? Colors.white70 : Colors.black54;
    final unselectedIconColor = isDark ? Colors.white54 : Colors.black45;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) {
        const tabCount = 20;
        return Container(
          height: MediaQuery.of(context).size.height * 0.8,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            border: Border.all(color: borderColor),
          ),
          child: Scrollbar(
            thumbVisibility: true,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 10),
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: handleColor,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...List.generate(tabCount, (index) {
                    final isSelected = _selectedTabIndex == index;
                    final count = _getOrdersForTab(index).length;
                    return ListTile(
                      leading: Icon(
                        isSelected ? Icons.check_circle : Icons.circle_outlined,
                        color: isSelected
                            ? AppTheme.primaryColor
                            : unselectedIconColor,
                      ),
                      title: Text(
                        '${_statusTabLabel(index, l10n)} ($count)',
                        style: TextStyle(
                          color: isSelected ? textColor : subtleTextColor,
                          fontWeight: isSelected
                              ? FontWeight.w700
                              : FontWeight.normal,
                        ),
                      ),
                      onTap: () {
                        setState(() {
                          _selectedTabIndex = index;
                        });
                        Navigator.pop(ctx);
                      },
                    );
                  }),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  String _statusTabLabel(int index, AppLocalizations l10n) {
    switch (index) {
      case 0:
        return l10n.t('orders_tab_all');
      case 1:
        return l10n.t('orders_tab_new');
      case 2:
        return l10n.t('orders_tab_in_progress');
      case 3:
        return l10n.t('orders_tab_delivered');
      case 4:
        return l10n.t('orders_tab_cancelled');
      case 5:
        return l10n.t('orders_tab_distributing');
      case 6:
        return l10n.t('orders_tab_postponed');
      case 7:
        return l10n.t('orders_tab_scheduled');
      case 8:
        return l10n.t('drawer_today_parcels');
      case 9:
        return l10n.t('order_status_follow_up');
      case 10:
        return l10n.t('order_status_double_order');
      case 11:
        return l10n.t('order_status_damaged');
      case 12:
        return l10n.t('order_status_wrong_location');
      case 13:
        return l10n.t('order_status_out_of_zone');
      case 14:
        return l10n.t('order_status_unreachable');
      case 15:
        return l10n.t('order_status_no_answer');
      case 16:
        return l10n.t('dashboard_other_actions_button');
      case 17:
        return l10n.t('order_status_returned');
      case 18:
        return l10n.t('order_status_refused');
      case 19:
        return l10n.t('stats_quick_pending');
      default:
        return l10n.t('orders_tab_scheduled');
    }
  }
}
