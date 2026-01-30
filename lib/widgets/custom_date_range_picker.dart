import 'package:flutter/material.dart';
import 'package:glow/l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import 'package:glow/theme/app_theme.dart';

class CustomDateRangePicker extends StatefulWidget {
  final DateTime? initialStartDate;
  final DateTime? initialEndDate;
  final DateTime firstDate;
  final DateTime lastDate;

  const CustomDateRangePicker({
    super.key,
    this.initialStartDate,
    this.initialEndDate,
    required this.firstDate,
    required this.lastDate,
  });

  @override
  State<CustomDateRangePicker> createState() => _CustomDateRangePickerState();
}

class _CustomDateRangePickerState extends State<CustomDateRangePicker> {
  late DateTime _focusedMonth;
  DateTime? _startDate;
  DateTime? _endDate;

  @override
  void initState() {
    super.initState();
    _startDate = widget.initialStartDate;
    _endDate = widget.initialEndDate;
    _focusedMonth = widget.initialStartDate ?? DateTime.now();
  }

  void _onDaySelected(DateTime day) {
    if (_startDate != null && _endDate == null) {
      if (day.isBefore(_startDate!)) {
        setState(() {
          _startDate = day;
        });
      } else {
        setState(() {
          _endDate = day;
        });
      }
    } else {
      setState(() {
        _startDate = day;
        _endDate = null;
      });
    }
  }

  void _changeMonth(int offset) {
    setState(() {
      _focusedMonth = DateTime(
        _focusedMonth.year,
        _focusedMonth.month + offset,
      );
    });
  }

  bool _isDaySelected(DateTime day) {
    if (_startDate == null) return false;
    if (_endDate == null) {
      return isSameDay(day, _startDate!);
    }
    return day.isAfter(_startDate!.subtract(const Duration(days: 1))) &&
        day.isBefore(_endDate!.add(const Duration(days: 1)));
  }

  bool _isStartOrEndDate(DateTime day) {
    return isSameDay(day, _startDate) || isSameDay(day, _endDate);
  }

  bool isSameDay(DateTime? a, DateTime? b) {
    if (a == null || b == null) return false;
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Dialog(
      backgroundColor: isDark ? AppTheme.surfaceColor : Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      insetPadding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHeader(isDark),
          _buildCalendar(isDark),
          _buildActions(isDark),
        ],
      ),
    );
  }

  Widget _buildHeader(bool isDark) {
    final l10n = AppLocalizations.of(context);
    final locale = l10n.locale.languageCode;
    final startText = _startDate != null
        ? DateFormat('MMM dd', locale).format(_startDate!)
        : l10n.t('date_range_picker_start');
    final endText = _endDate != null
        ? DateFormat('MMM dd', locale).format(_endDate!)
        : l10n.t('date_range_picker_end');

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: isDark ? Colors.white10 : Colors.black12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.t('date_range_picker_title'),
            style: TextStyle(
              color: isDark ? Colors.white70 : Colors.black54,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                '$startText - $endText',
                style: TextStyle(
                  color: isDark ? Colors.white : Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Icon(
                Icons.edit,
                color: isDark ? Colors.white : Colors.black,
                size: 20,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCalendar(bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildMonthNavigation(isDark),
          const SizedBox(height: 20),
          _buildWeekDays(isDark),
          const SizedBox(height: 10),
          _buildDaysGrid(isDark),
        ],
      ),
    );
  }

  Widget _buildMonthNavigation(bool isDark) {
    final l10n = AppLocalizations.of(context);
    final locale = l10n.locale.languageCode;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: Icon(
            Icons.chevron_left,
            color: isDark ? Colors.white : Colors.black,
          ),
          onPressed: () => _changeMonth(-1),
        ),
        Text(
          DateFormat('MMMM yyyy', locale).format(_focusedMonth),
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        IconButton(
          icon: Icon(
            Icons.chevron_right,
            color: isDark ? Colors.white : Colors.black,
          ),
          onPressed: () => _changeMonth(1),
        ),
      ],
    );
  }

  Widget _buildWeekDays(bool isDark) {
    final l10n = AppLocalizations.of(context);
    final locale = l10n.locale.languageCode;
    // Find a known Sunday (e.g., Jan 7, 2024 was a Sunday)
    final knownSunday = DateTime(2024, 1, 7);
    final weekDays = List.generate(7, (index) {
      final day = knownSunday.add(Duration(days: index));
      // Use abbreviated weekday name (e.g., Sun, Mon / Dim, Lun)
      // Taking first letter if needed, or full abbr.
      // Given the small size, maybe just the first letter or first 2?
      // Let's try full abbr first, if it breaks layout we can trim.
      // Actually original was 1 char. Let's try to keep it short.
      final name = DateFormat.E(locale).format(day);
      return name.length > 2 ? name.substring(0, 2) : name;
    });

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: weekDays
          .map(
            (day) => Text(
              day.toUpperCase(),
              style: TextStyle(
                color: isDark ? Colors.white54 : Colors.black54,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildDaysGrid(bool isDark) {
    final daysInMonth = DateUtils.getDaysInMonth(
      _focusedMonth.year,
      _focusedMonth.month,
    );
    final firstDayOfMonth = DateTime(
      _focusedMonth.year,
      _focusedMonth.month,
      1,
    );
    final firstWeekday = firstDayOfMonth.weekday % 7; // 0 for Sunday

    final totalSlots = daysInMonth + firstWeekday;
    final rows = (totalSlots / 7).ceil();

    return Column(
      children: List.generate(rows, (rowIndex) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(7, (colIndex) {
              final dayIndex = rowIndex * 7 + colIndex - firstWeekday;
              if (dayIndex < 0 || dayIndex >= daysInMonth) {
                return const SizedBox(width: 32, height: 32);
              }

              final day = DateTime(
                _focusedMonth.year,
                _focusedMonth.month,
                dayIndex + 1,
              );
              return _buildDayCell(day, isDark);
            }),
          ),
        );
      }),
    );
  }

  Widget _buildDayCell(DateTime day, bool isDark) {
    final isSelected = _isDaySelected(day);
    final isStartOrEnd = _isStartOrEndDate(day);
    final isToday = isSameDay(day, DateTime.now());

    Color? bgColor;
    Color textColor = isDark ? Colors.white : Colors.black;

    if (isStartOrEnd) {
      bgColor = AppTheme.primaryColor;
      textColor = Colors.black; // Keep dark on primary color
    } else if (isSelected) {
      bgColor = AppTheme.primaryColor.withOpacity(0.2);
    } else if (isToday) {
      // Optional: mark today
    }

    return InkWell(
      onTap: () => _onDaySelected(day),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: bgColor,
          shape: BoxShape.circle,
          border: isToday && !isSelected
              ? Border.all(color: AppTheme.primaryColor)
              : null,
        ),
        alignment: Alignment.center,
        child: Text(
          '${day.day}',
          style: TextStyle(
            color: textColor,
            fontSize: 14,
            fontWeight: isStartOrEnd ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildActions(bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              AppLocalizations.of(context).t('common_cancel'),
              style: TextStyle(color: isDark ? Colors.white70 : Colors.black54),
            ),
          ),
          const SizedBox(width: 16),
          ElevatedButton(
            onPressed: () {
              if (_startDate != null && _endDate != null) {
                Navigator.pop(
                  context,
                  DateTimeRange(start: _startDate!, end: _endDate!),
                );
              } else if (_startDate != null) {
                // Allow single date selection as range? Or wait for end date?
                // Usually range picker requires both.
                // For now, let's assume we wait for both or just use start as both.
                Navigator.pop(
                  context,
                  DateTimeRange(start: _startDate!, end: _startDate!),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: Text(AppLocalizations.of(context).t('common_save')),
          ),
        ],
      ),
    );
  }
}
