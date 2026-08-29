
import 'package:coffee_app/Features/add-to-cart/domain/entity/cart-entity.dart';

sealed class CartState {}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartSuccess extends CartState {
  final List<CartEntity> cartItems;

  CartSuccess({required this.cartItems});
  int get totalPrice {
    return cartItems.fold(0, (sum, item) {
      return sum = sum + item.totalPrice;
    });
  }

  int get totalQuantity {
    return cartItems.fold(0, (sum, item) {
      return sum = sum + item.quantity;
    });
  }
}

class CartError extends CartState {
  final String errorMessage;

  CartError({required this.errorMessage});
}
