import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:peta_mobile/core/exceptions/app_exceptions.dart';
import 'package:peta_mobile/core/utils/app_global_state.dart';
import 'package:peta_mobile/features/example_list/repositories/example_list_repository.dart';
import 'package:peta_mobile/features/example_list/repositories/example_list_response.dart';
import 'package:stream_transform/stream_transform.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';

part 'example_list_event.dart';
part 'example_list_state.dart';

const throttleDuration = Duration(milliseconds: 100);
const itemInPage = 20;

EventTransformer<E> throttleDroppable<E>(Duration duration) {
  return (events, mapper) {
    return droppable<E>().call(events.throttle(duration), mapper);
  };
}

class ExampleListBloc extends Bloc<ExampleListEvent, ExampleListState> {
  final ExampleListRepository repository;
  ExampleListBloc(this.repository) : super(ExampleListState.initial()) {
    on<ExampleListFetched>(
      getExampleList,
      transformer: throttleDroppable(throttleDuration),
    );
    on<ExampleListFilterFetched>(
      filterExampleList,
      transformer: throttleDroppable(throttleDuration),
    );
  }

  Future<void> getExampleList(
    ExampleListFetched event,
    Emitter<ExampleListState> emit,
  ) async {
    print('getExampleList called with isInit: ${event.isInit}');
    if (state.hasReachedMax == true && event.isInit == false) {
      return;
    }
    try {
      if (state.status.isInitial || event.isInit == true) {
        final response = await repository.getExampleList(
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
            listExample: response,
            hasReachedMax: false,
          ),
        );
      }
      final response = await repository.getExampleList(
        state.listExample.length + itemInPage,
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
              listExample: List.of(state.listExample)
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

  Future<void> filterExampleList(
    ExampleListFilterFetched event,
    Emitter<ExampleListState> emit,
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
          listExample: [],
          hasReachedMax: false,
        ),
      );
    }

    try {
      if (state.status.isInitial) {
        final response = await repository.getExampleList(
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
            listExample: response,
            hasReachedMax: false,
          ),
        );
      }
      final response = await repository.getExampleList(
        state.listExample.length + itemInPage,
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
              listExample: List.of(state.listExample)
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
