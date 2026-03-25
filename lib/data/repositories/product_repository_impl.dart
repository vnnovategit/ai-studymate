import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  @override
  Future<List<Product>> getProducts() async {
    return const [
      Product(id: '1', title: 'Biology Notes', description: 'Chapter summary pack'),
      Product(id: '2', title: 'Physics Quiz', description: 'Practice MCQ set'),
    ];
  }
}
