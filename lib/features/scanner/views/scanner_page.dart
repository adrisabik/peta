import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:peta_mobile/core/components/app_bar.dart';
import 'package:peta_mobile/core/components/app_dialog.dart';
import 'package:peta_mobile/core/components/app_snackbar.dart';
import 'package:peta_mobile/core/utils/app_global_state.dart';
import 'package:peta_mobile/features/scanner/logics/scanner_cubit.dart';
import 'package:peta_mobile/features/scanner/views/scanner_view.dart';
import 'package:peta_mobile/main.dart';
import 'package:simple_fontellico_progress_dialog/simple_fontico_loading.dart';

class ScannerPage extends StatelessWidget {
  final String title;
  final List<BarcodeFormat> formats;

  const ScannerPage({
    super.key,
    required this.title,
    required this.formats,
  });

  @override
  Widget build(BuildContext context) {
    final SimpleFontelicoProgressDialog dialog = SimpleFontelicoProgressDialog(
      context: context,
    );
    
    return Scaffold(
      backgroundColor: appColorScheme(context).onSurface,
      appBar: AppBarComp.transparentAppBar( 
        context,
        title: title,
      ),
      extendBodyBehindAppBar: true,
      body: BlocProvider(
        create: (_) => ScannerCubit(allowedFormats: formats)..init(),
        child: BlocListener<ScannerCubit, ScannerState>(
            listener: (context, state) {
              if (state.status.isError) {
                dialog.hide();
                AppSnackBar.show(
                  context,
                  state.errorMessage,
                  type: SnackBarType.danger,
                );
              }
              if (state.status.isShowDialogLoading) {
                const AppDialog().showLoadingDialog(context, dialog);
              }
              if (state.status.isHideDialogLoading) {
                dialog.hide();
              }
              if (state.status.isSuccessSubmit) {
                AppSnackBar.show(
                  context,
                  'Berhasil memindai kode ${state.scannerData?.value}',
                  type: SnackBarType.success,
                );
              }
            },
            child: ScannerView(),
          ),
      ),
    );
  }
}
