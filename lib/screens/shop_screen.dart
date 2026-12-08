import 'package:flutter/material.dart';
import '../models/product.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

enum SortOrder { popular, priceLow, priceHigh }

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key, this.initialCategory});

  final String? initialCategory;

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  static const _categories = ['Women', 'Men', 'Kids', 'Accessories'];
  static const _sizes = ['S', 'M', 'L', 'XL', 'XXL'];
  static const _filterColors = [
    Color(0xFF7D2B3B),
    Color(0xFFF4C7C3),
    Color(0xFF1E1E1E),
    Color(0xFF5E6B4F),
    Color(0xFFD9BBA5),
  ];
  static const _priceRanges = [
    (label: '₹0 - ₹999', min: 0, max: 999),
    (label: '₹1,000 - ₹2,000', min: 1000, max: 2000),
    (label: '₹2,001+', min: 2001, max: 1 << 30),
  ];

  String? _category;
  int? _priceIndex;
  String? _size;
  Color? _color;
  SortOrder _sort = SortOrder.popular;

  @override
  void initState() {
    super.initState();
    _category = widget.initialCategory;
  }

  List<Product> get _filtered {
    final list = Product.samples.where((p) {
      if (_category != null && p.category != _category) return false;
      if (_priceIndex != null) {
        final r = _priceRanges[_priceIndex!];
        if (p.price < r.min || p.price > r.max) return false;
      }
      if (_size != null && !p.sizes.contains(_size)) return false;
      if (_color != null && !p.colors.contains(_color)) return false;
      return true;
    }).toList();

    switch (_sort) {
      case SortOrder.priceLow:
        list.sort((a, b) => a.price.compareTo(b.price));
      case SortOrder.priceHigh:
        list.sort((a, b) => b.price.compareTo(a.price));
      case SortOrder.popular:
        break;
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final wide = width >= 900;
    final products = _products(wide ? 3 : 2);

    return StoreScaffold(
      child: Column(
        children: [
          _banner(context),
          Padding(
            padding: const EdgeInsets.all(24),
            child: wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(width: 220, child: _filters()),
                      const SizedBox(width: 32),
                      Expanded(child: products),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ExpansionTile(
                        tilePadding: EdgeInsets.zero,
                        title: const Text('Filter By',
                            style: TextStyle(fontWeight: FontWeight.w600)),
                        children: [_filters()],
                      ),
                      const SizedBox(height: 16),
                      products,
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _banner(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 160,
      color: AppColors.blush,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      alignment: Alignment.centerLeft,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Our Shop',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 40)),
          const SizedBox(height: 6),
          Text('Home  >  Shop', style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }

  Widget _filters() {
    final t = Theme.of(context).textTheme;

    Widget section(String title, List<Widget> children) => Padding(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: t.titleMedium),
              const SizedBox(height: 8),
              ...children,
            ],
          ),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        section('Category', [
          for (final c in _categories)
            CheckboxListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: AppColors.brown,
              title: Text(c),
              value: _category == c,
              onChanged: (v) => setState(() => _category = v == true ? c : null),
            ),
        ]),
        section('Price Range', [
          for (var i = 0; i < _priceRanges.length; i++)
            CheckboxListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: AppColors.brown,
              title: Text(_priceRanges[i].label),
              value: _priceIndex == i,
              onChanged: (v) => setState(() => _priceIndex = v == true ? i : null),
            ),
        ]),
        section('Size', [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final s in _sizes)
                ChoiceChip(
                  label: Text(s),
                  showCheckmark: false,
                  selected: _size == s,
                  selectedColor: AppColors.brown,
                  labelStyle: TextStyle(
                    color: _size == s ? Colors.white : AppColors.ink,
                  ),
                  onSelected: (_) => setState(() => _size = _size == s ? null : s),
                ),
            ],
          ),
        ]),
        section('Color', [
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final c in _filterColors)
                GestureDetector(
                  onTap: () => setState(() => _color = _color == c ? null : c),
                  child: Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      color: c,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: _color == c ? AppColors.ink : Colors.white,
                        width: 2,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ]),
      ],
    );
  }

  Widget _products(int cols) {
    final items = _filtered;
    final t = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Showing ${items.length} of ${Product.samples.length} products',
                style: t.bodyMedium,
              ),
            ),
            DropdownButton<SortOrder>(
              value: _sort,
              underline: const SizedBox.shrink(),
              items: const [
                DropdownMenuItem(value: SortOrder.popular, child: Text('Popular')),
                DropdownMenuItem(value: SortOrder.priceLow, child: Text('Price: Low to High')),
                DropdownMenuItem(value: SortOrder.priceHigh, child: Text('Price: High to Low')),
              ],
              onChanged: (v) => setState(() => _sort = v!),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (items.isEmpty)
          const Padding(
            padding: EdgeInsets.all(40),
            child: Center(child: Text('No products match these filters.')),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: cols,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.62,
            ),
            itemBuilder: (context, i) => ProductCard(
              product: items[i],
              onTap: () => Navigator.pushNamed(context, '/product', arguments: items[i]),
              onAddToCart: () => addToCart(context, items[i]),
            ),
          ),
      ],
    );
  }
}
