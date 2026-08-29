import 'package:coffee_app/Features/home/domain/entity/drinks-entity.dart';
import 'package:coffee_app/core/utiles/api-service.dart';

import 'package:coffee_app/Features/home/data/models/drinks-model.dart';


abstract class HomeRemoteDataSource {
  Future<List<DrinksEntity>> fetchDrinks();
}

class HomeRemoteDataSourceImp extends HomeRemoteDataSource {
  final ApiService apiService;

  HomeRemoteDataSourceImp({required this.apiService});

  @override
  Future<List<DrinksEntity>> fetchDrinks() async {
    final data = await apiService.get(endPoint: '/drinks');
    final drinks = getDrinksList(data as List<dynamic>);
    return drinks;
  }

  List<DrinksEntity> getDrinksList(List<dynamic> data) {
    List<DrinksEntity> drinks = [];
    for (var drinksMap in data) {
      drinks.add(DrinksModel.fromJson(drinksMap as Map<String, dynamic>));
    }

    return drinks;
  }
}
