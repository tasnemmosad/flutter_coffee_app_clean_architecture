import 'dart:convert';
import 'package:coffee_app/Features/add-to-cart/data/cart-model.dart';
import 'package:coffee_app/config/cache/cache-helper.dart';
abstract class CartLocalDataSource {
  Future<List<CartModel>> fetchCartItems();
  Future<void> saveCartItems(List<CartModel> items);
}

class CartLocalDataSourceImp implements CartLocalDataSource {
  static const String cartKey = 'cartItems';
  @override
  Future<List<CartModel>> fetchCartItems() async {
    final List<String>? cachedItems = CacheHelper.getStringList(key: cartKey);
    if (cachedItems == null || cachedItems.isEmpty) {
      return [];
    }

    return cachedItems.map((item) {
      final Map<String, dynamic> json = Map<String, dynamic>.from(
        jsonDecode(item),
      );

      return CartModel.fromJson(json);
    }).toList();
  }

  @override
  Future<void> saveCartItems(List<CartModel> items) async {
    final List<String> cartList = items.map((item) {
      return jsonEncode(item.toJson());
    }).toList();
    await CacheHelper.saveData(key: cartKey, value: cartList);
  }
}
