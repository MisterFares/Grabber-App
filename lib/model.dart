class CategoryModel {
  final String name;
  final String image;

  CategoryModel({required this.name, required this.image});
}

class FruitModel {
  final String image;
  final String name;
  final String rating = '4.8(287)';
  final double price;

  FruitModel({
    required this.image,
    required this.name,
    required this.price,
  });
}
