import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:peta_mobile/main.dart';

/// ---------- ENUMS ----------
enum TextFieldBorderStyle { fullBorder, underlineBorder, roundedBorder, none }

enum TextFieldAlign { left, center, right }

enum ContentPadding {
  v20h16,
  all16,
  horizontal16,
  vertical16,
  all8,
  all4,
  horizontal8,
  vertical8,
  all0
}

/// ---------- HELPERS ----------
InputBorder _enabledBorder(BuildContext context, TextFieldBorderStyle style) {
  final scheme = appColorScheme(context);
  switch (style) {
    case TextFieldBorderStyle.fullBorder:
      return OutlineInputBorder(
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        borderSide: BorderSide(width: 1, color: scheme.outlineVariant),
      );
    case TextFieldBorderStyle.roundedBorder:
      return OutlineInputBorder(
        borderRadius: const BorderRadius.all(Radius.circular(30)),
        borderSide: BorderSide(width: 0, color: scheme.outlineVariant),
      );
    case TextFieldBorderStyle.none:
      return InputBorder.none;
    case TextFieldBorderStyle.underlineBorder:
      return UnderlineInputBorder(
        borderSide: BorderSide(color: scheme.primary),
      );
  }
}

InputBorder _focusedBorder(BuildContext context, TextFieldBorderStyle style) {
  final scheme = appColorScheme(context);
  switch (style) {
    case TextFieldBorderStyle.fullBorder:
      return OutlineInputBorder(
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        borderSide: BorderSide(color: scheme.primary, width: 1.5),
      );
    case TextFieldBorderStyle.roundedBorder:
      return OutlineInputBorder(
        borderRadius: const BorderRadius.all(Radius.circular(30)),
        borderSide: BorderSide(width: 0, color: scheme.primary),
      );
    case TextFieldBorderStyle.none:
      return InputBorder.none;
    case TextFieldBorderStyle.underlineBorder:
      return UnderlineInputBorder(
        borderSide: BorderSide(color: scheme.primary, width: 1.5),
      );
  }
}

InputBorder _errorBorder(BuildContext context) {
  final scheme = appColorScheme(context);
  return OutlineInputBorder(
    borderRadius: const BorderRadius.all(Radius.circular(10)),
    borderSide: BorderSide(color: scheme.error, width: 1.5),
  );
}

EdgeInsetsGeometry _padding(ContentPadding? padding) {
  switch (padding) {
    case ContentPadding.v20h16:
      return const EdgeInsets.symmetric(vertical: 20, horizontal: 16);
    case ContentPadding.all16:
      return const EdgeInsets.all(16);
    case ContentPadding.horizontal16:
      return const EdgeInsets.symmetric(horizontal: 16, vertical: 8);
    case ContentPadding.vertical16:
      return const EdgeInsets.symmetric(vertical: 16);
    case ContentPadding.all8:
      return const EdgeInsets.all(8);
    case ContentPadding.all4:
      return const EdgeInsets.all(4);
    case ContentPadding.horizontal8:
      return const EdgeInsets.symmetric(horizontal: 8);
    case ContentPadding.vertical8:
      return const EdgeInsets.symmetric(vertical: 8);
    case ContentPadding.all0:
      return EdgeInsets.zero;
    case null:
      return const EdgeInsets.symmetric(horizontal: 16, vertical: 12);
  }
}

TextAlign _textAlign(TextFieldAlign align) {
  switch (align) {
    case TextFieldAlign.left:
      return TextAlign.start;
    case TextFieldAlign.center:
      return TextAlign.center;
    case TextFieldAlign.right:
      return TextAlign.end;
  }
}

/// ---------- MAIN COMPONENT ----------
class AppValidatorTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;
  final int maxLength;
  final bool isSetLength;
  final TextInputType? inputType;
  final String? initialText;
  final bool isObscure;
  final TextFieldAlign textAlign;
  final ValueChanged<String?>? onSaved;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final Widget? suffixWidget;
  final BoxConstraints? suffixConstraints;
  final BoxConstraints? prefixConstraints;
  final EdgeInsetsGeometry? margin;
  final TextFieldBorderStyle textFieldBorderStyle;
  final bool readOnly;
  final String? suffixText;
  final String? prefixText;
  final int? decimalDigit;
  final ContentPadding? contentPadding;
  final int maxLines;
  final Widget? prefixIcon;
  final void Function(String)? onFieldSubmitted;
  final Color? fillColor;
  final Color? textColor;
  final bool withUpperLabel;
  final bool isMandatory;
  final String? regexFormater;
  final Function()? onTap;
  final FocusNode? focusNode;
  final String? labelHintText;
  final TextStyle? overrideErrorStyle;
  final AutovalidateMode? autoValidateMode;
  final Widget? prefixWidget;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputAction? textInputAction;

  const AppValidatorTextField({
    super.key,
    this.controller,
    this.hintText,
    this.labelText,
    this.maxLength = 100,
    this.isSetLength = false,
    this.inputType,
    this.initialText,
    this.isObscure = false,
    this.textAlign = TextFieldAlign.left,
    this.onSaved,
    this.onChanged,
    this.validator,
    this.suffixWidget,
    this.suffixConstraints,
    this.prefixConstraints,
    this.margin,
    this.textFieldBorderStyle = TextFieldBorderStyle.fullBorder,
    this.readOnly = false,
    this.suffixText,
    this.prefixText,
    this.decimalDigit,
    this.contentPadding,
    this.maxLines = 1,
    this.prefixIcon,
    this.onFieldSubmitted,
    this.fillColor,
    this.textColor,
    this.withUpperLabel = true,
    this.isMandatory = false,
    this.regexFormater,
    this.onTap,
    this.focusNode,
    this.labelHintText,
    this.overrideErrorStyle,
    this.autoValidateMode,
    this.prefixWidget,
    this.inputFormatters,
    this.textInputAction,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = appTextTheme(context);
    final scheme = appColorScheme(context);

    // setup inputFormatters tambahan
    final formatters = <TextInputFormatter>[];
    if (decimalDigit != null) {
      formatters.add(FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')));
    }
    if (regexFormater != null) {
      formatters.add(FilteringTextInputFormatter.allow(RegExp(regexFormater!)));
    }
    if (isSetLength) {
      formatters.add(LengthLimitingTextInputFormatter(maxLength));
    }
    if (inputFormatters != null) {
      formatters.addAll(inputFormatters!);
    }

    return Container(
      margin: margin,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (withUpperLabel && labelText != null) ...[
            RichText(
              text: TextSpan(
                text: labelText,
                style:
                    textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w500),
                children: [
                  if (isMandatory)
                    TextSpan(
                      text: ' *',
                      style: textTheme.bodySmall?.copyWith(color: scheme.error),
                    ),
                ],
              ),
            ),
            if (labelHintText != null)
              Text(
                labelHintText!,
                style: textTheme.labelSmall?.copyWith(color: scheme.outline),
              ),
            const SizedBox(height: 6),
          ],
          TextFormField(
            controller: controller,
            initialValue: initialText,
            obscureText: isObscure,
            readOnly: readOnly,
            maxLength: isSetLength ? maxLength : null,
            maxLines: isObscure ? 1 : maxLines,
            keyboardType: inputType,
            textAlign: _textAlign(textAlign),
            style: textTheme.bodyMedium?.copyWith(color: textColor),
            validator: validator,
            onChanged: onChanged,
            onSaved: onSaved,
            onFieldSubmitted: onFieldSubmitted,
            inputFormatters: formatters,
            focusNode: focusNode,
            onTap: onTap,
            autovalidateMode: autoValidateMode,
            textInputAction: textInputAction ?? TextInputAction.next,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: textTheme.bodyMedium?.copyWith(
                color: scheme.surfaceDim,
              ),
              prefixText: prefixText,
              suffixText: suffixText,
              prefixIcon: prefixIcon,
              prefix: prefixWidget,
              prefixIconConstraints: prefixConstraints,
              suffixIcon: suffixWidget,
              suffixIconConstraints: suffixConstraints,
              filled: true,
              fillColor: fillColor ?? scheme.surface,
              contentPadding: _padding(contentPadding),
              enabledBorder: _enabledBorder(context, textFieldBorderStyle),
              focusedBorder: _focusedBorder(context, textFieldBorderStyle),
              errorBorder: _errorBorder(context),
              focusedErrorBorder: _errorBorder(context),
              counterText: "",
              errorStyle: overrideErrorStyle ??
                  textTheme.bodySmall?.copyWith(color: scheme.error),
            ),
          ),
        ],
      ),
    );
  }
}
