import 'dart:async';
import 'package:coffee_app/Features/search/domain/usecases/get-searched-drink-usecase.dart';
import 'package:coffee_app/Features/search/domain/usecases/search-params.dart';
import 'package:coffee_app/Features/search/presentation/manager/search-event.dart';
import 'package:coffee_app/Features/search/presentation/manager/search-state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final GetSearchedDrinkUseCase getSearchedDrinkUseCase;
  Timer? _debounce;
  SearchBloc({required this.getSearchedDrinkUseCase}) : super(SearchInitial()) {
    on<SearchDrinkEvent>(_onSearchDrink);
  }
  void searchDrink(SearchParams params) {
    _debounce?.cancel();
   
    _debounce = Timer(const Duration(milliseconds: 500), () {
      add(SearchDrinkEvent(params: params));
    });
  }

  Future<void> _onSearchDrink(
    SearchDrinkEvent event,
    Emitter<SearchState> emit,
  ) async {
      if (event.params.query.trim().isEmpty) {
    emit(SearchInitial());
    return;
  }
    emit(SearchLoading());
    final result = await getSearchedDrinkUseCase(event.params);
    result.fold(
      (failure) {
        emit(SearchError(Message: failure.toString()));
      },
      (drinks) {
        emit(SearchSuccess(results: drinks));
      },
    );
  }
}
