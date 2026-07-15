import 'package:app_ingc1/pages/Page_Parametres.dart';
import 'package:app_ingc1/pages/page_accueil.dart';
import 'package:app_ingc1/pages/page_profil.dart';
import 'package:flutter/material.dart';
//main() est le point de depart obligatoire de toute application dart
void main() {
  //la fonction runApp permet de lancer notre application
  runApp(const MonApplication());
}
//ici on cree une classe MonApplication qui herite de la classe StatelessWidget
//statelessWidget est une classe de base pour les widgets qui ne changent pas d'état au cours du temps
class MonApplication extends StatelessWidget {
  //monappliction({super.key}) permet de passer la clé du widget à
  //ici on cree une instance de la classe MonApplication avec une clé unique
  //const permet de dire que cette instance est constante et ne changera pas au cours du temps
  //super.key est un parametre optionnel qui permet de passer la clé du widget à la classe parente
  const MonApplication({super.key});
 //@override est un mot clé qui permet de dire que la methode build() est une methode qui remplace la methode build() de la classe parente
  @override
  //la methode build() est une methode qui construit l'interface utilisateur de l'application
  Widget build(BuildContext context) {
    //MaterialApp est un widget qui permet de creer une application flutter avec un theme, un titre, u
    //ne page d'accueil et des routes
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mon premiere Application',
      home:PageAccueil(),
      routes: {
        "/accueil": (context)=> PageAccueil(),
        "/profil": (context)=> PageProfil(),
        "/parametres": (context)=> PageParametres(),
      },
      //onUnknownRoute est une propriete qui permet de definir une route par defaut lorsque 
      //la route demandee n'existe pas
      onUnknownRoute: (context)=> MaterialPageRoute(
        builder: (context)=> PageAccueil(),
      ),
      
    );
  }
}
