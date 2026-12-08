import 'package:flutter/material.dart';
import '../models/product.dart';
import '../theme/app_theme.dart';

/// Fashion photography loaded from Unsplash with a graceful offline fallback.
class ProductImage extends StatelessWidget {
  const ProductImage(this.path, {super.key, this.fit = BoxFit.cover});

  final String path;
  final BoxFit fit;

  static const Map<String, String> _photos = {
    'hero.jpg': 'photo-1539109136881-3be0616acf4b',
    'dress_floral.jpg': 'photo-1515886657613-9f3515b0c78f',
    'shirt_men.jpg': 'photo-1598033129183-c4f50c736f10',
    'frock_girls.jpg': 'photo-1519238263530-99b5f7b8f5b5',
    'tshirt_men.jpg': 'photo-1521572163474-6864f9cf17ab',
    'top_women.jpg': 'photo-1483985988355-763728e1935b',
    'tshirt_kids.jpg': 'photo-1519238263530-99b5f7b8f5b5',
    'kurti.jpg': 'photo-1503342217505-b0a15ec3261c',
    'denim_jacket.jpg': 'photo-1543076447-215ad9ba6923',
    'summer_dress.jpg': 'photo-1529139574466-a303027c1d8b',
    'handbag.jpg': 'photo-1584917865442-de89df76afd3',
  };

  @override
  Widget build(BuildContext context) {
    final file = path.split('/').last;
    final photo = _photos[file];
    if (photo == null) return _fallback();
    final url = 'https://images.unsplash.com/$photo?auto=format&fit=crop&w=900&q=85';
    return Image.network(
      url,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      filterQuality: FilterQuality.medium,
      frameBuilder: (context, child, frame, sync) => AnimatedOpacity(
        opacity: frame == null ? 0 : 1,
        duration: const Duration(milliseconds: 550),
        curve: Curves.easeOut,
        child: child,
      ),
      loadingBuilder: (context, child, progress) => progress == null
          ? child
          : Container(color: AppColors.blush, alignment: Alignment.center,
              child: const SizedBox(width: 24, height: 24,
                child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.brown))),
      errorBuilder: (_, __, ___) => _fallback(),
    );
  }

  Widget _fallback() => Container(
    color: AppColors.sand,
    alignment: Alignment.center,
    child: const Icon(Icons.checkroom_outlined, color: AppColors.brown, size: 40),
  );
}

/// Reusable entrance animation for sections and product tiles.
class AnimatedEntrance extends StatefulWidget {
  const AnimatedEntrance({super.key, required this.child, this.delay = 0,
    this.duration = const Duration(milliseconds: 650)});
  final Widget child;
  final int delay;
  final Duration duration;

  @override
  State<AnimatedEntrance> createState() => _AnimatedEntranceState();
}

class _AnimatedEntranceState extends State<AnimatedEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this, duration: widget.duration);
  late final Animation<double> _opacity = CurvedAnimation(
    parent: _controller, curve: Curves.easeOutCubic);
  late final Animation<Offset> _slide = Tween<Offset>(
    begin: const Offset(0, .12), end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() { _controller.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: _opacity, child: SlideTransition(position: _slide, child: widget.child));
}

class Logo extends StatelessWidget {
  const Logo({super.key, this.light = false});

  final bool light;

  @override
  Widget build(BuildContext context) {
    final color = light ? Colors.white : AppColors.ink;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.checkroom_outlined, color: color, size: 22),
        const SizedBox(width: 6),
        Text(
          'Eagle Style',
          style: TextStyle(
            fontFamily: AppTheme.headingFont,
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ],
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.arrows = false,
  });

  final String title;
  final String? subtitle;
  final bool arrows;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (arrows) const Icon(Icons.east, size: 22),
            if (arrows) const SizedBox(width: 8),
            Text(title, style: t.headlineMedium),
            if (arrows) const SizedBox(width: 8),
            if (arrows) const Icon(Icons.west, size: 22),
          ],
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 6),
          Text(subtitle!, style: t.bodyMedium),
        ],
      ],
    );
  }
}

class FeatureStrip extends StatelessWidget {
  const FeatureStrip({super.key, required this.items});

  final List<({String title, String subtitle})> items;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) Container(width: 1, height: 36, color: AppColors.sand),
            Expanded(
              child: Column(
                children: [
                  Text(items[i].title,
                      style: t.titleMedium, textAlign: TextAlign.center),
                  const SizedBox(height: 2),
                  Text(items[i].subtitle,
                      style: t.bodyMedium?.copyWith(fontSize: 11),
                      textAlign: TextAlign.center),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

void addToCart(BuildContext context, Product product) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text('${product.name} added to cart')));
}

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    required this.onAddToCart,
  });

  final Product product;
  final VoidCallback onTap;
  final VoidCallback onAddToCart;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return AnimatedEntrance(
      delay: (int.tryParse(product.id) ?? 0) * 55,
      child: Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(.045), blurRadius: 18, offset: const Offset(0, 7))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: GestureDetector(
              onTap: onTap,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: ProductImage(product.image),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            product.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: t.titleMedium,
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(formatINR(product.price), style: t.titleMedium),
              if (product.oldPrice != null)
                Text(
                  formatINR(product.oldPrice!),
                  style: t.bodyMedium?.copyWith(
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onAddToCart,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 10),
              ),
              child: const Text('Add to Cart'),
            ),
          ),
        ],
      ),
    ),
    );
  }
}

class NewsletterBar extends StatelessWidget {
  const NewsletterBar({
    super.key,
    required this.title,
    required this.subtitle,
    this.icon = Icons.mail_outline,
    this.showEmailField = true,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool showEmailField;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.blush,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 16,
        runSpacing: 16,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: AppColors.brown),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: t.titleMedium),
                  Text(subtitle, style: t.bodyMedium),
                ],
              ),
            ],
          ),
          if (showEmailField)
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 340),
              child: Row(
                children: [
                  const Expanded(
                    child: TextField(
                      decoration: InputDecoration(hintText: 'Your Email Address'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text('Subscribe'),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class StoreFooter extends StatelessWidget {
  const StoreFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final body = const TextStyle(color: Colors.white70, fontSize: 13, height: 2);
    final head = const TextStyle(color: Colors.white, fontWeight: FontWeight.w600);

    Widget column(String title, List<String> links) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: head),
            const SizedBox(height: 8),
            for (final l in links) Text(l, style: body),
          ],
        );

    return Container(
      width: double.infinity,
      color: AppColors.brown,
      padding: const EdgeInsets.fromLTRB(24, 36, 24, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 40,
            runSpacing: 24,
            children: [
              SizedBox(
                width: 200,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Logo(light: true),
                    const SizedBox(height: 8),
                    Text('Fashion Beyond Trends', style: body),
                  ],
                ),
              ),
              column('Quick Links', ['Home', 'Shop', 'About', 'Contact']),
              column('Customer Care', ['FAQ', 'Shipping', 'Returns', 'Track Order']),
              column('Follow Us', ['Instagram', 'Facebook', 'Pinterest']),
            ],
          ),
          const Divider(color: Colors.white24, height: 40),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: 16,
            runSpacing: 8,
            children: [
              Text('© 2026 Eagle Style. All rights reserved.',
                  style: body.copyWith(fontSize: 12)),
              Text('Privacy Policy   |   Terms & Conditions',
                  style: body.copyWith(fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}

/// Shared page shell: top bar (wide screens show links, narrow screens use a drawer)
/// plus the footer under the page content.
class StoreScaffold extends StatelessWidget {
  const StoreScaffold({super.key, required this.child});

  final Widget child;

  static const _links = [
    (label: 'Home', route: '/'),
    (label: 'Shop', route: '/shop'),
    (label: 'About', route: ''),
    (label: 'Offers', route: ''),
    (label: 'Contact', route: ''),
  ];

  void _open(BuildContext context, String route) {
    if (route.isEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Coming soon')));
      return;
    }
    Navigator.of(context).pushNamedAndRemoveUntil(route, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 800;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.cream,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: const Logo(),
        actions: [
          if (wide)
            for (final l in _links)
              TextButton(
                onPressed: () => _open(context, l.route),
                child: Text(l.label, style: const TextStyle(color: AppColors.ink)),
              ),
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.shopping_bag_outlined), onPressed: () {}),
          const SizedBox(width: 8),
        ],
      ),
      drawer: wide
          ? null
          : Drawer(
              child: SafeArea(
                child: ListView(
                  children: [
                    for (final l in _links)
                      ListTile(
                        title: Text(l.label),
                        onTap: () {
                          Navigator.pop(context);
                          _open(context, l.route);
                        },
                      ),
                  ],
                ),
              ),
            ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            child,
            const StoreFooter(),
          ],
        ),
      ),
    );
  }
}
