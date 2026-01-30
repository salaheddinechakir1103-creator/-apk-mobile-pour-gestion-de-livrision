import 'package:flutter/material.dart';
import 'package:glow/l10n/app_localizations.dart';

class DeliveryGuideScreen extends StatelessWidget {
  const DeliveryGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          l10n.t('delivery_help_guide_title'),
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
            padding: const EdgeInsets.all(20),
            children: [
              _buildStepCard(
                context,
                '1',
                l10n.t('delivery_help_guide_step1_title'),
                l10n.t('delivery_help_guide_step1_desc'),
                Icons.login_rounded,
                Colors.blue,
              ),
              _buildConnector(context),
              _buildStepCard(
                context,
                '2',
                l10n.t('delivery_help_guide_step2_title'),
                l10n.t('delivery_help_guide_step2_desc'),
                Icons.qr_code_scanner_rounded,
                Colors.orange,
              ),
              _buildConnector(context),
              _buildStepCard(
                context,
                '3',
                l10n.t('delivery_help_guide_step3_title'),
                l10n.t('delivery_help_guide_step3_desc'),
                Icons.local_shipping_rounded,
                Colors.green,
              ),
              _buildConnector(context),
              _buildStepCard(
                context,
                '4',
                l10n.t('delivery_help_guide_step4_title'),
                l10n.t('delivery_help_guide_step4_desc'),
                Icons.check_circle_outline_rounded,
                Colors.purple,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepCard(
    BuildContext context,
    String stepNumber,
    String title,
    String description,
    IconData icon,
    Color color,
  ) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withOpacity(0.05)
            : Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark
              ? Colors.white.withOpacity(0.1)
              : Colors.white.withOpacity(0.5),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.2 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Center(child: Icon(icon, color: color, size: 24)),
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
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: isDark ? Colors.grey[400] : Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Text(
            '#$stepNumber',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: isDark
                  ? Colors.white.withOpacity(0.1)
                  : Colors.black.withOpacity(0.05),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConnector(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      height: 30,
      width: 2,
      margin: const EdgeInsets.only(
        left: 45,
      ), // Center align with the icon circle (20 padding + 25 half width)
      decoration: BoxDecoration(
        border: Border(
          left: BorderSide(
            color: isDark
                ? Colors.white.withOpacity(0.1)
                : Colors.black.withOpacity(0.1),
            width: 2,
            style: BorderStyle.solid,
          ),
        ),
      ),
    );
  }
}
