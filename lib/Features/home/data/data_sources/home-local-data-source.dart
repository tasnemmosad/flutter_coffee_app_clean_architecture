import 'package:coffee_app/Features/categories/domain/entity/categories-entity.dart';
import 'package:coffee_app/Features/home/domain/entity/drinks-entity.dart';

abstract class HomeLocalDataSource {
  Future<List<CategoriesEntity>> fetchCategories();
  Future<List<DrinksEntity>> fetchDrinks();
}

class HomeLocalDatasourceImp extends HomeLocalDataSource {
  @override
  Future<List<CategoriesEntity>> fetchCategories() async {
    return [
      CategoriesEntity(
        CategorieyName: 'All',
        image: 'assets/images/ok (2).png',
        id: 'all',
      ),
      CategoriesEntity(
        CategorieyName: 'Capucino',
        image: 'assets/images/Capucino 1 (2).png',
        id: 'Capucino',
      ),
      CategoriesEntity(
        CategorieyName: 'Expresso',
        image: 'assets/images/2.png',
        id: 'Expresso',
      ),
      CategoriesEntity(
        CategorieyName: 'Latte',
        image: 'assets/images/2.png',
        id: 'Latte',
      ),
    ];

    // TODO: implement fetchCategories
  }

  @override
  Future<List<DrinksEntity>> fetchDrinks() {
    // TODO: implement fetchDrinks
    
    throw UnimplementedError();
  }
}

