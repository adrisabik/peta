import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:peta_mobile/core/router/app_router_name.dart';
import 'package:peta_mobile/features/machine_history/views/machine_history_page.dart';
import 'package:peta_mobile/features/machine_history_detail/views/machine_history_detail_page.dart';
import 'package:peta_mobile/features/machine_picking/views/machine_picking_page.dart';
import 'package:peta_mobile/features/machine_picking_history/views/machine_picking_history_page.dart';
import 'package:peta_mobile/features/machine_picking_history_detail/views/machine_picking_history_detail_page.dart';
import 'package:peta_mobile/features/machine_picking_success/views/machine_picking_success_page.dart';
import 'package:peta_mobile/features/machine_pulling/views/machine_pulling_page.dart';
import 'package:peta_mobile/features/machine_pulling_history/views/machine_pulling_history_page.dart';
import 'package:peta_mobile/features/machine_pulling_history_detail/views/machine_pulling_history_detail_page.dart';
import 'package:peta_mobile/features/machine_pulling_success/views/machine_pulling_success_page.dart';
import 'package:peta_mobile/features/machine_return/views/machine_return_page.dart';
import 'package:peta_mobile/features/machine_return_success/views/machine_return_success_page.dart';
import 'package:peta_mobile/features/machine_stock/views/machine_stock_page.dart';
import 'package:peta_mobile/features/machine_transfer/views/machine_transfer_page.dart';
import 'package:peta_mobile/features/machine_transfer_history/views/machine_transfer_history_page.dart';
import 'package:peta_mobile/features/machine_transfer_history_detail/views/machine_transfer_history_detail_page.dart';
import 'package:peta_mobile/features/machine_transfer_success/views/machine_transfer_success_page.dart';
import 'package:peta_mobile/features/profile_qr/views/profile_qr_page.dart';
import 'package:peta_mobile/features/scanner/views/scanner_page.dart';
import 'package:peta_mobile/features/scanner_multiple/views/scanner_multiple_page.dart';
import 'package:peta_mobile/features/signature/views/signature_page.dart';

final machineRoutes = [
  GoRoute(
    path: AppRouterName.machineStock,
    name: 'machine-stock',
    builder: (context, state) => const MachineStockPage(),
  ),
  GoRoute(
    path: AppRouterName.machineHistory,
    name: 'machine-history',
    builder: (context, state) => const MachineHistoryPage()
  ),
  GoRoute(
    path: AppRouterName.machineHistoryDetail,
    name: 'machine-history-detail',
    builder: (context, state) => const MachineHistoryDetailPage(),
  ),
  GoRoute(
    path: AppRouterName.machinePickingHistory,
    name: 'machine-picking-history',
    builder: (context, state) {
      return MachinePickingHistoryPage(
        pageIndex: int.tryParse(state.uri.queryParameters['index'] ?? '0') ?? 0,
      );
    }
  ),
  GoRoute(
    path: AppRouterName.machinePickingHistoryDetail,
    name: 'machine-picking-history-detail',
    builder: (context, state) => const MachinePickingHistoryDetailPage(),
  ),
  GoRoute(
    path: AppRouterName.scanMachine,
    name: 'scan-machine',
    builder: (context, state) => ScannerPage(
      title: "Scan Barcode Mesin",
      formats: const [
        BarcodeFormat.code128,
        BarcodeFormat.code39,
      ],
    ),
  ),
  GoRoute(
    path: AppRouterName.scanTechnician,
    name: 'scan-technician',
    builder: (context, state) => ScannerPage(
      title: "Scan QR Teknisi",
      formats: const [BarcodeFormat.qrCode],
    ),
  ),
  GoRoute(
    path: AppRouterName.scanWarehouse,
    name: 'scan-warehouse',
    builder: (context, state) => ScannerPage(
      title: "Scan QR Warehouse",
      formats: const [BarcodeFormat.qrCode],
    ),
  ),
  GoRoute(
    path: AppRouterName.scannerMultiple,
    name: 'scanner-multiple',
    builder: (context, state) => const ScannerMultiplePage(
      scan1D: true,
      helperText: 'Scan multiple barcodes',
    ),
  ),
  GoRoute(
    path: AppRouterName.profileQr,
    name: 'profile-qr',
    builder: (context, state) => const ProfileQrPage(),
  ),
  GoRoute(
    path: AppRouterName.machinePicking,
    name: 'machine-picking',
    builder: (context, state) => const MachinePickingPage(),
  ),
  GoRoute(
    path: AppRouterName.machinePickingSuccess,
    name: 'machine-picking-success',
    builder: (context, state) => const MachinePickingSuccessPage(),
  ),
  GoRoute(
    path: AppRouterName.machineReturn,
    name: 'machine-return',
    builder: (context, state) => const MachineReturnPage(),
  ),
  GoRoute(
    path: AppRouterName.machineReturnSuccess,
    name: 'machine-return-success',
    builder: (context, state) => const MachineReturnSuccessPage(),
  ),
  GoRoute(
    path: AppRouterName.machineTransfer,
    name: 'machine-transfer',
    builder: (context, state) => const MachineTransferPage(),
  ),
  GoRoute(
    path: AppRouterName.machineTransferSuccess,
    name: 'machine-transfer-success',
    builder: (context, state) => const MachineTransferSuccessPage(),
  ),
  GoRoute(
    path: AppRouterName.machineTransferHistory,
    name: 'machine-transfer-history',
    builder: (context, state) {
      return MachineTransferHistoryPage(
        pageIndex: int.tryParse(state.uri.queryParameters['index'] ?? '0') ?? 0,
      );
    }
  ),
  GoRoute(
    path: AppRouterName.machineTransferHistoryDetail,
    name: 'machine-transfer-history-detail',
    builder: (context, state) => const MachineTransferHistoryDetailPage(),
  ),
  GoRoute(
    path: AppRouterName.signature,
    name: 'signature',
    builder: (context, state) {
      final extra = state.extra as Map<String, dynamic>?;
      
      return SignaturePage(
        title: extra?['title'] ?? 'E-Sign Transfer',
        subtitle: extra?['subtitle'] ?? 'Sign below to confirm',
        userName: extra?['userName'] ?? 'User',
        onSignatureConfirmed: (image) {
          // Handle signature confirmation
          Navigator.of(context).pop(image);
        },
        initialSignature: extra?['initialSignature'],
      );
    },
  ),
  GoRoute(
    path: AppRouterName.machinePulling,
    name: 'machine-pulling',
    builder: (context, state) => const MachinePullingPage(),
  ),
  GoRoute(
    path: AppRouterName.machinePullingSuccess,
    name: 'machine-pulling-success',
    builder: (context, state) => const MachinePullingSuccessPage(),
  ),
  GoRoute(
    path: AppRouterName.machinePullingHistory,
    name: 'machine-pulling-history',
    builder: (context, state) => const MachinePullingHistoryPage(),
  ),
  GoRoute(
    path: AppRouterName.machinePullingHistoryDetail,
    name: 'machine-pulling-history-detail',
    builder: (context, state) => const MachinePullingHistoryDetailPage(),
  ),
];
