import 'package:coffee_app/Features/home/domain/entity/drinks-entity.dart';
import 'package:coffee_app/Features/home/domain/usecase/fetch-drinks-usecase.dart';
import 'package:coffee_app/Features/home/domain/usecase/fetch-populer-drinks-usecase.dart';
import 'package:coffee_app/Features/home/domain/usecase/fetch-promotion-usecase.dart';
import 'package:coffee_app/Features/home/presentation/manager/home-state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState> {
  final FetchDrinksUseCase fetchDrinksUseCase;
  final FetchPopularDrinksUseCase fetchPopularDrinksUseCase;
  final FetchPromotionDrinksUseCase fetchPromotionDrinksUseCase;
  List<DrinksEntity> alldrinks = [];
  List<DrinksEntity> populardrinks = [];
  List<DrinksEntity> promotiondrinks = [];
  HomeCubit({
    required this.fetchPopularDrinksUseCase,
    required this.fetchDrinksUseCase,
    required this.fetchPromotionDrinksUseCase,
  }) : super(HomeInitial());
  Future<void> fetchdrinks() async {
    emit(HomeLoading());
    final result = await fetchDrinksUseCase();

    result.fold(
      (failure) {
        emit(HomeError(errorMessage: failure.toString()));
      },
      (drinks) {
        alldrinks = drinks;
        emit(
          HomeSuccess(
            alldrinks: alldrinks,
            populardrinks: populardrinks,
            promotiondrinks: promotiondrinks,
          ),
        );
      },
    );
  }

  Future<void> fetchpopulardrinks() async {
    final result = await fetchPopularDrinksUseCase();
    result.fold(
      (failure) {
        emit(HomeError(errorMessage: failure.toString()));
      },
      (drinks) {
        populardrinks = drinks;
        emit(
          HomeSuccess(
            alldrinks: alldrinks,
            populardrinks: populardrinks,
            promotiondrinks: promotiondrinks,
          ),
        );
      },
    );
  }

  Future<void> fetchpromotiondrinks() async {
    final result = await fetchPromotionDrinksUseCase();
    result.fold(
      (failure) {
        emit(HomeError(errorMessage: failure.toString()));
      },
      (drinks) {
        promotiondrinks = drinks;
        emit(
          HomeSuccess(
            alldrinks: alldrinks,
            populardrinks: populardrinks,
            promotiondrinks: promotiondrinks,
          ),
        );
      },
    );
  }
}
