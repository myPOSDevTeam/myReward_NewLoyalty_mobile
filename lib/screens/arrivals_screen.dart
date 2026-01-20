import 'package:flutter/material.dart';
import '../widgets/base_screen.dart';
import '../widgets/categories_filter.dart';
import '../widgets/product_grid.dart';

class ArrivalsPage extends StatefulWidget {
  const ArrivalsPage({super.key});

  @override
  State<ArrivalsPage> createState() => _ArrivalsPageState();
}

class _ArrivalsPageState extends State<ArrivalsPage> {
  String _selectedCategory = "Food and drinks"; // default category

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      currentIndex: 1,
      body: SingleChildScrollView(
        child: Column(
          children: [
            CategoriesSortFilterWidget(
              onCategorySelected: (category) {
                setState(() {
                  _selectedCategory = category;
                });
              },
            ),
            const SizedBox(height: 20),
            ProductGrid(category: _selectedCategory),
          ],
        ),
      ),
    );
  }
}
