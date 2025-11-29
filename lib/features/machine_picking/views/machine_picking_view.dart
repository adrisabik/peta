import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:peta_mobile/core/components/app_card.dart';
import 'package:peta_mobile/core/components/app_checkbox.dart';
import 'package:peta_mobile/core/components/app_slider_button.dart';
import 'package:peta_mobile/core/components/app_tap_animation.dart';
import 'package:peta_mobile/core/components/app_text_field.dart';
import 'package:peta_mobile/core/router/app_router_name.dart';
import 'package:peta_mobile/main.dart';

class MachinePickingView extends StatefulWidget {
  const MachinePickingView({super.key});

  @override
  State<MachinePickingView> createState() => _MachinePickingViewState();
}

class _MachinePickingViewState extends State<MachinePickingView> {
  final TextEditingController noteController = TextEditingController();
  
  // Machine selections
  final Map<String, bool> machineSelections = {
    'Castles Machine': false,
    'Move 2500 Machine': false,
    'Move 3500 Machine': false,
    'DX 4000 Machine': false,
    'Pax Machine': false,
    'Verifone Machine': false,
  };

  // Machine quantity controllers
  final Map<String, TextEditingController> machineQuantityControllers = {
    'Castles Machine': TextEditingController(),
    'Move 2500 Machine': TextEditingController(),
    'Move 3500 Machine': TextEditingController(),
    'DX 4000 Machine': TextEditingController(),
    'Pax Machine': TextEditingController(),
    'Verifone Machine': TextEditingController(),
  };

  // Product selections
  final Map<String, Map<String, bool>> productSelections = {
    'Simcard': {
      'Telkomsel Simcard': false,
      'XL Simcard': false,
      'Indosat Simcard': false,
    },
    'Kepala Adapter': {
      'Regular': false,
      'Luna': false,
    },
    'Kabel': {
      'Regular': false,
      'Vention': false,
    },
    'Other': {
      'Regular': false,
      'Vention': false,
    },
  };

  // Product quantity controllers
  final Map<String, Map<String, TextEditingController>> productQuantityControllers = {
    'Simcard': {
      'Telkomsel Simcard': TextEditingController(),
      'XL Simcard': TextEditingController(),
      'Indosat Simcard': TextEditingController(),
    },
    'Kepala Adapter': {
      'Regular': TextEditingController(),
      'Luna': TextEditingController(),
    },
    'Kabel': {
      'Regular': TextEditingController(),
      'Vention': TextEditingController(),
    },
    'Other': {
      'Regular': TextEditingController(),
      'Vention': TextEditingController(),
    },
  };

  @override
  void dispose() {
    noteController.dispose();
    // Dispose machine quantity controllers
    for (var controller in machineQuantityControllers.values) {
      controller.dispose();
    }
    // Dispose product quantity controllers
    for (var categoryControllers in productQuantityControllers.values) {
      for (var controller in categoryControllers.values) {
        controller.dispose();
      }
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _roundedContainer(),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _buildHeaderInfo(),
              const SizedBox(height: 24),
              _buildRequestRequirementSection(),
            ],
          ),
        ),
        _buildSlideButton(),
      ],
    );
  }

  Widget _roundedContainer() {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 20,
          decoration: BoxDecoration(
            color: appColorScheme(context).primary,
          ),
        ),
        Container(
          height: 20,
          decoration: BoxDecoration(
            color: appColorScheme(context).surface,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
        )
      ],
    );
  }

  Widget _buildHeaderInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Successfully Checking',
          style: appTextTheme(context).bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
            color: appColorScheme(context).onSurface,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Date : Minggu, 13 September 2025 , 15.00pm',
          style: appTextTheme(context).bodySmall?.copyWith(
            color: appColorScheme(context).onSurface,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Warehouse : Fufu Fafa 66',
          style: appTextTheme(context).bodySmall?.copyWith(
            color: appColorScheme(context).onSurface,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Branch : Solo',
          style: appTextTheme(context).bodySmall?.copyWith(
            color: appColorScheme(context).onSurface,
          ),
        ),
      ],
    );
  }

  Widget _buildRequestRequirementSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Request Requirement',
          style: appTextTheme(context).bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
            color: appColorScheme(context).onSurface,
          ),
        ),
        const SizedBox(height: 16),
        _buildMachineSection(),
        const SizedBox(height: 20),
        _buildProductSection(),
        const SizedBox(height: 20),
        _buildNoteSection(),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildMachineSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Machine',
          style: appTextTheme(context).bodySmall?.copyWith(
            color: appColorScheme(context).onSurfaceVariant,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 8),
        AppDefaultCard(
          padding: EdgeInsets.zero,
          child: ExpansionTile(
              title: Text(
                'Machine',
                style: appTextTheme(context).bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: appColorScheme(context).onSurface,
                ),
              ),
              children: machineSelections.keys.map((machine) {
                return _buildCheckboxTile(
                  machine,
                  machineSelections[machine] ?? false,
                  (value) {
                    setState(() {
                      machineSelections[machine] = value;
                    });
                  },
                  machineQuantityControllers[machine]!,
                );
              }).toList(),
            ),
        ),
      ],
    );
  }

  Widget _buildProductSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Product',
          style: appTextTheme(context).bodySmall?.copyWith(
            color: appColorScheme(context).onSurfaceVariant,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 8),
        ...productSelections.keys.map((category) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: AppDefaultCard(
              padding: EdgeInsets.zero,
              child: ExpansionTile(
                title: Text(
                  category,
                  style: appTextTheme(context).bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: appColorScheme(context).onSurface,
                  ),
                ),
                children: productSelections[category]!.keys.map((product) {
                  return _buildCheckboxTile(
                    product,
                    productSelections[category]![product] ?? false,
                    (value) {
                      setState(() {
                        productSelections[category]![product] = value;
                      });
                    },
                    productQuantityControllers[category]![product]!,
                  );
                }).toList(),
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildNoteSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Note',
          style: appTextTheme(context).bodySmall?.copyWith(
            color: appColorScheme(context).onSurfaceVariant,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 8),
        AppValidatorTextField(
          controller: noteController,
          withUpperLabel: false,
          hintText: '',
          maxLines: 5,
          textFieldBorderStyle: TextFieldBorderStyle.fullBorder,
        ),
      ],
    );
  }

  Widget _buildSlideButton() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: appColorScheme(context).surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: AppSliderButton(
        text: 'Slide to Confirm Picking',
        onSubmit: () {
          context.push(AppRouterName.machinePickingSuccess);
        },
      ),
    );
  }

  Widget _buildCheckboxTile(
    String title,
    bool value,
    Function(bool) onChanged,
    TextEditingController quantityController,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          AppTapAnimation(
            onTap: () => onChanged(!value),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppCheckbox(
                  value,
                  onChanged,
                  size: 20,
                ),
                const SizedBox(width: 12),
              ],
            ),
          ),
          Expanded(
            child: Text(
              title,
              style: appTextTheme(context).bodyMedium?.copyWith(
                color: appColorScheme(context).onSurface,
              ),
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 80,
            child: AppValidatorTextField(
              controller: quantityController,
              withUpperLabel: false,
              hintText: '',
              inputType: TextInputType.number,
              textAlign: TextFieldAlign.center,
              contentPadding: ContentPadding.all4,
              textFieldBorderStyle: TextFieldBorderStyle.fullBorder,
            ),
          ),
        ],
      ),
    );
  }
}