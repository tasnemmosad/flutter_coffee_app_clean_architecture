import 'package:coffee_app/Features/home/domain/entity/drinks-entity.dart';
import 'package:coffee_app/core/Errors/failure.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepo {
  Future<Either<Failure, List<DrinksEntity>>> fetchPopulerDrinks();
  Future<Either<Failure, List<DrinksEntity>>> fetchDrinks();
  Future<Either<Failure, List<DrinksEntity>>> fetchPromotion();
}
