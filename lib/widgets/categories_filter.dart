import 'package:flutter/material.dart';
import 'package:loyaltyapp/controllers/arrivals_controller.dart';
import '../../l10n/app_localizations.dart';

class CategoriesSortFilterWidget extends StatefulWidget {
  final Function(String) onCategorySelected;

  const CategoriesSortFilterWidget({
    super.key,
    required this.onCategorySelected,
  });

  @override
  State<CategoriesSortFilterWidget> createState() =>
      _CategoriesSortFilterWidgetState();
}

class _CategoriesSortFilterWidgetState
    extends State<CategoriesSortFilterWidget> {
  late String _selectedSort;
  late String _selectedFilter;
  String _activeCategory = "";
  List<String> categories = [];
  bool isLoading = true;
  String? errorMessage;

  late List<String> sortOptions;
  late List<String> filterOptions;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final t = AppLocalizations.of(context);

    sortOptions = [
      t.t("popularity"),
      t.t("latest_newest"),
      t.t("price_low_high"),
      t.t("price_high_low"),
    ];

    filterOptions = [
      t.t("price_range"),
      t.t("discount_offers"),
      t.t("customer_ratings"),
    ];

    _selectedSort = sortOptions.first;
    _selectedFilter = filterOptions.first;
  }

  @override
  void initState() {
    super.initState();
    _fetchCategories();
  }

  Future<void> _fetchCategories() async {
    try {
      final arrivals = await ArrivalsController.getArrivals();

      final uniqueCategories = arrivals
          .map((e) => e.menuCode)
          .where((code) => code.isNotEmpty)
          .toSet()
          .toList();

      setState(() {
        categories = uniqueCategories;
        _activeCategory = categories.isNotEmpty ? categories.first : "";
        isLoading = false;
      });

      if (categories.isNotEmpty) {
        widget.onCategorySelected(categories.first);
      }
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Card(
      margin: const EdgeInsets.all(12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Column(
              children: [
                Center(
                  child: Text(
                    t.t("categories"),
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 8),
                if (isLoading)
                  const SizedBox(
                    height: 100,
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (errorMessage != null)
                  SizedBox(
                    height: 100,
                    child: Center(
                      child: Text("${t.t("error")}: $errorMessage"),
                    ),
                  )
                else if (categories.isEmpty)
                  SizedBox(
                    height: 100,
                    child: Center(child: Text(t.t("no_categories_found"))),
                  )
                else
                  SizedBox(
                    height: 100,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        final category = categories[index];
                        final isActive = _activeCategory == category;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _activeCategory = category;
                            });
                            widget.onCategorySelected(category);
                          },
                          child: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 12.0),
                            child: Column(
                              children: [
                                CircleAvatar(
                                  radius: 28,
                                  backgroundColor: isActive
                                      ? Colors.purple.shade100
                                      : Colors.grey.shade200,
                                  child: const Icon(Icons.category,
                                      color: Colors.purple),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  category,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: isActive
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                    color: isActive
                                        ? const Color(0xFF7A4DFF)
                                        : Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                // Sort
                Expanded(
                  child: Row(
                    children: [
                      const Icon(Icons.sort, color: Colors.purple),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildDropdown(sortOptions, _selectedSort, (v) {
                          setState(() => _selectedSort = v);
                        }),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 12),

                // Filter
                Expanded(
                  child: Row(
                    children: [
                      const Icon(Icons.filter_list, color: Colors.purple),
                      const SizedBox(width: 8),
                      Expanded(
                        child:
                            _buildDropdown(filterOptions, _selectedFilter, (v) {
                          setState(() => _selectedFilter = v);
                        }),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown(
      List<String> options, String value, Function(String) onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.purple),
          items: options
              .map((o) => DropdownMenuItem(value: o, child: Text(o)))
              .toList(),
          onChanged: (v) => onChanged(v!),
        ),
      ),
    );
  }
}
