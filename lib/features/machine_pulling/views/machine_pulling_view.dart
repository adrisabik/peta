import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:peta_mobile/core/components/app_bottom_sheet.dart';
import 'package:peta_mobile/core/components/app_button.dart';
import 'package:peta_mobile/core/components/app_card.dart';
import 'package:peta_mobile/core/components/app_dropdown.dart';
import 'package:peta_mobile/core/components/app_image_picker.dart';
import 'package:peta_mobile/core/components/app_snackbar.dart';
import 'package:peta_mobile/core/components/app_tap_animation.dart';
import 'package:peta_mobile/core/components/app_text_field.dart';
import 'package:peta_mobile/core/router/app_router_name.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/main.dart';

class MachinePullingView extends StatefulWidget {
  const MachinePullingView({super.key});

  @override
  State<MachinePullingView> createState() => _MachinePullingViewState();
}

class _MachinePullingViewState extends State<MachinePullingView> {
  final TextEditingController noteController = TextEditingController();

  // Available machines for selection
  final List<String> availableMachines = [
    'Move 3500',
    'Move 2500',
    'Castles Machine',
    'DX 4000 Machine',
    'Pax Machine',
    'Verifone Machine',
  ];

  // Available products for selection
  final Map<String, List<String>> availableProducts = {
    'Simcard': [
      'Telkomsel Simcard',
      'XL Simcard',
      'Indosat Simcard',
    ],
    'Kepala Adapter': [
      'Regular',
      'Luna',
    ],
    'Kabel': [
      'Regular',
      'Vention',
    ],
    'Other': [
      'Regular',
      'Vention',
    ],
  };

  final List<String> conditionOptions = ['Baik', 'Rusak'];

  // Added machine items
  final List<MachineItem> addedMachines = [];

  // Added product items (grouped by category)
  final Map<String, List<ProductItem>> addedProducts = {};

  @override
  void dispose() {
    noteController.dispose();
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
              _buildPICInfo(),
              const SizedBox(height: 40),
              _buildPullingStockSection(),
            ],
          ),
        ),
        _buildSignButton(),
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

  Widget _buildSignButton() {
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
      child: AppTapAnimation(
        onTap: () async {
          final image = await context.push(
            AppRouterName.signature,
            extra: {
              'title': 'Pulling',
              'subtitle': 'Sign below to confirm the stock has been request Pulling',
              'userName': 'Roger Wijaya Kesuma (10469854X)',
              'initialSignature': null,
            },
          );
          if(image == null) {
            AppSnackBar.show(
              context,
              "Gagal mendapatkan tanda tangan, mohon coba lagi.",
              type: SnackBarType.danger,
            );
          } else {
            context.push(AppRouterName.machinePullingSuccess);
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
          decoration: BoxDecoration(
            color: const Color(0xFF0E9019),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Sign the Request Pulling',
                  textAlign: TextAlign.start,
                  style: appTextTheme(context).bodySmall?.copyWith(
                     fontWeight: FontWeight.w500,
                     color: appColorScheme(context).surface,
                   ),
                ),
              ),
              const SizedBox(width: 16),
              SvgPicture.asset(
                AppAssets.signatureIcon,
                width: 24.0,
                colorFilter: ColorFilter.mode(appColorScheme(context).surface, BlendMode.srcIn),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPICInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Request Pulling Stock',
          style: appTextTheme(context).bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
            color: appColorScheme(context).onSurface,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'PIC Name',
                    style: appTextTheme(context).bodySmall?.copyWith(
                      color: appColorScheme(context).onSurfaceVariant,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Dicky Pahrilahh',
                    style: appTextTheme(context).bodyMedium?.copyWith(
                      color: appColorScheme(context).onSurface,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'PIC Phone Number',
                    style: appTextTheme(context).bodySmall?.copyWith(
                      color: appColorScheme(context).onSurfaceVariant,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Auto Complete',
                    style: appTextTheme(context).bodyMedium?.copyWith(
                      color: appColorScheme(context).onSurface,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          'Merchant Name',
          style: appTextTheme(context).bodySmall?.copyWith(
            color: appColorScheme(context).onSurfaceVariant,
              fontWeight: FontWeight.w300,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Papa Lova kilo Alfa',
          style: appTextTheme(context).bodyMedium?.copyWith(
            color: appColorScheme(context).onSurface,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildPullingStockSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Add Stock Request Pulling',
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
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Header with add button
              AppTapAnimation(
                onTap: () {
                  _showAddMachineBottomSheet();
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Machine',
                      style: appTextTheme(context).bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: appColorScheme(context).onSurface,
                      ),
                    ),
                    Icon(
                      Icons.add,
                      color: appColorScheme(context).onSurface,
                      size: 24,
                    ),
                  ],
                ),
              ),
              // Added machines list
              if (addedMachines.isNotEmpty) ...[
                const SizedBox(height: 16),
                ...addedMachines.asMap().entries.map((entry) {
                  final index = entry.key;
                  final item = entry.value;
                  return _buildMachineItem(index + 1, item);
                }),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMachineItem(int number, MachineItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: appColorScheme(context).surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: appColorScheme(context).surfaceBright,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Text(
            '$number',
            style: appTextTheme(context).bodyMedium?.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              item.machineType,
              style: appTextTheme(context).bodyMedium?.copyWith(
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Condition: ${item.condition}',
                style: appTextTheme(context).labelMedium?.copyWith(
                  color: appColorScheme(context).onSurfaceVariant,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                'SN: ${item.serialNumber}',
                style: appTextTheme(context).labelMedium?.copyWith(
                  color: appColorScheme(context).onSurfaceVariant,
                  fontWeight: FontWeight.w300,
                ),
              ),
              Text(
                'TID: ${item.tid}',
                style: appTextTheme(context).labelMedium?.copyWith(
                  color: appColorScheme(context).onSurfaceVariant,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          AppTapAnimation(
            onTap: () {
              setState(() {
                addedMachines.remove(item);
              });
            },
            child: SvgPicture.asset(
              AppAssets.trashIcon,
              width: 20.0,
              colorFilter: ColorFilter.mode(appColorScheme(context).error, BlendMode.srcIn),
            ),
          ),
        ],
      ),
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
        AppDefaultCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Header with add button
              AppTapAnimation(
                onTap: () {
                  _showAddProductBottomSheet();
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Product',
                      style: appTextTheme(context).bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: appColorScheme(context).onSurface,
                      ),
                    ),
                    Icon(
                      Icons.add,
                      color: appColorScheme(context).onSurface,
                      size: 24,
                    ),
                  ],
                ),
              ),
              // Added products list
              if (addedProducts.isNotEmpty) ...[
                const SizedBox(height: 16),
                ...addedProducts.entries.map((categoryEntry) {
                  return _buildProductCategorySection(categoryEntry);
                }),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProductCategorySection(MapEntry<String, List<ProductItem>> categoryEntry) {
    final category = categoryEntry.key;
    final items = categoryEntry.value;
    int categoryNumber = addedProducts.keys.toList().indexOf(category) + 1;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category header
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              '$categoryNumber  $category',
              style: appTextTheme(context).bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          // Category items
          ...items.map((item) {
            return _buildProductItem(item);
          }),
        ],
      ),
    );
  }

  Widget _buildProductItem(ProductItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8, left: 4),
      child: Row(
        children: [
          Text(
            '-',
            style: appTextTheme(context).bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              item.productType,
              style: appTextTheme(context).bodySmall?.copyWith(
                fontWeight: FontWeight.w400,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Condition: ${item.condition}',
                style: appTextTheme(context).labelMedium?.copyWith(
                  color: appColorScheme(context).onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                'Number: ${item.number}',
                style: appTextTheme(context).labelMedium?.copyWith(
                  color: appColorScheme(context).onSurface,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          AppTapAnimation(
            onTap: () {
              setState(() {
                addedProducts[item.category]?.remove(item);
                if (addedProducts[item.category]?.isEmpty ?? false) {
                  addedProducts.remove(item.category);
                }
              });
            },
            child: SvgPicture.asset(
              AppAssets.trashIcon,
              width: 20.0,
              colorFilter: ColorFilter.mode(appColorScheme(context).error, BlendMode.srcIn),
            ),
          ),
        ],
      ),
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

  void _showAddMachineBottomSheet() {
    final TextEditingController machineNumberController = TextEditingController();
    final TextEditingController tidController = TextEditingController();
    String? selectedMachineType;
    String? selectedCondition;
    List<String> selectedImages = [];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setBottomSheetState) {
          return AppBottomSheet(
            Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      Text(
                        'Add Machine Pulling',
                        style: appTextTheme(context).titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 20),
                      AppValidatorTextField(
                        controller: machineNumberController,
                        labelText: 'Machine Number',
                        hintText: 'Type ID or Scan Barcode',
                        textFieldBorderStyle: TextFieldBorderStyle.fullBorder,
                        suffixWidget: AppTapAnimation(
                          onTap: () async {
                            final result = await context.push(AppRouterName.scanMachine);
                            // final result = await context.push(AppRouterName.scannerMultiple);
                            if (result != null) {
                              print("Barcode Machine: $result");
                              AppSnackBar.showSuccess(context, "Barcode scanned $result");
                            }
                          },
                          child: Icon(
                            Icons.qr_code_scanner,
                            color: appColorScheme(context).onSurfaceVariant,
                            size: 20,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Machine',
                            style: appTextTheme(context).bodySmall?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 6),
                          AppDropdown(
                            'Type Machine',
                            availableMachines.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                            selectedMachineType,
                            (value) {
                              setBottomSheetState(() {
                                selectedMachineType = value;
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      AppValidatorTextField(
                        controller: tidController,
                        labelText: 'Machine TID',
                        hintText: 'Number Max 8 Digit',
                        textFieldBorderStyle: TextFieldBorderStyle.fullBorder,
                        inputType: TextInputType.number,
                        maxLength: 8,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: AppImagePicker(
                              'Photo Evidence\nof Machine',
                              selectedImages.isNotEmpty ? XFile(selectedImages[0]) : null,
                              (image) {
                                setBottomSheetState(() {
                                  if (image != null && !selectedImages.contains(image.path)) {
                                    selectedImages.add(image.path);
                                  }
                                });
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: AppImagePicker(
                              'Photo Evidence\nof TID',
                              selectedImages.length > 1 ? XFile(selectedImages[1]) : null,
                              (image) {
                                setBottomSheetState(() {
                                  if (image != null && !selectedImages.contains(image.path)) {
                                    selectedImages.add(image.path);
                                  }
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Machine Condition',
                            style: appTextTheme(context).bodySmall?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 6),
                          AppDropdown(
                            'Rusak',
                            conditionOptions.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                            selectedCondition,
                            (value) {
                              setBottomSheetState(() {
                                selectedCondition = value;
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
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
                  child: Row(
                    children: [
                      Expanded(
                        child: AppButton(
                          label: 'Close',
                          onTap: () => Navigator.pop(context),
                          size: AppButtonSize.medium,
                          type: AppButtonType.secondary,
                          variant: AppButtonVariant.outlined,
                          isFullWidth: true,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppButton(
                          label: 'Add Machine',
                          onTap: () {
                            if (machineNumberController.text.isNotEmpty &&
                                selectedMachineType != null &&
                                selectedCondition != null) {
                              setState(() {
                                addedMachines.add(MachineItem(
                                  serialNumber: machineNumberController.text,
                                  machineType: selectedMachineType!,
                                  tid: tidController.text.isEmpty ? '-' : tidController.text,
                                  condition: selectedCondition!,
                                  images: selectedImages,
                                ));
                              });
                              Navigator.pop(context);
                            }
                          },
                          size: AppButtonSize.medium,
                          type: AppButtonType.primary,
                          variant: AppButtonVariant.filled,
                          isFullWidth: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            height: MediaQuery.of(context).size.height * 0.85,
          );
        },
      ),
    ).whenComplete(() {
      FocusScope.of(context).unfocus();
      Future.delayed(const Duration(milliseconds: 100), () {
        machineNumberController.dispose();
        tidController.dispose();
      });
    });
  }

  void _showAddProductBottomSheet() {
    final TextEditingController numberController = TextEditingController();
    String? selectedProduct;
    String? selectedProductType;
    String? selectedCondition;
    String? selectedImage;
    List<String> availableProductTypes = [];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setBottomSheetState) {
          return AppBottomSheet(
            Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      Text(
                        'Add Product',
                        style: appTextTheme(context).titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Product',
                            style: appTextTheme(context).bodySmall?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 6),
                          AppDropdown(
                            'Simcard',
                            availableProducts.keys.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                            selectedProduct,
                            (value) {
                              setBottomSheetState(() {
                                selectedProduct = value;
                                selectedProductType = null;
                                availableProductTypes = availableProducts[value]!;
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Product Type',
                            style: appTextTheme(context).bodySmall?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 6),
                          AppDropdown(
                            'Telkomsel Simcard',
                            availableProductTypes.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                            selectedProductType,
                            (value) {
                              setBottomSheetState(() {
                                selectedProductType = value;
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      AppValidatorTextField(
                        controller: numberController,
                        labelText: 'Number',
                        hintText: '0815 465 8741157',
                        textFieldBorderStyle: TextFieldBorderStyle.fullBorder,
                        inputType: TextInputType.phone,
                      ),
                      const SizedBox(height: 16),
                      AppImagePicker(
                        'Photo Evidence of Product',
                        selectedImage != null ? XFile(selectedImage!) : null,
                        (image) {
                          setBottomSheetState(() {
                            selectedImage = image?.path;
                          });
                        },
                      ),
                      const SizedBox(height: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Product Condition',
                            style: appTextTheme(context).bodySmall?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 6),
                          AppDropdown(
                            'Baik',
                            conditionOptions.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                            selectedCondition,
                            (value) {
                              setBottomSheetState(() {
                                selectedCondition = value;
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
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
                  child: Row(
                    children: [
                      Expanded(
                        child: AppButton(
                          label: 'Close',
                          onTap: () => Navigator.pop(context),
                          size: AppButtonSize.medium,
                          type: AppButtonType.secondary,
                          variant: AppButtonVariant.outlined,
                          isFullWidth: true,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppButton(
                          label: 'Add Product',
                          onTap: () {
                            if (selectedProduct != null &&
                                selectedProductType != null &&
                                numberController.text.isNotEmpty &&
                                selectedCondition != null) {
                              setState(() {
                                if (!addedProducts.containsKey(selectedProduct!)) {
                                  addedProducts[selectedProduct!] = [];
                                }
                                addedProducts[selectedProduct!]!.add(ProductItem(
                                  category: selectedProduct!,
                                  productType: selectedProductType!,
                                  number: numberController.text,
                                  condition: selectedCondition!,
                                  image: selectedImage,
                                ));
                              });
                              Navigator.pop(context);
                            }
                          },
                          size: AppButtonSize.medium,
                          type: AppButtonType.primary,
                          variant: AppButtonVariant.filled,
                          isFullWidth: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            height: MediaQuery.of(context).size.height * 0.85,
          );
        },
      ),
    ).whenComplete(() {
      // Unfocus and wait for keyboard to dismiss before disposing
      FocusScope.of(context).unfocus();
      Future.delayed(const Duration(milliseconds: 100), () {
        numberController.dispose();
      });
    });
  }
}

class MachineItem {
  final String serialNumber;
  final String machineType;
  final String tid;
  final String condition;
  final List<String> images;

  MachineItem({
    required this.serialNumber,
    required this.machineType,
    required this.tid,
    required this.condition,
    required this.images,
  });
}

class ProductItem {
  final String category;
  final String productType;
  final String number;
  final String condition;
  final String? image;

  ProductItem({
    required this.category,
    required this.productType,
    required this.number,
    required this.condition,
    this.image,
  });
}
