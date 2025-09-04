// features/cart/data/repositories/cart_repository_impl.dart
import 'package:sanly_kitap/features/cart/data/data_sources/cart_database.dart';

import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/cart_repository.dart';
import '../models/cart_item_model.dart';

class CartRepositoryImpl implements CartRepository {
  final CartDatabase db;

  CartRepositoryImpl(this.db);

  @override
  Future<List<CartItem>> getAllCartItems() async {
    return await db.getCartItems();
  }

  @override
  Future<void> addCartItem(CartItem item) async {
    final model = CartItemModel(
      id: item.id,
      bookId: item.bookId,
      title: item.title,
      author: item.author,
      price: item.price,
      imageUrl: item.imageUrl,
      quantity: item.quantity,
    );
    await db.insertCartItem(model);
  }

  @override
  Future<void> removeCartItem(int id) async {
    await db.deleteCartItem(id);
  }

  @override
  Future<void> increaseQuantity(int id) async {
    final items = await db.getCartItems();
    final item = items.firstWhere((i) => i.id == id);
    final updatedItem = CartItemModel(
      id: item.id,
      bookId: item.bookId,
      title: item.title,
      author: item.author,
      price: item.price,
      imageUrl: item.imageUrl,
      quantity: item.quantity + 1,
      description: item.description,
      discountPrice: item.discountPrice,
    );
    await db.updateCartItem(updatedItem);
  }

  @override
  Future<void> decreaseQuantity(int id) async {
    final items = await db.getCartItems();
    final item = items.firstWhere((i) => i.id == id);
    if (item.quantity > 1) {
      final updatedItem = CartItemModel(
        id: item.id,
        bookId: item.bookId,
        title: item.title,
        author: item.author,
        price: item.price,
        imageUrl: item.imageUrl,
        quantity: item.quantity - 1,
      );
      await db.updateCartItem(updatedItem);
    } else {
      await removeCartItem(id);
    }
  }

  @override
  Future<void> clearCart() async {
    await db.clearCart();
  }
}
