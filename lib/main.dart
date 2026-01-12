import 'package:app_2_wallet/utils/routeur.dart';
import 'package:app_2_wallet/utils/theme_perso.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key}); //instancier notre application

  @override
  build(BuildContext context) {
    //Méthode permettant de lancer l'application
    return MaterialApp(
      //Paramétre de base lié à l'application
      initialRoute: Routeur.routeInitiale,
      routes: Routeur.routes,

      //Définir la langue de mon application
      locale: Locale('fr', 'FR'),

      //Définir les langues supportées de mon appli
      supportedLocales: [Locale('fr', 'FR'), Locale('en', 'US')],

      //alignement sur les langues
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      debugShowCheckedModeBanner: false, //l'appli est en mode débocage
      theme: ThemePerso.modeClair,
      darkTheme: ThemePerso.modeSombre,

      //Définir l'appli soit en mode clair ou en mode sombre de manière statique
      themeMode: ThemeMode.light,
    );
  }
}
