import 'dart:ffi';

import 'package:app1/models/enseignant.dart';
import 'package:app1/models/etudiant.dart';
import 'package:app1/services/api_services.dart';

void main() async {
  print("salut le monde !");

  //Etudiant e = new Etudiant("khady", "Gadiaga", 2044, 18.4);
  Etudiant e = Etudiant(
    matricule: 300,
    prenom: "khady",
    note: 18.4,
    nom: "Gadiaga",
  );

  print(e.prenom);
  print(e.nom);
  print(e.matricule);
  print(e.moyenne);
  print("_" * 100);

  print("${e.prenom} ${e.nom} ${e.matricule} ${e.moyenne}");
  const annee = 2026;
  print("l'annee est : $annee");
  print("_" * 100);

  e.moyenne = 18.4;
  print(e.moyenne);

  print(e.toString());
  print("_" * 100);
  print(e);

  Map<String, dynamic> etudiant = {
    "prenom": "khady",
    "nom": "Gadiaga",
    "matricule": 300,
    "moyenne": 18.4,
    "note": 18.47,
  };

  print("_" * 100);
  print("affichage du map");

  print(etudiant["prenom"]);
  print(etudiant["nom"]);
  print(etudiant["matricule"]);
  print(etudiant["moyenne"]);
  print(etudiant["note"]);

  Etudiant e2 = Etudiant(
    matricule: etudiant["matricule"],
    prenom: etudiant["prenom"],
    note: etudiant["note"],
    nom: etudiant["nom"],
  );

  print("|" * 100);
  print("la methode from Map");
  Etudiant e3 = Etudiant.fromMap(etudiant);
  e3.moyenne = 19;
  print(e3.toString());

  List<Map<String, dynamic>> etudiants = [
    {
      "prenom": "Khady",
      "nom": "Gadiaga",
      "matricule": 5600,
      "moyenne": 18,
      "note": 18.47,
    },

    {
      "prenom": "fatou",
      "nom": "Gadiaga",
      "matricule": 6700,
      "moyenne": 17,
      "note": 17.47,
    },

    {
      "prenom": "Mareme",
      "nom": "Gadia",
      "matricule": 9000,
      "moyenne": 19,
      "note": 19.47,
    },
  ];
  print("|" * 100);
  print("UTILISATION DE FOREACH");

  etudiants.forEach((e) {
    //Etudiant et = Etudiant.fromMap(e);
    // print(et.toString());
    print(Etudiant.fromMap(e).toString());
  });

  print("|" * 100);
  print("UTILISATION DE FOR IN");
  var resultat;
  for (var e in etudiants) {
    print(Etudiant.fromMap(e).toString());
  }

  final result = await ApiServices.getData(
    "https://jsonplaceholder.typicode.com/users",
  );

  List<Map<String, dynamic>> value = List<Map<String, dynamic>>.from(result);
  print("|" * 100);

  for (var e in value) {
    print("${e["nom"]} ${e["username"]} ${e["email"]}");
  }
  Enseignant en = Enseignant(
    matiere: "IA",
    prenom: "Abdou",
    nom: "Issaka",
    matricule: 3900,
  );

  print("|" * 100);
  print("${en.matricule} ${en.nom} ${en.prenom} ${en.matiere}");
}
