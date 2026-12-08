import 'package:flutter/material.dart';
import '../models/product.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key, required this.product});

  final Product product;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  String? _size;
  int _color = 0;
  int _selectedThumb = 0;

  void _addToCart() {
    if (widget.product.sizes.isNotEmpty && _size == null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Please select a size')));
      return;
    }
    addToCart(context, widget.product);
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    final t = Theme.of(context).textTheme;
    final wide = MediaQuery.sizeOf(context).width >= 900;

    final gallery = Column(
      children: [
        AspectRatio(
          aspectRatio: 0.8,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              switchInCurve: Curves.easeOut,
              child: ProductImage(p.gallery[_selectedThumb], key: ValueKey(p.gallery[_selectedThumb])),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            for (var i = 0; i < p.gallery.length; i++)
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(left: i == 0 ? 0 : 10),
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedThumb = i),
                    child: AspectRatio(
                      aspectRatio: 0.85,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Opacity(
                          opacity: _selectedThumb == i ? 1 : 0.6,
                          child: ProductImage(p.gallery[i]),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );

    final info = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(p.name, style: t.headlineMedium),
        const SizedBox(height: 8),
        Row(
          children: [
            for (var i = 0; i < 5; i++)
              const Icon(Icons.star_rounded, size: 18, color: AppColors.star),
            const SizedBox(width: 8),
            Text('${p.rating} (${p.reviews} Reviews)', style: t.bodyMedium),
          ],
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(formatINR(p.price), style: t.headlineMedium),
            if (p.oldPrice != null)
              Text(
                formatINR(p.oldPrice!),
                style: t.bodyMedium?.copyWith(decoration: TextDecoration.lineThrough),
              ),
            if (p.discountPercent > 0)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.badge,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('${p.discountPercent}% OFF', style: t.labelLarge),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Text(p.description, style: t.bodyMedium),
        if (p.sizes.isNotEmpty) ...[
          const SizedBox(height: 20),
          Text('Size:', style: t.titleMedium),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final s in p.sizes) _sizeBox(s),
            ],
          ),
        ],
        const SizedBox(height: 20),
        Text('Color:', style: t.titleMedium),
        const SizedBox(height: 10),
        Row(
          children: [
            for (var i = 0; i < p.colors.length; i++)
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: GestureDetector(
                  onTap: () => setState(() => _color = i),
                  child: Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      color: p.colors[i],
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: _color == i ? AppColors.ink : Colors.transparent,
                        width: 2,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _addToCart,
            child: const Text('Add to Cart'),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () {},
            child: const Text('Buy Now'),
          ),
        ),
      ],
    );

    return StoreScaffold(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Home  >  Shop  >  ${p.name}', style: t.bodyMedium),
            const SizedBox(height: 16),
            wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: gallery),
                      const SizedBox(width: 40),
                      Expanded(child: info),
                    ],
                  )
                : Column(children: [gallery, const SizedBox(height: 24), info]),
            const SizedBox(height: 32),
            _perks(),
            const SizedBox(height: 24),
            _tabs(t),
            const SizedBox(height: 24),
            _promo(t),
          ],
        ),
      ),
    );
  }

  Widget _sizeBox(String label) {
    final selected = _size == label;
    return GestureDetector(
      onTap: () => setState(() => _size = label),
      child: Container(
        width: 46,
        height: 42,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.brown : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.ink),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: selected ? Colors.white : AppColors.ink,
          ),
        ),
      ),
    );
  }

  Widget _perks() {
    Widget perk(IconData icon, String title, String sub) => Expanded(
          child: Column(
            children: [
              Icon(icon, color: AppColors.brown),
              const SizedBox(height: 6),
              Text(title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
              Text(sub,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 11, color: AppColors.muted)),
            ],
          ),
        );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          perk(Icons.local_shipping_outlined, 'Free Shipping', 'On Orders Above ₹999'),
          perk(Icons.autorenew, 'Easy Returns', '7 Days Return'),
          perk(Icons.verified_user_outlined, 'Secure Payment', '100% Secure'),
        ],
      ),
    );
  }

  Widget _tabs(TextTheme t) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          const TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            labelColor: AppColors.ink,
            unselectedLabelColor: AppColors.muted,
            indicatorColor: AppColors.brown,
            tabs: [
              Tab(text: 'Description'),
              Tab(text: 'Size Guide'),
              Tab(text: 'Reviews (2.5k)'),
            ],
          ),
          SizedBox(
            height: 200,
            child: TabBarView(
              children: [
                _description(t),
                const Center(child: Text('Size chart coming soon')),
                const Center(child: Text('Reviews coming soon')),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _description(TextTheme t) {
    return ListView(
      padding: const EdgeInsets.only(top: 16),
      children: [
        Text(
          'Step into elegance with our ${widget.product.name}. Crafted from soft '
          'and breathable fabric, this piece keeps you comfortable while making '
          'you look effortlessly stylish.',
          style: t.bodyMedium,
        ),
        const SizedBox(height: 12),
        for (final point in const [
          'Premium Quality Fabric',
          'Trendy Design',
          'Perfect for Every Occasion',
        ])
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                const Icon(Icons.check, size: 18, color: AppColors.brown),
                const SizedBox(width: 8),
                Text(point, style: t.titleMedium),
              ],
            ),
          ),
      ],
    );
  }

  Widget _promo(TextTheme t) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.sand,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Text('Fashion\nMade Better',
              textAlign: TextAlign.center, style: t.titleLarge),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/shop'),
            child: const Text('Shop More  →'),
          ),
        ],
      ),
    );
  }
}
