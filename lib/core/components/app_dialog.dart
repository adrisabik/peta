import 'package:flutter/material.dart';
import 'package:peta_mobile/core/components/app_button.dart';
import 'package:peta_mobile/main.dart';
import 'package:simple_fontellico_progress_dialog/simple_fontico_loading.dart';

class AppDialog extends StatelessWidget {
  final String? label;
  final String? description;
  final Widget? body;
  final List<Widget>? actions;

  const AppDialog({
    super.key,
    this.label,
    this.description,
    this.body,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (label != null) ...[
              Text(
                label!,
                style: textTheme.titleSmall?.copyWith(
                  color: appColorScheme(context).onSurface,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            if (description != null) ...[
              const SizedBox(height: 2),
              Text(
                description!,
                style: textTheme.bodyMedium?.copyWith(
                  color: appColorScheme(context).onSurface,
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
            ],
            if (body != null) ...[
              body!,
              const SizedBox(height: 16),
            ],
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: actions ??
                  [
                    Expanded(
                      child: AppButton(
                        label: "OK",
                        onTap: () => Navigator.pop(context),
                        size: AppButtonSize.medium,
                        type: AppButtonType.primary,
                        variant: AppButtonVariant.filled,
                        isFullWidth: true,
                      ),
                    ),
                  ],
            ),
          ],
        ),
      ),
    );
  }

  void showLoadingDialog(
    BuildContext context,
    SimpleFontelicoProgressDialog dialog,
  ) {
    dialog.show(
      message: "Loading ...",
      type: SimpleFontelicoProgressDialogType.iphone,
      horizontal: false,
      hideText: false,
      indicatorColor: appColorScheme(context).primary,
      radius: 8.0,
      backgroundColor: appColorScheme(context).surface.withOpacity(0.25),
    );
  }

  Future<void> showAppDialog({
    required BuildContext context,
    required String label,
    String? description,
    Widget? body,
    List<Widget>? actions,
  }) {
    return showDialog(
      context: context,
      builder: (context) => AppDialog(
        label: label,
        description: description,
        body: body,
        actions: actions,
      ),
    );
  }
}
