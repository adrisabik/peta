import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:peta_mobile/core/components/app_bar.dart';
import 'package:peta_mobile/core/components/app_dialog.dart';
import 'package:peta_mobile/core/components/app_snackbar.dart';
import 'package:peta_mobile/core/utils/app_global_state.dart';
import 'package:peta_mobile/features/example_list_grid/logics/example_list_grid_bloc.dart';
import 'package:peta_mobile/features/example_list_grid/repositories/example_list_grid_repository.dart';
import 'package:peta_mobile/features/example_list_grid/views/example_list_grid_view.dart';
import 'package:simple_fontellico_progress_dialog/simple_fontico_loading.dart';

class ExampleListGridPage extends StatelessWidget {
  const ExampleListGridPage({super.key});

  @override
  Widget build(BuildContext context) {
    final SimpleFontelicoProgressDialog dialog = SimpleFontelicoProgressDialog(
      context: context,
    );

    return Scaffold(
      appBar: AppBarComp.defaultAppBar(
        context,
        'Example List Grid',
      ),
      body: SafeArea(
        child: BlocProvider(
          create:
              (context) =>
                  ExampleListGridBloc(ExampleListGridRepositoryImpl.create())
                    ..add(ExampleListGridFetched(isInit: true)),
          child: BlocListener<ExampleListGridBloc, ExampleListGridState>(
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
            child: const ExampleListGridView(),
            // child: const Placeholder(),
          ),
        ),
      ),
    );
  }
}