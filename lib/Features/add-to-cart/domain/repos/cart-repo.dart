import 'package:coffee_app/Features/add-to-cart/domain/entity/cart-entity.dart';
import 'package:coffee_app/core/Errors/failure.dart';
import 'package:dartz/dartz.dart';

abstract class CartRepo {
  Future<Either<Failure, void>> addtocart(CartEntity item);
  Future<Either<Failure, void>> updatecart(CartEntity item);
  Future<Either<Failure, void>> deletefromcart(CartEntity item);
}
