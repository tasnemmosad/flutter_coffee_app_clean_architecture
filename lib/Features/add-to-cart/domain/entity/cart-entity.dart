import 'package:coffee_app/Features/add-to-cart/domain/entity/add-ones-entity.dart';

class CartEntity {
  final String name;
  final int price;
  final int quantity;
  final String image;
  final List<AddOnesEntity> addOnes;

  CartEntity({
    required this.name,
    required this.price,
    required this.quantity,
    required this.image, required this.addOnes,
  });

  int get totalPrice {
    return price * quantity;
  }
}
