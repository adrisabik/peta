import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:peta_mobile/core/components/app_appear_animation.dart';
import 'package:peta_mobile/core/components/app_button.dart';
import 'package:peta_mobile/core/components/app_text_field.dart';
import 'package:peta_mobile/core/router/app_router_name.dart';
import 'package:peta_mobile/core/themes/app_size.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/core/utils/app_regex.dart';
import 'package:peta_mobile/features/login/logics/login_cubit.dart';
import 'package:peta_mobile/main.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isObscurePassword = true;
  bool isRememberPassword = true;

  @override
  Widget build(BuildContext context) {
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

    Widget passwordTextField() {
      return AppValidatorTextField(
        controller: passwordController,
        withUpperLabel: false,
        labelText: "Kata Sandi",
        hintText: "Masukkan Kata Sandi",
        isObscure: isObscurePassword,
        isMandatory: true,
        contentPadding: ContentPadding.v20h16,
        suffixWidget: InkWell(
          onTap: () {
            setState(() {
              isObscurePassword = !isObscurePassword;
            });
          },
          child: Icon(
            isObscurePassword ? Icons.visibility_off : Icons.visibility,
            color: appColorScheme(context).outline,
          ),
        ),
        validator: (value) {
          return AppRegex()
              .validatorMandatory("Kata sandi", value, RegexType.defaultValidation);
        },
      );
    }

    Widget body() {
      return Form(
        key: formKey,
        child: ListView(
            children: [
              SizedBox(height: context.screenHeight * 0.12),
              Text(
                'Masuk ke',
                textAlign: TextAlign.start,
                style: appTextTheme(context).headlineLarge?.copyWith(
                   fontWeight: FontWeight.w600,
                   color: appColorScheme(context).secondary,
                 ),
              ),
              Text(
                'Akun Anda',
                textAlign: TextAlign.start,
                style: appTextTheme(context).headlineLarge?.copyWith(
                   fontWeight: FontWeight.w600,
                   color: appColorScheme(context).secondary,
                 ),
              ),
              const SizedBox(height: 16),
              Text(
                'Masuk dengan menggunakan Email atau Nomor induk Pegawai Anda Beserta Password',
                textAlign: TextAlign.start,
                style: appTextTheme(context).bodySmall?.copyWith(
                   fontWeight: FontWeight.w400,
                   color: appColorScheme(context).surfaceDim,
                 ),
              ),
              const SizedBox(height: 36),
              emailField(),
              const SizedBox(height: 16),
              passwordTextField(),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Spacer(),
                  InkWell(
                    onTap: () {
                      context.push(AppRouterName.forgotPassword);
                    },
                    child: Text(
                      'Lupa Kata Sandi?',
                      textAlign: TextAlign.start,
                      style: appTextTheme(context).bodySmall?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: appColorScheme(context).secondary,
                          ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 56),
              Row(
                children: [
                  Expanded(
                    child: AppButton(
                      label: 'Masuk',
                      onTap: () {
                        if (!formKey.currentState!.validate()) {
                          return;
                        }
                        context.read<LoginCubit>().login(
                          emailController.text,
                          passwordController.text,
                        );
                      },
                      type: AppButtonType.primary,
                      size: AppButtonSize.medium,
                      isFullWidth: true,
                    ),
                  ),
                  const SizedBox(width: 12),
                  AppAppearAnimation(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 12.0,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: appColorScheme(context).primary,
                      ),
                      child: Icon(
                        Icons.fingerprint,
                        size: 24,
                        color: appColorScheme(context).surface,
                      )
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 48),
            ],
          ),
      );
    }

    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: appColorScheme(context).surface,
        image: DecorationImage(
          image: AssetImage(AppAssets.circle1Background),
          fit: BoxFit.cover,
          opacity: 0.7,
        ),
      ),
      child: body(),
    );
  }
}