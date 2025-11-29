import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:peta_mobile/core/components/app_bar.dart';
import 'package:peta_mobile/features/signature/views/signature_view.dart';

class SignaturePage extends StatelessWidget {
  final String title;
  final String subtitle;
  final String userName;
  final Function(ui.Image?) onSignatureConfirmed;
  final ui.Image? initialSignature;

  const SignaturePage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.userName,
    required this.onSignatureConfirmed,
    this.initialSignature,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarComp.lightAppBar(
        context,
        'E-Sign $title',
      ),
      body: SignatureView(
        title: title,
        subtitle: subtitle,
        userName: userName,
        onSignatureConfirmed: onSignatureConfirmed,
        initialSignature: initialSignature,
      ),
    );
  }
}
