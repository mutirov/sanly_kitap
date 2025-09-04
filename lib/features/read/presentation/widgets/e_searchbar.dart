import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanly_kitap/core/utils/debouncer.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/categories/categories_bloc.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/categories/categories_state.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/read_page.dart/read_bloc.dart';
import 'package:sanly_kitap/features/read/presentation/bloc/read_page.dart/read_event.dart';
import 'package:sanly_kitap/features/read/presentation/pages/categories_pages.dart';

class ESearchbar extends StatefulWidget {
  const ESearchbar({super.key});

  @override
  State<ESearchbar> createState() => _ESearchbarState();
}

class _ESearchbarState extends State<ESearchbar> {
  final TextEditingController _controller = TextEditingController();
  final _debouncer = Debouncer(milliseconds: 500);

  @override
  void dispose() {
    _controller.dispose();
    _debouncer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 50,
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
                hintText: 'E-kitap gözle...',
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
                          setState(() {
                            _controller.clear();
                          });
                        },
                      )
                    : null,
              ),
              onChanged: (value) {
                _debouncer.run(() {
                  context.read<ReadBloc>().add(SearchEBookEvent(value));
                });
              },
            ),
          ),
        ),
        BlocBuilder<CategoriesBloc, CategoriesState>(
          builder: (context, state) {
            if (state is CategoriesLoaded) {
              final categories = state.categories;
              return IconButton(
                icon: Icon(Icons.category),
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                    builder: (context) {
                      return Container(
                        padding: EdgeInsets.all(16),
                        height: MediaQuery.of(context).size.height * 0.6,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Bölümler',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 16),
                            Expanded(
                              child: ListView.builder(
                                itemCount: categories.length,
                                itemBuilder: (context, index) {
                                  final category = categories[index];
                                  return Card(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    elevation: 3,
                                    margin: EdgeInsets.symmetric(
                                      vertical: 6,
                                      horizontal: 8,
                                    ),
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(12),
                                      onTap: () {
                                        print(
                                          'Seçilen kategori: ${category.name}',
                                        );
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => CategoryPage(
                                              categoryName: category.name,
                                            ),
                                          ),
                                        );
                                        // Bloc event tetikleme
                                        // context.read<ReadBloc>().add(SelectCategoryEvent(category.name));
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 12,
                                          horizontal: 16,
                                        ),
                                        child: Row(
                                          children: [
                                            Text(
                                              category.icon,
                                              style: TextStyle(fontSize: 24),
                                            ),
                                            SizedBox(width: 12),
                                            Expanded(
                                              child: Text(
                                                category.name,
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                            Icon(
                                              Icons.arrow_forward_ios,
                                              size: 16,
                                              color: Colors.grey,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              );
            }
            return Container(); // loading veya error durumu
          },
        ),
      ],
    );
  }
}
