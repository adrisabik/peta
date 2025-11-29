import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:peta_mobile/core/components/app_bar.dart';
import '../logics/scanner_multiple_cubit.dart';
import 'scanner_multiple_view.dart';

class ScannerMultiplePage extends StatelessWidget {
  final bool scan1D;
  final String helperText;

  const ScannerMultiplePage({
    super.key,
    this.scan1D = false,
    this.helperText = "Arahkan kamera ke barcode",
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBarComp.transparentAppBar(
        context,
        title: 'Scanner Multiple Barcode',
      ),
      body: BlocProvider(
        create: (_) => ScannerMultipleCubit(),
        child: ScannerMultipleView(
          scan1D: scan1D,
          helperText: helperText,
        ),
      ),
    );
  }
}
