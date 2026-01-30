import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:glow/l10n/app_localizations.dart';
import 'dart:async';

import 'package:image_picker/image_picker.dart';

class QRScannerScreen extends StatefulWidget {
  final Function(String)? onScan;
  final bool showBackButton;

  const QRScannerScreen({super.key, this.onScan, this.showBackButton = true});

  @override
  State<QRScannerScreen> createState() => _QRScannerScreenState();
}

enum ScanStatus { none, success, error }

class _QRScannerScreenState extends State<QRScannerScreen> {
  final MobileScannerController controller = MobileScannerController();
  bool _isFlashOn = false;
  ScanStatus _scanStatus = ScanStatus.none;
  DateTime? _lastScanTime;
  Timer? _statusTimer;

  void _handleScan(String code) {
    final now = DateTime.now();
    if (_lastScanTime != null &&
        now.difference(_lastScanTime!) < const Duration(seconds: 2)) {
      return;
    }

    setState(() {
      _lastScanTime = now;
      if (code.isNotEmpty) {
        _scanStatus = ScanStatus.success;
        SystemSound.play(SystemSoundType.click);
      } else {
        _scanStatus = ScanStatus.error;
        SystemSound.play(SystemSoundType.alert);
      }
    });

    widget.onScan?.call(code);

    // Reset status after 3 seconds
    _statusTimer?.cancel();
    _statusTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _scanStatus = ScanStatus.none;
        });
      }
    });
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      await controller.analyzeImage(image.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          MobileScanner(
            controller: controller,
            onDetect: (capture) {
              final List<Barcode> barcodes = capture.barcodes;
              for (final barcode in barcodes) {
                if (barcode.rawValue != null) {
                  _handleScan(barcode.rawValue!);
                  break;
                }
              }
            },
          ),
          // Overlay
          Container(
            decoration: ShapeDecoration(
              shape: QrScannerOverlayShape(
                borderColor: const Color(0xFFFFC107), // Amber/Yellow
                borderRadius: 20,
                borderLength: 40,
                borderWidth: 10,
                cutOutSize: MediaQuery.of(context).size.width * 0.8,
              ),
            ),
          ),
          // UI Layer
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 10),
                const Text(
                  'Scanner',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                // Top Icons
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 40),
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 20,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.cameraswitch_outlined,
                          color: Colors.white,
                        ),
                        onPressed: () => controller.switchCamera(),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.image_outlined,
                          color: Colors.white,
                        ),
                        onPressed: _pickImage,
                      ),
                      IconButton(
                        icon: Icon(
                          _isFlashOn ? Icons.flash_on : Icons.flash_off,
                          color: Colors.white,
                        ),
                        onPressed: () {
                          setState(() {
                            _isFlashOn = !_isFlashOn;
                          });
                          controller.toggleTorch();
                        },
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                // Feedback Notifications
                if (_scanStatus != ScanStatus.none)
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: _scanStatus == ScanStatus.success
                        ? _buildStatusButton(
                            text: l10n.t('scanner_read_success'),
                            icon: Icons.check_circle,
                            color: Colors.green,
                            isGlow: true,
                          )
                        : _buildStatusButton(
                            text: l10n.t('scanner_read_error'),
                            icon: Icons.cancel,
                            color: Colors.red,
                            isGlow: true,
                          ),
                  ),
                const SizedBox(height: 20),
              ],
            ),
          ),
          // Back button
          if (widget.showBackButton)
            Positioned(
              top: 10,
              left: 10,
              child: SafeArea(
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStatusButton({
    required String text,
    required IconData icon,
    required Color color,
    bool isGlow = false,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.5), width: 1),
        boxShadow: isGlow
            ? [
                BoxShadow(
                  color: color.withOpacity(0.2),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ]
            : [],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          Icon(icon, color: color),
        ],
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    _statusTimer?.cancel();
    super.dispose();
  }
}

class QrScannerOverlayShape extends ShapeBorder {
  final Color borderColor;
  final double borderRadius;
  final double borderLength;
  final double borderWidth;
  final double cutOutSize;

  const QrScannerOverlayShape({
    this.borderColor = Colors.red,
    this.borderRadius = 0,
    this.borderLength = 40,
    this.borderWidth = 10,
    this.cutOutSize = 250,
  });

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) {
    return Path()
      ..fillType = PathFillType.evenOdd
      ..addPath(getOuterPath(rect), Offset.zero);
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    Path getLeftTopPath(Rect rect) {
      return Path()
        ..moveTo(rect.left, rect.bottom)
        ..lineTo(rect.left, rect.top)
        ..lineTo(rect.right, rect.top);
    }

    return getLeftTopPath(rect);
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    final cutOutSizeValue = cutOutSize;
    final borderRadiusValue = borderRadius;
    final borderLengthValue = borderLength;
    final paint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth
      ..strokeCap = StrokeCap.round; // Rounded corners for better look

    final boxPaint = Paint()
      ..color = Colors.black54
      ..style = PaintingStyle.fill;

    final cutOutRect = Rect.fromCenter(
      center: rect.center,
      width: cutOutSizeValue,
      height: cutOutSizeValue,
    );

    // Draw background with hole
    canvas.drawPath(
      Path.combine(
        PathOperation.difference,
        Path()..addRect(rect),
        Path()..addRRect(
          RRect.fromRectAndRadius(
            cutOutRect,
            Radius.circular(borderRadiusValue),
          ),
        ),
      ),
      boxPaint,
    );

    // Draw corners
    final path = Path();

    // Top left
    path.moveTo(cutOutRect.left, cutOutRect.top + borderLengthValue);
    path.lineTo(cutOutRect.left, cutOutRect.top + borderRadiusValue);
    path.arcToPoint(
      Offset(cutOutRect.left + borderRadiusValue, cutOutRect.top),
      radius: Radius.circular(borderRadiusValue),
    );
    path.lineTo(cutOutRect.left + borderLengthValue, cutOutRect.top);

    // Top right
    path.moveTo(cutOutRect.right - borderLengthValue, cutOutRect.top);
    path.lineTo(cutOutRect.right - borderRadiusValue, cutOutRect.top);
    path.arcToPoint(
      Offset(cutOutRect.right, cutOutRect.top + borderRadiusValue),
      radius: Radius.circular(borderRadiusValue),
    );
    path.lineTo(cutOutRect.right, cutOutRect.top + borderLengthValue);

    // Bottom right
    path.moveTo(cutOutRect.right, cutOutRect.bottom - borderLengthValue);
    path.lineTo(cutOutRect.right, cutOutRect.bottom - borderRadiusValue);
    path.arcToPoint(
      Offset(cutOutRect.right - borderRadiusValue, cutOutRect.bottom),
      radius: Radius.circular(borderRadiusValue),
    );
    path.lineTo(cutOutRect.right - borderLengthValue, cutOutRect.bottom);

    // Bottom left
    path.moveTo(cutOutRect.left + borderLengthValue, cutOutRect.bottom);
    path.lineTo(cutOutRect.left + borderRadiusValue, cutOutRect.bottom);
    path.arcToPoint(
      Offset(cutOutRect.left, cutOutRect.bottom - borderRadiusValue),
      radius: Radius.circular(borderRadiusValue),
    );
    path.lineTo(cutOutRect.left, cutOutRect.bottom - borderLengthValue);

    canvas.drawPath(path, paint);
  }

  @override
  ShapeBorder scale(double t) {
    return QrScannerOverlayShape(
      borderColor: borderColor,
      borderRadius: borderRadius,
      borderLength: borderLength,
      borderWidth: borderWidth,
      cutOutSize: cutOutSize,
    );
  }
}
