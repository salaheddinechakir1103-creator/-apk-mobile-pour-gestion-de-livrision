import 'package:flutter/material.dart';
import 'package:glow/theme/app_theme.dart';
import 'package:glow/l10n/app_localizations.dart';

class AddParcelScreen extends StatefulWidget {
  const AddParcelScreen({super.key});

  @override
  State<AddParcelScreen> createState() => _AddParcelScreenState();
}

class _AddParcelScreenState extends State<AddParcelScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _weightController = TextEditingController();
  final _piecesController = TextEditingController();
  final _crbtController = TextEditingController();
  final _noteController = TextEditingController();
  String? _selectedCity;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _weightController.dispose();
    _piecesController.dispose();
    _crbtController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primaryTextColor = isDark ? Colors.white : Colors.black;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          l10n.t('add_parcel_title'),
          style: TextStyle(
            fontWeight: FontWeight.bold,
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
      ),
      body: Container(
        height: double.infinity,
        decoration: AppTheme.appBackgroundDecoration(context),
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            20,
            kToolbarHeight + MediaQuery.of(context).padding.top + 20,
            20,
            20,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionHeader(
                  context,
                  l10n.t('add_parcel_recipient'),
                  Icons.person_outline,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  context,
                  label: l10n.t('add_parcel_full_name'),
                  icon: Icons.badge_outlined,
                ),
                const SizedBox(height: 12),
                _buildTextField(
                  context,
                  label: l10n.t('add_parcel_phone'),
                  icon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 12),
                _buildTextField(
                  context,
                  label: l10n.t('add_parcel_address'),
                  icon: Icons.location_on_outlined,
                ),
                const SizedBox(height: 12),
                _buildDropdownField(
                  context,
                  label: l10n.t('add_parcel_city'),
                  icon: Icons.location_city_outlined,
                  items: [
                    l10n.t('add_parcel_city_casablanca'),
                    l10n.t('add_parcel_city_rabat'),
                    l10n.t('add_parcel_city_marrakech'),
                    l10n.t('add_parcel_city_tanger'),
                  ],
                  value: _selectedCity,
                  onChanged: (value) {
                    setState(() {
                      _selectedCity = value;
                    });
                  },
                ),
                const SizedBox(height: 32),
                _buildSectionHeader(
                  context,
                  l10n.t('add_parcel_info'),
                  Icons.inventory_2_outlined,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _buildTextField(
                        context,
                        label: l10n.t('add_parcel_weight'),
                        icon: Icons.scale_outlined,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildTextField(
                        context,
                        label: l10n.t('add_parcel_pieces'),
                        icon: Icons.widgets_outlined,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _buildTextField(
                  context,
                  label: l10n.t('add_parcel_crbt'),
                  icon: Icons.attach_money,
                  keyboardType: TextInputType.number,
                  controller: _crbtController,
                ),
                const SizedBox(height: 12),
                _buildTextField(
                  context,
                  label: l10n.t('add_parcel_note'),
                  icon: Icons.note_outlined,
                  maxLines: 3,
                  controller: _noteController,
                ),
                const SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 8,
                      shadowColor: AppTheme.primaryColor.withOpacity(0.5),
                    ),
                    child: Text(
                      l10n.t('add_parcel_submit'),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context,
    String title,
    IconData icon,
  ) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;
    return Row(
      children: [
        Icon(icon, color: AppTheme.primaryColor, size: 20),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            color: textColor,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildTextField(
    BuildContext context, {
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    int maxLines = 1,
    TextEditingController? controller,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final backgroundColor = isDark
        ? Colors.white.withOpacity(0.05)
        : Colors.black.withOpacity(0.03);
    final borderColor = isDark
        ? Colors.white.withOpacity(0.1)
        : Colors.black.withOpacity(0.08);
    final textColor = isDark ? Colors.white : Colors.black;
    final hintColor = isDark ? Colors.white.withOpacity(0.6) : Colors.black54;
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        style: TextStyle(color: textColor),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: hintColor),
          labelText: label,
          labelStyle: TextStyle(color: hintColor),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildDropdownField(
    BuildContext context, {
    required String label,
    required IconData icon,
    required List<String> items,
    required String? value,
    required void Function(String?)? onChanged,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final backgroundColor = isDark
        ? Colors.white.withOpacity(0.05)
        : Colors.black.withOpacity(0.03);
    final borderColor = isDark
        ? Colors.white.withOpacity(0.1)
        : Colors.black.withOpacity(0.08);
    final textColor = isDark ? Colors.white : Colors.black;
    final hintColor = isDark ? Colors.white.withOpacity(0.6) : Colors.black;
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: DropdownButtonFormField<String>(
        dropdownColor: isDark ? const Color(0xFF1E1E2C) : Colors.white,
        style: TextStyle(color: textColor),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: hintColor),
          labelText: label,
          labelStyle: TextStyle(color: hintColor),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
        items: items
            .map((item) => DropdownMenuItem(value: item, child: Text(item)))
            .toList(),
        onChanged: onChanged,
        value: value,
      ),
    );
  }
}
