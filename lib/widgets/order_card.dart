import 'package:flutter/material.dart';
import 'package:glow/models/order.dart';
import 'package:glow/l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class OrderCard extends StatelessWidget {
  final Order order;
  final VoidCallback onTap;

  const OrderCard({super.key, required this.order, required this.onTap});

  Color _getStatusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.newOrder:
        return const Color(0xFF00F0FF); // Neon Cyan
      case OrderStatus.inProgress:
        return const Color(0xFFFFB800); // Warning
      case OrderStatus.delivered:
        return const Color(0xFF00FF94); // Success
      case OrderStatus.ready:
        return Colors.white;
      case OrderStatus.cancelled:
        return const Color(0xFFFF0055); // Error
      case OrderStatus.pending:
        return const Color(0xFF2E81FF);
      case OrderStatus.distributing:
        return const Color(0xFF00BCD4);
      case OrderStatus.postponed:
        return const Color(0xFFFFC107);
      case OrderStatus.scheduled:
        return const Color(0xFF9C27B0);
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
        return const Color(0xFFFF0055);
    }
  }

  String _getStatusText(OrderStatus status, AppLocalizations l10n) {
    switch (status) {
      case OrderStatus.newOrder:
        return l10n.t('order_status_new');
      case OrderStatus.inProgress:
        return l10n.t('order_status_in_progress');
      case OrderStatus.delivered:
        return l10n.t('order_status_delivered');
      case OrderStatus.ready:
        return l10n.t('order_status_ready');
      case OrderStatus.cancelled:
        return l10n.t('order_status_cancelled');
      case OrderStatus.pending:
        return l10n.t('order_status_pending');
      case OrderStatus.distributing:
        return l10n.t('order_status_distributing');
      case OrderStatus.postponed:
        return l10n.t('order_status_postponed');
      case OrderStatus.scheduled:
        return l10n.t('order_status_scheduled');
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

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }

  Future<void> _launchNavigation(String address) async {
    final Uri launchUri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(address)}',
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final statusColor = _getStatusColor(order.status);

    // Background decoration
    final BoxDecoration cardDecoration;
    if (isDark) {
      cardDecoration = BoxDecoration(
        color: const Color(0xFF052B36), // Deep Cyan/Teal background like image
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      );
    } else {
      cardDecoration = BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      );
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: cardDecoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row: ID and Time
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '#${order.id}',
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  DateFormat.jm().format(order.time),
                  style: TextStyle(
                    color: isDark ? Colors.grey[400] : Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Customer Row: Avatar, Name, Status Badge
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.grey[800],
                  backgroundImage: const AssetImage(
                    'assets/images/logopte.jpeg',
                  ), // Placeholder
                  // If we had a user image URL, we'd use NetworkImage
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    order.customerName,
                    style: TextStyle(
                      color: isDark ? Colors.white : Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: statusColor),
                  ),
                  child: Text(
                    _getStatusText(order.status, l10n),
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Address Row
            Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  color: isDark ? Colors.grey[400] : Colors.grey[600],
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    order.address,
                    style: TextStyle(
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                      fontSize: 14,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Footer Row: Price and Actions
            Row(
              children: [
                Text(
                  '${order.amount.toStringAsFixed(2)} MAD',
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                if (order.customerPhone != null) ...[
                  _ActionButton(
                    icon: Icons.phone,
                    onTap: () => _makePhoneCall(order.customerPhone!),
                    isDark: isDark,
                  ),
                  const SizedBox(width: 12),
                ],
                _ActionButton(
                  icon: Icons.map,
                  onTap: () => _launchNavigation(order.address),
                  isDark: isDark,
                ),
                const SizedBox(width: 12),
                Icon(
                  Icons.arrow_forward,
                  color: isDark ? Colors.white : Colors.black,
                  size: 24,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool isDark;

  const _ActionButton({
    required this.icon,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: isDark ? Colors.white.withOpacity(0.2) : Colors.grey[300]!,
          ),
          color: isDark ? Colors.white.withOpacity(0.05) : Colors.transparent,
        ),
        child: Icon(
          icon,
          color: isDark ? Colors.grey[300] : Colors.grey[700],
          size: 20,
        ),
      ),
    );
  }
}
