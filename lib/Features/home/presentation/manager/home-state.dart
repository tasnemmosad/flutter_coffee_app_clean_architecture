
import 'package:coffee_app/Features/home/domain/entity/drinks-entity.dart';

sealed class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {
  
}

class HomeSuccess extends HomeState {
  final List<DrinksEntity> alldrinks;
  final List<DrinksEntity> populardrinks;
  final List<DrinksEntity> promotiondrinks;

  HomeSuccess({
    required this.alldrinks,
    required this.populardrinks,
    required this.promotiondrinks,
  });
  HomeSuccess copyWith({
    List<DrinksEntity>? alldrinks,
    List<DrinksEntity>? populardrinks,
    List<DrinksEntity>? promotiondrinks,
  }) {
    return HomeSuccess(
      alldrinks: alldrinks ?? this.alldrinks,
      populardrinks: populardrinks ?? this.populardrinks,
      promotiondrinks: promotiondrinks ?? this.promotiondrinks,
    );

  }
}
  class HomeError extends HomeState{
    final String errorMessage;

  HomeError({required this.errorMessage});
  }

