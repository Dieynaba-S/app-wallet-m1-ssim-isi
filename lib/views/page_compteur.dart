import 'package:app_2_wallet/components/drawer_perso.dart';
import 'package:flutter/material.dart';

//StatefulWidget permet de rééxécuter la méthode build
//Classe principale
class PageCompteur extends StatefulWidget {
  const PageCompteur({super.key});

  @override
  State<PageCompteur> createState() => _PageCompteurState();
}

//Classe d'état
class _PageCompteurState extends State<PageCompteur> {
  int _val = 0;
  @override
  Widget build(BuildContext context) {
    print(
      "Construction de la page de compteur",
    ); //La méthode build ne s'exécute qu'une seule fois
    //int _val = 0;

    return Scaffold(
      drawer: DrawerPerso(),
      appBar: AppBar(title: Text("Compteur")),
      body: Center(
        child: SafeArea(
          bottom: true,
          child: Container(
            width: MediaQuery.of(context).size.width,
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
              border: Border.all(
                color: Theme.of(context).colorScheme.primary,
                width: 5,
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("$_val", style: Theme.of(context).textTheme.headlineLarge),
                Text("Cliquer sur le bonton 'plus' pour incrémenter"),
              ],
            ),
          ),
        ),
      ),

      //Bouton permettant d'ajouter des valeurs dans notre compteur
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print("Ajouter une valeur");
          _val++; //Incrémenter la valeur
          setState(() {}); //Permet de relancer la methode build
          print("La valeur est : $_val");
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
