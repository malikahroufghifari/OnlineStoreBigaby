// lib/routes.dart
import 'package:flutter/material.dart';
import 'package:kuker_bigaby_sweety/widgets/akun.dart';
import 'widgets/splash_screen.dart';
import 'widgets/homePage.dart';
import 'widgets/menuList.dart';
import 'widgets/cartPage.dart';

class Routes {
  static const splash = '/splash';
  static const home = '/home';
  static const menus = '/menus';
  static const productDetail = '/product-detail';
  static const cart = '/cart';
  static const account = '/account';

  static Map<String, WidgetBuilder> routes = {
    splash: (_) => const SplashPage(),
    home: (_) => HomePage(),
    menus: (_) => ProductListPage(),
    cart: (_) => const CartPage(),
    account: (_) => AccountPage(),
  };
}
