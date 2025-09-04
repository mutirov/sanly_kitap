import 'package:sanly_kitap/features/cart/domain/entities/cart_item.dart';

abstract class CartRepository {
  Future<List<CartItem>> getAllCartItems();
  Future<void> addCartItem(CartItem item);
  Future<void> removeCartItem(int id);
  Future<void> increaseQuantity(int id);
  Future<void> decreaseQuantity(int id);
  Future<void> clearCart();
}
