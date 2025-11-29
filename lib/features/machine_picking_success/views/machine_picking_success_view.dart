import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:peta_mobile/core/components/app_button.dart';
import 'package:peta_mobile/core/components/app_card.dart';
import 'package:peta_mobile/core/router/app_router_name.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/main.dart';

class MachinePickingSuccessView extends StatelessWidget {
  const MachinePickingSuccessView({super.key});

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
                        decoration: BoxDecoration(
                          color: const Color(0xFF4ECDC4),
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
                                  color: appColorScheme(context).primary,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 8),
                          // Stock Request Submitted
                          Text(
                            'Stock Request\nSubmitted',
                            textAlign: TextAlign.center,
                            style: appTextTheme(context).titleLarge?.copyWith(
                                  color: appColorScheme(context).onSurface,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          const SizedBox(height: 16),
                          // Date and time
                          Text(
                            'Minggu, 13 September 2025 , 15.00pm',
                            style: appTextTheme(context).bodyMedium?.copyWith(
                                  color: appColorScheme(context).onSurfaceVariant,
                                ),
                          ),
                          const SizedBox(height: 4),
                          // Number
                          Text(
                            'Number STPPCK|092025|00012',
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
                          // Request Summary
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Request Summary',
                              style: appTextTheme(context).bodyLarge?.copyWith(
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Item',
                      style: appTextTheme(context).bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    Text(
                      'Qty',
                      style: appTextTheme(context).bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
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
                    _buildItemRow(context, 'Move 3500', '1'),
                    const SizedBox(height: 8),
                    _buildItemRow(context, 'Move 2500', '2'),
                    Divider(
                      color: appColorScheme(context).outlineVariant,
                      height: 36,
                    ),
                    // Total
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total',
                          style: appTextTheme(context).bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        Text(
                          '3',
                          style: appTextTheme(context).bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Item',
                      style: appTextTheme(context).bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    Text(
                      'Qty',
                      style: appTextTheme(context).bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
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
                    _buildSubItemRow(context, 'Telkomsel Simcard', '2'),
                    const SizedBox(height: 4),
                    _buildSubItemRow(context, 'XL Simcard', '2'),
                    const SizedBox(height: 12),
                    // Kepala Adapter
                    Text(
                      'Kepala Adapter',
                      style: appTextTheme(context).bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 8),
                    _buildSubItemRow(context, 'Regular', '3'),
                    const SizedBox(height: 12),
                    // Kabel
                    Text(
                      'Kabel',
                      style: appTextTheme(context).bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 8),
                    _buildSubItemRow(context, 'Regular', '3'),
                    const SizedBox(height: 12),
                    // Other
                    Text(
                      'Other',
                      style: appTextTheme(context).bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 8),
                    _buildSubItemRow(context, 'Thermal', '16'),
                    const SizedBox(height: 12),
                    Divider(
                      color: appColorScheme(context).outlineVariant,
                    ),
                    const SizedBox(height: 12),
                    // Total
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total',
                          style: appTextTheme(context).bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        Text(
                          '26',
                          style: appTextTheme(context).bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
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

  Widget _buildItemRow(BuildContext context, String name, String qty) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          name,
          style: appTextTheme(context).bodySmall,
        ),
        Text(
          qty,
          style: appTextTheme(context).bodySmall,
        ),
      ],
    );
  }

  Widget _buildSubItemRow(BuildContext context, String name, String qty) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 4,
                height: 4,
                decoration: BoxDecoration(
                  color: appColorScheme(context).onSurfaceVariant,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                name,
                style: appTextTheme(context).bodySmall,
              ),
            ],
          ),
          Text(
            qty,
            style: appTextTheme(context).bodySmall,
          ),
        ],
      ),
    );
  }
}
