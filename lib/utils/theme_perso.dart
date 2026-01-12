//fichier pour la gestion des thèmes

import 'package:flutter/material.dart';

class ThemePerso {
  static final ThemeData modeClair = ThemeData(
    //Générer un shema de coukeur automatique
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color.fromARGB(255, 236, 124, 161),
      brightness: Brightness.light,
    ),
    useMaterial3: true,
    appBarTheme: AppBarTheme(
      backgroundColor: const Color.fromARGB(255, 236, 124, 161),
      foregroundColor: Colors.white,
      centerTitle: true,
    ),
  );
  static final ThemeData modeSombre = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color.fromARGB(255, 92, 91, 91),
      brightness: Brightness.dark,
    ),
    useMaterial3: true,
    appBarTheme: AppBarTheme(
      backgroundColor: const Color.fromARGB(255, 92, 91, 91),
      foregroundColor: Colors.white,
      centerTitle: true,
    ),
  );
}
