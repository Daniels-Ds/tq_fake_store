class ApiProduct {
  final int id;
  final String title;
  final num price;
  final String description;
  final String category;
  final String image;

  ApiProduct.fromApi(Map<String, dynamic> map) :
    id = map['results']['id'],
    title = map['results']['title'],
    price = map['results']['price'],
    description = map['results']['description'],
    category = map['results']['category'],
    image = map['results']['image'];
}