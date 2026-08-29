import 'package:coffee_app/Features/add-to-cart/domain/entity/cart-entity.dart';
import 'package:coffee_app/Features/add-to-cart/domain/repos/cart-repo.dart';
import 'package:coffee_app/core/Errors/failure.dart';
import 'package:coffee_app/core/usecases/param-usecase.dart';
import 'package:dartz/dartz.dart';

class RemoveFromCartUseCase extends PramUseCase<void, CartEntity> {
  final CartRepo cartrepo;

  RemoveFromCartUseCase({required this.cartrepo});

  @override
  Future<Either<Failure, void>> call(CartEntity item) {
    return cartrepo.deletefromcart(item);
  }
}
