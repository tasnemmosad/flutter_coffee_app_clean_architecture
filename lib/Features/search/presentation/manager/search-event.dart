import 'package:coffee_app/Features/search/domain/usecases/search-params.dart';

sealed class SearchEvent {}

class SearchDrinkEvent extends SearchEvent {
  final SearchParams params;

  SearchDrinkEvent({required this.params});
}
