import 'package:flutter/material.dart';
import 'package:glow/models/order.dart';
import 'package:glow/theme/app_theme.dart';
import 'package:glow/screens/delivery/delivery_confirmation_screen.dart';

import 'package:intl/intl.dart';
import 'package:glow/l10n/app_localizations.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class OrderDetailsScreen extends StatefulWidget {
  final Order order;

  const OrderDetailsScreen({super.key, required this.order});

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _ActivityEntry {
  final String title;
  final String subtitle;
  final Color color;
  final bool completed;
  final DateTime date;
  final IconData icon;
  final String kind; // call, whatsapp, navigation, status, system
  _ActivityEntry({
    required this.title,
    required this.subtitle,
    required this.color,
    required this.completed,
    required this.date,
    required this.icon,
    required this.kind,
  });
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  late Order _currentOrder;
  final List<_ActivityEntry> _activity = [];
  int _selectedActivityTabIndex = 0;
  List<String> _activityTabs = [];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final l10n = AppLocalizations.of(context);
    _activityTabs = [
      l10n.t('order_activity_all'),
      l10n.t('order_activity_calls'),
      l10n.t('order_activity_whatsapp'),
      l10n.t('order_activity_navigation'),
      l10n.t('order_activity_status'),
    ];
  }

  @override
  void initState() {
    super.initState();
    _currentOrder = widget.order;
    _seedInitialActivity();
  }

  void _updateStatus(OrderStatus newStatus, {DateTime? date}) {
    setState(() {
      _currentOrder = Order(
        id: _currentOrder.id,
        customerName: _currentOrder.customerName,
        address: _currentOrder.address,
        amount: _currentOrder.amount,
        status: newStatus,
        time: date ?? _currentOrder.time,
        customerPhone: _currentOrder.customerPhone,
        vendorName: _currentOrder.vendorName,
        vendorPhone: _currentOrder.vendorPhone,
        vendorAddress: _currentOrder.vendorAddress,
        productName: _currentOrder.productName,
      );
    });
    final l10n = AppLocalizations.of(context);
    _logAction(
      '${l10n.t('orders_filter_status_label')}: ${_getStatusLabel(newStatus)}${date != null ? ' (${DateFormat('dd/MM/yyyy').format(date)})' : ''}',
      _getStatusColor(newStatus),
      _statusIcon(newStatus),
      'status',
    );
  }

  void _seedInitialActivity() {
    _activity.clear();
    _activity.add(
      _ActivityEntry(
        title: 'Commande créée',
        subtitle:
            'Par: Système\n${DateFormat('dd/MM/yyyy - HH:mm').format(_currentOrder.time)}',
        color: Colors.white,
        completed: true,
        date: _currentOrder.time,
        icon: Icons.receipt_long_outlined,
        kind: 'system',
      ),
    );
    if (_currentOrder.status == OrderStatus.inProgress ||
        _currentOrder.status == OrderStatus.delivered) {
      _activity.insert(
        0,
        _ActivityEntry(
          title: 'En cours de livraison',
          subtitle:
              'Par: Mandoub\n${DateFormat('dd/MM/yyyy - HH:mm').format(DateTime.now().subtract(const Duration(hours: 1)))}',
          color: AppTheme.warningColor,
          completed: true,
          date: DateTime.now().subtract(const Duration(hours: 1)),
          icon: Icons.local_shipping_outlined,
          kind: 'status',
        ),
      );
    }
    if (_currentOrder.status == OrderStatus.delivered) {
      _activity.insert(
        0,
        _ActivityEntry(
          title: 'Livré',
          subtitle:
              'Par: Mandoub\n${DateFormat('dd/MM/yyyy - HH:mm').format(DateTime.now())}',
          color: AppTheme.successColor,
          completed: true,
          date: DateTime.now(),
          icon: Icons.check_circle,
          kind: 'status',
        ),
      );
    }
  }

  void _logAction(String title, Color color, IconData icon, String kind) {
    final entry = _ActivityEntry(
      title: title,
      subtitle:
          'Par: Vous\n${DateFormat('dd/MM/yyyy - HH:mm').format(DateTime.now())}',
      color: color,
      completed: true,
      date: DateTime.now(),
      icon: icon,
      kind: kind,
    );
    setState(() {
      _activity.insert(0, entry);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$title enregistré dans l’historique')),
    );
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber.replaceAll(' ', ''),
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Impossible de passer l\'appel')),
        );
      }
    }
  }

  Widget _buildActivityFilters() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final selectedTextColor = isDark ? Colors.white : Colors.black;
    final unselectedTextColor = isDark ? Colors.white70 : Colors.black54;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(_activityTabs.length, (i) {
          final selected = i == _selectedActivityTabIndex;
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedActivityTabIndex = i;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              margin: EdgeInsets.only(
                right: i == _activityTabs.length - 1 ? 0 : 8,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: selected
                    ? const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppTheme.primaryColor,
                          AppTheme.secondaryColor,
                        ],
                      )
                    : null,
                color: selected ? null : Colors.white.withOpacity(0.06),
                boxShadow: selected
                    ? [
                        BoxShadow(
                          color: AppTheme.primaryColor.withOpacity(0.35),
                          blurRadius: 12,
                          spreadRadius: 2,
                        ),
                      ]
                    : [],
              ),
              child: Container(
                margin: const EdgeInsets.all(2),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  color: selected
                      ? (isDark
                            ? AppTheme.surfaceColor.withOpacity(0.35)
                            : Colors.black.withOpacity(0.05))
                      : Colors.transparent,
                  border: Border.all(
                    color: selected
                        ? (isDark
                              ? Colors.white.withOpacity(0.12)
                              : Colors.black.withOpacity(0.1))
                        : Colors.transparent,
                  ),
                ),
                child: Text(
                  _activityTabs[i],
                  style: TextStyle(
                    color: selected ? selectedTextColor : unselectedTextColor,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.normal,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  List<_ActivityEntry> _filteredActivity() {
    switch (_selectedActivityTabIndex) {
      case 0:
        return _activity;
      case 1:
        return _activity.where((e) => e.kind == 'call').toList();
      case 2:
        return _activity.where((e) => e.kind == 'whatsapp').toList();
      case 3:
        return _activity.where((e) => e.kind == 'navigation').toList();
      case 4:
        return _activity.where((e) => e.kind == 'status').toList();
      default:
        return _activity;
    }
  }

  Widget _buildActivityTimeline() {
    final items = _filteredActivity();
    return ListView.builder(
      itemCount: items.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final item = items[index];
        final isLast = index == items.length - 1;

        String titleKey;
        switch (item.title) {
          case 'Commande créée':
            titleKey = 'order_activity_created';
            break;
          case 'En cours de livraison':
            titleKey = 'order_activity_out_for_delivery';
            break;
          case 'Livré':
            titleKey = 'order_activity_delivered';
            break;
          default:
            titleKey = '';
        }

        final l10n = AppLocalizations.of(context);
        final displayTitle = titleKey.isNotEmpty
            ? l10n.t(titleKey)
            : item.title;

        final displayItem = _ActivityEntry(
          title: displayTitle,
          subtitle: item.subtitle,
          color: item.color,
          completed: item.completed,
          date: item.date,
          icon: item.icon,
          kind: item.kind,
        );

        return _timelineTile(displayItem, isLast);
      },
    );
  }

  Widget _timelineTile(_ActivityEntry item, bool isLast) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final subtitleColor = isDark ? Colors.white70 : Colors.black54;
    final tileBorderColor = isDark
        ? Colors.white.withOpacity(0.08)
        : Colors.black.withOpacity(0.08);
    final tileGradientColors = isDark
        ? [Colors.white12, Colors.white10]
        : [Colors.black.withOpacity(0.05), Colors.black.withOpacity(0.02)];
    final timePillColor = isDark
        ? Colors.black.withOpacity(0.4)
        : Colors.white.withOpacity(0.6);
    final timePillTextColor = isDark ? Colors.white70 : Colors.black87;
    final timePillBorderColor = isDark ? Colors.white24 : Colors.black12;

    // Adjust color for light mode visibility
    final effectiveItemColor = (!isDark && item.color == Colors.white)
        ? Colors.black
        : item.color;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      effectiveItemColor,
                      effectiveItemColor.withOpacity(0.5),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: effectiveItemColor.withOpacity(0.35),
                      blurRadius: 10,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: Icon(item.icon, color: Colors.white, size: 14),
              ),
              if (!isLast)
                Container(
                  width: 2,
                  height: 40,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        effectiveItemColor.withOpacity(0.3),
                        Colors.white10,
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: tileBorderColor),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: tileGradientColors,
                ),
                boxShadow: [
                  BoxShadow(
                    color: effectiveItemColor.withOpacity(0.12),
                    blurRadius: 12,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.title,
                          style: TextStyle(
                            color: isDark ? item.color : Colors.black,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: timePillColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: timePillBorderColor),
                        ),
                        child: Text(
                          DateFormat('HH:mm').format(item.date),
                          style: TextStyle(
                            color: timePillTextColor,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item.subtitle,
                    style: TextStyle(
                      color: subtitleColor,
                      height: 1.5,
                      fontSize: 13,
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primaryTextColor = isDark ? Colors.white : Colors.black;
    final subtleTextColor = isDark ? Colors.white54 : Colors.black45;
    final glassDecoration = isDark
        ? AppTheme.glassDecoration
        : AppTheme.glassDecorationLight;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: primaryTextColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          children: [
            Text(
              l10n.t('order_details_title'),
              style: TextStyle(color: primaryTextColor, fontSize: 16),
            ),
            Text(
              _currentOrder.id,
              style: TextStyle(color: subtleTextColor, fontSize: 14),
            ),
          ],
        ),
      ),
      body: Container(
        decoration: AppTheme.appBackgroundDecoration(context),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 100, 20, 20),
          child: Column(
            children: [
              // Customer Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: glassDecoration,
                child: Column(
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 25,
                          backgroundColor: Colors.grey,
                          child: Icon(Icons.person, color: Colors.white),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            _currentOrder.customerName,
                            style: TextStyle(
                              color: primaryTextColor,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: _getStatusColor(
                                  _currentOrder.status,
                                ).withOpacity(0.2),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: _getStatusColor(
                                    _currentOrder.status,
                                  ).withOpacity(0.5),
                                  width: 1,
                                ),
                              ),
                              child: PopupMenuButton<OrderStatus>(
                                enabled:
                                    _currentOrder.status !=
                                    OrderStatus.delivered,
                                offset: const Offset(0, 30),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                color: isDark
                                    ? const Color(0xFF1E1E2C)
                                    : Colors.white,
                                onSelected: (status) async {
                                  if (status == OrderStatus.scheduled ||
                                      status == OrderStatus.postponed) {
                                    final DateTime? picked =
                                        await showDatePicker(
                                          context: context,
                                          initialDate: DateTime.now(),
                                          firstDate: DateTime.now(),
                                          lastDate: DateTime(2101),
                                        );
                                    if (picked != null) {
                                      _updateStatus(status, date: picked);
                                    }
                                  } else {
                                    _updateStatus(status);
                                    if (status == OrderStatus.delivered ||
                                        status == OrderStatus.cancelled ||
                                        status == OrderStatus.followUp ||
                                        status == OrderStatus.outOfZone ||
                                        status == OrderStatus.unreachable ||
                                        status == OrderStatus.noAnswer) {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              DeliveryConfirmationScreen(
                                                order: _currentOrder,
                                              ),
                                        ),
                                      );
                                    }
                                  }
                                },
                                itemBuilder: (context) =>
                                    OrderStatus.values.map((status) {
                                      return PopupMenuItem<OrderStatus>(
                                        value: status,
                                        child: Row(
                                          children: [
                                            Icon(
                                              _statusIcon(status),
                                              color: _getStatusColor(status),
                                              size: 18,
                                            ),
                                            const SizedBox(width: 8),
                                            Text(
                                              _getStatusLabel(status),
                                              style: TextStyle(
                                                color: isDark
                                                    ? Colors.white
                                                    : Colors.black,
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  child: Text(
                                    _getStatusLabel(_currentOrder.status),
                                    style: TextStyle(
                                      color: isDark
                                          ? _getStatusColor(
                                              _currentOrder.status,
                                            )
                                          : Colors.black,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            if (_currentOrder.status == OrderStatus.scheduled ||
                                _currentOrder.status == OrderStatus.postponed)
                              Container(
                                margin: const EdgeInsets.only(top: 4),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  DateFormat(
                                    'dd/MM/yyyy',
                                  ).format(_currentOrder.time),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildActionButton(
                          Icons.phone,
                          l10n.t('order_details_actions_call'),
                          isDark
                              ? AppTheme.primaryColor
                              : const Color(0xFF007AFF),
                          onPressed: () {
                            if (_currentOrder.customerPhone != null &&
                                _currentOrder.customerPhone!.isNotEmpty) {
                              _makePhoneCall(_currentOrder.customerPhone!);
                              _logAction(
                                'Appel téléphonique',
                                isDark
                                    ? AppTheme.primaryColor
                                    : const Color(0xFF007AFF),
                                Icons.phone,
                                'call',
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Numéro de téléphone non disponible',
                                  ),
                                ),
                              );
                            }
                          },
                        ),
                        _buildActionButton(
                          FontAwesomeIcons.whatsapp,
                          l10n.t('order_details_actions_whatsapp'),
                          isDark
                              ? AppTheme.successColor
                              : const Color(0xFF25D366),
                          onPressed: () {
                            if (_currentOrder.customerPhone != null &&
                                _currentOrder.customerPhone!.isNotEmpty) {
                              _openWhatsApp(_currentOrder.customerPhone!);
                              _logAction(
                                'Message WhatsApp',
                                isDark
                                    ? AppTheme.successColor
                                    : const Color(0xFF25D366),
                                FontAwesomeIcons.whatsapp,
                                'whatsapp',
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Numéro de téléphone non disponible',
                                  ),
                                ),
                              );
                            }
                          },
                        ),
                        _buildActionButton(
                          FontAwesomeIcons.diamondTurnRight,
                          l10n.t('order_details_actions_navigate'),
                          isDark
                              ? AppTheme.secondaryColor
                              : const Color(0xFF651FFF),
                          onPressed: () {
                            if (_currentOrder.address.isNotEmpty) {
                              _launchNavigation(_currentOrder.address);
                              _logAction(
                                'Navigation démarrée',
                                isDark
                                    ? AppTheme.secondaryColor
                                    : const Color(0xFF651FFF),
                                FontAwesomeIcons.diamondTurnRight,
                                'navigation',
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Adresse non disponible'),
                                ),
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Order Details
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: glassDecoration,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.t('order_details_title'),
                      style: TextStyle(
                        color: primaryTextColor,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _detailRow(
                      l10n.t('order_details_customer_id'),
                      _currentOrder.id,
                    ),
                    _detailRow(
                      l10n.t('order_details_product'),
                      _currentOrder.productName ?? '—',
                    ),
                    _detailRow(
                      l10n.t('order_details_field_amount'),
                      '${_currentOrder.amount.toStringAsFixed(2)} ${l10n.t('common_currency')}',
                    ),
                    _detailRow(
                      l10n.t('order_details_customer_address'),
                      _currentOrder.address,
                    ),
                    _detailRow(
                      l10n.t('order_details_customer_phone'),
                      _currentOrder.customerPhone ?? '—',
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Information Vendeur',
                      style: TextStyle(
                        color: primaryTextColor,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _detailRow('Vendeur', _currentOrder.vendorName ?? '—'),
                    _detailRow(
                      'Tél. Vendeur',
                      _currentOrder.vendorPhone ?? '—',
                      trailing: _currentOrder.vendorPhone != null
                          ? InkWell(
                              onTap: () =>
                                  _makePhoneCall(_currentOrder.vendorPhone!),
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? AppTheme.primaryColor.withOpacity(0.2)
                                      : const Color(
                                          0xFF007AFF,
                                        ).withOpacity(0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.phone,
                                  size: 16,
                                  color: isDark
                                      ? AppTheme.primaryColor
                                      : const Color(0xFF007AFF),
                                ),
                              ),
                            )
                          : null,
                    ),
                    _detailRow(
                      'Adresse Vendeur',
                      _currentOrder.vendorAddress ?? '—',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Activity History
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: isDark
                    ? AppTheme.glassDecoration
                    : AppTheme.glassDecorationLight,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.t('order_details_activity_history'),
                      style: TextStyle(
                        color: primaryTextColor,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildActivityFilters(),
                    const SizedBox(height: 16),
                    _buildActivityTimeline(),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              _buildBottomActions(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomActions(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (_currentOrder.status == OrderStatus.delivered) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        if (_currentOrder.status == OrderStatus.pending ||
            _currentOrder.status == OrderStatus.newOrder)
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => _updateStatus(OrderStatus.inProgress),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.warningColor,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                l10n.t('order_details_confirm_delivery'),
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

        if (_currentOrder.status == OrderStatus.inProgress)
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DeliveryConfirmationScreen(order: _currentOrder),
                  ),
                ).then((_) {
                  // Simulate delivery completion for now
                  // _updateStatus(OrderStatus.delivered);
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                l10n.t('order_details_confirm_delivery'),
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Color _getStatusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.delivered:
        return AppTheme.successColor;
      case OrderStatus.cancelled:
        return AppTheme.errorColor;
      case OrderStatus.inProgress:
      case OrderStatus.distributing:
        return AppTheme.warningColor;
      case OrderStatus.pending:
      case OrderStatus.newOrder:
      case OrderStatus.ready:
      case OrderStatus.postponed:
      case OrderStatus.scheduled:
        return const Color(0xFF2E81FF);
      case OrderStatus.interested:
        return const Color(0xFF009688);
      case OrderStatus.addressChange:
        return const Color(0xFFFF5722);
      case OrderStatus.followUp:
        return Colors.blueGrey;
      case OrderStatus.doubleOrder:
        return Colors.grey;
      case OrderStatus.damaged:
        return const Color(0xFFD32F2F);
      case OrderStatus.wrongLocation:
        return const Color(0xFFFF5722);
      case OrderStatus.outOfZone:
        return Colors.purple;
      case OrderStatus.unreachable:
        return Colors.amber;
      case OrderStatus.noAnswer:
        return Colors.orange;
      case OrderStatus.returned:
        return const Color(0xFFE53935);
      case OrderStatus.refused:
        return AppTheme.errorColor;
    }
  }

  String _getStatusLabel(OrderStatus status) {
    final l10n = AppLocalizations.of(context);
    switch (status) {
      case OrderStatus.delivered:
        return l10n.t('order_status_delivered');
      case OrderStatus.cancelled:
        return l10n.t('order_status_cancelled');
      case OrderStatus.inProgress:
        return l10n.t('order_status_in_progress');
      case OrderStatus.distributing:
        return l10n.t('order_status_distributing');
      case OrderStatus.postponed:
        return l10n.t('order_status_postponed');
      case OrderStatus.scheduled:
        return l10n.t('order_status_scheduled');
      case OrderStatus.pending:
        return l10n.t('order_status_pending');
      case OrderStatus.newOrder:
        return l10n.t('order_status_new');
      case OrderStatus.ready:
        return l10n.t('order_status_ready');
      case OrderStatus.interested:
        return l10n.t('stats_label_interested');
      case OrderStatus.addressChange:
        return l10n.t('stats_label_address_change');
      case OrderStatus.followUp:
        return l10n.t('order_status_follow_up');
      case OrderStatus.doubleOrder:
        return l10n.t('order_status_double_order');
      case OrderStatus.damaged:
        return l10n.t('order_status_damaged');
      case OrderStatus.wrongLocation:
        return l10n.t('order_status_wrong_location');
      case OrderStatus.outOfZone:
        return l10n.t('order_status_out_of_zone');
      case OrderStatus.unreachable:
        return l10n.t('order_status_unreachable');
      case OrderStatus.noAnswer:
        return l10n.t('order_status_no_answer');
      case OrderStatus.returned:
        return l10n.t('order_status_returned');
      case OrderStatus.refused:
        return l10n.t('order_status_refused');
    }
  }

  IconData _statusIcon(OrderStatus status) {
    switch (status) {
      case OrderStatus.delivered:
        return Icons.check_circle;
      case OrderStatus.cancelled:
        return Icons.cancel;
      case OrderStatus.inProgress:
        return Icons.local_shipping_outlined;
      case OrderStatus.distributing:
        return Icons.delivery_dining;
      case OrderStatus.postponed:
        return Icons.timelapse;
      case OrderStatus.scheduled:
        return Icons.calendar_month;
      case OrderStatus.pending:
      case OrderStatus.newOrder:
      case OrderStatus.ready:
        return Icons.hourglass_bottom;
      case OrderStatus.interested:
        return Icons.thumb_up_alt_outlined;
      case OrderStatus.addressChange:
        return Icons.edit_location_alt_outlined;
      case OrderStatus.followUp:
        return Icons.assignment_ind;
      case OrderStatus.doubleOrder:
        return Icons.copy;
      case OrderStatus.damaged:
        return Icons.broken_image;
      case OrderStatus.wrongLocation:
        return Icons.wrong_location;
      case OrderStatus.outOfZone:
        return Icons.location_off;
      case OrderStatus.unreachable:
        return Icons.phonelink_erase;
      case OrderStatus.noAnswer:
        return Icons.phone_missed;
      case OrderStatus.returned:
        return Icons.assignment_return;
      case OrderStatus.refused:
        return Icons.block;
    }
  }

  Widget _buildActionButton(
    IconData icon,
    String label,
    Color color, {
    VoidCallback? onPressed,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final labelColor = isDark ? Colors.white70 : Colors.black54;
    return InkWell(
      borderRadius: BorderRadius.circular(30),
      onTap: onPressed,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [color, color.withOpacity(0.7)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.4),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(height: 8),
          Text(label, style: TextStyle(color: labelColor, fontSize: 12)),
        ],
      ),
    );
  }

  Future<void> _openWhatsApp(String phoneNumber) async {
    // Remove any non-digit characters from the phone number
    final cleanNumber = phoneNumber.replaceAll(RegExp(r'[^\d]'), '');
    final Uri launchUri = Uri.parse('https://wa.me/$cleanNumber');
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _launchNavigation(String address) async {
    final Uri launchUri = Uri.parse(
      'google.navigation:q=${Uri.encodeComponent(address)}',
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri, mode: LaunchMode.externalApplication);
    } else {
      // Fallback to web map
      final Uri webUri = Uri.parse(
        'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(address)}',
      );
      if (await canLaunchUrl(webUri)) {
        await launchUrl(webUri, mode: LaunchMode.externalApplication);
      }
    }
  }

  Widget _detailRow(String label, String value, {Widget? trailing}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 110,
            child: Builder(
              builder: (context) {
                final theme = Theme.of(context);
                final isDark = theme.brightness == Brightness.dark;
                final labelColor = isDark ? Colors.white60 : Colors.black54;
                return Text(
                  label,
                  style: TextStyle(
                    color: labelColor,
                    fontWeight: FontWeight.w600,
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: Builder(
              builder: (context) {
                final theme = Theme.of(context);
                final isDark = theme.brightness == Brightness.dark;
                final valueColor = isDark ? Colors.white : Colors.black;
                return Text(
                  value,
                  style: TextStyle(color: valueColor, fontSize: 14),
                );
              },
            ),
          ),
          if (trailing != null) trailing,
        ],
      ),
    );
  }
}
