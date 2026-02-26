class ApiProduct {
  final int id;
  final String title;
  final num price;
  final String description;
  final String category;
  final String image;

  ApiProduct.fromApi(Map<String, dynamic> map)
    : id = map['id'],
      title = map['title'],
      price = map['price'],
      description = map['description'],
      category = map['category'],
      image = map['image'];
}
