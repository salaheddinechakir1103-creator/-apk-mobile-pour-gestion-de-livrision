import 'dart:io';

import 'package:flutter/material.dart';
import 'package:glow/models/order.dart';
import 'package:glow/theme/app_theme.dart';
import 'package:image_picker/image_picker.dart';
import 'package:signature/signature.dart';
import 'package:glow/l10n/app_localizations.dart';

class DeliveryConfirmationScreen extends StatefulWidget {
  final Order order;

  const DeliveryConfirmationScreen({super.key, required this.order});

  @override
  State<DeliveryConfirmationScreen> createState() =>
      _DeliveryConfirmationScreenState();
}

class _DeliveryConfirmationScreenState
    extends State<DeliveryConfirmationScreen> {
  File? _proofImage;
  final ImagePicker _picker = ImagePicker();
  final TextEditingController _noteController = TextEditingController();

  final SignatureController _signatureController = SignatureController(
    penStrokeWidth: 3,
    penColor: Colors.white,
    exportBackgroundColor: Colors.transparent,
  );

  Future<void> _pickProofImage() async {
    final l10n = AppLocalizations.of(context);
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: Text(l10n.t('gallery')),
              onTap: () async {
                Navigator.pop(context);
                final XFile? image = await _picker.pickImage(
                  source: ImageSource.gallery,
                );
                if (image != null) {
                  setState(() {
                    _proofImage = File(image.path);
                  });
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: Text(l10n.t('camera')),
              onTap: () async {
                Navigator.pop(context);
                final XFile? image = await _picker.pickImage(
                  source: ImageSource.camera,
                );
                if (image != null) {
                  setState(() {
                    _proofImage = File(image.path);
                  });
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _signatureController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primaryTextColor = isDark ? Colors.white : Colors.black;
    final hintTextColor = isDark ? Colors.white38 : Colors.black45;
    final isCancellation = widget.order.status == OrderStatus.cancelled;

    String getTitle() {
      switch (widget.order.status) {
        case OrderStatus.cancelled:
          return 'Confirmer l\'Annulation';
        case OrderStatus.followUp:
          return 'Confirmer: ${l10n.t('order_status_follow_up')}';
        case OrderStatus.outOfZone:
          return 'Confirmer: ${l10n.t('order_status_out_of_zone')}';
        case OrderStatus.unreachable:
          return 'Confirmer: ${l10n.t('order_status_unreachable')}';
        case OrderStatus.noAnswer:
          return 'Confirmer: ${l10n.t('order_status_no_answer')}';
        default:
          return l10n.t('delivery_confirm_title');
      }
    }

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: primaryTextColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(getTitle(), style: TextStyle(color: primaryTextColor)),
      ),
      body: Container(
        height: double.infinity,
        decoration: AppTheme.appBackgroundDecoration(context),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 100, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.t('delivery_confirm_proof_photo'),
                style: TextStyle(color: primaryTextColor, fontSize: 16),
              ),
              const SizedBox(height: 12),
              GestureDetector(
                onTap: _pickProofImage,
                child: Container(
                  height: 150,
                  width: double.infinity,
                  decoration: AppTheme.glassDecoration.copyWith(
                    border: Border.all(color: Colors.white24),
                    image: _proofImage != null
                        ? DecorationImage(
                            image: FileImage(_proofImage!),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: _proofImage == null
                      ? Center(
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isCancellation
                                    ? AppTheme.errorColor
                                    : AppTheme.primaryColor,
                              ),
                            ),
                            child: Icon(
                              Icons.camera_alt_outlined,
                              color: isCancellation
                                  ? AppTheme.errorColor
                                  : AppTheme.primaryColor,
                              size: 30,
                            ),
                          ),
                        )
                      : null,
                ),
              ),
              const SizedBox(height: 24),

              Text(
                l10n.t('delivery_confirm_note'),
                style: TextStyle(color: primaryTextColor, fontSize: 16),
              ),
              const SizedBox(height: 12),
              Container(
                decoration: AppTheme.glassDecoration,
                child: TextField(
                  controller: _noteController,
                  style: TextStyle(color: primaryTextColor),
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: l10n.t('delivery_confirm_note_hint'),
                    hintStyle: TextStyle(color: hintTextColor),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(16),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              Text(
                l10n.t('delivery_confirm_signature'),
                style: TextStyle(color: primaryTextColor, fontSize: 16),
              ),
              const SizedBox(height: 12),
              Container(
                height: 200,
                decoration: AppTheme.glassDecoration,
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  children: [
                    Signature(
                      controller: _signatureController,
                      backgroundColor: Colors.transparent,
                      width: double.infinity,
                      height: 200,
                    ),
                    Positioned(
                      bottom: 10,
                      right: 10,
                      left: 10,
                      child: Center(
                        child: Text(
                          l10n.t('delivery_confirm_signature'),
                          style: TextStyle(color: hintTextColor),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 10,
                      right: 10,
                      child: IconButton(
                        icon: Icon(
                          Icons.refresh,
                          color: isDark ? Colors.white54 : Colors.black54,
                        ),
                        onPressed: () => _signatureController.clear(),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Logic to submit
                    Navigator.pop(context); // Go back after validation
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isCancellation
                        ? AppTheme.errorColor
                        : (widget.order.status == OrderStatus.delivered
                              ? AppTheme.successColor
                              : AppTheme.primaryColor),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    shadowColor:
                        (isCancellation
                                ? AppTheme.errorColor
                                : (widget.order.status == OrderStatus.delivered
                                      ? AppTheme.successColor
                                      : AppTheme.primaryColor))
                            .withOpacity(0.4),
                    elevation: 10,
                  ),
                  child: Text(
                    getTitle(),
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
