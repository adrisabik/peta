import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:peta_mobile/core/components/bottom_loader.dart';
import 'package:peta_mobile/features/example_list/logics/example_list_bloc.dart';
import 'package:peta_mobile/features/example_list/logics/example_list_category_cubit.dart';
import 'package:peta_mobile/features/example_list/repositories/example_list_category_response.dart';
import 'package:peta_mobile/core/components/app_bottom_sheet.dart';
import 'package:peta_mobile/core/components/app_button.dart';
import 'package:peta_mobile/core/components/app_text_field.dart';
import 'package:peta_mobile/core/components/app_shimmer.dart';
import 'package:peta_mobile/core/components/app_empty_data.dart';
import 'package:peta_mobile/core/components/app_card.dart';
import 'package:peta_mobile/core/components/app_image.dart';
import 'package:peta_mobile/core/services/example_list/example_list_service.dart';
import 'package:peta_mobile/core/utils/app_global_state.dart';
import 'package:peta_mobile/features/example_list/repositories/example_list_response.dart';
import 'package:peta_mobile/main.dart';

class ExampleListView extends StatefulWidget {
  const ExampleListView({super.key});

  @override
  State<ExampleListView> createState() => _ExampleListViewState();
}

class _ExampleListViewState extends State<ExampleListView> {
  final scrollController = ScrollController();
  final searchController = TextEditingController();
  Timer? _debounce;
  ExampleCategoryData selectedCategory = ExampleCategoryData(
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
      if (searchController.text != context.read<ExampleListBloc>().state.search) {
        setState(() {
          context.read<ExampleListBloc>().add(
            ExampleListFilterFetched(
              search: searchController.text,
              sortId: context.read<ExampleListBloc>().state.sortId,
              categoryId: context.read<ExampleListBloc>().state.categoryId,
              storeId: context.read<ExampleListBloc>().state.storeId,
            ),
          );
        });
      }
    });
  }

  void _onScroll() {
    if (_isBottom) {
      final state = context.read<ExampleListBloc>().state;
      if (state.search.isNotEmpty ||
          state.sortId.isNotEmpty ||
          state.categoryId.isNotEmpty ||
          state.storeId.isNotEmpty) {
        context.read<ExampleListBloc>().add(
          ExampleListFilterFetched(
            search: state.search,
            sortId: state.sortId,
            categoryId: state.categoryId,
            storeId: state.storeId,
          ),
        );
      } else {
        context.read<ExampleListBloc>().add(ExampleListFetched());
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
                                  context.read<ExampleListBloc>().add(
                                    ExampleListFilterFetched(sortId: ''),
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
                                  context.read<ExampleListBloc>().add(
                                    ExampleListFilterFetched(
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
    Function(ExampleCategoryData) onSelect,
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
                            ExampleListCategoryCubit(ExampleListServiceImpl.create())
                              ..init(),
                    child: BlocBuilder<
                      ExampleListCategoryCubit,
                      ExampleListCategoryState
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
                            : state.listExampleCategory.isEmpty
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
                                  itemCount: state.listExampleCategory.length,
                                  itemBuilder: (context, index) {
                                    final category = state.listExampleCategory[index];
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
                                                  ExampleCategoryData(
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
            context.read<ExampleListBloc>().add(
              ExampleListFilterFetched(categoryId: category.id),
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

  Widget itemCard(ExampleData data) {
    return InkWell(
      onTap: () {
        // Handle item tap
      },
      child: AppDefaultCard(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            AppNetworkImage(
              data.thumbnail,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.name,
                    style: appTextTheme(context).bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Rp ${data.minPrice?.toStringAsFixed(0) ?? '-'}',
                    style: appTextTheme(context).bodyLarge?.copyWith(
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

  Widget listExampleList() {
    return Expanded(
      child: BlocBuilder<ExampleListBloc, ExampleListState>(
        builder: (context, state) {
          return state.status.isInitial
              ? ListView.separated(
                  padding: const EdgeInsets.all(16),
                  separatorBuilder:
                      (context, index) => const SizedBox(height: 16),
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: 12,
                  itemBuilder: (context, index) {
                    return const AppShimmer(120, double.infinity, 8);
                  },
                )
              : state.listExample.isEmpty
              ? const Center(
                child: AppEmptyData('Tidak ada produk'),
              )
              : ListView.separated(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(vertical: 16),
                physics: const BouncingScrollPhysics(),
                separatorBuilder: (_, index) {
                  return const SizedBox(height: 16);
                },
                itemCount:
                    state.listExample.length >= itemInPage
                        ? state.hasReachedMax
                            ? state.listExample.length
                            : state.listExample.length + 1
                        : state.listExample.length,
                controller: scrollController,
                itemBuilder: (context, index) {
                  return index >= state.listExample.length
                      ? const BottomLoader()
                      : itemCard(state.listExample[index]);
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
          listExampleList(),
        ],
      ),
    );
  }
}
