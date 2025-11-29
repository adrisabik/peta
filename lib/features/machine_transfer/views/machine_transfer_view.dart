import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:peta_mobile/core/components/app_bottom_sheet.dart';
import 'package:peta_mobile/core/components/app_button.dart';
import 'package:peta_mobile/core/components/app_card.dart';
import 'package:peta_mobile/core/components/app_checkbox.dart';
import 'package:peta_mobile/core/components/app_snackbar.dart';
import 'package:peta_mobile/core/components/app_tap_animation.dart';
import 'package:peta_mobile/core/components/app_text_field.dart';
import 'package:peta_mobile/core/router/app_router_name.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/main.dart';

class MachineTransferView extends StatefulWidget {
  const MachineTransferView({super.key});

  @override
  State<MachineTransferView> createState() => _MachineTransferViewState();
}

class _MachineTransferViewState extends State<MachineTransferView> {
  final TextEditingController noteController = TextEditingController();

  // Available machines for selection
  final Map<String, bool> availableMachines = {
    'Move 3500': false,
    'Move 2500': false,
    'Castles Machine': false,
    'DX 4000 Machine': false,
    'Pax Machine': false,
    'Verifone Machine': false,
  };

  // Available products for selection
  final Map<String, Map<String, bool>> availableProducts = {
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
              _buildTechnicianInfo(),
              const SizedBox(height: 24),
              _buildTransferStockSection(),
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
      child: AppTapAnimation(
        onTap: () async {
          final image = await context.push(
            AppRouterName.signature,
            extra: {
              'title': 'Transfer',
              'subtitle': 'Sign below to confirm the stock has been request Transfer',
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
            context.push(AppRouterName.machineTransferSuccess);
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
                  'Sign the Request Transfer',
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

  Widget _buildTechnicianInfo() {
    return AppDefaultCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Request Transfer to Technician',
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
                      'Name : Ningsing',
                      style: appTextTheme(context).bodySmall?.copyWith(
                        color: appColorScheme(context).onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Level : Staff',
                      style: appTextTheme(context).bodySmall?.copyWith(
                        color: appColorScheme(context).onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'NIP : 10469857X',
                      style: appTextTheme(context).bodySmall?.copyWith(
                        color: appColorScheme(context).onSurface,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Row(
                children: [
                  Icon(
                    Icons.swap_horiz,
                    color: appColorScheme(context).primary,
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: AssetImage(AppAssets.avatarDummy2Image),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTransferStockSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Transfer Stock',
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
                  _showMachineDialog();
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
              item.name,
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
                'From: ${item.from}',
                style: appTextTheme(context).labelMedium?.copyWith(
                  fontWeight: FontWeight.w500,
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
                  _showProductDialog();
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
              item.name,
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
                'From: ${item.from}',
                style: appTextTheme(context).labelMedium?.copyWith(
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

  void _showMachineDialog() {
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
                        'Machine on Hand',
                        style: appTextTheme(context).titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Choose your Machine',
                        style: appTextTheme(context).bodySmall?.copyWith(
                          color: appColorScheme(context).onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ...availableMachines.keys.map((machine) {
                        return _buildDialogCheckboxTile(
                          machine,
                          availableMachines[machine] ?? false,
                          (value) {
                            setBottomSheetState(() {
                              availableMachines[machine] = value;
                            });
                          },
                          _getMachineMockData(machine),
                        );
                      }),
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
                            // Add selected machines
                            availableMachines.forEach((machine, isSelected) {
                              if (isSelected) {
                                setState(() {
                                  addedMachines.add(MachineItem(
                                    name: machine,
                                    serialNumber: _getMachineMockData(machine)['sn']!,
                                    tid: _getMachineMockData(machine)['tid']!,
                                    from: _getMachineMockData(machine)['from']!,
                                  ));
                                });
                              }
                            });
                            Navigator.pop(context);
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
            height: MediaQuery.of(context).size.height * 0.75,
          );
        },
      ),
    );
  }

  void _showProductDialog() {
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
                        'Product On Hand',
                        style: appTextTheme(context).titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Choose your Product',
                        style: appTextTheme(context).bodySmall?.copyWith(
                          color: appColorScheme(context).onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ...availableProducts.entries.map((categoryEntry) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: appColorScheme(context).outlineVariant,
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Theme(
                            data: Theme.of(context).copyWith(
                              dividerColor: Colors.transparent,
                            ),
                            child: ExpansionTile(
                              tilePadding: const EdgeInsets.symmetric(horizontal: 16),
                              childrenPadding: const EdgeInsets.only(bottom: 8),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              collapsedShape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              title: Text(
                                categoryEntry.key,
                                style: appTextTheme(context).bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              children: categoryEntry.value.keys.map((product) {
                                return _buildProductDialogCheckboxTile(
                                  product,
                                  categoryEntry.value[product] ?? false,
                                  (value) {
                                    setBottomSheetState(() {
                                      categoryEntry.value[product] = value;
                                    });
                                  },
                                );
                              }).toList(),
                            ),
                          ),
                        );
                      }),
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
                            // Add selected products
                            availableProducts.forEach((category, products) {
                              products.forEach((product, isSelected) {
                                if (isSelected) {
                                  setState(() {
                                    if (!addedProducts.containsKey(category)) {
                                      addedProducts[category] = [];
                                    }
                                    addedProducts[category]!.add(ProductItem(
                                      category: category,
                                      name: product,
                                      number: '082298213030',
                                      from: _getProductFrom(addedProducts[category]!.length),
                                    ));
                                  });
                                }
                              });
                            });
                            Navigator.pop(context);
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
            height: MediaQuery.of(context).size.height * 0.75,
          );
        },
      ),
    );
  }

  Widget _buildDialogCheckboxTile(
    String title,
    bool value,
    Function(bool) onChanged,
    Map<String, String> mockData,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: value
            ? appColorScheme(context).primaryContainer
            : appColorScheme(context).surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: value
              ? appColorScheme(context).primary
              : appColorScheme(context).outlineVariant,
          width: value ? 1.5 : 1,
        ),
      ),
      child: AppTapAnimation(
        onTap: () => onChanged(!value),
        child: Row(
          children: [
            AppCheckbox(
              value,
              onChanged,
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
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
                  'From : ${mockData['from']}',
                  style: appTextTheme(context).labelMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  'SN : ${mockData['sn']}',
                  style: appTextTheme(context).labelMedium?.copyWith(
                    color: appColorScheme(context).onSurfaceVariant,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                Text(
                  'Last TID : ${mockData['tid']}',
                  style: appTextTheme(context).labelMedium?.copyWith(
                    color: appColorScheme(context).onSurfaceVariant,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductDialogCheckboxTile(
    String title,
    bool value,
    Function(bool) onChanged,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: value
            ? appColorScheme(context).primaryContainer
            : appColorScheme(context).surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: value
              ? appColorScheme(context).primary
              : appColorScheme(context).outlineVariant,
          width: value ? 1.5 : 1,
        ),
      ),
      child: AppTapAnimation(
        onTap: () => onChanged(!value),
        child: Row(
          children: [
            AppCheckbox(
              value,
              onChanged,
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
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
                  'From : On Hand',
                  style: appTextTheme(context).labelMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  'Number : 082298213030',
                  style: appTextTheme(context).labelMedium?.copyWith(
                    color: appColorScheme(context).onSurfaceVariant,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Map<String, String> _getMachineMockData(String machineName) {
    final mockData = {
      'Move 3500': {
        'sn': '3545889754621',
        'tid': 'CI4587218',
        'from': 'On Hand',
      },
      'Move 2500': {
        'sn': '3545889754666',
        'tid': 'CI458258',
        'from': 'Mechant',
      },
    };
    return mockData[machineName] ?? {
      'sn': '3545889754777',
      'tid': 'CI458784',
      'from': 'Pulling',
    };
  }

  String _getProductFrom(int index) {
    final options = ['Transfer', 'Pulling'];
    return options[index % options.length];
  }
}

class MachineItem {
  final String name;
  final String serialNumber;
  final String tid;
  final String from;

  MachineItem({
    required this.name,
    required this.serialNumber,
    required this.tid,
    required this.from,
  });
}

class ProductItem {
  final String category;
  final String name;
  final String number;
  final String from;

  ProductItem({
    required this.category,
    required this.name,
    required this.number,
    required this.from,
  });
}
