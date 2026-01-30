import 'package:flutter/material.dart';
import 'package:glow/l10n/app_localizations.dart';
import 'package:glow/theme/app_theme.dart';

class RequestManagementScreen extends StatefulWidget {
  const RequestManagementScreen({super.key});

  @override
  State<RequestManagementScreen> createState() =>
      _RequestManagementScreenState();
}

class _RequestManagementScreenState extends State<RequestManagementScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _selectedType = 'all'; // 'all', 'address_change', 'return'
  final List<Map<String, dynamic>> _requests = List.generate(10, (i) {
    final isChange = i % 2 == 0;
    return {
      'id': 400 + i,
      'order': 'CL-998${80 + i}',
      'type': isChange ? 'address_change' : 'return',
      'icon': isChange ? Icons.place : Icons.assignment_return,
      'color': isChange ? const Color(0xFFE91E63) : const Color(0xFFFF9800),
      'state': 'pending',
    };
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primaryTextColor = isDark ? Colors.white : Colors.black;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          l10n.t('request_management_title'),
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: primaryTextColor,
          ),
        ),
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withOpacity(0.1)
                  : Colors.black.withOpacity(0.05),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.arrow_back_ios_new,
              size: 16,
              color: primaryTextColor,
            ),
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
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
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                _buildHeaderFilters(l10n, isDark),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView(
                    children: _filteredRequests()
                        .map((r) => _buildRequestRow(r, l10n, isDark))
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderFilters(AppLocalizations l10n, bool isDark) {
    final types = [
      {'key': 'all', 'label': l10n.t('request_type_all')},
      {'key': 'address_change', 'label': l10n.t('request_type_address_change')},
      {'key': 'return', 'label': l10n.t('request_type_return')},
    ];

    final searchBgColor = isDark
        ? Colors.white.withOpacity(0.05)
        : Colors.white;
    final searchBorderColor = isDark
        ? Colors.white.withOpacity(0.1)
        : Colors.black.withOpacity(0.05);
    final searchTextColor = isDark ? Colors.white : Colors.black;
    final searchHintColor = isDark
        ? Colors.white.withOpacity(0.4)
        : Colors.black.withOpacity(0.38);
    final searchIconColor = isDark
        ? Colors.white.withOpacity(0.5)
        : Colors.black.withOpacity(0.45);

    final chipSelectedBg = isDark
        ? Colors.white.withOpacity(0.12)
        : AppTheme.primaryColor.withOpacity(0.15);
    final chipUnselectedBg = isDark
        ? Colors.white.withOpacity(0.05)
        : Colors.black.withOpacity(0.05);
    final chipSelectedBorder = isDark
        ? const Color(0xFFE91E63).withOpacity(0.4)
        : AppTheme.primaryColor;
    final chipUnselectedBorder = isDark
        ? Colors.white.withOpacity(0.1)
        : Colors.transparent;
    final chipSelectedText = isDark
        ? const Color(0xFFE91E63)
        : AppTheme.primaryColor;
    final chipUnselectedText = isDark
        ? Colors.white.withOpacity(0.8)
        : Colors.black.withOpacity(0.54);

    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: searchBgColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: searchBorderColor),
            boxShadow: isDark
                ? []
                : [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          child: TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            style: TextStyle(color: searchTextColor),
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.search, color: searchIconColor),
              hintText: l10n.t('request_search_hint'),
              hintStyle: TextStyle(color: searchHintColor),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: types.map((t) {
              final selected = _selectedType == t['key'];
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () => setState(() => _selectedType = t['key']!),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: selected ? chipSelectedBg : chipUnselectedBg,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: selected
                            ? chipSelectedBorder
                            : chipUnselectedBorder,
                      ),
                    ),
                    child: Text(
                      t['label']!,
                      style: TextStyle(
                        color: selected ? chipSelectedText : chipUnselectedText,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  List<Map<String, dynamic>> _filteredRequests() {
    final q = _searchController.text.trim().toLowerCase();
    return _requests.where((r) {
      final matchType = _selectedType == 'all' || r['type'] == _selectedType;
      final matchQuery =
          q.isEmpty ||
          r['order'].toString().toLowerCase().contains(q) ||
          r['type'].toString().toLowerCase().contains(q);
      return matchType && matchQuery;
    }).toList();
  }

  String _getTypeLabel(String type, AppLocalizations l10n) {
    if (type == 'address_change') return l10n.t('request_type_address_change');
    if (type == 'return') return l10n.t('request_type_return');
    return type;
  }

  String _getStateLabel(String state, AppLocalizations l10n) {
    if (state == 'pending') {
      return l10n.t('request_status_pending');
    }
    // For now we don't have keys for 'Approuvé'/'Refusé', but we can add them or use defaults
    if (state == 'approved') {
      return l10n.t('delivery_note_validation_validated');
    }
    if (state == 'refused') {
      return l10n.t('delivery_note_validation_refused');
    }
    return state;
  }

  Widget _buildRequestRow(
    Map<String, dynamic> r,
    AppLocalizations l10n,
    bool isDark,
  ) {
    final color = r['color'] as Color;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => _showRequestDetails(r, l10n),
        child: Container(
          margin: const EdgeInsets.only(bottom: 14),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isDark
                  ? Colors.white.withOpacity(0.1)
                  : AppTheme.surfaceColor.withOpacity(0.05),
            ),
            boxShadow: isDark
                ? []
                : [
                    BoxShadow(
                      color: AppTheme.surfaceColor.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color.withOpacity(0.25), color.withOpacity(0.08)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                ),
                child: Icon(r['icon'] as IconData, color: color),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n
                          .t('request_id_format')
                          .replaceAll('{id}', r['id'].toString()),
                      style: TextStyle(
                        color: isDark ? Colors.white : Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _getTypeLabel(r['type'], l10n),
                      style: TextStyle(
                        color: isDark
                            ? Colors.white.withOpacity(0.8)
                            : Colors.black87,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      '${l10n.t('orders')} ${r['order']}',
                      style: TextStyle(
                        color: isDark
                            ? Colors.white.withOpacity(0.6)
                            : Colors.black54,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: color.withOpacity(0.35)),
                ),
                child: Text(
                  l10n.t('todays_parcels_details_button'),
                  style: TextStyle(
                    color: color,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.chevron_right,
                color: isDark ? Colors.white.withOpacity(0.4) : Colors.black26,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showRequestDetails(Map<String, dynamic> r, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final color = r['color'] as Color;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: isDark ? null : Colors.white,
            gradient: isDark
                ? const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF12122A), Color(0xFF0E0E1D)],
                  )
                : null,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              color.withOpacity(0.25),
                              color.withOpacity(0.08),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(r['icon'] as IconData, color: color),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n
                                  .t('request_id_format')
                                  .replaceAll('{id}', r['id'].toString()),
                              style: TextStyle(
                                color: isDark
                                    ? Colors.white
                                    : Colors.black,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${l10n.t('orders')} ${r['order']}',
                              style: TextStyle(
                                color: isDark
                                    ? Colors.white.withOpacity(0.65)
                                    : Colors.black54,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: color.withOpacity(0.35)),
                        ),
                        child: Text(
                          _getTypeLabel(r['type'], l10n),
                          style: TextStyle(
                            color: isDark ? color : Colors.black,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.white.withOpacity(0.05)
                                : Colors.black.withOpacity(0.03),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isDark
                                  ? Colors.white.withOpacity(0.08)
                                  : Colors.black.withOpacity(0.05),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.t('label_type'),
                                style: TextStyle(
                                  color: isDark
                                      ? Colors.white.withOpacity(0.5)
                                      : AppTheme.surfaceColor.withOpacity(0.54),
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _getTypeLabel(r['type'], l10n),
                                style: TextStyle(
                                  color: isDark
                                      ? Colors.white
                                      : AppTheme.surfaceColor,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.white.withOpacity(0.05)
                                : Colors.black.withOpacity(0.03),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isDark
                                  ? Colors.white.withOpacity(0.08)
                                  : Colors.black.withOpacity(0.05),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.t('label_status'),
                                style: TextStyle(
                                  color: isDark
                                      ? Colors.white.withOpacity(0.5)
                                      : Colors.black54,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _getStateLabel(r['state'], l10n),
                                style: TextStyle(
                                  color: isDark ? Colors.white : Colors.black,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              r['state'] = 'approved';
                            });
                            Navigator.pop(this.context);
                            ScaffoldMessenger.of(this.context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  l10n.t('request_approved_snackbar'),
                                ),
                                backgroundColor: const Color(0xFFE91E63),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: color,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Text(l10n.t('request_approve_button')),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            setState(() {
                              r['state'] = 'refused';
                            });
                            Navigator.pop(this.context);
                            ScaffoldMessenger.of(this.context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  l10n.t('request_refused_snackbar'),
                                ),
                                backgroundColor: const Color(0xFFFF9800),
                              ),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: color),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Text(
                            l10n.t('request_refuse_button'),
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
