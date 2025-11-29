import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:peta_mobile/core/components/app_card.dart';
import 'package:peta_mobile/core/components/app_slider_button.dart';
import 'package:syncfusion_flutter_signaturepad/signaturepad.dart';
import 'package:peta_mobile/main.dart';

class SignatureView extends StatefulWidget {
  final String title;
  final String subtitle;
  final String userName;
  final Function(ui.Image?) onSignatureConfirmed;
  final ui.Image? initialSignature;

  const SignatureView({
    super.key,
    required this.title,
    required this.subtitle,
    required this.userName,
    required this.onSignatureConfirmed,
    this.initialSignature,
  });

  @override
  State<SignatureView> createState() => _SignatureViewState();
}

class _SignatureViewState extends State<SignatureView> {
  final GlobalKey<SfSignaturePadState> _signaturePadKey = GlobalKey();

  @override
  void initState() {
    super.initState();
  }

  Future<void> _handleClear() async {
    _signaturePadKey.currentState?.clear();
  }

  Future<void> _handleSave() async {
    final signatureData = await _signaturePadKey.currentState?.toImage();
    widget.onSignatureConfirmed(signatureData);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Title and subtitle
          Text(
            widget.subtitle,
            textAlign: TextAlign.center,
            style: appTextTheme(context).bodySmall?.copyWith(
              color: appColorScheme(context).onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          // Signature pad container
          Expanded(
            child: AppDefaultCard(
              child: Stack(
                children: [
                  // Signature pad
                  SfSignaturePad(
                    key: _signaturePadKey,
                    backgroundColor: Colors.transparent,
                    strokeColor: appColorScheme(context).onSurface,
                    minimumStrokeWidth: 1.5,
                    maximumStrokeWidth: 3.0,
                  ),
                  // Clear button overlay
                  Positioned(
                    top: 12,
                    right: 12,
                    child: IconButton(
                      onPressed: _handleClear,
                      icon: Icon(
                        Icons.delete_outline,
                        color: appColorScheme(context).error,
                        size: 24,
                      ),
                      style: IconButton.styleFrom(
                        backgroundColor: appColorScheme(context).surface,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: BorderSide(
                            color: appColorScheme(context).outlineVariant,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // User name label
          Center(
            child: Column(
              children: [
                Text(
                  'Request ${widget.title}',
                  style: appTextTheme(context).bodySmall?.copyWith(
                    color: appColorScheme(context).onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.userName,
                  style: appTextTheme(context).bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 48),
          AppSliderButton(
            text: 'Confirm',
            onSubmit: _handleSave,
          ),
          const SizedBox(height: 36),
        ],
      ),
    );
  }
}
