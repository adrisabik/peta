import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:peta_mobile/features/example_list_grid/logics/example_list_grid_bloc.dart';
import 'package:peta_mobile/features/example_list_grid/logics/example_list_grid_category_cubit.dart';
import 'package:peta_mobile/features/example_list_grid/repositories/example_list_grid_category_response.dart';
import 'package:peta_mobile/core/components/app_bottom_sheet.dart';
import 'package:peta_mobile/core/components/app_button.dart';
import 'package:peta_mobile/core/components/app_text_field.dart';
import 'package:peta_mobile/core/components/app_shimmer.dart';
import 'package:peta_mobile/core/components/app_empty_data.dart';
import 'package:peta_mobile/core/components/app_card.dart';
import 'package:peta_mobile/core/components/app_image.dart';
import 'package:peta_mobile/core/services/example_list_grid/example_list_grid_service.dart';
import 'package:peta_mobile/core/utils/app_global_state.dart';
import 'package:peta_mobile/features/example_list_grid/repositories/example_list_grid_response.dart';
import 'package:peta_mobile/main.dart';

class ExampleListGridView extends StatefulWidget {
  const ExampleListGridView({super.key});

  @override
  State<ExampleListGridView> createState() => _ExampleListGridViewState();
}

class _ExampleListGridViewState extends State<ExampleListGridView> {
  final scrollController = ScrollController();
  final searchController = TextEditingController();
  Timer? _debounce;
  ExampleGridCategoryData selectedCategory = ExampleGridCategoryData(
    id: '',
    slug: '',
    name: 'Semua Produk',
    icon: '',
    status: '',
  );

  String? selectSort;
  List<String> listSort = [
    'Paling Sesuai',
    'Ulasan Terbanyak',
    'Terbaru',
    'Harga Tertinggi',
    'Harga Terendah',
  ];

  String convertValueSort(String sort) {
    switch (sort) {
      case 'Paling Sesuai':
        return '';
      case 'Ulasan Terbanyak':
        return 'total_review.desc';
      case 'Terbaru':
        return 'total_sell.desc';
      case 'Harga Tertinggi':
        return 'max_price.asc';
      case 'Harga Terendah':
        return 'min_price.asc';
      default:
        return '';
    }
  }

  @override
  void initState() {
    super.initState();
    scrollController.addListener(_onScroll);
    searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    scrollController
      ..removeListener(_onScroll)
      ..dispose();
    searchController
      ..removeListener(_onSearchChanged)
      ..dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 1000), () {
      if (searchController.text != context.read<ExampleListGridBloc>().state.search) {
        setState(() {
          context.read<ExampleListGridBloc>().add(
            ExampleListGridFilterFetched(
              search: searchController.text,
              sortId: context.read<ExampleListGridBloc>().state.sortId,
              categoryId: context.read<ExampleListGridBloc>().state.categoryId,
              storeId: context.read<ExampleListGridBloc>().state.storeId,
            ),
          );
        });
      }
    });
  }

  void _onScroll() {
    if (_isBottom) {
      final state = context.read<ExampleListGridBloc>().state;
      if (state.search.isNotEmpty ||
          state.sortId.isNotEmpty ||
          state.categoryId.isNotEmpty ||
          state.storeId.isNotEmpty) {
        context.read<ExampleListGridBloc>().add(
          ExampleListGridFilterFetched(
            search: state.search,
            sortId: state.sortId,
            categoryId: state.categoryId,
            storeId: state.storeId,
          ),
        );
      } else {
        context.read<ExampleListGridBloc>().add(ExampleListGridFetched());
      }
    }
  }

  bool get _isBottom {
    if (!scrollController.hasClients) return false;
    final maxScroll = scrollController.position.maxScrollExtent;
    final currentScroll = scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  Function() sortBottomSheetShowModal(
    BuildContext context,
    String title,
    List<String> categories,
  ) {
    return () {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        enableDrag: true,
        builder: (BuildContext modalContext) {
          return SafeArea(
            child: AppBottomSheet(
              StatefulBuilder(
                builder: (
                  BuildContext modalContext,
                  StateSetter setModalState,
                ) {
                  return Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 98),
                        itemCount: categories.length,
                        separatorBuilder:
                            (context, index) => Divider(
                              height: 4,
                              color: appColorScheme(context).outlineVariant,
                            ),
                        itemBuilder:
                            (context, index) => ListTile(
                              title: Text(
                                categories[index],
                                style: appTextTheme(context).bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              trailing:
                                  selectSort == categories[index]
                                      ? Container(
                                        padding: const EdgeInsets.all(4),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: appColorScheme(context).primary,
                                        ),
                                        child: Icon(
                                          Icons.check,
                                          color: appColorScheme(context).onPrimary,
                                          size: 12,
                                        ),
                                      )
                                      : null,
                              dense: true,
                              contentPadding: EdgeInsets.zero,
                              onTap: () {
                                setModalState(() {
                                  selectSort = categories[index];
                                });
                              },
                            ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: appColorScheme(context).surface,
                          border: Border(
                            top: BorderSide(color: appColorScheme(context).outlineVariant),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: AppButton(
                                label: 'Reset',
                                variant: AppButtonVariant.outlined,
                                onTap: () {
                                  setModalState(() {
                                    selectSort = null;
                                  });
                                  setState(() {
                                    selectSort = null;
                                  });
                                  context.read<ExampleListGridBloc>().add(
                                    ExampleListGridFilterFetched(sortId: ''),
                                  );
                                  Navigator.pop(context);
                                },
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: AppButton(
                                label: 'Terapkan',
                                onTap: () {
                                  context.read<ExampleListGridBloc>().add(
                                    ExampleListGridFilterFetched(
                                      sortId: convertValueSort(
                                        selectSort ?? '',
                                      ),
                                    ),
                                  );
                                  Navigator.pop(context);
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
              title: title,
              height: MediaQuery.of(context).size.height * 0.7,
            ),
          );
        },
      );
    };
  }

  Function() filterBottomSheetShowModal(
    BuildContext context,
    String title,
    Function(ExampleGridCategoryData) onSelect,
  ) {
    return () {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        enableDrag: true,
        builder: (BuildContext context) {
          return SafeArea(
            child: StatefulBuilder(
              builder: (modalContext, setModalState) {
                return AppBottomSheet(
                  title: title,
                  height: MediaQuery.of(context).size.height * 0.7,
                  BlocProvider(
                    create:
                        (context) =>
                            ExampleListGridCategoryCubit(ExampleListGridServiceImpl.create())
                              ..init(),
                    child: BlocBuilder<
                      ExampleListGridCategoryCubit,
                      ExampleListGridCategoryState
                    >(
                      builder: (context, state) {
                        return state.status.isInitial
                            ? ListView.separated(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              separatorBuilder:
                                  (context, index) =>
                                      const SizedBox(height: 16.0),
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: 12,
                              itemBuilder: (context, index) {
                                return const AppShimmer(
                                  40,
                                  double.infinity,
                                  8.0,
                                );
                              },
                            )
                            : state.listExampleGridCategory.isEmpty
                            ? ListView(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              children: const [
                                AppEmptyData('No categories available'),
                              ],
                            )
                            : Stack(
                              alignment: Alignment.bottomCenter,
                              children: [
                                ListView.separated(
                                  padding: const EdgeInsets.fromLTRB(
                                    16,
                                    0,
                                    16,
                                    98,
                                  ),
                                  separatorBuilder:
                                      (context, index) => Divider(
                                        height: 32,
                                        color: appColorScheme(context).outlineVariant,
                                        thickness: 0.5,
                                      ),
                                  itemCount: state.listExampleGridCategory.length,
                                  itemBuilder: (context, index) {
                                    final category = state.listExampleGridCategory[index];
                                    return InkWell(
                                      onTap: () {
                                        setModalState(() {
                                          selectedCategory = category;
                                        });
                                      },
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              category.name,
                                              style: appTextTheme(context).bodyMedium?.copyWith(
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          selectedCategory.id == category.id
                                              ? Container(
                                                padding: const EdgeInsets.all(
                                                  4,
                                                ),
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: appColorScheme(context).primary,
                                                ),
                                                child: Icon(
                                                  Icons.check,
                                                  color: appColorScheme(context).onPrimary,
                                                  size: 12,
                                                ),
                                              )
                                              : Icon(
                                                Icons.arrow_forward_ios,
                                                size: 12,
                                                color: appColorScheme(context).primary,
                                              ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                                Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: appColorScheme(context).surface,
                                    border: Border(
                                      top: BorderSide(
                                        color: appColorScheme(context).outlineVariant,
                                      ),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: AppButton(
                                          label: 'Reset',
                                          variant: AppButtonVariant.outlined,
                                          onTap: () {
                                            setModalState(() {
                                              selectedCategory =
                                                  ExampleGridCategoryData(
                                                    id: '',
                                                    slug: '',
                                                    name: 'Semua Produk',
                                                    icon: '',
                                                    status: '',
                                                  );
                                            });
                                            onSelect(selectedCategory);
                                            Navigator.pop(context);
                                          },
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: AppButton(
                                          label: 'Terapkan',
                                          onTap: () {
                                            onSelect(selectedCategory);
                                            Navigator.pop(context);
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                      },
                    ),
                  ),
                );
              },
            ),
          );
        },
      );
    };
  }

  Widget filter() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            'Menampilkan ${searchController.text.isEmpty ? 'semua produk' : 'hasil pencarian "${searchController.text}"'}',
            style: appTextTheme(context).bodySmall?.copyWith(
              color: appColorScheme(context).outline,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: 12),
        InkWell(
          onTap: sortBottomSheetShowModal(
            context,
            'Urutkan Berdasarkan',
            listSort,
          ),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              border: Border.all(color: appColorScheme(context).outline),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.sort, 
              size: 16, 
              color: appColorScheme(context).outline,
            ),
          ),
        ),
        const SizedBox(width: 12),
        InkWell(
          onTap: filterBottomSheetShowModal(context, 'Filter Produk', (
            category,
          ) {
            context.read<ExampleListGridBloc>().add(
              ExampleListGridFilterFetched(categoryId: category.id),
            );
          }),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              border: Border.all(color: appColorScheme(context).outline),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.filter_alt_outlined,
              size: 16,
              color: appColorScheme(context).outline,
            ),
          ),
        ),
      ],
    );
  }

  Widget itemCard(ExampleGridData item) {
    return InkWell(
      onTap: () {
        debugPrint('Product tapped: ${item.id}');
      },
      child: AppDefaultCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
                child: AppNetworkImage(
                  item.thumbnail,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: appTextTheme(context).bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.store.name,
                    style: appTextTheme(context).bodySmall?.copyWith(
                      color: appColorScheme(context).outline,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  if (item.productVariants.isNotEmpty)
                    Text(
                      'Rp ${item.productVariants.first.actualPrice.toStringAsFixed(0)}',
                      style: appTextTheme(context).bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: appColorScheme(context).primary,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget listExampleListGrid() {
    return Expanded(
      child: BlocBuilder<ExampleListGridBloc, ExampleListGridState>(
        builder: (context, state) {
          return state.status.isInitial
              ? GridView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.6,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: 6,
                itemBuilder: (context, index) {
                  return const AppShimmer(200, double.infinity, 16.0);
                },
              )
              : state.listExampleGrid.isEmpty
              ? const Center(
                child: AppEmptyData('Tidak ada produk'),
              )
              : GridView.builder(
                shrinkWrap: true,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(vertical: 8),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.6,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: state.hasReachedMax
                    ? state.listExampleGrid.length
                    : state.listExampleGrid.length + 2,
                controller: scrollController,
                itemBuilder: (context, index) {
                  return index >= state.listExampleGrid.length
                      ? const AppShimmer(double.infinity, double.infinity, 10)
                      : itemCard(state.listExampleGrid[index]);
                },
              );
        },
      ),
    );
  }

  Widget header() {
    return AppValidatorTextField(
      controller: searchController,
      hintText: 'Cari produk...',
      prefixIcon: Icon(
        Icons.search,
        color: appColorScheme(context).outline,
      ),
      textFieldBorderStyle: TextFieldBorderStyle.roundedBorder,
      withUpperLabel: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          const SizedBox(height: 12),
          header(),
          const SizedBox(height: 12),
          filter(),
          const SizedBox(height: 12),
          listExampleListGrid(),
        ],
      ),
    );
  }
}