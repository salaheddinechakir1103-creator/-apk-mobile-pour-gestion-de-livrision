import 'package:flutter/material.dart';
import 'package:glow/l10n/app_localizations.dart';
import 'package:glow/theme/app_theme.dart';

class AddDriverScreen extends StatefulWidget {
  final Map<String, dynamic>? driver;

  const AddDriverScreen({super.key, this.driver});

  @override
  State<AddDriverScreen> createState() => _AddDriverScreenState();
}

class _AddDriverScreenState extends State<AddDriverScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _priceController = TextEditingController();
  final _zoneController = TextEditingController();

  final List<String> _zones = [];
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    if (widget.driver != null) {
      _nameController.text = widget.driver!['name'] ?? '';
      _emailController.text = widget.driver!['email'] ?? '';
      _phoneController.text = widget.driver!['phone'] ?? '';
      // Password usually not pre-filled
      // Price not in mock data but we can handle it if it were

      if (widget.driver!['zone'] != null) {
        _zones.add(widget.driver!['zone']);
      }
    }
  }

  void _addZone(String zone) {
    final trimmed = zone.trim();
    if (trimmed.isNotEmpty && !_zones.contains(trimmed)) {
      setState(() {
        _zones.add(trimmed);
        _zoneController.clear();
      });
    }
  }

  void _removeZone(String zone) {
    setState(() {
      _zones.remove(zone);
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _priceController.dispose();
    _zoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isEditing = widget.driver != null;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          isEditing
              ? l10n.t('drivers_action_edit')
              : l10n.t('add_driver_title'),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField(
              context,
              l10n.t('add_driver_full_name'),
              Icons.person,
              controller: _nameController,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              context,
              l10n.t('add_driver_email'),
              Icons.email,
              keyboardType: TextInputType.emailAddress,
              controller: _emailController,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              context,
              l10n.t('add_driver_phone'),
              Icons.phone,
              keyboardType: TextInputType.phone,
              controller: _phoneController,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              context,
              l10n.t('add_driver_password'),
              Icons.lock,
              obscureText: _obscurePassword,
              controller: _passwordController,
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility : Icons.visibility_off,
                  color: theme.iconTheme.color,
                ),
                onPressed: () {
                  setState(() {
                    _obscurePassword = !_obscurePassword;
                  });
                },
              ),
            ),
            const SizedBox(height: 16),
            _buildTextField(
              context,
              l10n.t('add_driver_delivery_price'),
              Icons.attach_money,
              keyboardType: TextInputType.number,
              controller: _priceController,
            ),
            const SizedBox(height: 16),
            _buildZoneInput(context, l10n),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        isEditing
                            ? l10n.t('profile_changes_saved')
                            : l10n.t('add_driver_success'),
                      ),
                      backgroundColor: AppTheme.successColor,
                    ),
                  );
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  l10n.t('add_driver_save'),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    BuildContext context,
    String label,
    IconData icon, {
    TextInputType? keyboardType,
    bool obscureText = false,
    Widget? suffixIcon,
    TextEditingController? controller,
  }) {
    final theme = Theme.of(context);
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      style: theme.textTheme.bodyMedium?.copyWith(
        color: theme.colorScheme.onSurface,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurface.withOpacity(0.7),
        ),
        prefixIcon: Icon(icon, color: AppTheme.primaryColor),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: theme.colorScheme.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: theme.colorScheme.onSurface.withOpacity(0.1),
          ),
        ),
      ),
    );
  }

  Widget _buildZoneInput(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _zoneController,
          onSubmitted: _addZone,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurface,
          ),
          decoration: InputDecoration(
            labelText: l10n.t('add_driver_zone'),
            hintText: l10n.t('add_driver_zone_hint'),
            labelStyle: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(0.7),
            ),
            hintStyle: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(0.5),
            ),
            prefixIcon: Icon(Icons.map, color: AppTheme.primaryColor),
            suffixIcon: IconButton(
              icon: const Icon(Icons.add_circle_outline),
              onPressed: () => _addZone(_zoneController.text),
            ),
            filled: true,
            fillColor: theme.colorScheme.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: theme.colorScheme.onSurface.withOpacity(0.1),
              ),
            ),
          ),
        ),
        if (_zones.isNotEmpty) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _zones.map((zone) {
              return Chip(
                label: Text(zone),
                deleteIcon: const Icon(Icons.close, size: 18),
                onDeleted: () => _removeZone(zone),
                backgroundColor: AppTheme.primaryColor.withOpacity(0.1),
                side: BorderSide.none,
                labelStyle: TextStyle(color: theme.colorScheme.onSurface),
              );
            }).toList(),
          ),
        ],
      ],
    );
  }
}
