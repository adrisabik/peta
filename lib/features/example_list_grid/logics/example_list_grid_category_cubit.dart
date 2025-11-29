import 'package:peta_mobile/core/exceptions/app_exceptions.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:peta_mobile/core/services/example_list_grid/example_list_grid_service.dart';
import 'package:peta_mobile/core/utils/app_global_state.dart';
import 'package:peta_mobile/features/example_list_grid/repositories/example_list_grid_category_response.dart';

part 'example_list_grid_category_state.dart';

class ExampleListGridCategoryCubit extends Cubit<ExampleListGridCategoryState> {
  final ExampleListGridService productsService;

  ExampleListGridCategoryCubit(this.productsService)
    : super(const ExampleListGridCategoryState());

  Future<void> init() async {
    emit(state.copyWith(status: GlobalState.initial));
    try {
      final response = await productsService.getExampleListGridCategory();
      final listCategories = response.data;
      listCategories!.insert(
        0,
        ExampleGridCategoryData(
          id: '',
          slug: '',
          name: 'Semua Produk',
          icon: '',
          status: '',
        ),
      );
      emit(
        state.copyWith(status: GlobalState.loaded, listExampleGridCategory: listCategories),
      );
    } on AppException catch (e) {
      emit(state.copyWith(status: GlobalState.error, errorMessage: e.message));
    } catch (e) {
      emit(
        state.copyWith(status: GlobalState.error, errorMessage: e.toString()),
      );
    }
  }
}