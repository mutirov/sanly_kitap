import 'package:flutter/material.dart';

class CategoriesWidget extends StatelessWidget {
  final List<Map<String, dynamic>> categories = [
    {"name": "Roman", "icon": Icons.menu_book},
    {"name": "Bilim", "icon": Icons.science},
    {"name": "Tarih", "icon": Icons.history_edu},
    {"name": "Çocuk", "icon": Icons.child_care},
    {"name": "Kişisel Gelişim", "icon": Icons.trending_up},
    {"name": "Sanat", "icon": Icons.brush},
  ];

  CategoriesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: SizedBox(
        height: 80,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ...categories.map((category) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 25,
                        backgroundColor: Colors.blue.shade100,
                        child: Icon(category["icon"], color: Colors.blue),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        category["name"],
                        style: const TextStyle(fontSize: 12),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                );
              }),
              // "Tüm Kategorileri Gör" butonu
              Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 16.0),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    // Tüm kategoriler sayfasına yönlendirme
                  },
                  child: const Text(
                    "Tümünü Gör",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
