import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:peta_mobile/core/components/app_bar.dart';
import 'package:peta_mobile/core/components/app_dialog.dart';
import 'package:peta_mobile/core/components/app_snackbar.dart';
import 'package:peta_mobile/core/router/app_router_name.dart';
import 'package:peta_mobile/core/utils/app_global_state.dart';
import 'package:peta_mobile/features/reset_password/logics/reset_password_cubit.dart';
import 'package:peta_mobile/features/reset_password/repositories/reset_password_repository.dart';
import 'package:peta_mobile/features/reset_password/views/reset_password_view.dart';
import 'package:peta_mobile/main.dart';
import 'package:simple_fontellico_progress_dialog/simple_fontico_loading.dart';

class ResetPasswordPage extends StatelessWidget {
  final String userId;
  final String resetToken;

  const ResetPasswordPage({
    super.key,
    required this.userId,
    required this.resetToken,
  });

  @override
  Widget build(BuildContext context) {
    final SimpleFontelicoProgressDialog dialog = SimpleFontelicoProgressDialog(
      context: context,
    );

    return Scaffold(
      appBar: AppBarComp.transparentAppBar(
        context, 
        isBackButton: true,
        backButtonColor: appColorScheme(context).onSurface,
      ),
      extendBodyBehindAppBar: true,
      body: BlocProvider(
        create: (context) => ResetPasswordCubit(
          ResetPasswordRepositoryImpl.create(),
        ),
        child: BlocListener<ResetPasswordCubit, ResetPasswordState>(
          listener: (context, state) {
            if (state.status.isShowDialogLoading) {
              const AppDialog().showLoadingDialog(context, dialog);
            }
            if (state.status.isError) {
              dialog.hide();
              AppSnackBar.show(
                context,
                state.message,
                type: SnackBarType.danger,
              );
            }
            if (state.status.isSuccessSubmit) {
              dialog.hide();
              AppSnackBar.show(
                context,
                state.message,
                type: SnackBarType.success,
              );
              context.go(AppRouterName.login);
            }
          },
          child: ResetPasswordView(
            userId: userId,
            resetToken: resetToken,
          ),
        ),
      ),
    );
  }
}