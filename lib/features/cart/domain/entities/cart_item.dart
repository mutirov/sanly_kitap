class CartItem {
  final int? id;
  final int bookId;
  final String title;
  final String author;
  final double price;
  final String imageUrl;
  final int quantity;
  final String? description;
  final int? discountPrice;

  const CartItem({
    this.id,
    required this.bookId,
    required this.title,
    required this.author,
    required this.price,
    required this.imageUrl,
    this.quantity = 1,
    this.description,
     this.discountPrice,
  });
}

