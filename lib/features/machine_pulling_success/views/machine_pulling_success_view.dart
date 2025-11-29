import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:peta_mobile/core/components/app_button.dart';
import 'package:peta_mobile/core/components/app_card.dart';
import 'package:peta_mobile/core/router/app_router_name.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/main.dart';

class MachinePullingSuccessView extends StatelessWidget {
  const MachinePullingSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppAssets.loginBackground),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                appColorScheme(context).onPrimaryContainer.withValues(alpha: 0.9),
                appColorScheme(context).primary.withValues(alpha: 0.05),
                appColorScheme(context).onPrimaryContainer.withValues(alpha: 0.9),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
        Center(
          child: ListView(
            children: [
              AppDefaultCard(
                margin: const EdgeInsets.fromLTRB(16, 64, 16, 32),
                borderRadius: 24,
                child: Column(
                  children: [
                    Transform.translate(
                      offset: const Offset(0, -40),
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: const BoxDecoration(
                          color: Color(0xFF4ECDC4),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.check,
                          color: appColorScheme(context).surface,
                          size: 48,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                      child: Column(
                        children: [
                          Text(
                            'Successful!',
                            style: appTextTheme(context).titleLarge?.copyWith(
                                  color: const Color(0xFF7C6DFF),
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 8),
                          // Pulling Stock from Merchant
                          Text(
                            'Pulling Stock from\nMerchant',
                            textAlign: TextAlign.center,
                            style: appTextTheme(context).titleLarge?.copyWith(
                                  color: appColorScheme(context).onSurface,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          const SizedBox(height: 16),
                          // Date and time
                          Text(
                            'Minggu, 20 September 2025 , 15.00pm',
                            style: appTextTheme(context).bodyMedium?.copyWith(
                                  color: appColorScheme(context).onSurfaceVariant,
                                ),
                          ),
                          const SizedBox(height: 4),
                          // Number
                          Text(
                            'Number STPPS|092025|00012',
                            style: appTextTheme(context).bodyMedium?.copyWith(
                                  color: appColorScheme(context).onSurfaceVariant,
                                ),
                          ),
                          const SizedBox(height: 24),
                          Divider(
                            color: appColorScheme(context).outlineVariant,
                            thickness: 1,
                          ),
                          const SizedBox(height: 16),
                          // Pulling Stock Summary
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Pulling Stock Summary',
                              style: appTextTheme(context).bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          _buildMachineSection(context),
                          const SizedBox(height: 16),
                          _buildProductSection(context),
                          const SizedBox(height: 16),
                          _buildNoteSection(context),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: AppButton(
                  label: 'Continue',
                  onTap: () {
                    context.go('${AppRouterName.dashboard}?index=2');
                  },
                  type: AppButtonType.secondary,
                  size: AppButtonSize.medium,
                  isFullWidth: true,
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ],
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
        const SizedBox(height: 8),
        Text(
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
          style: appTextTheme(context).bodySmall,
        ),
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
                      flex: 2,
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
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: appTextTheme(context).bodySmall,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                ),
                if (number != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    number,
                    style: appTextTheme(context).labelMedium?.copyWith(
                          color: appColorScheme(context).onSurfaceVariant,
                        ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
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
              style: appTextTheme(context).bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}
