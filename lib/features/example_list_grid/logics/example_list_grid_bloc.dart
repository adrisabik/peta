import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:peta_mobile/core/exceptions/app_exceptions.dart';
import 'package:peta_mobile/core/utils/app_global_state.dart';
import 'package:peta_mobile/features/example_list_grid/repositories/example_list_grid_repository.dart';
import 'package:peta_mobile/features/example_list_grid/repositories/example_list_grid_response.dart';
import 'package:stream_transform/stream_transform.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';

part 'example_list_grid_event.dart';
part 'example_list_grid_state.dart';

const throttleDuration = Duration(milliseconds: 100);
const itemInPage = 10;

EventTransformer<E> throttleDroppable<E>(Duration duration) {
  return (events, mapper) {
    return droppable<E>().call(events.throttle(duration), mapper);
  };
}

class ExampleListGridBloc extends Bloc<ExampleListGridEvent, ExampleListGridState> {
  final ExampleListGridRepository repository;
  ExampleListGridBloc(this.repository) : super(ExampleListGridState.initial()) {
    on<ExampleListGridFetched>(
      getExampleListGrid,
      transformer: throttleDroppable(throttleDuration),
    );
    on<ExampleListGridFilterFetched>(
      filterExampleListGrid,
      transformer: throttleDroppable(throttleDuration),
    );
  }

  Future<void> getExampleListGrid(
    ExampleListGridFetched event,
    Emitter<ExampleListGridState> emit,
  ) async {
    print('getExampleListGrid called with isInit: ${event.isInit}');
    if (state.hasReachedMax == true && event.isInit == false) {
      return;
    }
    try {
      if (state.status.isInitial || event.isInit == true) {
        final response = await repository.getExampleListGrid(
          itemInPage,
          itemInPage,
          search: state.search,
          sortId: state.sortId,
          categoryId: state.categoryId,
          storeId: state.storeId,
        );
        return emit(
          state.copyWith(
            status: GlobalState.loaded,
            listExampleGrid: response,
            hasReachedMax: false,
          ),
        );
      }
      final response = await repository.getExampleListGrid(
        state.listExampleGrid.length + itemInPage,
        itemInPage,
        search: state.search,
        sortId: state.sortId,
        categoryId: state.categoryId,
        storeId: state.storeId,
      );
      emit(
        response.isEmpty
            ? state.copyWith(hasReachedMax: true)
            : state.copyWith(
              status: GlobalState.loaded,
              listExampleGrid: List.of(state.listExampleGrid)
                ..addAll(response),
              hasReachedMax: false,
            ),
      );
    } on AppException catch (e) {
      emit(
        state.copyWith(
          errorMessage: e.message.toString(),
          status: GlobalState.error,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(errorMessage: e.toString(), status: GlobalState.error),
      );
    }
  }

  Future<void> filterExampleListGrid(
    ExampleListGridFilterFetched event,
    Emitter<ExampleListGridState> emit,
  ) async {
    // Check if filters have changed
    final bool filtersChanged =
        state.search != event.search ||
        state.sortId != event.sortId ||
        state.categoryId != event.categoryId ||
        state.storeId != event.storeId;

    if (state.hasReachedMax == true && !filtersChanged) {
      return;
    }

    if (filtersChanged) {
      emit(
        state.copyWith(
          status: GlobalState.initial,
          search: event.search,
          sortId: event.sortId,
          categoryId: event.categoryId,
          storeId: event.storeId,
          listExampleGrid: [],
          hasReachedMax: false,
        ),
      );
    }

    try {
      if (state.status.isInitial) {
        final response = await repository.getExampleListGrid(
          itemInPage,
          itemInPage,
          search: state.search,
          sortId: state.sortId,
          categoryId: state.categoryId,
          storeId: state.storeId,
        );
        return emit(
          state.copyWith(
            status: GlobalState.loaded,
            listExampleGrid: response,
            hasReachedMax: false,
          ),
        );
      }
      final response = await repository.getExampleListGrid(
        state.listExampleGrid.length + itemInPage,
        itemInPage,
        search: state.search,
        sortId: state.sortId,
        categoryId: state.categoryId,
        storeId: state.storeId,
      );
      emit(
        response.isEmpty
            ? state.copyWith(hasReachedMax: true)
            : state.copyWith(
              status: GlobalState.loaded,
              listExampleGrid: List.of(state.listExampleGrid)
                ..addAll(response),
              hasReachedMax: false,
            ),
      );
    } on AppException catch (e) {
      emit(
        state.copyWith(
          errorMessage: e.message.toString(),
          status: GlobalState.error,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(errorMessage: e.toString(), status: GlobalState.error),
      );
    }
  }
}