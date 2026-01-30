import 'package:flutter/material.dart';
import 'package:glow/l10n/app_localizations.dart';
import 'package:glow/screens/delivery/help/delivery_guide_screen.dart';
import 'package:glow/screens/delivery/help/delivery_procedures_screen.dart';
import 'package:glow/screens/delivery/help/delivery_faq_screen.dart';
import 'package:glow/screens/delivery/help/delivery_report_screen.dart';

class DeliveryHelpScreen extends StatelessWidget {
  const DeliveryHelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          l10n.t('delivery_help_title'),
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: isDark ? Colors.white : Colors.black),
      ),
      body: Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF0F172A) : const Color(0xFFF1F5F9),
          image: !isDark
              ? const DecorationImage(
                  image: AssetImage('assets/images/light_bg.jpeg'),
                  fit: BoxFit.cover,
                )
              : null,
          gradient: isDark
              ? const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
                )
              : null,
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            children: [
              _buildHelpCard(
                context,
                l10n.t('delivery_help_guide_title'),
                l10n.t('delivery_help_guide_subtitle'),
                Icons.menu_book_rounded,
                const Color(0xFF3B82F6), // Blue
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DeliveryGuideScreen(),
                  ),
                ),
              ),
              _buildHelpCard(
                context,
                l10n.t('delivery_help_procedures_title'),
                l10n.t('delivery_help_procedures_subtitle'),
                Icons.format_list_bulleted_rounded,
                const Color(0xFF10B981), // Emerald
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DeliveryProceduresScreen(),
                  ),
                ),
              ),
              _buildHelpCard(
                context,
                l10n.t('delivery_help_faq_title'),
                l10n.t('delivery_help_faq_subtitle'),
                Icons.help_outline_rounded,
                const Color(0xFFF59E0B), // Amber
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DeliveryFAQScreen(),
                  ),
                ),
              ),
              _buildHelpCard(
                context,
                l10n.t('delivery_help_report_title'),
                l10n.t('delivery_help_report_subtitle'),
                Icons.report_problem_rounded,
                const Color(0xFFEF4444), // Red
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DeliveryReportScreen(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHelpCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color accentColor,
    VoidCallback onTap,
  ) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withOpacity(0.05)
            : Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark
              ? Colors.white.withOpacity(0.1)
              : Colors.white.withOpacity(0.5),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.2 : 0.05),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: accentColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(icon, color: accentColor, size: 26),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                          fontSize: 17,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        subtitle,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: isDark ? Colors.grey[400] : Colors.grey[600],
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.white.withOpacity(0.05)
                        : Colors.grey.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: isDark ? Colors.grey[400] : Colors.grey[500],
                    size: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
