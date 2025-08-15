import 'package:flutter/material.dart';

class SearchBarWithCart extends StatefulWidget {
  const SearchBarWithCart({super.key});

  @override
  State<SearchBarWithCart> createState() => _SearchBarWithCartState();
}

class _SearchBarWithCartState extends State<SearchBarWithCart> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 8.0, left: 8, right: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Search Bar
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(30.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TextField(
                controller: _controller,
                style: TextStyle(color: Colors.black87),
                decoration: InputDecoration(
                  hintText: 'Kitap gozle...',
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  suffixIcon: _controller.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, color: Colors.grey),
                          onPressed: () {
                            setState(() {
                              _controller.clear();
                            });
                          },
                        )
                      : null,
                ),
                onChanged: (value) {
                  setState(() {}); // X butonunu güncellemek için
                },
              ),
            ),
          ),

          const SizedBox(width: 8),

          // Sepete Git Butonu
          Material(
            color: Colors.orange,
            borderRadius: BorderRadius.circular(30),
            child: InkWell(
              borderRadius: BorderRadius.circular(30),
              onTap: () {
                // Burada sepete git navigasyonu yapılabilir
              },
              child: const Padding(
                padding: EdgeInsets.all(12.0),
                child: Icon(Icons.shopping_cart, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}