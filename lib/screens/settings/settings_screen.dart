import 'package:flutter/material.dart';
import 'package:glow/l10n/app_localizations.dart';
import 'package:glow/main.dart';
import 'package:glow/providers/language_provider.dart';
import 'package:glow/theme/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(l10n.t('settings')),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildSection(context, l10n.t('settings_account')),
          _buildSettingItem(
            context,
            l10n.t('settings_notifications'),
            Icons.notifications_outlined,
            true,
          ),
          _buildSettingItem(
            context,
            l10n.t('settings_language'),
            Icons.language,
            false,
            subtitle: _currentLanguageLabel(context),
            onTap: () => _showLanguageSelector(context),
          ),
          _buildSettingItem(
            context,
            l10n.t('settings_privacy'),
            Icons.privacy_tip_outlined,
            false,
          ),

          const SizedBox(height: 20),
          _buildSection(context, l10n.t('settings_app')),
          _buildSettingItem(
            context,
            l10n.t('mode_sombre'),
            Icons.dark_mode_outlined,
            true,
            isThemeSwitch: true,
          ),
          _buildSettingItem(
            context,
            l10n.t('settings_version'),
            Icons.info_outline,
            false,
            subtitle: '1.0.0',
          ),
        ],
      ),
    );
  }

  void _showLanguageSelector(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final theme = Theme.of(context);
        return Container(
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                AppLocalizations.of(context).t('settings_language'),
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              _buildLanguageOption(context, 'fr', 'Français', '🇫🇷'),
              _buildLanguageOption(context, 'en', 'English', '🇬🇧'),
              _buildLanguageOption(context, 'ar', 'العربية', '🇲🇦'),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLanguageOption(
    BuildContext context,
    String code,
    String label,
    String flag,
  ) {
    final theme = Theme.of(context);
    final currentLocale = Localizations.localeOf(context);
    final isSelected = currentLocale.languageCode == code;

    return InkWell(
      onTap: () {
        LanguageScope.of(context).setLocale(Locale(code));
        Navigator.pop(context);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          color: isSelected
              ? AppTheme.primaryColor.withOpacity(0.1)
              : Colors.transparent,
        ),
        child: Row(
          children: [
            Text(flag, style: const TextStyle(fontSize: 24)),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                label,
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected
                      ? AppTheme.primaryColor
                      : theme.colorScheme.onSurface,
                ),
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: AppTheme.primaryColor),
          ],
        ),
      ),
    );
  }

  String _currentLanguageLabel(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    switch (code) {
      case 'fr':
        return 'Français';
      case 'en':
        return 'English';
      case 'ar':
        return 'العربية';
      default:
        return 'Français';
    }
  }

  Widget _buildSection(BuildContext context, String title) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, left: 4),
      child: Text(
        title,
        style: theme.textTheme.titleMedium?.copyWith(
          color: AppTheme.primaryColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSettingItem(
    BuildContext context,
    String title,
    IconData icon,
    bool isSwitch, {
    String? subtitle,
    bool isThemeSwitch = false,
    VoidCallback? onTap,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(
          icon,
          color: theme.colorScheme.onSurface.withOpacity(0.7),
        ),
        title: Text(
          title,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurface,
          ),
        ),
        subtitle: subtitle != null
            ? Text(
                subtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.6),
                ),
              )
            : null,
        trailing: isSwitch
            ? Switch(
                value: isThemeSwitch ? isDark : true,
                onChanged: isThemeSwitch
                    ? (v) {
                        final appState = MyAppState.of(context);
                        appState?.toggleTheme();
                      }
                    : (_) {},
                activeColor: AppTheme.primaryColor,
              )
            : Icon(
                Icons.chevron_right,
                color: theme.iconTheme.color?.withOpacity(0.5) ?? Colors.grey,
              ),
      ),
    );
  }
}
