import 'package:coffee_app/Features/add-to-cart/domain/entity/cart-entity.dart';
import 'package:coffee_app/Features/add-to-cart/domain/usecases/add-to-cart-usecase.dart';
import 'package:coffee_app/Features/add-to-cart/domain/usecases/remove-from-cart-usecase.dart';
import 'package:coffee_app/Features/add-to-cart/domain/usecases/update-cart-usecase.dart';
import 'package:coffee_app/Features/add-to-cart/presentation/manager/cart-state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartCubit extends Cubit<CartState> {
  final AddToCartUseCase addToCartUseCase;
  final UpdateCartUseCase updateCartUseCase;
  final RemoveFromCartUseCase removeFromCartUseCase;
  List<CartEntity> cartItems = [];
  CartCubit(
    super.initialState, {
    required this.addToCartUseCase,
    required this.updateCartUseCase,
    required this.removeFromCartUseCase,
  });
  Future<void> addToCart(CartEntity item) async {
    emit(CartLoading());
    
   
    final result = await addToCartUseCase(item);
  
    result.fold(
      (failure) {
        emit(CartError(errorMessage: failure.toString()));
      },

      (success) {
    
        cartItems.add(item);
        emit(CartSuccess(cartItems: List.from(cartItems)));
       
      },
    );
  }

  Future<void> updateCartItem(CartEntity item) async {
    final result = await updateCartUseCase(item);
    result.fold(
      (failure) {
        emit(CartError(errorMessage: failure.toString()));
      },
      (success) {
      
        cartItems = cartItems.map((cartItem) {
          if (cartItem.name == item.name) {
            return item;
          }
          return cartItem;
        }).toList();
        emit(CartSuccess(cartItems: List.from(cartItems)));
      },
    );
  }

  Future<void> removeCartItem(CartEntity item) async {
    final result = await removeFromCartUseCase(item);

    result.fold(
      (failure) {
        emit(CartError(errorMessage: failure.toString()));
      },
      (success) {
        cartItems = cartItems.where((cartItem) {
          return cartItem.name != item.name;
        }).toList();
        emit(CartSuccess(cartItems: List.from(cartItems)));
      },
    );
  }
}
