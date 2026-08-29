import 'package:coffee_app/Features/home/domain/entity/drinks-entity.dart';
import 'package:coffee_app/Features/home/domain/repos/home-repo.dart';
import 'package:coffee_app/core/Errors/failure.dart';
import 'package:coffee_app/core/usecases/noparam-usecase.dart';
import 'package:dartz/dartz.dart';

class FetchPromotionDrinksUseCase
    extends NoParamUseCase<List<DrinksEntity>> {
  final HomeRepo homeRepo;

  FetchPromotionDrinksUseCase({
    required this.homeRepo,
  });

  @override
  Future<Either<Failure, List<DrinksEntity>>> call() {
    return homeRepo.fetchPromotion();
  }
}