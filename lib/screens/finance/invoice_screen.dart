import 'package:flutter/material.dart';
import 'package:glow/theme/app_theme.dart';
import 'package:glow/l10n/app_localizations.dart';

class InvoiceScreen extends StatefulWidget {
  const InvoiceScreen({super.key});

  @override
  State<InvoiceScreen> createState() => _InvoiceScreenState();
}

class _InvoiceScreenState extends State<InvoiceScreen> {
  String _filter = 'all';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primaryTextColor = isDark ? Colors.white : Colors.black;
    final secondaryTextColor = isDark ? Colors.white70 : Colors.black54;
    final subtleTextColor = isDark ? Colors.white54 : Colors.black45;
    final invoices = [
      _Invoice(
        id: 'INV-2026-001',
        client: 'Youssef',
        total: 820.00,
        statusKey: 'invoice_paid',
        date: DateTime.now().subtract(const Duration(days: 1)),
      ),
      _Invoice(
        id: 'INV-2026-002',
        client: 'Sara',
        total: 450.50,
        statusKey: 'invoice_pending',
        date: DateTime.now().subtract(const Duration(days: 2)),
      ),
      _Invoice(
        id: 'INV-2026-003',
        client: 'Amine',
        total: 1120.90,
        statusKey: 'invoice_sent',
        date: DateTime.now().subtract(const Duration(days: 3)),
      ),
    ];

    final filtered = invoices.where((i) {
      if (_filter == 'all') return true;
      return i.statusKey == _filter;
    }).toList();

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          l10n.t('orders_fab_billing'),
          style: TextStyle(color: primaryTextColor),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.picture_as_pdf, color: primaryTextColor),
            onPressed: () {},
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.black,
        onPressed: () {},
        icon: const Icon(Icons.add),
        label: Text(l10n.t('invoice_new')),
      ),
      body: Container(
        decoration: AppTheme.appBackgroundDecoration(context),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 100, 20, 20),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: isDark
                          ? AppTheme.glassDecoration
                          : AppTheme.glassDecorationLight,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.t('invoice_total'),
                            style: TextStyle(
                              color: secondaryTextColor,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '3',
                            style: TextStyle(
                              color: primaryTextColor,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: isDark
                          ? AppTheme.glassDecoration
                          : AppTheme.glassDecorationLight,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.t('invoice_paid'),
                            style: TextStyle(
                              color: secondaryTextColor,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '1',
                            style: TextStyle(
                              color: primaryTextColor,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: isDark
                          ? AppTheme.glassDecoration
                          : AppTheme.glassDecorationLight,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.t('invoice_pending'),
                            style: TextStyle(
                              color: secondaryTextColor,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '1',
                            style: TextStyle(
                              color: primaryTextColor,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: isDark
                          ? AppTheme.glassDecoration
                          : AppTheme.glassDecorationLight,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.t('invoice_sent'),
                            style: TextStyle(
                              color: secondaryTextColor,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '1',
                            style: TextStyle(
                              color: primaryTextColor,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: AppTheme.glassDecoration,
                child: Row(
                  children: [
                    _buildFilterChip('all', l10n.t('invoice_filter_all')),
                    const SizedBox(width: 8),
                    _buildFilterChip(
                      'invoice_paid',
                      l10n.t('invoice_filter_paid'),
                    ),
                    const SizedBox(width: 8),
                    _buildFilterChip(
                      'invoice_pending',
                      l10n.t('invoice_filter_pending'),
                    ),
                    const SizedBox(width: 8),
                    _buildFilterChip(
                      'invoice_sent',
                      l10n.t('invoice_filter_sent'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: isDark
                    ? AppTheme.glassDecoration
                    : AppTheme.glassDecorationLight,
                child: Column(
                  children: filtered
                      .map(
                        (i) => Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.white.withOpacity(0.05)
                                : Colors.black.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isDark ? Colors.white10 : Colors.black12,
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      i.id,
                                      style: TextStyle(
                                        color: primaryTextColor,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${i.client} • ${i.date.day.toString().padLeft(2, '0')}/${i.date.month.toString().padLeft(2, '0')}/${i.date.year}',
                                      style: TextStyle(
                                        color: subtleTextColor,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    '${i.total.toStringAsFixed(2)} MAD',
                                    style: TextStyle(
                                      color: primaryTextColor,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: _statusColor(
                                        i.statusKey,
                                      ).withOpacity(0.15),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        color: _statusColor(i.statusKey),
                                        width: 1,
                                      ),
                                    ),
                                    child: Text(
                                      l10n.t(i.statusKey),
                                      style: TextStyle(
                                        color: _statusColor(i.statusKey),
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(width: 12),
                              Row(
                                children: [
                                  _actionIconButton(
                                    Icons.visibility,
                                    onPressed: () {},
                                  ),
                                  const SizedBox(width: 8),
                                  _actionIconButton(
                                    Icons.picture_as_pdf,
                                    onPressed: () {},
                                  ),
                                  const SizedBox(width: 8),
                                  _actionIconButton(
                                    Icons.share,
                                    onPressed: () {},
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChip(String value, String label) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primaryTextColor = isDark ? Colors.white : Colors.black;
    final selected = _filter == value;
    return ChoiceChip(
      selected: selected,
      onSelected: (_) => setState(() => _filter = value),
      label: Text(
        label,
        style: TextStyle(color: selected ? Colors.black : primaryTextColor),
      ),
      selectedColor: AppTheme.primaryColor,
      backgroundColor: isDark
          ? Colors.white.withOpacity(0.05)
          : Colors.black.withOpacity(0.05),
      shape: StadiumBorder(
        side: BorderSide(
          color: selected
              ? AppTheme.primaryColor
              : (isDark ? Colors.white10 : Colors.black.withOpacity(0.1)),
        ),
      ),
    );
  }

  Widget _actionIconButton(IconData icon, {required VoidCallback onPressed}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withOpacity(0.06)
            : Colors.black.withOpacity(0.05),
        shape: BoxShape.circle,
        border: Border.all(
          color: isDark ? Colors.white12 : Colors.black.withOpacity(0.1),
        ),
      ),
      child: IconButton(
        icon: Icon(
          icon,
          color: isDark ? Colors.white : Colors.black.withOpacity(0.87),
          size: 18,
        ),
        onPressed: onPressed,
      ),
    );
  }

  Color _statusColor(String statusKey) {
    switch (statusKey) {
      case 'invoice_paid':
        return AppTheme.successColor;
      case 'invoice_pending':
        return AppTheme.warningColor;
      case 'invoice_sent':
        return AppTheme.primaryColor;
      default:
        return Colors.white54;
    }
  }
}

class _Invoice {
  final String id;
  final String client;
  final double total;
  final String statusKey;
  final DateTime date;

  _Invoice({
    required this.id,
    required this.client,
    required this.total,
    required this.statusKey,
    required this.date,
  });
}
