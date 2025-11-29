import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:peta_mobile/core/components/app_bar.dart';
import 'package:peta_mobile/core/components/app_dialog.dart';
import 'package:peta_mobile/core/components/app_snackbar.dart';
import 'package:peta_mobile/core/repositories/authentication_repository.dart';
import 'package:peta_mobile/core/utils/app_global_state.dart';
import 'package:peta_mobile/features/login/logics/login_cubit.dart';
import 'package:peta_mobile/features/login/views/login_view.dart';
import 'package:peta_mobile/main.dart';
import 'package:simple_fontellico_progress_dialog/simple_fontico_loading.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  static RouteSettings routeSettings() => const RouteSettings(name: "/login");

  @override
  Widget build(BuildContext context) {
    final SimpleFontelicoProgressDialog dialog = SimpleFontelicoProgressDialog(
      context: context,
    );

    return Scaffold(
      // resizeToAvoidBottomInset: false,
      extendBodyBehindAppBar: true,
      appBar: AppBarComp.transparentAppBar(
        context,
        actions: [
          Icon(
            Icons.info_outline,
            size: 24,
            color: appColorScheme(context).surface,
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: BlocProvider(
          create:
              (context) => LoginCubit(
                RepositoryProvider.of<AuthenticationRepository>(context),
              ),
          child: BlocListener<LoginCubit, LoginState>(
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
                  'Login Berhasil',
                  type: SnackBarType.success,
                );
              }
            },
            child: LoginView(),
          ),
        ),
    );
  }
}
