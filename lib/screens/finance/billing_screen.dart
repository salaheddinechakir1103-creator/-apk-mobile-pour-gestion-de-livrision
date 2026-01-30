import 'package:flutter/material.dart';
import 'package:glow/theme/app_theme.dart';
import 'package:glow/widgets/custom_date_range_picker.dart';
import 'package:intl/intl.dart';
import 'package:glow/l10n/app_localizations.dart';

class BillingScreen extends StatefulWidget {
  const BillingScreen({super.key});

  @override
  State<BillingScreen> createState() => _BillingScreenState();
}

class _BillingScreenState extends State<BillingScreen> {
  DateTimeRange? _selectedRange;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  final List<_Invoice> _invoices = [
    _Invoice(
      id: 'FL-4902653178',
      status: 'invoice_unpaid',
      amount: 19627.0,
      parcels: 73,
      date: DateTime(2025, 12, 24, 9, 53),
    ),
    _Invoice(
      id: 'FL-6427850139',
      status: 'invoice_unpaid',
      amount: 14962.0,
      parcels: 52,
      date: DateTime(2025, 12, 22, 8, 21),
    ),
    _Invoice(
      id: 'FL-6081935274',
      status: 'invoice_unpaid',
      amount: 14410.0,
      parcels: 54,
      date: DateTime(2025, 12, 19, 10, 08),
    ),
    _Invoice(
      id: 'FL-7624519830',
      status: 'invoice_unpaid',
      amount: 18061.0,
      parcels: 63,
      date: DateTime(2025, 12, 17, 10, 35),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primaryTextColor = isDark ? Colors.white : Colors.black;

    final filteredInvoices = _invoices.where((invoice) {
      if (_searchQuery.isNotEmpty) {
        final query = _searchQuery.toLowerCase();
        final matchesId = invoice.id.toLowerCase().contains(query);
        final matchesAmount = invoice.amount.toString().contains(query);
        if (!matchesId && !matchesAmount) return false;
      }

      if (_selectedRange == null) return true;
      return invoice.date.isAfter(
            _selectedRange!.start.subtract(const Duration(days: 1)),
          ) &&
          invoice.date.isBefore(
            _selectedRange!.end.add(const Duration(days: 1)),
          );
    }).toList();

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          l10n.t('billing_screen_title'),
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color: primaryTextColor,
          ),
        ),
        centerTitle: true,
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
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withOpacity(0.1)
                  : Colors.black.withOpacity(0.05),
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
      body: Container(
        decoration: AppTheme.appBackgroundDecoration(context),
        child: Column(
          children: [
            const SizedBox(height: 100),
            // Date Range Picker
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _buildFilterBar(),
            ),
            const SizedBox(height: 20),
            // Invoice List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                itemCount: filteredInvoices.length,
                itemBuilder: (context, index) {
                  final invoice = filteredInvoices[index];
                  return _buildInvoiceCard(invoice);
                },
              ),
            ),
          ],
        ),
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

  Widget _buildFilterBar() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final backgroundColor = isDark
        ? Colors.white.withOpacity(0.05)
        : Colors.black.withOpacity(0.03);
    final borderColor = isDark
        ? Colors.white.withOpacity(0.1)
        : Colors.black.withOpacity(0.08);
    final iconColor = isDark ? Colors.white54 : Colors.black45;
    final hintColor = isDark ? Colors.white38 : Colors.black38;

    final range = _selectedRange;
    final dateFmt = DateFormat('dd-MM-yyyy');
    final startText = range == null
        ? 'jj-mm-aaaa'
        : dateFmt.format(range.start);
    final endText = range == null ? 'jj-mm-aaaa' : dateFmt.format(range.end);

    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          Icon(Icons.search, color: iconColor, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Recherch...',
                hintStyle: TextStyle(color: hintColor, fontSize: 14),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black,
                fontSize: 14,
              ),
            ),
          ),
          Container(
            width: 1,
            height: 24,
            color: isDark ? Colors.white24 : Colors.black12,
            margin: const EdgeInsets.symmetric(horizontal: 8),
          ),
          InkWell(
            onTap: () => _selectDateRange(context),
            borderRadius: BorderRadius.circular(8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildDateBox(startText, isDark),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4),
                  child: Icon(
                    Icons.arrow_forward,
                    size: 12,
                    color: Colors.grey,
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
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.calendar_today_outlined,
            color: isDark ? Colors.white38 : Colors.black54,
            size: 12,
          ),
          const SizedBox(width: 6),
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

  Widget _buildInvoiceCard(_Invoice invoice) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final cardBackground = isDark
        ? Colors.white.withOpacity(0.05)
        : Colors.white;
    final borderColor = isDark
        ? Colors.white.withOpacity(0.05)
        : Colors.black.withOpacity(0.05);
    final textColor = isDark ? Colors.white : Colors.black;
    final hintColor = isDark ? Colors.white.withOpacity(0.6) : Colors.black;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardBackground,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ID
          Text(
            invoice.id,
            style: const TextStyle(
              color: Color(0xFF5E81AC), // Blue-ish similar to image
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 12),
          // Status
          Row(
            children: [
              Text(
                l10n.t('billing_status_label'),
                style: TextStyle(
                  color: hintColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                invoice.status,
                style: TextStyle(
                  color: isDark
                      ? const Color(0xFFEBCB8B)
                      : Colors.black, // Gold/Yellow
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Total
          Row(
            children: [
              const Icon(
                Icons.attach_money,
                color: Color(0xFF81A1C1),
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                l10n.t('billing_total_label'),
                style: TextStyle(color: hintColor),
              ),
              Text(
                '${invoice.amount} ${l10n.t('common_currency')}',
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Colis
          Row(
            children: [
              const Icon(
                Icons.inventory_2_outlined,
                color: Color(0xFF81A1C1),
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                l10n.t('billing_parcels_label'),
                style: TextStyle(color: hintColor),
              ),
              Text(
                '${invoice.parcels}',
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Footer: Date + Print Button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    color: hintColor,
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    DateFormat('dd/MM/yyyy HH:mm').format(invoice.date),
                    style: TextStyle(
                      color: textColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFFF9800), // Orange
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFF9800).withOpacity(0.4),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: IconButton(
                  icon: const Icon(Icons.print_outlined, color: Colors.white),
                  onPressed: () {},
                  tooltip: l10n.t('billing_print'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Invoice {
  final String id;
  final String status;
  final double amount;
  final int parcels;
  final DateTime date;

  _Invoice({
    required this.id,
    required this.status,
    required this.amount,
    required this.parcels,
    required this.date,
  });
}
