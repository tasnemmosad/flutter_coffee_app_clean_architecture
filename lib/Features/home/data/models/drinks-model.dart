import 'package:coffee_app/Features/home/domain/entity/drinks-entity.dart';

class DrinksModel extends DrinksEntity {
  DrinksModel({
    required super.name,
    required super.description,
    required super.image,
    required super.id,
    required super.isPromotion,
    required super.isPopular,
    required super.rating,
    required super.price,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'image': image,
      'id': id,
      'isPromotion': isPromotion,
      'isPopular': isPopular,
      'rating': rating,
      'price': price,
    };
  }

  factory DrinksModel.fromJson(Map<String, dynamic> json) {
    return DrinksModel(
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      image: json['image'] ?? '',
      id: json['id']?.toString() ?? '',
      isPromotion: json['isPromotion'] ?? false,
      isPopular: json['isPopular'] ?? false,
      rating: json['rating'] ?? 0,
      price: json['price'] ?? 0,
    );
  }
}
