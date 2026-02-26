class GetProductBody {
  final int id;

  GetProductBody({required this.id});

  Map<String, dynamic> toApi() {
    return {'id': id, 'formatted': 0};
  }
}
