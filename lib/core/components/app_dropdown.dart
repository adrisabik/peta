import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:peta_mobile/main.dart';

class AppDropdown extends StatefulWidget {
  final String title;
  final List<DropdownMenuItem<String>> items;
  final String? value;
  final Function(String) onChanged;
  final bool isForm;
  final String? Function(String?)? validator;

  const AppDropdown(
    this.title,
    this.items,
    this.value,
    this.onChanged, {
    this.isForm = false,
    this.validator,
    super.key,
  });

  @override
  State<AppDropdown> createState() => _AppDropdownState();
}

class _AppDropdownState extends State<AppDropdown> {
  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButtonFormField2<String>(
        isExpanded: true,
        hint: Row(
          children: [
            Expanded(
              child: Text(
                widget.title,
                textAlign: TextAlign.start,
                style: appTextTheme(context).bodySmall?.copyWith(
                      fontWeight: FontWeight.w400,
                      color: appColorScheme(context).surfaceDim,
                    ),
              ),
            ),
          ],
        ),
        items: widget.items,
        value: widget.value,
        onChanged: (value) {
          setState(() {
            widget.onChanged(value!);
          });
        },
        buttonStyleData: ButtonStyleData(
          height: 48,
          width: 160,
          padding: const EdgeInsets.only(left: 16, right: 16),
          decoration: BoxDecoration(
            color: appColorScheme(context).surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              width: 1,
              color: const Color(0xFFE5E7EB),
            ),
          ),
        ),
        iconStyleData: IconStyleData(
          icon: const Icon(
            Icons.arrow_drop_down_outlined,
          ),
          iconSize: 32,
          iconEnabledColor: appColorScheme(context).primary,
          iconDisabledColor: appColorScheme(context).primary,
        ),
        dropdownStyleData: DropdownStyleData(
          maxHeight: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: appColorScheme(context).surface,
          ),
          scrollbarTheme: ScrollbarThemeData(
            radius: const Radius.circular(40),
            thickness: WidgetStateProperty.all(6),
            thumbVisibility: WidgetStateProperty.all(true),
          ),
        ),
        menuItemStyleData: const MenuItemStyleData(
          height: 40,
          padding: EdgeInsets.only(left: 14, right: 14),
        ),
        decoration: const InputDecoration.collapsed(hintText: ''),
        validator: widget.validator,
        style: appTextTheme(context).bodyMedium?.copyWith(
              fontWeight: FontWeight.w400,
              color: appColorScheme(context).onSurface,
            ),
      ),
    );
  }
}
