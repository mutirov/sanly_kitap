import '../../domain/entities/cart_item.dart';

class CartItemModel extends CartItem {
  const CartItemModel({
    super.id,
    required super.bookId,
    required super.title,
    required super.author,
    required super.price,
    required super.imageUrl,
    super.quantity,
    super.description,
    super.discountPrice,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'bookId': bookId,
      'title': title,
      'author': author,
      'price': price,
      'imageUrl': imageUrl,
      'quantity': quantity,
      'description': description,
      'discountPrice': discountPrice,
    };
  }

  factory CartItemModel.fromMap(Map<String, dynamic> map) {
    return CartItemModel(
      id: map['id'],
      bookId: map['bookId'],
      title: map['title'],
      author: map['author'],
      price: map['price'] is int ? (map['price'] as int).toDouble() : map['price'],
      imageUrl: map['imageUrl'],
      quantity: map['quantity'],
      description: map['description'],
      discountPrice: map['discountPrice'],
    );
  }
}
