import 'package:peta_mobile/core/exceptions/app_exceptions.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:peta_mobile/core/services/example_list/example_list_service.dart';
import 'package:peta_mobile/core/utils/app_global_state.dart';
import 'package:peta_mobile/features/example_list/repositories/example_list_category_response.dart';

part 'example_list_category_state.dart';

class ExampleListCategoryCubit extends Cubit<ExampleListCategoryState> {
  final ExampleListService productsService;

  ExampleListCategoryCubit(this.productsService)
    : super(const ExampleListCategoryState());

  Future<void> init() async {
    emit(state.copyWith(status: GlobalState.initial));
    try {
      final response = await productsService.getExampleListCategory();
      final listCategories = response.data;
      listCategories!.insert(
        0,
        ExampleCategoryData(
          id: '',
          slug: '',
          name: 'Semua Produk',
          icon: '',
          status: '',
        ),
      );
      emit(
        state.copyWith(status: GlobalState.loaded, listExampleCategory: listCategories),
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
