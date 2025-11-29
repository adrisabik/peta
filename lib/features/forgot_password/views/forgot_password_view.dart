import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:peta_mobile/core/components/app_button.dart';
import 'package:peta_mobile/core/components/app_text_field.dart';
import 'package:peta_mobile/core/themes/app_size.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/core/utils/app_regex.dart';
import 'package:peta_mobile/features/forgot_password/logics/forgot_password_cubit.dart';
import 'package:peta_mobile/main.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();

  Widget emailField() {
    return AppValidatorTextField(
      controller: emailController,
      withUpperLabel: false,
      labelText: "Email",
      hintText: "Masukan Email",
      inputType: TextInputType.emailAddress,
      isMandatory: true,
      contentPadding: ContentPadding.v20h16,
      validator: (value) {
        return AppRegex().validatorMandatory(
            "Email", value, RegexType.email);
      },
    );
  }

  Widget body() {
    return Form(
      key: formKey,
      child: ListView(
          children: [
            const SizedBox(height: kToolbarHeight + 40),
            SvgPicture.asset(
              AppAssets.passwordIllustration,
              width: context.screenWidth * 0.6,
            ),
            const SizedBox(height: 32),
            Text(
              'Lupa Kata Sandi',
              textAlign: TextAlign.start,
              style: appTextTheme(context).headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: appColorScheme(context).secondary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Masukkan email terdaftar Anda. Kami akan mengirimkan OTP untuk mengatur ulang kata sandi."',
              textAlign: TextAlign.start,
              style: appTextTheme(context).bodySmall?.copyWith(
                fontWeight: FontWeight.w400,
                color: appColorScheme(context).surfaceDim,
              ),
            ),
            const SizedBox(height: 36),
            emailField(),
            const SizedBox(height: 64),
            BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
              builder: (context, state) {
                return AppButton(
                  label: 'Kirim Email',
                  onTap: () {
                    if (!formKey.currentState!.validate()) {
                      return;
                    }
                    context.read<ForgotPasswordCubit>().postForgotPasswordRequest(
                      emailController.text.trim(),
                    );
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
          image: AssetImage(AppAssets.circle2Background),
          fit: BoxFit.cover,
          opacity: 0.7,
        ),
      ),
      child: body(),
    );
  }
}