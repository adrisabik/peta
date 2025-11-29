import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:peta_mobile/core/components/app_button.dart';
import 'package:peta_mobile/core/components/app_dialog.dart';
import 'package:peta_mobile/core/themes/app_size.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/features/otp_password/logics/otp_password_cubit.dart';
import 'package:peta_mobile/features/otp_password/repositories/otp_password_request.dart';
import 'package:peta_mobile/main.dart';

class OtpPasswordView extends StatefulWidget {
  final String email;

  const OtpPasswordView({super.key, required this.email});

  @override
  State<OtpPasswordView> createState() => _OtpPasswordViewState();
}

class _OtpPasswordViewState extends State<OtpPasswordView> {
  String otpCode = '';
  Timer? _countdownTimer;
  int _remainingSeconds = 300; // 5 minutes = 300 seconds

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  void _startCountdown() {
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        timer.cancel();
        _showTimeoutDialog();
      }
    });
  }

  void _showTimeoutDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AppDialog(
        label: 'Waktu Habis',
        description: 'Kode OTP telah kedaluwarsa. Silakan kirim ulang kode OTP.',
        actions: [
          Expanded(
            child: AppButton(
              label: 'Kembali',
              onTap: () {
                Navigator.of(context).pop(); // Close dialog
                context.pop(); // Go back to previous page
              },
              size: AppButtonSize.medium,
              type: AppButtonType.primary,
              isFullWidth: true,
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')} Menit';
  }

  Widget body() {
    return ListView(
      children: [
        SvgPicture.asset(
          AppAssets.verificationIllustration,
          width: context.screenWidth * 0.6,
        ),
        const SizedBox(height: 32),
        Text(
          'Verifikasi Kode',
          textAlign: TextAlign.center,
          style: appTextTheme(context).headlineSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: appColorScheme(context).secondary,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Masukkan OTP yang dikirim ke email Anda',
          textAlign: TextAlign.center,
          style: appTextTheme(context).bodySmall?.copyWith(
            fontWeight: FontWeight.w400,
            color: appColorScheme(context).surfaceDim,
          ),
        ),
        const SizedBox(height: 36),
        Center(
          child: OtpTextField(
            numberOfFields: 6,
            borderColor: appColorScheme(context).outline,
            showFieldAsBox: true, 
            fieldWidth: (context.screenWidth - 80) / 7,
            onCodeChanged: (String code) {
              setState(() {
                otpCode = code;
              });
            },
            onSubmit: (String verificationCode){
              setState(() {
                otpCode = verificationCode;
                final request = OtpPasswordRequest(
                  userEmail: widget.email,
                  otp: int.parse(otpCode),
                );
                context.read<OtpPasswordCubit>().postForgotPasswordVerify(request);
              });
            },
          ),
        ),
        const SizedBox(height: 16),
        Text(
          _formatTime(_remainingSeconds),
          textAlign: TextAlign.center,
          style: appTextTheme(context).bodyMedium?.copyWith(
             fontWeight: FontWeight.w400,
             color: appColorScheme(context).onSurface,
           ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Tidak Menerima kode?',
              textAlign: TextAlign.center,
              style: appTextTheme(context).bodyMedium?.copyWith(
                 fontWeight: FontWeight.w400,
                 color: appColorScheme(context).surfaceDim,
               ),
            ),
            const SizedBox(width: 8),
            Text(
              'Kirim Ulang',
              textAlign: TextAlign.center,
              style: appTextTheme(context).bodyMedium?.copyWith(
                 fontWeight: FontWeight.w400,
                 color: appColorScheme(context).secondary,
               ),
            ),
          ],
        ),
        const SizedBox(height: 48),
        AppButton(
          label: 'Lanjutkan',
          onTap: () {
            if (otpCode.length != 6) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Masukkan kode OTP 6 digit'),
                  backgroundColor: appColorScheme(context).error,
                ),
              );
              return;
            }
            final request = OtpPasswordRequest(
              userEmail: widget.email,
              otp: int.parse(otpCode),
            );
            context.read<OtpPasswordCubit>().postForgotPasswordVerify(request);
          },
          type: AppButtonType.primary,
          size: AppButtonSize.medium,
          isFullWidth: true,
        ),
        const SizedBox(height: 48),
      ],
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