import 'dart:convert';

import 'package:app_2_wallet/components/drawer_perso.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PageAcceuil extends StatefulWidget {
  const PageAcceuil({super.key});

  @override
  State<PageAcceuil> createState() => _PageAcceuilState();
}

class _PageAcceuilState extends State<PageAcceuil> {
  List<Map<String, dynamic>> utilisateurs = [];

  @override
  void initState() {
    super.initState();
    //recupération des données des utilistaeurs depuis une source externe

    http.get(Uri.parse("https://jsonplaceholder.typicode.com/users")).then((
      response,
    ) {
      //traitement de la reponse
      if (response.statusCode == 200) {
        print(response.body);
        var resultat = jsonDecode(response.body);
        utilisateurs = List<Map<String, dynamic>>.from(resultat);
        setState(() {});
      } else {
        print("Un problème est survenu : code : ${response.statusCode}");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerPerso(),
      appBar: AppBar(title: Text("Acceuil")),
      body: Center(
        child: ListView.builder(
          itemBuilder: (context, index) {
            return ListTile(
              leading: CircleAvatar(
                radius: 70,
                backgroundImage: NetworkImage(
                  "https://i.pravatar.cc/150?img=${utilisateurs[index]["id"]}",
                ),
              ),
              title: Text(utilisateurs[index]["name"]),
              subtitle: Text(utilisateurs[index]["email"]),
            );
          },
          itemCount: utilisateurs.length,
        ),
      ),
    );
  }
}
