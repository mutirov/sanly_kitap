
import 'package:sanly_kitap/features/cart/domain/entities/cart_item.dart';
import 'package:sanly_kitap/features/cart/domain/repositories/cart_repository.dart';

class GetCartItems {
  final CartRepository repository;

  GetCartItems(this.repository);

  Future<List<CartItem>> call() async {
    return await repository.getAllCartItems();
  }
}
