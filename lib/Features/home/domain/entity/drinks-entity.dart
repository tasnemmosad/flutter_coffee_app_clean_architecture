class DrinksEntity {
  final String name;
  final String description;
  final String image;
  final String id;
  final bool isPromotion;
  final bool isPopular;
  final num rating;
  final int price;
  DrinksEntity({required this.name, required this.description, required this.image, 
  required this.id, required this.isPromotion, required this.isPopular, 
  required this.rating, required this.price});
}
