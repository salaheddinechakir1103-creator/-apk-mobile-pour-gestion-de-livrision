import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:glow/l10n/app_localizations.dart';
import 'package:glow/screens/dashboard/main_screen.dart';
import 'package:glow/theme/app_theme.dart';
import 'package:glow/widgets/custom_drawer.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  int _touchedIndexTotal = -1;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Scaffold(
      drawer: const CustomDrawer(),
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Container(
        decoration: AppTheme.appBackgroundDecoration(context),
        child: SafeArea(
          child: Column(
            children: [
              _buildAppBar(context, isDark),
              Expanded(child: _buildOperationsTab(isDark)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, bool isDark) {
    final l10n = AppLocalizations.of(context);
    final textColor = isDark ? Colors.white : Colors.black;
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Builder(
            builder: (context) => IconButton(
              icon: Icon(Icons.menu, color: textColor),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            l10n.t('statistiques'),
            style: TextStyle(
              color: textColor,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOperationsTab(bool isDark) {
    final l10n = AppLocalizations.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildSectionTitle(l10n.t('stats_section_orders_state'), isDark),
          const SizedBox(height: 12),
          _buildOrdersStatusChart(isDark),
          const SizedBox(height: 20),
          _buildDeliveryPerformanceCard(isDark),
          const SizedBox(height: 24),
          _buildOperationsDetailGrid(isDark),
        ],
      ),
    );
  }

  Widget _buildOperationsDetailGrid(bool isDark) {
    final l10n = AppLocalizations.of(context);
    final sectionTitleColor = isDark ? Colors.white70 : Colors.black54;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(l10n.t('stats_section_global_stats'), isDark),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _buildOpsStatCard(
              label: l10n.t('stats_label_total'),
              value: '1851',
              borderColor: isDark ? Colors.white : Colors.black,
              percentage: '100% ${l10n.t('stats_unit_parcels')}',
              isDark: isDark,
            ),
            _buildOpsStatCard(
              label: l10n.t('stats_label_delivered'),
              value: '1494',
              borderColor: AppTheme.successColor,
              percentage: '81% ${l10n.t('stats_unit_parcels')}',
              isDark: isDark,
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          l10n.t('stats_section_preparation_shipping'),
          style: TextStyle(
            color: sectionTitleColor,
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _buildOpsStatCard(
              label: l10n.t('stats_label_added'),
              value: '0',
              borderColor: Colors.blueGrey,
              isDark: isDark,
            ),
            _buildOpsStatCard(
              label: l10n.t('stats_label_picked_up'),
              value: '0',
              borderColor: Colors.orange,
              isDark: isDark,
            ),
            _buildOpsStatCard(
              label: l10n.t('stats_label_received'),
              value: '0',
              borderColor: Colors.green,
              isDark: isDark,
            ),
            _buildOpsStatCard(
              label: l10n.t('stats_label_ready_to_ship'),
              value: '0',
              borderColor: Colors.amber,
              isDark: isDark,
            ),
            _buildOpsStatCard(
              label: l10n.t('stats_label_shipped'),
              value: '0',
              borderColor: Colors.indigo,
              isDark: isDark,
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          l10n.t('stats_section_in_delivery'),
          style: TextStyle(
            color: sectionTitleColor,
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _buildOpsStatCard(
              label: l10n.t('stats_label_received_by_driver'),
              value: '0',
              borderColor: Colors.lightBlueAccent,
              isDark: isDark,
            ),
            _buildOpsStatCard(
              label: l10n.t('stats_label_wrong_destination'),
              value: '0',
              borderColor: Colors.redAccent,
              isDark: isDark,
            ),
            _buildOpsStatCard(
              label: l10n.t('stats_label_out_of_zone'),
              value: '1',
              borderColor: Colors.deepOrange,
              isDark: isDark,
            ),
            _buildOpsStatCard(
              label: l10n.t('stats_label_out_for_delivery'),
              value: '2',
              borderColor: Colors.teal,
              isDark: isDark,
            ),
            _buildOpsStatCard(
              label: l10n.t('stats_label_not_reachable'),
              value: '0',
              borderColor: Colors.purpleAccent,
              isDark: isDark,
            ),
            _buildOpsStatCard(
              label: l10n.t('stats_label_no_answer_sms'),
              value: '0',
              borderColor: Colors.deepPurple,
              isDark: isDark,
            ),
            _buildOpsStatCard(
              label: l10n.t('stats_label_address_change'),
              value: '0',
              borderColor: Colors.cyan,
              isDark: isDark,
            ),
            _buildOpsStatCard(
              label: l10n.t('stats_label_postponed'),
              value: '1',
              borderColor: Colors.lightBlue,
              isDark: isDark,
            ),
            _buildOpsStatCard(
              label: l10n.t('stats_label_interested'),
              value: '1',
              borderColor: Colors.blueAccent,
              isDark: isDark,
            ),
            _buildOpsStatCard(
              label: l10n.t('stats_label_in_delivery'),
              value: '0',
              borderColor: Colors.greenAccent,
              isDark: isDark,
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          l10n.t('stats_section_failed'),
          style: TextStyle(
            color: sectionTitleColor,
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _buildOpsStatCard(
              label: l10n.t('stats_label_cancelled'),
              value: '6',
              borderColor: AppTheme.errorColor,
              isDark: isDark,
            ),
            _buildOpsStatCard(
              label: l10n.t('stats_label_refused'),
              value: '1',
              borderColor: Colors.redAccent,
              isDark: isDark,
            ),
            _buildOpsStatCard(
              label: l10n.t('stats_label_day3_no_answer'),
              value: '0',
              borderColor: Colors.amberAccent,
              isDark: isDark,
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          l10n.t('stats_section_return'),
          style: TextStyle(
            color: sectionTitleColor,
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _buildOpsStatCard(
              label: l10n.t('stats_label_return_request'),
              value: '9',
              borderColor: Colors.orangeAccent,
              isDark: isDark,
            ),
            _buildOpsStatCard(
              label: l10n.t('stats_label_return_preparation'),
              value: '1',
              borderColor: Colors.lightGreen,
              isDark: isDark,
            ),
            _buildOpsStatCard(
              label: l10n.t('stats_label_client_return_sent'),
              value: '4',
              borderColor: Colors.green,
              isDark: isDark,
            ),
            _buildOpsStatCard(
              label: l10n.t('stats_label_client_return_received'),
              value: '290',
              borderColor: Colors.lightGreenAccent,
              percentage: '16% ${l10n.t('stats_unit_parcels')}',
              isDark: isDark,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildOpsStatCard({
    required String label,
    required String value,
    required Color borderColor,
    String? percentage,
    required bool isDark,
  }) {
    final l10n = AppLocalizations.of(context);
    final bgColor = isDark ? const Color(0xFF1E1E2C) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black;
    final subtitleColor = isDark
        ? Colors.white.withOpacity(0.9)
        : Colors.black87;
    final percentageColor = isDark
        ? Colors.white.withOpacity(0.6)
        : Colors.black54;

    return SizedBox(
      width: 150,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor.withOpacity(0.7), width: 1),
          boxShadow: isDark
              ? null
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                color: subtitleColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                color: textColor,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              percentage ?? '(0% ${l10n.t('stats_unit_parcels')})',
              style: TextStyle(color: percentageColor, fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, bool isDark) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 18,
          decoration: BoxDecoration(
            color: const Color(0xFF00F0FF),
            borderRadius: BorderRadius.circular(2),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF00F0FF).withOpacity(0.5),
                blurRadius: 6,
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  Widget _buildOrdersStatusChart(bool isDark) {
    final l10n = AppLocalizations.of(context);

    // Consolidated Data for the single donut chart
    final chartData = [
      _ChartData(
        l10n.t('order_status_delivered'), // Livrées
        40,
        const Color(0xFF00FF94), // Green
        3,
      ),
      _ChartData(
        'EN COURS DE LIVRAISON', // En cours
        30,
        const Color(0xFFFFB800), // Yellow/Orange
        2,
      ),
      _ChartData(
        'ÉCHOUÉS', // Échoués
        20,
        const Color(0xFF00F0FF), // Cyan
        4,
      ),
      _ChartData(
        'Retournées (15%)', // Retournées
        15,
        const Color(0xFFFF0055), // Pink/Red
        15,
      ),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: isDark
          ? AppTheme.glassDecoration
          : AppTheme.glassDecorationLight,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Left side: Pie Chart
          Expanded(
            flex: 1,
            child: _buildInteractiveDonut(
              data: chartData,
              touchedIndex: _touchedIndexTotal,
              isDark: isDark,
              onTouch: (index) => setState(() => _touchedIndexTotal = index),
              totalValue: 100,
            ),
          ),
          const SizedBox(width: 20),
          // Right side: Legend
          Expanded(
            flex: 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: chartData.map((item) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: _buildLegendItem(item.title, item.color, isDark),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInteractiveDonut({
    required List<_ChartData> data,
    required int touchedIndex,
    required bool isDark,
    required Function(int) onTouch,
    required int totalValue,
  }) {
    final textColor = isDark ? Colors.white : Colors.black;

    // Calculate center text
    String centerTitle = '';
    String centerValue = totalValue.toString();

    if (touchedIndex != -1 && touchedIndex < data.length) {
      centerTitle = data[touchedIndex].title
          .split('(')
          .first
          .trim(); // Simplified title
      centerValue = data[touchedIndex].value.toInt().toString();
    }

    return SizedBox(
      height: 180,
      child: Stack(
        children: [
          PieChart(
            PieChartData(
              pieTouchData: PieTouchData(
                touchCallback: (FlTouchEvent event, pieTouchResponse) {
                  if (!event.isInterestedForInteractions ||
                      pieTouchResponse == null ||
                      pieTouchResponse.touchedSection == null) {
                    if (event is FlTapUpEvent && touchedIndex != -1) {
                      onTouch(-1);
                    }
                    return;
                  }
                  onTouch(pieTouchResponse.touchedSection!.touchedSectionIndex);
                },
              ),
              borderData: FlBorderData(show: false),
              sectionsSpace: 0, // No space between sections in the new design
              centerSpaceRadius: 50,
              startDegreeOffset: -90,
              sections: List.generate(data.length, (i) {
                final isTouched = i == touchedIndex;
                final radius = isTouched ? 45.0 : 35.0;
                final item = data[i];

                return PieChartSectionData(
                  color: item.color,
                  value: item.value,
                  title: '', // No titles on the chart segments
                  radius: radius,
                );
              }),
            ),
          ),
          Center(
            child: GestureDetector(
              onTap: () {
                final targetTab =
                    (touchedIndex != -1 && touchedIndex < data.length)
                    ? data[touchedIndex].targetTabIndex
                    : 0; // Default to 'All' if Total clicked

                MainScreenState.of(
                  context,
                )?.navigateToTab(1, orderInitialTabIndex: targetTab);
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (centerTitle.isNotEmpty)
                    Text(
                      centerTitle,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: textColor.withOpacity(0.7),
                      ),
                    ),
                  Text(
                    centerValue,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: textColor,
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

  Widget _buildDeliveryPerformanceCard(bool isDark) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: isDark
          ? AppTheme.glassDecoration
          : AppTheme.glassDecorationLight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.t('statut_livraison'),
            style: TextStyle(
              color: isDark ? Colors.white : Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          _buildProgressBar(
            l10n.t('livre'),
            0.85,
            AppTheme.successColor,
            isDark,
          ),
          const SizedBox(height: 12),
          _buildProgressBar(
            l10n.t('en_cours'),
            0.15,
            AppTheme.errorColor,
            isDark,
          ),
        ],
      ),
    );
  }

  Widget _buildProgressBar(
    String label,
    double value,
    Color color,
    bool isDark,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                color: isDark ? Colors.white70 : Colors.black54,
                fontSize: 12,
              ),
            ),
            Text(
              '${(value * 100).toInt()}%',
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: value,
            backgroundColor: isDark ? Colors.white10 : Colors.black12,
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 8,
          ),
        ),
      ],
    );
  }

  Widget _buildLegendItem(String title, Color color, bool isDark) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: isDark ? Colors.white70 : Colors.black54,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }
}

class _ChartData {
  final String title;
  final double value;
  final Color color;
  final int targetTabIndex;

  _ChartData(this.title, this.value, this.color, this.targetTabIndex);
}
