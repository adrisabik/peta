import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:peta_mobile/core/components/app_button.dart';
import 'package:peta_mobile/core/components/app_dialog.dart';
import 'package:peta_mobile/core/components/app_snackbar.dart';
import 'package:peta_mobile/core/repositories/authentication_repository.dart';
import 'package:peta_mobile/core/utils/app_global_state.dart';
import 'package:peta_mobile/features/profile/logics/profile_cubit.dart';
import 'package:simple_fontellico_progress_dialog/simple_fontico_loading.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileCubit(
        context.read<AuthenticationRepository>(),
      ),
      child: const ProfileView(),
    );
  }
}

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final SimpleFontelicoProgressDialog dialog = SimpleFontelicoProgressDialog(
      context: context,
    );
    
    return BlocListener<ProfileCubit, ProfileState>(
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
            'Logout Berhasil',
            type: SnackBarType.success,
          );
        }
      },
      child: Center(
        child: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: AppButton(
                label: 'Logout',
                onTap: () {
                  context.read<ProfileCubit>().logout();
                },
                type: AppButtonType.error,
                size: AppButtonSize.medium,
                isFullWidth: true,
              ),
            );
          },
        ),
      ),
    );
  }
}
