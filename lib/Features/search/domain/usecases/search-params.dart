import 'package:coffee_app/Features/home/domain/entity/drinks-entity.dart';

class SearchParams {
  final String query;
  final List<DrinksEntity> drinks;

  SearchParams({required this.query, required this.drinks});
}
