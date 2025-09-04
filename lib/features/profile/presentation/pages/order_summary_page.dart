import 'package:flutter/material.dart';
import 'package:sanly_kitap/features/cart/domain/entities/cart_item.dart';

class OrderSummaryPage extends StatelessWidget {
  final List<CartItem> items;
  final double totalPrice;
  final String paymentMethod; // Örn: "Kredit karta" veya "Hediye karty"

  const OrderSummaryPage({
    super.key,
    required this.items,
    required this.totalPrice,
    required this.paymentMethod,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sargytyň Özeti'),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Sargyt mazmuny',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.separated(
                itemCount: items.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, index) {
                  final item = items[index];
                  double pricePerItem = (item.discountPrice ?? item.price).toDouble();
                  return ListTile(
                    leading: Image.network(
                      item.imageUrl,
                      width: 50,
                      fit: BoxFit.cover,
                    ),
                    title: Text(item.title),
                    subtitle: Text(
                        '${pricePerItem.toStringAsFixed(2)} TMT x ${item.quantity}'),
                    trailing: Text(
                        '${(pricePerItem * item.quantity).toStringAsFixed(2)} TMT'),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Jemi Töleg: ${totalPrice.toStringAsFixed(2)} TMT',
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
            ),
            const SizedBox(height: 8),
            Text(
              'Töleg usuly: $paymentMethod',
              style: const TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 24),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                ),
                onPressed: () {
                  // Kullanıcı ana sayfaya veya sipariş geçmişine dönebilir
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                child: const Text(
                  'Tamam',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
