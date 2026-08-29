import 'package:coffee_app/Features/home/domain/entity/drinks-entity.dart';
import 'package:coffee_app/Features/home/domain/repos/home-repo.dart';
import 'package:coffee_app/core/Errors/failure.dart';
import 'package:coffee_app/core/usecases/noparam-usecase.dart';

import 'package:dartz/dartz.dart';

class FetchPopularDrinksUseCase extends NoParamUseCase<List<DrinksEntity>> {
  final HomeRepo homerepo;

  FetchPopularDrinksUseCase({required this.homerepo});
  @override
  Future<Either<Failure, List<DrinksEntity>>> call() {
    return homerepo.fetchPopulerDrinks();
  }
}
