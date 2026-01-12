// fichier permettant de gérer les routes
// creer une classe abstraite routeur ou on crée des attributs statiques

import 'package:app_2_wallet/views/page_acceuil.dart';
import 'package:app_2_wallet/views/page_compteur.dart';
import 'package:app_2_wallet/views/page_profil.dart';
import 'package:app_2_wallet/views/page_wallet.dart';
import 'package:flutter/material.dart';

abstract class Routeur {
  static const String routeInitiale = "/page-acceuil";
  static final Map<String, WidgetBuilder> routes = {
    routeInitiale: (context) => PageAcceuil(),
    '/page-profil': (context) => PageProfil(),
    '/page-wallet': (context) => PageWallet(),
    '/page-compteur': (context) =>
        PageCompteur(), //Page qui nous permet de connaitre la difference entre StatelessWidget et StatefullWidget
  };
}
