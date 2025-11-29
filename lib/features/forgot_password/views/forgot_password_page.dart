import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:peta_mobile/core/components/app_bar.dart';
import 'package:peta_mobile/core/components/app_dialog.dart';
import 'package:peta_mobile/core/components/app_snackbar.dart';
import 'package:peta_mobile/core/router/app_router_name.dart';
import 'package:peta_mobile/core/utils/app_global_state.dart';
import 'package:peta_mobile/features/forgot_password/logics/forgot_password_cubit.dart';
import 'package:peta_mobile/features/forgot_password/repositories/forgot_password_repository.dart';
import 'package:peta_mobile/features/forgot_password/views/forgot_password_view.dart';
import 'package:peta_mobile/main.dart';
import 'package:simple_fontellico_progress_dialog/simple_fontico_loading.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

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
        create: (context) => ForgotPasswordCubit(
          ForgotPasswordRepositoryImpl.create(),
        ),
        child: BlocListener<ForgotPasswordCubit, ForgotPasswordState>(
          listener: (context, state) {
            if (state.status.isError) {
              dialog.hide();
              AppSnackBar.show(
                context,
                state.message,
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
                state.message,
                type: SnackBarType.success,
              );
              context.push('${AppRouterName.otpPassword}/${state.email}');
            }
          },
          child: ForgotPasswordView(),
        ),
      ),
    );
  }
}