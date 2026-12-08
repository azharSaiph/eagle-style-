import 'package:flutter/material.dart';
import 'models/product.dart';
import 'screens/home_screen.dart';
import 'screens/product_details_screen.dart';
import 'screens/shop_screen.dart';
import 'theme/app_theme.dart';

void main() => runApp(const EagleStyleApp());

class EagleStyleApp extends StatelessWidget {
  const EagleStyleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Eagle Style',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: '/',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/shop':
            return _fade(ShopScreen(initialCategory: settings.arguments as String?));
          case '/product':
            final product = settings.arguments as Product? ?? Product.samples.first;
            return _fade(ProductDetailsScreen(product: product));
          default:
            return _fade(const HomeScreen());
        }
      },
    );
  }

  PageRouteBuilder<void> _fade(Widget child) => PageRouteBuilder<void>(
        pageBuilder: (_, __, ___) => child,
        transitionDuration: const Duration(milliseconds: 250),
        transitionsBuilder: (_, animation, __, c) =>
            FadeTransition(opacity: animation, child: c),
      );
}
