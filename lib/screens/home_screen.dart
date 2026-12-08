import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 800;

    return StoreScaffold(
      child: Column(
        children: [
          AnimatedEntrance(child: _Hero(wide: wide)),
          const SizedBox(height: 24),
          const FeatureStrip(items: [
            (title: 'Free Shipping', subtitle: 'On Orders Above ₹999'),
            (title: 'Secure Payment', subtitle: '100% Secure'),
            (title: '24/7 Support', subtitle: 'Always Here'),
          ]),
          const SizedBox(height: 40),
          const SectionHeader(
            title: 'Our Collection',
            subtitle: 'Explore our latest fashion collection',
            arrows: true,
          ),
          const SizedBox(height: 20),
          const _CategoryGrid(),
          const SizedBox(height: 32),
          const _SaleBanner(),
          const SizedBox(height: 32),
          const NewsletterBar(
            title: 'Follow Us',
            subtitle: 'Stay connected for more updates',
            icon: Icons.favorite_border,
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'NEW COLLECTION',
          style: t.labelLarge?.copyWith(letterSpacing: 3, color: AppColors.maroon),
        ),
        const SizedBox(height: 12),
        Text(
          'Wear Your\nStyle',
          style: t.displayLarge?.copyWith(fontSize: wide ? 72 : 48),
        ),
        const SizedBox(height: 16),
        Text(
          'Discover the latest fashion trends and elevate your wardrobe.',
          style: t.bodyMedium,
        ),
        const SizedBox(height: 24),
        ElevatedButton(
          onPressed: () => Navigator.pushNamed(context, '/shop'),
          child: const Text('Shop Now  →'),
        ),
      ],
    );

    final image = ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: AspectRatio(
        aspectRatio: wide ? 0.9 : 1,
        child: TweenAnimationBuilder<double>(tween: Tween(begin: 1.08, end: 1), duration: const Duration(milliseconds: 1100), curve: Curves.easeOutCubic, builder: (context, scale, child) => Transform.scale(scale: scale, child: child), child: const ProductImage('assets/images/hero.jpg')),
      ),
    );

    return Container(
      color: AppColors.blush,
      padding: const EdgeInsets.all(24),
      child: wide
          ? Row(
              children: [
                Expanded(child: text),
                const SizedBox(width: 24),
                Expanded(child: image),
              ],
            )
          : Column(children: [text, const SizedBox(height: 24), image]),
    );
  }
}

class _CategoryGrid extends StatelessWidget {
  const _CategoryGrid();

  // (label, category to open in the shop, image)
  static const _cats = [
    ('Women Dress', 'Women', 'assets/images/dress_floral.jpg'),
    ('Men Wear', 'Men', 'assets/images/shirt_men.jpg'),
    ('Kids Fashion', 'Kids', 'assets/images/frock_girls.jpg'),
    ('Accessories', 'Accessories', 'assets/images/handbag.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    final cols = MediaQuery.sizeOf(context).width >= 800 ? 4 : 2;
    final t = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: GridView.count(
        crossAxisCount: cols,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.8,
        children: [
          for (final c in _cats)
            AnimatedEntrance(
              delay: _cats.indexOf(c) * 90,
              child: GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/shop', arguments: c.$2),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: ProductImage(c.$3),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(c.$1,
                        textAlign: TextAlign.center, style: t.titleMedium),
                  ],
                ),
              ),
            ),
            ),
        ],
      ),
    );
  }
}

class _SaleBanner extends StatelessWidget {
  const _SaleBanner();

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.sand,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Big Fashion Sale', style: t.titleLarge),
                Text('Up to 50% OFF',
                    style: t.displayLarge?.copyWith(fontSize: 36)),
                const SizedBox(height: 8),
                Text('Grab the best deals now!', style: t.bodyMedium),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/shop'),
                  child: const Text('Shop Sale  →'),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 120,
            height: 160,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: const ProductImage('assets/images/summer_dress.jpg'),
            ),
          ),
        ],
      ),
    );
  }
}
