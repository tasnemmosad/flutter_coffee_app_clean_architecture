import 'package:coffee_app/Features/home/domain/entity/drinks-entity.dart';
import 'package:coffee_app/Features/search/domain/usecases/search-params.dart';
import 'package:coffee_app/core/Errors/failure.dart';
import 'package:coffee_app/core/usecases/param-usecase.dart';
import 'package:dartz/dartz.dart';

class GetSearchedDrinkUseCase
    extends PramUseCase<List<DrinksEntity>, SearchParams> {
  @override
  Future<Either<Failure, List<DrinksEntity>>> call(SearchParams param) async {
    final results = param.drinks.where((drink) {
      final drinkName = drink.name.toLowerCase();
      final input = param.query.toLowerCase();
      return drinkName.contains(input);
    }).toList();
    return Right(results);
  }
}
