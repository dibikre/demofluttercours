import 'package:flutter/material.dart';

import 'pages/accueil.page.dart';
import 'theme/soleil_foret_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'demofluttercours',
      debugShowCheckedModeBanner: false,
      theme: buildSoleilForetTheme(),
      home: const Accueil(),
    );
  }
}
