import 'package:sanly_kitap/features/cart/domain/entities/cart_item.dart';
import 'package:sanly_kitap/features/cart/domain/repositories/cart_repository.dart';

class CartUseCases {
  final CartRepository repo;

  CartUseCases(this.repo);

  Future<List<CartItem>> getCartItems() => repo.getAllCartItems();
  Future<void> addToCart(CartItem item) => repo.addCartItem(item);
  Future<void> removeFromCart(int id) => repo.removeCartItem(id);
  Future<void> increaseQuantity(int id) => repo.increaseQuantity(id);
  Future<void> decreaseQuantity(int id) => repo.decreaseQuantity(id);
  Future<void> clearCart() => repo.clearCart();
}
