import 'package:flutter/material.dart';
import 'package:sanly_kitap/features/profile/domain/entities/fake_order_entity.dart';

class OrderHistoryPage extends StatelessWidget {
  final List<Order> orders;

  const OrderHistoryPage({super.key, required this.orders});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text('Sargytlar taryhy'),
        backgroundColor: Colors.orange,
      ),
      body: orders.isEmpty
          ? const Center(child: Text('Geçmiş sargyt ýok'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: ExpansionTile(
                    title: Text(
                      'Sargyt №${order.id} - ${order.date.day}/${order.date.month}/${order.date.year}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                        'Jemi: ${order.totalPrice.toStringAsFixed(2)} TMT - Töleg: ${order.paymentMethod}'),
                    children: order.items
                        .map(
                          (item) => ListTile(
                            leading: Image.network(
                              item.image,
                              width: 40,
                              fit: BoxFit.cover,
                            ),
                            title: Text(item.title),
                            subtitle: Text(
                                '${item.price.toStringAsFixed(2)} TMT x${item.quantity}'),
                            trailing: Text(
                              '${(item.price * item.quantity).toStringAsFixed(2)} TMT',
                            ),
                          ),
                        )
                        .toList(),
                  ),
                );
              },
            ),
    );
  }
}