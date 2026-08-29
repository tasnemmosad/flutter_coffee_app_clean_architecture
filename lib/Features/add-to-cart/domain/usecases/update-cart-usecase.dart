import 'package:coffee_app/Features/add-to-cart/domain/entity/cart-entity.dart';
import 'package:coffee_app/Features/add-to-cart/domain/repos/cart-repo.dart';
import 'package:coffee_app/core/Errors/failure.dart';
import 'package:coffee_app/core/usecases/param-usecase.dart';
import 'package:dartz/dartz.dart';

class UpdateCartUseCase extends PramUseCase<void, CartEntity> {
  final CartRepo cartrepo;

  UpdateCartUseCase({required this.cartrepo});
  @override
  Future<Either<Failure, void>> call(CartEntity item) async {
    return await cartrepo.updatecart(item);
  }
}
