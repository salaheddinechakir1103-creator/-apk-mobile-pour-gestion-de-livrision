import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:glow/l10n/app_localizations.dart';
import 'package:glow/theme/app_theme.dart';
import 'package:glow/screens/delivery/add_driver_screen.dart';

class DriversListScreen extends StatefulWidget {
  const DriversListScreen({super.key});

  @override
  State<DriversListScreen> createState() => _DriversListScreenState();
}

class _DriversListScreenState extends State<DriversListScreen> {
  String _selectedFilter = 'all'; // all, active, inactive
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Mock data for drivers
  final List<Map<String, dynamic>> _allDrivers = [
    {
      'id': '1',
      'name': 'Ahmed Mansour',
      'status': 'active',
      'role': 'Driver',
      'phone': '06 12 34 56 78',
      'email': 'ahmed.m@glow.ma',
      'deliveries': 1243,
      'rating': 4.9,
      'zone': 'Casablanca',
      'avatarColor': Colors.blue,
    },
    {
      'id': '2',
      'name': 'Karim Benali',
      'status': 'active',
      'role': 'Driver',
      'phone': '06 98 76 54 32',
      'email': 'karim.b@glow.ma',
      'deliveries': 856,
      'rating': 4.7,
      'zone': 'Rabat',
      'avatarColor': Colors.green,
    },
    {
      'id': '3',
      'name': 'Youssef Alami',
      'status': 'inactive',
      'role': 'Driver',
      'phone': '06 55 44 33 22',
      'email': 'youssef.a@glow.ma',
      'deliveries': 120,
      'rating': 4.5,
      'zone': 'Marrakech',
      'avatarColor': Colors.orange,
    },
    {
      'id': '4',
      'name': 'Samira Idrissi',
      'status': 'active',
      'role': 'Driver',
      'phone': '06 11 22 33 44',
      'email': 'samira.i@glow.ma',
      'deliveries': 543,
      'rating': 4.8,
      'zone': 'Tanger',
      'avatarColor': Colors.purple,
    },
  ];

  List<Map<String, dynamic>> get _filteredDrivers {
    return _allDrivers.where((driver) {
      final matchesFilter =
          _selectedFilter == 'all' || driver['status'] == _selectedFilter;
      final matchesSearch =
          driver['name'].toString().toLowerCase().contains(
            _searchQuery.toLowerCase(),
          ) ||
          driver['phone'].toString().contains(_searchQuery);
      return matchesFilter && matchesSearch;
    }).toList();
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber.replaceAll(' ', ''),
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }

  void _confirmDelete(Map<String, dynamic> driver) {
    final l10n = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.t('drivers_action_delete')),
        content: Text(l10n.t('drivers_delete_confirm')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.t('action_cancel')),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _deleteDriver(driver);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorColor,
            ),
            child: Text(l10n.t('action_delete')),
          ),
        ],
      ),
    );
  }

  void _deleteDriver(Map<String, dynamic> driver) {
    setState(() {
      _allDrivers.removeWhere((d) => d['id'] == driver['id']);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${driver['name']} supprimé'),
        backgroundColor: AppTheme.errorColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(l10n.t('drivers_title')),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              color: const Color.fromARGB(235, 14, 14, 10).withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: const Icon(Icons.add, color: Color.fromARGB(255, 5, 6, 6)),
              tooltip: l10n.t('drawer_add_driver'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AddDriverScreen()),
                );
              },
            ),
          ),
        ],
      ),
      body: Container(
        decoration: AppTheme.appBackgroundDecoration(context),
        child: SafeArea(
          child: Column(
            children: [
              _buildSearchBar(l10n, isDark),
              _buildFilterChips(l10n),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _filteredDrivers.length,
                  itemBuilder: (context, index) {
                    return _buildDriverCard(
                      context,
                      _filteredDrivers[index],
                      l10n,
                      isDark,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar(AppLocalizations l10n, bool isDark) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      decoration: isDark
          ? AppTheme.glassDecoration
          : AppTheme.glassDecorationLight,
      child: TextField(
        controller: _searchController,
        onChanged: (value) => setState(() => _searchQuery = value),
        decoration: InputDecoration(
          hintText: l10n.t('drivers_search_hint'),
          prefixIcon: Icon(
            Icons.search,
            color: isDark ? Colors.white70 : Colors.black54,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 15,
          ),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _searchQuery = '');
                  },
                )
              : null,
        ),
      ),
    );
  }

  Widget _buildFilterChips(AppLocalizations l10n) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _buildFilterChip('all', l10n.t('drivers_filter_all')),
          const SizedBox(width: 8),
          _buildFilterChip('active', l10n.t('drivers_status_active')),
          const SizedBox(width: 8),
          _buildFilterChip('inactive', l10n.t('drivers_status_inactive')),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String value, String label) {
    final isSelected = _selectedFilter == value;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        if (selected) setState(() => _selectedFilter = value);
      },
      backgroundColor: Colors.transparent,
      selectedColor: AppTheme.primaryColor.withOpacity(0.2),
      checkmarkColor: AppTheme.primaryColor,
      labelStyle: TextStyle(
        color: isSelected ? AppTheme.primaryColor : Colors.grey,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isSelected
              ? AppTheme.primaryColor
              : Colors.grey.withOpacity(0.3),
        ),
      ),
    );
  }

  Widget _buildDriverCard(
    BuildContext context,
    Map<String, dynamic> driver,
    AppLocalizations l10n,
    bool isDark,
  ) {
    final isActive = driver['status'] == 'active';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: isDark
          ? AppTheme.glassDecoration
          : AppTheme.glassDecorationLight,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            // Navigate to details
          },
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: (driver['avatarColor'] as Color).withOpacity(
                              0.2,
                            ),
                            border: Border.all(
                              color: (driver['avatarColor'] as Color)
                                  .withOpacity(0.5),
                              width: 2,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              (driver['name'] as String)[0],
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: driver['avatarColor'],
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            width: 16,
                            height: 16,
                            decoration: BoxDecoration(
                              color: isActive
                                  ? AppTheme.successColor
                                  : Colors.grey,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Theme.of(
                                  context,
                                ).scaffoldBackgroundColor,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            driver['name'],
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(
                                Icons.badge_outlined,
                                size: 14,
                                color: Colors.grey[400],
                              ),
                              const SizedBox(width: 4),
                              Text(
                                driver['role'],
                                style: TextStyle(
                                  color: Colors.grey[400],
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Icon(
                                Icons.location_on_outlined,
                                size: 14,
                                color: Colors.grey[400],
                              ),
                              const SizedBox(width: 4),
                              Text(
                                driver['zone'],
                                style: TextStyle(
                                  color: Colors.grey[400],
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: isActive
                            ? AppTheme.successColor.withOpacity(0.1)
                            : Colors.grey.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        isActive
                            ? l10n.t('drivers_status_active')
                            : l10n.t('drivers_status_inactive'),
                        style: TextStyle(
                          color: isActive ? AppTheme.successColor : Colors.grey,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.black26 : Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatItem(
                        context,
                        Icons.local_shipping_outlined,
                        '${driver['deliveries']}',
                        l10n.t('drivers_deliveries'),
                      ),
                      Container(
                        width: 1,
                        height: 30,
                        color: Colors.grey.withOpacity(0.3),
                      ),
                      _buildStatItem(
                        context,
                        Icons.star_outline,
                        '${driver['rating']}',
                        l10n.t('drivers_rating'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.call, size: 18),
                        label: Text(l10n.t('drivers_action_call')),
                        onPressed: () => _makePhoneCall(driver['phone']),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppTheme.secondaryColor,
                          side: const BorderSide(
                            color: AppTheme.secondaryColor,
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.edit, size: 18),
                        label: Text(l10n.t('drivers_action_edit')),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AddDriverScreen(driver: driver),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primaryColor,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 0,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      decoration: BoxDecoration(
                        color: AppTheme.errorColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: IconButton(
                        icon: const Icon(
                          Icons.delete_outline,
                          color: AppTheme.errorColor,
                        ),
                        tooltip: l10n.t('drivers_action_delete'),
                        onPressed: () => _confirmDelete(driver),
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

  Widget _buildStatItem(
    BuildContext context,
    IconData icon,
    String value,
    String label,
  ) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, size: 16, color: AppTheme.primaryColor),
            const SizedBox(width: 6),
            Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[500])),
      ],
    );
  }
}
