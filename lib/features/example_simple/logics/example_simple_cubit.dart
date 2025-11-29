import 'package:peta_mobile/core/exceptions/app_exceptions.dart';
import 'package:peta_mobile/core/services/example_simple/example_simple_service.dart';
import 'package:peta_mobile/core/utils/app_global_state.dart';
import 'package:peta_mobile/features/example_simple/respositories/example_simple_response.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'example_simple_state.dart';

class ExampleSimpleCubit extends Cubit<ExampleSimpleState> {
  final ExampleSimpleService pageService;

  ExampleSimpleCubit(this.pageService) : super(const ExampleSimpleState());

  Future<void> init() async {
    emit(state.copyWith(status: GlobalState.loading));
    try {
      final response = await pageService.getExampleSimple();
      emit(
        state.copyWith(
          status: GlobalState.loaded,
          exampleSimpleData: response.data,
        ),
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
