class Order {
  final String id;
  final DateTime date;
  final double totalPrice;
  final String paymentMethod;
  final List<OrderItem> items;

  Order({
    required this.id,
    required this.date,
    required this.totalPrice,
    required this.paymentMethod,
    required this.items,
  });
}

class OrderItem {
  final String title;
  final String image;
  final double price;
  final int quantity;

  OrderItem({
    required this.title,
    required this.image,
    required this.price,
    required this.quantity,
  });
}