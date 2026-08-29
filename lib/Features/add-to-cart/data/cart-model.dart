import 'package:coffee_app/Features/add-to-cart/domain/entity/add-ones-entity.dart';
import 'package:coffee_app/Features/add-to-cart/domain/entity/cart-entity.dart';

class CartModel extends CartEntity {
  CartModel({
    required super.name,
    required super.price,
    required super.quantity,
    required super.image, required super.addOnes,
  });
  Map<String, dynamic> toJson() {
    return {'name': name, 'image': image, 'price': price, 'quantity': quantity , 
    'addOnes':addOnes.map((addOnes){
      return{
        'name':addOnes.name,
        'image':addOnes.image
      };
    }).toList()};
  }
  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      name: json['name'],
      price: json['price'],
      quantity: json['quantity'],
      image: json['image'],
      addOnes:(json['addOnes'] as List).map((addOnes){
        return AddOnesEntity(name: addOnes['name'], image: addOnes['image'],);
      }).toList(),
    );
  }
}
