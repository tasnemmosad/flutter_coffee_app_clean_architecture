import 'package:coffee_app/Features/home/domain/entity/drinks-entity.dart';

sealed class SearchState {}

class SearchInitial extends SearchState {}
class SearchLoading extends SearchState{
  
}

class SearchSuccess extends SearchState {
  final List<DrinksEntity> results;

  SearchSuccess({required this.results});
}

class SearchError extends SearchState {
  final String Message;

  SearchError({required this.Message});
}
