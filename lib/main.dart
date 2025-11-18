// lib/main.dart
import 'package:flutter/material.dart';
import 'routes.dart';
import 'widgets/detailProduk.dart';
import 'models/produk.dart';

void main() {
  runApp(const MyApp());
}

class AppColors {
  static const Color greenDark = Color(0xFF556B2F);
  static const Color greenMedium = Color(0xFF8FA31E);
  static const Color greenLight = Color(0xFFC6D870);
  static const Color greenVeryLight = Color(0xFFEFF5D2);
}

ThemeData theme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.greenDark,            
    onPrimary: AppColors.greenVeryLight,     
    secondary: AppColors.greenMedium,        
    onSecondary: AppColors.greenVeryLight,
    background: AppColors.greenVeryLight,    
    onBackground: AppColors.greenDark,
    surface: AppColors.greenLight,           
    onSurface: AppColors.greenDark,
    error: Colors.red,                       
    onError: Colors.white,
  ),

  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.greenDark,
    foregroundColor: AppColors.greenVeryLight,
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.greenMedium,
      foregroundColor: AppColors.greenVeryLight,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  ),

  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    selectedItemColor: AppColors.greenDark,
    unselectedItemColor: AppColors.greenMedium,
    backgroundColor: AppColors.greenVeryLight,
  ),
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: Routes.splash,
      routes: Routes.routes,
      onGenerateRoute: (settings) {
        if (settings.name == Routes.productDetail) {
          final prod = settings.arguments as ProdukModel;
          return MaterialPageRoute(
            builder: (_) => ProductDetailPage(product: prod),
            settings: settings,
          );
        }
        return null;
      },
      theme: ThemeData(primarySwatch: Colors.brown),
    );
  }
}
