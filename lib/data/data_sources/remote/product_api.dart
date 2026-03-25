class ProductApi {
  Future<List<Map<String, dynamic>>> fetchProducts() async {
    return [
      {'id': '1', 'title': 'Summary Generator'},
      {'id': '2', 'title': 'Flashcard Pack'},
    ];
  }
}
