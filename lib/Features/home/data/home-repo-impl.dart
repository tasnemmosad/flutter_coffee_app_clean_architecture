

import 'package:coffee_app/Features/home/data/data_sources/home-remote-data-source.dart';
import 'package:coffee_app/Features/home/domain/entity/drinks-entity.dart';
import 'package:coffee_app/Features/home/domain/repos/home-repo.dart';
import 'package:coffee_app/core/Errors/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class HomeRepoImp implements HomeRepo {
  final HomeRemoteDataSource homeRemoteDataSource;

  HomeRepoImp({required this.homeRemoteDataSource});

  @override
  Future<Either<Failure, List<DrinksEntity>>> fetchDrinks() async {
    try {
      final drinks = await homeRemoteDataSource.fetchDrinks();
      return Right(drinks);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<DrinksEntity>>> fetchPopulerDrinks() async {
    try {
      final drinks = await homeRemoteDataSource.fetchDrinks();

      final popularDrinks = drinks.where((drink) => drink.isPopular).toList();
      return Right(popularDrinks);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<DrinksEntity>>> fetchPromotion() async {
    try {
      final drinks = await homeRemoteDataSource.fetchDrinks();

      final promotionDrinks = drinks
          .where((drink) => drink.isPromotion).toList();
      return Right(promotionDrinks);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
