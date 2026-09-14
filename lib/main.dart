import 'package:banking_homepage_ui/app.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  ErrorWidget.builder = (details) => Scaffold(
    body: const Center(
      child: Text(
        'System is under a vital fire outbreak we would be right back to fix it',
      ),
    ),
  );

  runApp(MaterialApp(home: MyApp()));
}
// queenette ekong