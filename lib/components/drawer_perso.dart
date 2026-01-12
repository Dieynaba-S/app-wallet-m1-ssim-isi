//Composant réutilisable

import 'package:flutter/material.dart';

class DrawerPerso extends StatelessWidget {
  const DrawerPerso({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          //Mon Entete
          SizedBox(height: 80, child: DrawerHeader(child: Text("Menu"))),
          //Le Corps
          ListTile(
            tileColor: Theme.of(context).colorScheme.primary,
            title: Text("Acceuil"),
            leading: Icon(Icons.home),
            trailing: Icon(Icons.chevron_right),
            onTap: () {
              print("Navigation vers la page d'acceuil");
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/page-acceuil',
                (predicate) => false,
              );
            },
          ),

          //séparateur
          SizedBox(height: 10),

          ListTile(
            tileColor: Theme.of(context).colorScheme.primary,
            title: Text("Compteur"),
            leading: Icon(Icons.countertops),
            trailing: Icon(Icons.chevron_right),
            onTap: () {
              print("Navigation vers la page de compteur");
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/page-compteur',
                (predicate) => false,
              );
            },
          ),

          //séparateur
          SizedBox(height: 10),
        ],
      ),
    );
  }
}
