import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_po/screens/purchase_table_new1.dart';
import 'package:flutter_application_po/theme/responsive_layout.dart';
import 'package:flutter_application_po/provider/theme_provider.dart';
import 'package:flutter_application_po/theme/app_theme.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      title: 'Purchase Dashboard',
      theme: AppTheme.lightTheme,      // Define in app_theme.dart
      darkTheme: AppTheme.darkTheme,   // Define in app_theme.dart
      themeMode: themeProvider.themeMode,
      home: const ResponsiveLayout(
        midSection: PurchaseTablePage(),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
  