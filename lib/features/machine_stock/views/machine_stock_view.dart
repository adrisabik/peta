import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:peta_mobile/core/components/app_bar.dart';
import 'package:peta_mobile/core/components/app_button.dart';
import 'package:peta_mobile/core/components/app_card.dart';
import 'package:peta_mobile/core/components/app_snackbar.dart';
import 'package:peta_mobile/core/components/app_tap_animation.dart';
import 'package:peta_mobile/core/components/app_text_field.dart';
import 'package:peta_mobile/core/router/app_router_name.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/main.dart';

class MachineStockView extends StatefulWidget {
  const MachineStockView({super.key});

  @override
  State<MachineStockView> createState() => _MachineStockViewState();
}

class _MachineStockViewState extends State<MachineStockView> {
  final TextEditingController barcodeController = TextEditingController();

  @override
  void dispose() {
    barcodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery.removePadding(
      context: context,
      removeTop: true,
      child: ListView(
        children: [
          buildHeader(),
          buildStockHeader(context),
          Divider(
            color: appColorScheme(context).surfaceBright,
            thickness: 8,
            height: 48,
          ),
          buildBarcodeField(context),
          Divider(
            color: appColorScheme(context).surfaceBright,
            thickness: 8,
            height: 48,
          ),
          buildActionSections(context),
          const SizedBox(height: 84),
        ],
      ),
    );
  }

  Widget buildHeader() {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 108,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                appColorScheme(context).onPrimaryContainer,
                appColorScheme(context).primary,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: const [0.1, 1.0],
            ),
          ),
        ),
        Column(
          children: [
            const SizedBox(height: 28),
            AppBarComp.defaultAppBar(
              context,
              'Stock',
              isBackButton: false,
              backgroundColor: Colors.transparent,
              actions: [
                AppTapAnimation(
                  onTap: () {
                    context.push(AppRouterName.profileQr);
                  },
                  child: SvgPicture.asset(
                    AppAssets.barcodeScannerIcon,
                    width: 28.0,
                    colorFilter: ColorFilter.mode(appColorScheme(context).surface, BlendMode.srcIn),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                    radius: 16,
                    backgroundColor: appColorScheme(context).outline,
                    backgroundImage: AssetImage(AppAssets.avatarDummyImage),
                  ),
                const SizedBox(width: 16),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              height: 16,
              decoration: BoxDecoration(
                color: appColorScheme(context).surface,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget buildStockHeader(BuildContext context) {
    return AppDefaultCard(
      margin: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
            child: buildStockCard(
              context,
              'Machine',
              'On Hand',
              '3',
              appColorScheme(context).primary,
              AppAssets.edcIcon,
              () {
                context.push(AppRouterName.machineHistory);
              },
            ),
          ),
          Container(
            width: 1,
            height: 50,
            color: appColorScheme(context).outlineVariant,
            margin: const EdgeInsets.symmetric(horizontal: 20),
          ),
          Expanded(
            child: buildStockCard(
              context,
              'Product',
              'On Hand',
              '5',
              appColorScheme(context).primary,
              AppAssets.cableIcon,
              () {
                
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget buildStockCard(
    BuildContext context,
    String title,
    String subtitle,
    String count,
    Color color,
    String icon,
    VoidCallback onTap,
  ) {
    return AppTapAnimation(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(6),
            ),
            child: SvgPicture.asset(
              icon,
              width: 16,
              height: 16,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: appTextTheme(context).bodySmall?.copyWith(
                    color: appColorScheme(context).onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  subtitle,
                  style: appTextTheme(context).labelMedium?.copyWith(
                    color: appColorScheme(context).onSurface.withValues(alpha: 0.7),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 1,
            height: 31,
            color: appColorScheme(context).onSurface,
          ),
          const SizedBox(width: 18),
          Text(
            count,
            style: appTextTheme(context).headlineMedium?.copyWith(
              color: appColorScheme(context).onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildBarcodeField(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Free Scanning Machine Check',
            style: appTextTheme(context).bodySmall?.copyWith(
              color: appColorScheme(context).onSurface.withValues(alpha: 0.6),
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 8),
          AppValidatorTextField(
            controller: barcodeController,
            withUpperLabel: false,
            hintText: 'Type or Scan Barcode Machine Here',
            textFieldBorderStyle: TextFieldBorderStyle.fullBorder,
            suffixWidget: AppTapAnimation(
              onTap: () async {
                final result = await context.push(AppRouterName.scanMachine);
                // final result = await context.push(AppRouterName.scannerMultiple);
                if (result != null) {
                  print("Barcode Machine: $result");
                  AppSnackBar.showSuccess(context, "Barcode scanned $result");
                }
              },
              child: Container(
                margin: const EdgeInsets.all(8),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.qr_code_scanner,
                  color: appColorScheme(context).onSurfaceVariant,
                  size: 24,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildActionSections(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // buildMainActionCard(context),
          Row(
            children: [
              Expanded(
                child: buildActionCard(
                  context,
                  'Picking Stock From Warehouse',
                  AppAssets.stockPickingIcon,
                  () async {
                    final result = await context.push(AppRouterName.scanWarehouse);
                    if (result != null) {
                      context.push(AppRouterName.machinePicking);
                    }
                  },
                  () {
                    context.push(AppRouterName.machinePickingHistory);
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: buildActionCard(
                  context,
                  'Returning Stock From Warehouse',
                  AppAssets.stockPickingIcon,
                  () async {
                    final result = await context.push(AppRouterName.scanWarehouse);
                    if (result != null) {
                      context.push(AppRouterName.machineReturn);
                    }
                  },
                  () {
                    context.push('${AppRouterName.machinePickingHistory}?index=1');
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: buildActionCard(
                  context,
                  'Transfer Stock\nto Technician',
                  AppAssets.stockTransferIcon,
                  () async {
                    final result = await context.push(AppRouterName.scanTechnician);
                    if (result != null) {
                      context.push(AppRouterName.machineTransfer);
                    }
                  },
                  () {
                    context.push(AppRouterName.machineTransferHistory);
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: buildActionCard(
                  context,
                  'Pulling Stock from\nMerchant',
                  AppAssets.stockPullingIcon,
                  () {
                    context.push(AppRouterName.machinePulling);
                  },
                  () {
                    context.push(AppRouterName.machinePullingHistory);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildMainActionCard(BuildContext context) {
    return AppDefaultCard(
      padding: const EdgeInsets.all(16),
      onTap: () {
        
      },
      child: Column(
        children: [
          const SizedBox(height: 24),
          SvgPicture.asset(
            AppAssets.stockPickingIcon,
            width: 32.0,
          ),
          const SizedBox(height: 12),
          Text(
            'Picking and Return Stock From Warehouse',
            textAlign: TextAlign.center,
            style: appTextTheme(context).labelMedium?.copyWith(
              fontWeight: FontWeight.w400,
              color: appColorScheme(context).onSurface,
            ),
          ),
          const SizedBox(height: 20),
          AppButton(
            label: '',
            onTap: () {
              context.push(AppRouterName.machinePickingHistory);
            },
            type: AppButtonType.primaryContainer,
            size: AppButtonSize.small,
            isFullWidth: true,
            prefixIcon: SvgPicture.asset(
              AppAssets.clipboardIcon,
              width: 24.0,
            ),
            isShadow: false,
          ),
        ],
      ),
    );
  }

  Widget buildActionCard(
    BuildContext context,
    String title,
    String icon,
    VoidCallback onTap,
    VoidCallback onTapHistory,
  ) {
    return AppDefaultCard(
      padding: const EdgeInsets.all(16),
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            icon,
            width: 32.0,
          ),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: appTextTheme(context).labelMedium?.copyWith(
              fontWeight: FontWeight.w400,
              color: appColorScheme(context).onSurface,
            ),
          ),
          const SizedBox(height: 20),
          AppButton(
            label: '',
            onTap: onTapHistory,
            type: AppButtonType.primaryContainer,
            size: AppButtonSize.small,
            isFullWidth: true,
            prefixIcon: SvgPicture.asset(
              AppAssets.clipboardIcon,
              width: 24.0,
            ),
            isShadow: false,
          ),
        ],
      ),
    );
  }
}