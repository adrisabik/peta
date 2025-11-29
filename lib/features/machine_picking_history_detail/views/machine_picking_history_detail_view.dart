import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:peta_mobile/core/components/app_card.dart';
import 'package:peta_mobile/core/components/app_snackbar.dart';
import 'package:peta_mobile/core/components/app_tap_animation.dart';
import 'package:peta_mobile/core/router/app_router_name.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/main.dart';

class MachinePickingHistoryDetailView extends StatelessWidget {
  const MachinePickingHistoryDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _buildStatusBanner(context),
              const SizedBox(height: 24),
              _buildRequestInfo(context),
              const SizedBox(height: 24),
              _buildProvidingRequirement(context),
              const SizedBox(height: 24),
              _buildProductSection(context),
              const SizedBox(height: 24),
              _buildNoteSection(context),
              const SizedBox(height: 24),
            ],
          ),
        ),
        _buildSignButton(context),
      ],
    );
  }

  Widget _buildStatusBanner(BuildContext context) {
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
              size: 16,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'One step closer to Transfer on your Hand,',
              style: appTextTheme(context).bodySmall?.copyWith(
                    color: const Color(0xFF065F46),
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
        // Request From
        Text(
          'Request From',
          style: appTextTheme(context).labelMedium?.copyWith(
                color: appColorScheme(context).onSurfaceVariant,
                fontWeight: FontWeight.w300,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          'Roy Ricardo (10469854X)',
          style: appTextTheme(context).bodyMedium?.copyWith(
                fontWeight: FontWeight.w400,
              ),
        ),
        const SizedBox(height: 20),
        // Request Checking
        Text(
          'Request Checking',
          style: appTextTheme(context).labelMedium?.copyWith(
                color: appColorScheme(context).onSurfaceVariant,
                fontWeight: FontWeight.w300,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          'Date : Minggu, 13 September 2025 , 15.00pm',
          style: appTextTheme(context).bodyMedium?.copyWith(
                fontWeight: FontWeight.w400,
              ),
        ),
        const SizedBox(height: 2),
        Text(
          'Warehouse : Fufu Fafa 66',
          style: appTextTheme(context).bodyMedium?.copyWith(
                fontWeight: FontWeight.w400,
              ),
        ),
        const SizedBox(height: 2),
        Text(
          'Branch : Solo',
          style: appTextTheme(context).bodyMedium?.copyWith(
                fontWeight: FontWeight.w400,
              ),
        ),
      ],
    );
  }

  Widget _buildProvidingRequirement(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Providing Requirement',
          style: appTextTheme(context).bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 16),
        // Providing by
        Text(
          'Providing by',
          style: appTextTheme(context).labelMedium?.copyWith(
                color: appColorScheme(context).onSurfaceVariant,
                fontWeight: FontWeight.w300,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          'Sisilia Picanso (3548231)',
          style: appTextTheme(context).bodyMedium?.copyWith(
                fontWeight: FontWeight.w400,
              ),
        ),
        const SizedBox(height: 2),
        Text(
          'Warehouse Staff Incharge',
          style: appTextTheme(context).bodySmall?.copyWith(
                color: appColorScheme(context).onSurfaceVariant,
              ),
        ),
        const SizedBox(height: 24),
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
                        'Qty',
                        textAlign: TextAlign.center,
                        style: appTextTheme(context).bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                    SizedBox(
                      width: 50,
                      child: Text(
                        'Check',
                        textAlign: TextAlign.center,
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
                      '1',
                      true,
                    ),
                    const SizedBox(height: 12),
                    _buildMachineItemRow(
                      context,
                      'Move 2500',
                      'SN : 3545889754666',
                      'TID : CI458258',
                      '1',
                      true,
                    ),
                    const SizedBox(height: 12),
                    _buildMachineItemRow(
                      context,
                      'Move 2500',
                      'SN : 3545889754777',
                      'TID : CI458784',
                      '1',
                      false,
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
                        Expanded(
                          child: Text(
                            '3',
                            textAlign: TextAlign.center,
                            style: appTextTheme(context).bodySmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                        const SizedBox(width: 50),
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
    String qty,
    bool isChecked,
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
            qty,
            textAlign: TextAlign.center,
            style: appTextTheme(context).bodySmall,
          ),
        ),
        SizedBox(
          width: 50,
          child: Center(
            child: isChecked
                ? Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Color(0xFF10B981),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 16,
                    ),
                  )
                : AppTapAnimation(
                  onTap: () async {
                    final result = await context.push(AppRouterName.scanMachine);
                    // final result = await context.push(AppRouterName.scannerMultiple);
                    if (result != null) {
                      print("Barcode Machine: $result");
                      AppSnackBar.showSuccess(context, "Barcode scanned $result");
                    }
                  },
                  child: SvgPicture.asset(
                      AppAssets.barcodeScannerIcon,
                      width: 24,
                      height: 24,
                      colorFilter: ColorFilter.mode(
                        appColorScheme(context).primary,
                        BlendMode.srcIn,
                      ),
                    ),
                ),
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
                      'Number : 082298213393',
                      '1',
                    ),
                    const SizedBox(height: 8),
                    _buildProductSubItemRow(
                      context,
                      'Telkomsel Simcard',
                      'Number : 082298219494',
                      '1',
                    ),
                    const SizedBox(height: 8),
                    _buildProductSubItemRow(
                      context,
                      'XL Simcard',
                      'Number : 081985421919',
                      '1',
                    ),
                    const SizedBox(height: 8),
                    _buildProductSubItemRow(
                      context,
                      'XL Simcard',
                      'Number : 081985421818',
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
                      'Regular',
                      null,
                      '3',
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
                      '3',
                    ),
                    const SizedBox(height: 12),
                    // Other
                    Text(
                      'Other',
                      style: appTextTheme(context).bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 8),
                    _buildProductSubItemRow(
                      context,
                      'Thermal',
                      null,
                      '16',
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
                        SizedBox(
                          width: 40,
                          child: Text(
                            '26',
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
                    style: appTextTheme(context).labelMedium?.copyWith(
                          color: appColorScheme(context).onSurfaceVariant,
                        ),
                  ),
                ],
              ],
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
            'Terdapat Penambahan Simcard dikarenakan ada kebutuhan request kunjungan',
            style: appTextTheme(context).bodyMedium?.copyWith(
                  color: appColorScheme(context).onSurfaceVariant,
                ),
          ),
        ),
      ],
    );
  }

  Widget _buildSignButton(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: appColorScheme(context).surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: AppTapAnimation(
        onTap: () async {
          final image = await context.push(
            AppRouterName.signature,
            extra: {
              'title': 'Confirmation Pick Check',
              'subtitle': 'Sign below to confirm the stock has been request Confirmation Pick Check',
              'userName': 'Roger Wijaya Kesuma (10469854X)',
              'initialSignature': null,
            },
          );
          if(image == null) {
            AppSnackBar.show(
              context,
              "Gagal mendapatkan tanda tangan, mohon coba lagi.",
              type: SnackBarType.danger,
            );
          } else {
            // context.push(AppRouterName.machineReturnSuccess);
            context.pop();
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
          decoration: BoxDecoration(
            color: const Color(0xFF0E9019),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Sign Confirmation Request Check',
                  textAlign: TextAlign.start,
                  style: appTextTheme(context).bodySmall?.copyWith(
                     fontWeight: FontWeight.w500,
                     color: appColorScheme(context).surface,
                   ),
                ),
              ),
              const SizedBox(width: 16),
              SvgPicture.asset(
                AppAssets.signatureIcon,
                width: 24.0,
                colorFilter: ColorFilter.mode(appColorScheme(context).surface, BlendMode.srcIn),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
