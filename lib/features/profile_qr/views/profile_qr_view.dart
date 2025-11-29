import 'package:flutter/material.dart';
import 'package:peta_mobile/core/components/app_card.dart';
import 'package:peta_mobile/core/components/app_qr_code.dart';
import 'package:peta_mobile/core/themes/app_size.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/main.dart';

class ProfileQrView extends StatelessWidget {
  const ProfileQrView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20.0),
      children: [
        _buildProfileSection(context),
        const SizedBox(height: 32),
        _buildQrCode(context),
        const SizedBox(height: 24),
        _buildWarningMessage(context),
      ],
    );
  }

  Widget _buildProfileSection(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          AppAssets.avatarDummyImage,
          width: context.screenWidth * 0.3,
          fit: BoxFit.cover,
        ),
        const SizedBox(height: 24),
        Text(
          'Roger Wijaya Kesuma',
          style: appTextTheme(context).titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: appColorScheme(context).onSurface,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '(10469857X)',
          style: appTextTheme(context).bodyLarge?.copyWith(
            fontWeight: FontWeight.w400,
            color: appColorScheme(context).onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildQrCode(BuildContext context) {
    return AppDefaultCard(
      child: AppQrCode('10469857X'),
    );
  }

  Widget _buildWarningMessage(BuildContext context) {
    return Text(
      "Don't carelessly share your ID barcode.",
      textAlign: TextAlign.center,
      style: appTextTheme(context).bodySmall?.copyWith(
        color: appColorScheme(context).surfaceDim,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}