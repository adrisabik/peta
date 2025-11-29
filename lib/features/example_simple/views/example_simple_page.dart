import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:peta_mobile/core/components/app_bar.dart';
import 'package:peta_mobile/core/components/app_dialog.dart';
import 'package:peta_mobile/core/components/app_snackbar.dart';
import 'package:peta_mobile/core/services/example_simple/example_simple_service.dart';
import 'package:peta_mobile/core/utils/app_global_state.dart';
import 'package:peta_mobile/features/example_simple/logics/example_simple_cubit.dart';
import 'package:peta_mobile/features/example_simple/views/example_simple_view.dart';
import 'package:simple_fontellico_progress_dialog/simple_fontico_loading.dart';

class ExampleSimplePage extends StatelessWidget {
  const ExampleSimplePage({super.key});

  @override
  Widget build(BuildContext context) {
    final SimpleFontelicoProgressDialog dialog = SimpleFontelicoProgressDialog(
      context: context,
    );

    return Scaffold(
      appBar: AppBarComp.defaultAppBar(context, 'Example Simple'),
      body: BlocProvider(
        create:
            (context) => ExampleSimpleCubit(ExampleSimpleServiceImpl.create())..init(),
        child: BlocListener<ExampleSimpleCubit, ExampleSimpleState>(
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
          },
          child: const ExampleSimpleView(),
        ),
      ),
    );
  }
}
