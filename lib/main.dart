// Александр Юрьевич Черников • Flutter • ДЗ 4
import 'package:flutter/material.dart';

import 'catalog_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const CatalogScreen(),
    ),
  );
}
