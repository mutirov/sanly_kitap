import 'package:flutter/material.dart';

class ESearchbar extends StatefulWidget {
  const ESearchbar({super.key});

  @override
  State<ESearchbar> createState() => _ESearchbarState();
}

class _ESearchbarState extends State<ESearchbar> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
        style: const TextStyle(color: Colors.black87),
        decoration: InputDecoration(
          hintText: 'E-kitap ara...',
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          suffixIcon: _controller.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear, color: Colors.grey),
                  onPressed: () {
                    _controller.clear();
                    setState(() {}); // X butonunu güncelle
                  },
                )
              : null,
        ),
        onChanged: (value) => setState(() {}),
      ),
    );
  }
}
