import 'package:coffee_app/Features/add-to-cart/data/cart-local-data-source.dart';
import 'package:coffee_app/Features/add-to-cart/data/cart-model.dart';
import 'package:coffee_app/Features/add-to-cart/domain/entity/cart-entity.dart';
import 'package:coffee_app/Features/add-to-cart/domain/repos/cart-repo.dart';
import 'package:coffee_app/core/Errors/failure.dart';
import 'package:dartz/dartz.dart';

class CartRepoImp extends CartRepo {
  final CartLocalDataSource cartLocalDataSource;

  CartRepoImp({required this.cartLocalDataSource});
  @override
  Future<Either<Failure, void>> addtocart(CartEntity item) async {
    try {
      final items = await cartLocalDataSource.fetchCartItems();
      items.add(
        CartModel(
          name: item.name,
          price: item.price,
          quantity: item.quantity,
          image: item.image,
          addOnes: item.addOnes
        ),
      );
      await cartLocalDataSource.saveCartItems(items);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
  @override
  Future<Either<Failure, void>> updatecart(CartEntity item) async {
    try {
      final items = await cartLocalDataSource.fetchCartItems();
      final index = items.indexWhere((cartItem) => cartItem.name == item.name);
      if (index != -1) {
        items[index] = CartModel(
          image: item.image,
          name: item.name,
          price: item.price,
          quantity: item.quantity,
          addOnes: item.addOnes
        );
      }
      await cartLocalDataSource.saveCartItems(items);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deletefromcart(CartEntity item) async {
    try {
      final items = await cartLocalDataSource.fetchCartItems();
      items.removeWhere((cartitem) => cartitem.name == item.name);
      await cartLocalDataSource.saveCartItems(items);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
