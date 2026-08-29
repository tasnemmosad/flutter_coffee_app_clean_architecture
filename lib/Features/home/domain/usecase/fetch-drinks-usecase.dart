import 'package:coffee_app/Features/home/domain/repos/home-repo.dart';
import 'package:coffee_app/core/Errors/failure.dart';
import 'package:coffee_app/core/usecases/noparam-usecase.dart';
import 'package:dartz/dartz.dart';

class FetchDrinksUseCase extends NoParamUseCase {
  final HomeRepo homerepo;

  FetchDrinksUseCase({required this.homerepo});

  @override
  Future<Either<Failure, dynamic>> call() {
   return homerepo.fetchDrinks();
  }

 
}
