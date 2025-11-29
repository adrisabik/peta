import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:peta_mobile/core/components/app_card.dart';
import 'package:peta_mobile/core/components/app_dialog.dart';
import 'package:peta_mobile/core/components/app_tap_animation.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/main.dart';

class MachinePullingHistoryDetailView extends StatelessWidget {
  const MachinePullingHistoryDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildStatusBanner(context),
        const SizedBox(height: 24),
        _buildRequestInfo(context),
        const SizedBox(height: 24),
        _buildTransferStock(context),
        const SizedBox(height: 24),
        _buildProductSection(context),
        const SizedBox(height: 24),
        _buildNoteSection(context),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildStatusBanner(BuildContext context) {
    return AppDefaultCard(
      padding: const EdgeInsets.all(16),
      backgroundCardColor: const Color(0xFFE0E7FF),
      borderRadius: 12,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              color: Color(0xFF6366F1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check,
              color: Colors.white,
              size: 16,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'The Stock Already Submit on your hand',
              style: appTextTheme(context).bodySmall?.copyWith(
                    color: const Color(0xFF3730A3),
                    fontWeight: FontWeight.w400,
                  ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRequestInfo(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // PIC Request Pulling Stock
        Text(
          'PIC Request Pulling Stock',
          style: appTextTheme(context).labelMedium?.copyWith(
                color: appColorScheme(context).onSurfaceVariant,
                fontWeight: FontWeight.w300,
              ),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              child: Text(
                'Dicky Pahrilan',
                style: appTextTheme(context).bodyMedium?.copyWith(
                      fontWeight: FontWeight.w400,
                    ),
              ),
            ),
            AppTapAnimation(
              onTap: () => _showPICRequestDialog(context),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SvgPicture.asset(
                  AppAssets.signatureIcon,
                  width: 20,
                  height: 20,
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        // Merchant
        Text(
          'Merchant',
          style: appTextTheme(context).labelMedium?.copyWith(
                color: appColorScheme(context).onSurfaceVariant,
                fontWeight: FontWeight.w300,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          'Papa Lova kilo Alfa',
          style: appTextTheme(context).bodyMedium?.copyWith(
                fontWeight: FontWeight.w400,
              ),
        ),
        const SizedBox(height: 24),
        const Divider(),
        const SizedBox(height: 24),
        // Approval Pulling Stock
        Text(
          'Approval Pulling Stock',
          style: appTextTheme(context).labelMedium?.copyWith(
                color: appColorScheme(context).onSurfaceVariant,
                fontWeight: FontWeight.w300,
              ),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              child: Text(
                'Roy Ricardo (10469854X)',
                style: appTextTheme(context).bodyMedium?.copyWith(
                      fontWeight: FontWeight.w400,
                    ),
              ),
            ),
            AppTapAnimation(
              onTap: () => _showApprovalDialog(context),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SvgPicture.asset(
                  AppAssets.signatureIcon,
                  width: 20,
                  height: 20,
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTransferStock(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Transfer Stock',
          style: appTextTheme(context).bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 16),
        _buildMachineSection(context),
      ],
    );
  }

  Widget _buildMachineSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Machine',
          style: appTextTheme(context).bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: appColorScheme(context).outlineVariant,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: appColorScheme(context).surfaceContainerHighest,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Item',
                        style: appTextTheme(context).bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Condition',
                        style: appTextTheme(context).bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                    SizedBox(
                      width: 40,
                      child: Text(
                        'Qty',
                        textAlign: TextAlign.right,
                        style: appTextTheme(context).bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
              // Items
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildMachineItemRow(
                      context,
                      'Move 3500',
                      'SN : 3545889754621',
                      'TID : CI458888',
                      'Broken',
                      '1',
                    ),
                    const SizedBox(height: 12),
                    Divider(
                      color: appColorScheme(context).outlineVariant,
                    ),
                    const SizedBox(height: 12),
                    // Total
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Text(
                            'Total',
                            style: appTextTheme(context).bodySmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                        const Spacer(),
                        SizedBox(
                          width: 40,
                          child: Text(
                            '1',
                            textAlign: TextAlign.right,
                            style: appTextTheme(context).bodySmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMachineItemRow(
    BuildContext context,
    String name,
    String sn,
    String tid,
    String condition,
    String qty,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: appTextTheme(context).bodySmall?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
              ),
              const SizedBox(height: 2),
              Text(
                sn,
                style: appTextTheme(context).labelSmall?.copyWith(
                      color: appColorScheme(context).onSurfaceVariant,
                    ),
              ),
              Text(
                tid,
                style: appTextTheme(context).labelSmall?.copyWith(
                      color: appColorScheme(context).onSurfaceVariant,
                    ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Text(
            condition,
            style: appTextTheme(context).bodySmall,
          ),
        ),
        SizedBox(
          width: 40,
          child: Text(
            qty,
            textAlign: TextAlign.right,
            style: appTextTheme(context).bodySmall,
          ),
        ),
      ],
    );
  }

  Widget _buildProductSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Product',
          style: appTextTheme(context).bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: appColorScheme(context).outlineVariant,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: appColorScheme(context).surfaceContainerHighest,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Text(
                        'Item',
                        style: appTextTheme(context).bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Condition',
                        style: appTextTheme(context).bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                    SizedBox(
                      width: 40,
                      child: Text(
                        'Qty',
                        textAlign: TextAlign.right,
                        style: appTextTheme(context).bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
              // Items
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Simcard
                    Text(
                      'Simcard',
                      style: appTextTheme(context).bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 8),
                    _buildProductSubItemRow(
                      context,
                      'Telkomsel Simcard',
                      'Number : 082298213030',
                      'Deactived',
                      '1',
                    ),
                    const SizedBox(height: 12),
                    // Kepala Adapter
                    Text(
                      'Kepala Adapter',
                      style: appTextTheme(context).bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 8),
                    _buildProductSubItemRow(
                      context,
                      'Luna',
                      null,
                      'Broken',
                      '1',
                    ),
                    const SizedBox(height: 12),
                    // Kabel
                    Text(
                      'Kabel',
                      style: appTextTheme(context).bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 8),
                    _buildProductSubItemRow(
                      context,
                      'Regular',
                      null,
                      'Normal',
                      '1',
                    ),
                    const SizedBox(height: 12),
                    Divider(
                      color: appColorScheme(context).outlineVariant,
                    ),
                    const SizedBox(height: 12),
                    // Total
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Text(
                            'Total',
                            style: appTextTheme(context).bodySmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                        const Spacer(),
                        SizedBox(
                          width: 40,
                          child: Text(
                            '3',
                            textAlign: TextAlign.right,
                            style: appTextTheme(context).bodySmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProductSubItemRow(
    BuildContext context,
    String name,
    String? number,
    String condition,
    String qty,
  ) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 4,
            height: 4,
            margin: const EdgeInsets.only(top: 8),
            decoration: BoxDecoration(
              color: appColorScheme(context).onSurfaceVariant,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: appTextTheme(context).bodySmall,
                ),
                if (number != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    number,
                    style: appTextTheme(context).labelSmall?.copyWith(
                          color: appColorScheme(context).onSurfaceVariant,
                        ),
                  ),
                ],
              ],
            ),
          ),
          Expanded(
            child: Text(
              condition,
              style: appTextTheme(context).bodySmall,
            ),
          ),
          SizedBox(
            width: 40,
            child: Text(
              qty,
              textAlign: TextAlign.right,
              style: appTextTheme(context).bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoteSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Note',
          style: appTextTheme(context).bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: appColorScheme(context).outlineVariant,
            ),
          ),
          child: Text(
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
            style: appTextTheme(context).bodyMedium?.copyWith(
                  color: appColorScheme(context).onSurfaceVariant,
                ),
          ),
        ),
      ],
    );
  }

  void _showPICRequestDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AppDialog(
        body: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Technician Request Transfer',
                  style: appTextTheme(context).titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(
                    Icons.phone,
                    color: appColorScheme(context).primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Profile Container
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(
                  color: appColorScheme(context).outlineVariant,
                  style: BorderStyle.solid,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  // Profile Picture
                  Container(
                    width: 60,
                    height: 60,
                    decoration: const BoxDecoration(
                      color: Color(0xFFBFDBFE),
                      shape: BoxShape.circle,
                    ),
                    child: ClipOval(
                      child: Image.network(
                        'https://i.pravatar.cc/200?img=15',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.person,
                            size: 30,
                            color: appColorScheme(context).primary,
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Name and ID
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Dicky Pahrilan',
                          style: appTextTheme(context).bodyLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '10469854X',
                          style: appTextTheme(context).bodyMedium?.copyWith(
                                color: appColorScheme(context).onSurfaceVariant,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Signature Container
            Container(
              width: double.infinity,
              height: 250,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(
                  color: appColorScheme(context).outlineVariant,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.asset(
                AppAssets.signatureDummyImage,
                width: double.infinity,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showApprovalDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AppDialog(
        body: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Technician Request Transfer',
                  style: appTextTheme(context).titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(
                    Icons.phone,
                    color: appColorScheme(context).primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Profile Container
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(
                  color: appColorScheme(context).outlineVariant,
                  style: BorderStyle.solid,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  // Profile Picture
                  Container(
                    width: 60,
                    height: 60,
                    decoration: const BoxDecoration(
                      color: Color(0xFFBFDBFE),
                      shape: BoxShape.circle,
                    ),
                    child: ClipOval(
                      child: Image.network(
                        'https://i.pravatar.cc/200?img=12',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.person,
                            size: 30,
                            color: appColorScheme(context).primary,
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Name and ID
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Roy Ricardo',
                          style: appTextTheme(context).bodyLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '10469854X',
                          style: appTextTheme(context).bodyMedium?.copyWith(
                                color: appColorScheme(context).onSurfaceVariant,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Signature Container
            Container(
              width: double.infinity,
              height: 250,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(
                  color: appColorScheme(context).outlineVariant,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.asset(
                AppAssets.signatureDummyImage,
                width: double.infinity,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
