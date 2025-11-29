import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:peta_mobile/core/components/app_button.dart';
import 'package:peta_mobile/core/components/app_snackbar.dart';
import 'package:peta_mobile/core/components/app_text_field.dart';
import 'package:peta_mobile/core/themes/app_size.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/core/utils/app_regex.dart';
import 'package:peta_mobile/features/reset_password/logics/reset_password_cubit.dart';
import 'package:peta_mobile/features/reset_password/repositories/reset_password_request.dart';
import 'package:peta_mobile/main.dart';

class ResetPasswordView extends StatefulWidget {
  final String userId;
  final String resetToken;

  const ResetPasswordView({
    super.key,
    required this.userId,
    required this.resetToken,
  });

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  bool isObscureNewPassword = true;
  bool isObscureConfirmPassword = true;

  Widget newPasswordField() {
    return AppValidatorTextField(
      controller: newPasswordController,
      withUpperLabel: false,
      labelText: "Kata Sandi Baru",
      hintText: "Masukan kata sandi baru",
      inputType: TextInputType.visiblePassword,
      isObscure: isObscureNewPassword,
      isMandatory: true,
      contentPadding: ContentPadding.v20h16,
      suffixWidget: InkWell(
        onTap: () {
          setState(() {
            isObscureNewPassword = !isObscureNewPassword;
          });
        },
        child: Icon(
          isObscureNewPassword ? Icons.visibility_off : Icons.visibility,
          color: appColorScheme(context).outline,
        ),
      ),
      validator: (value) {
        return AppRegex().validatorMandatory(
            "Kata Sandi Baru", value, RegexType.defaultValidation);
      },
    );
  }

  Widget confirmPasswordField() {
    return AppValidatorTextField(
      controller: confirmPasswordController,
      withUpperLabel: false,
      labelText: "Konfirmasi Kata Sandi",
      hintText: "Masukan ulang kata sandi baru",
      inputType: TextInputType.visiblePassword,
      isObscure: isObscureConfirmPassword,
      isMandatory: true,
      contentPadding: ContentPadding.v20h16,
      suffixWidget: InkWell(
        onTap: () {
          setState(() {
            isObscureConfirmPassword = !isObscureConfirmPassword;
          });
        },
        child: Icon(
          isObscureConfirmPassword ? Icons.visibility_off : Icons.visibility,
          color: appColorScheme(context).outline,
        ),
      ),
      validator: (value) {
        return AppRegex().validatorMandatory(
            "Konfirmasi Kata Sandi", value, RegexType.defaultValidation);
      },
    );
  }

  Widget body() {
    return Form(
      key: formKey,
      child: ListView(
          children: [
            SvgPicture.asset(
              AppAssets.passwordIllustration,
              width: context.screenWidth * 0.6,
            ),
            const SizedBox(height: 32),
            Text(
              'Ubah Kata Sandi',
              textAlign: TextAlign.start,
              style: appTextTheme(context).headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: appColorScheme(context).secondary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Masukkan kata sandi baru Anda di bawah ini.',
              textAlign: TextAlign.start,
              style: appTextTheme(context).bodySmall?.copyWith(
                fontWeight: FontWeight.w400,
                color: appColorScheme(context).surfaceDim,
              ),
            ),
            const SizedBox(height: 36),
            newPasswordField(),
            const SizedBox(height: 20),
            confirmPasswordField(),
            const SizedBox(height: 40),
            BlocBuilder<ResetPasswordCubit, ResetPasswordState>(
              builder: (context, state) {
                return AppButton(
                  label: 'Ubah Kata Sandi',
                  onTap: () {
                    if (!formKey.currentState!.validate()) {
                      return;
                    }
                    if (newPasswordController.text !=
                        confirmPasswordController.text) {
                      AppSnackBar.show(
                        context,
                        "Kata Sandi Baru dan Konfirmasi Kata Sandi tidak cocok",
                        type: SnackBarType.danger,
                      );
                      return;
                    }
                    final request = ResetPasswordRequest(
                      userId: widget.userId,
                      resetToken: widget.resetToken,
                      newPassword: newPasswordController.text,
                      newPasswordConfirmation:
                          confirmPasswordController.text,
                    );
                    context
                        .read<ResetPasswordCubit>()
                        .postForgotPasswordReset(request);
                  },
                  type: AppButtonType.primary,
                  size: AppButtonSize.medium,
                  isFullWidth: true,
                );
              },
            ),
            const SizedBox(height: 48),
          ],
        ),
    );
  }
    
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: appColorScheme(context).surface,
        image: DecorationImage(
          image: AssetImage(AppAssets.circle3Background),
          fit: BoxFit.cover,
          opacity: 0.7,
        ),
      ),
      child: body(),
    );
  }
}