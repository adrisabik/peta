import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:peta_mobile/core/components/app_card.dart';
import 'package:peta_mobile/core/components/app_dialog.dart';
import 'package:peta_mobile/core/components/app_tap_animation.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/main.dart';

class MachineHistoryDetailView extends StatelessWidget {
  const MachineHistoryDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildApprovalBanner(context),
        const SizedBox(height: 24),
        _buildTransferInfo(context),
        const SizedBox(height: 24),
        _buildTransferStock(context),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildApprovalBanner(BuildContext context) {
    return AppDefaultCard(
      padding: const EdgeInsets.all(16),
      backgroundCardColor: const Color(0xFFD1FAE5),
      borderRadius: 12,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              color: Color(0xFF10B981),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check,
              color: Colors.white,
              size: 12,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Already Approve Transfer , Machine On your hand',
              style: appTextTheme(context).labelMedium?.copyWith(
                    color: const Color(0xFF065F46),
                    fontWeight: FontWeight.w400,
                  ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransferInfo(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Transfer Number
        Text(
          'Transfer Number',
          style: appTextTheme(context).labelMedium?.copyWith(
                color: appColorScheme(context).onSurfaceVariant,
                fontWeight: FontWeight.w300,
              ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            SvgPicture.asset(
              AppAssets.arrowChangeIcon,
              width: 16,
              height: 16,
              colorFilter: ColorFilter.mode(
                appColorScheme(context).primary,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'STPTRNR|092025|00014',
              style: appTextTheme(context).bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        // Transfer From
        Text(
          'Transfer From',
          style: appTextTheme(context).labelMedium?.copyWith(
                color: appColorScheme(context).onSurfaceVariant,
                fontWeight: FontWeight.w300,
              ),
        ),
        const SizedBox(height: 0),
        AppTapAnimation(
          onTap: () => _showTransferFromDialog(context),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Sujarwa 56 (10469854X)',
                  style: appTextTheme(context).bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ),
              Container(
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
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Divider(),
        const SizedBox(height: 24),
        // Approval Request Transfer
        Text(
          'Approval Request Transfer',
          style: appTextTheme(context).labelMedium?.copyWith(
                color: appColorScheme(context).onSurfaceVariant,
                fontWeight: FontWeight.w300,
              ),
        ),
        const SizedBox(height: 0),
        AppTapAnimation(
          onTap: () => _showApprovalDialog(context),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Roy Ricardo (10469854X)',
                  style: appTextTheme(context).bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ),
              Container(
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
            ],
          ),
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
          style: appTextTheme(context).bodyLarge?.copyWith(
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
                        'From',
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
                      'Transfer',
                      '1',
                    ),
                    const SizedBox(height: 12),
                    _buildMachineItemRow(
                      context,
                      'Move 2500',
                      'SN : 3545889754666',
                      'TID : CI458258',
                      'Merchant',
                      '1',
                    ),
                    const SizedBox(height: 12),
                    _buildMachineItemRow(
                      context,
                      'Move 2500',
                      'SN : 3545889754777',
                      'TID : CI458784',
                      'Pulling',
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
                        Text(
                          'Total',
                          style: appTextTheme(context).bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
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

  Widget _buildMachineItemRow(
    BuildContext context,
    String name,
    String sn,
    String tid,
    String from,
    String qty,
  ) {
    return AppTapAnimation(
      onTap: () => _showMachineDetailsDialog(context, name, sn, tid, from),
      child: Row(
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
              from,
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
      ),
    );
  }

  void _showTransferFromDialog(BuildContext context) {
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
                  'Technician Transfer Profile',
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
            // Profile Picture
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: const Color(0xFFBFDBFE),
                shape: BoxShape.circle,
              ),
              child: ClipOval(
                child: Image.network(
                  'https://i.pravatar.cc/200?img=33',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.person,
                      size: 50,
                      color: appColorScheme(context).primary,
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Sujarwa',
              style: appTextTheme(context).titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            Text(
              '10469854X',
              style: appTextTheme(context).bodyMedium?.copyWith(
                    color: appColorScheme(context).onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 24),
            Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Phone Number',
                    style: appTextTheme(context).bodySmall?.copyWith(
                          color: appColorScheme(context).onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '081213544646',
                    style: appTextTheme(context).bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Email',
                    style: appTextTheme(context).bodySmall?.copyWith(
                          color: appColorScheme(context).onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'dicky@gmail.com',
                    style: appTextTheme(context).bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ],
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
                  'Technician Transfer Profile',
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
            // Profile Picture
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: const Color(0xFFBFDBFE),
                shape: BoxShape.circle,
              ),
              child: ClipOval(
                child: Image.network(
                  'https://i.pravatar.cc/200?img=12',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.person,
                      size: 50,
                      color: appColorScheme(context).primary,
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Roy Ricardo',
              style: appTextTheme(context).titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            Text(
              '10469854X',
              style: appTextTheme(context).bodyMedium?.copyWith(
                    color: appColorScheme(context).onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 24),
            Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Phone Number',
                    style: appTextTheme(context).bodySmall?.copyWith(
                          color: appColorScheme(context).onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '081213544646',
                    style: appTextTheme(context).bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Email',
                    style: appTextTheme(context).bodySmall?.copyWith(
                          color: appColorScheme(context).onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'roy@gmail.com',
                    style: appTextTheme(context).bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showMachineDetailsDialog(
    BuildContext context,
    String machineName,
    String sn,
    String tid,
    String from,
  ) {
    showDialog(
      context: context,
      builder: (context) => AppDialog(
        body: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Machine Details',
                  style: appTextTheme(context).titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: appColorScheme(context).primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    from,
                    style: appTextTheme(context).labelSmall?.copyWith(
                          color: appColorScheme(context).primary,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Machine Number
            Text(
              'Machine Number*',
              style: appTextTheme(context).bodySmall?.copyWith(
                    color: appColorScheme(context).onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              sn,
              style: appTextTheme(context).bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
            ),
            const SizedBox(height: 16),
            // Machine
            Text(
              'Machine*',
              style: appTextTheme(context).bodySmall?.copyWith(
                    color: appColorScheme(context).onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              machineName,
              style: appTextTheme(context).bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
            ),
            const SizedBox(height: 16),
            // Machine TID
            Text(
              'Machine TID',
              style: appTextTheme(context).bodySmall?.copyWith(
                    color: appColorScheme(context).onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              tid,
              style: appTextTheme(context).bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
            ),
            const SizedBox(height: 16),
            // Images
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: Image.network(
                        'https://images.unsplash.com/photo-1563013544-824ae1b704d3?w=400',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: appColorScheme(context).surfaceContainerHighest,
                            child: Icon(
                              Icons.image,
                              size: 50,
                              color: appColorScheme(context).onSurfaceVariant,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: Image.network(
                        'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=400',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: appColorScheme(context).surfaceContainerHighest,
                            child: Icon(
                              Icons.image,
                              size: 50,
                              color: appColorScheme(context).onSurfaceVariant,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Condition
            Text(
              'Condition*',
              style: appTextTheme(context).bodySmall?.copyWith(
                    color: appColorScheme(context).onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              'Broken',
              style: appTextTheme(context).bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
