import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanly_kitap/core/widgets/confirmation_dialog.dart';
import 'package:sanly_kitap/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:sanly_kitap/features/cart/presentation/bloc/cart_event.dart';
import 'package:sanly_kitap/features/cart/presentation/bloc/cart_state.dart';
import 'package:sanly_kitap/features/cart/presentation/pages/checkout_page.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          if (state is CartInitial ||
              (state is CartLoaded && state.items.isEmpty)) {
            return const Center(child: Text('Sebet boş'));
          }

          if (state is CartLoaded) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: state.items.length,
                      itemBuilder: (context, index) {
                        final item = state.items[index];
                        return Card(
                          margin: const EdgeInsets.all(8),
                          child: ListTile(
                            leading: Image.network(
                              item.imageUrl,
                              width: 50,
                              fit: BoxFit.cover,
                            ),
                            title: Text(item.title),
                            subtitle: Text(
                              '${item.discountPrice ?? item.price} TMT',
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove),
                                  onPressed: () {
                                    context.read<CartBloc>().add(
                                      DecreaseQuantityEvent(item.id!),
                                    );
                                  },
                                ),
                                Text(item.quantity.toString()),
                                IconButton(
                                  icon: const Icon(Icons.add),
                                  onPressed: () {
                                    context.read<CartBloc>().add(
                                      IncreaseQuantityEvent(item.id!),
                                    );
                                  },
                                ),
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete_forever_sharp,
                                    color: Colors.red,
                                    size: 28,
                                  ),
                                  onPressed: () {
                                    showConfirmationDialog(
                                      context: context,
                                      contentText: '"${item.title}" kitabyny sebetden aýyrmak isleýärsiňizmi?',
                                      onConfirm: () {
                                        if (item.id != null) {
                                          context.read<CartBloc>().add(
                                            RemoveFromCartEvent(item.id!),
                                          );
                                        }
                                      },
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(16),
                    color: Colors.grey[800],
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Toplam: ${state.totalPrice.toStringAsFixed(2)} TMT',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const CheckoutPage(),
                              ),
                            );
                          },
                          child: const Text(
                            'Öde',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
