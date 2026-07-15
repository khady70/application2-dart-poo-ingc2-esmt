import 'package:flutter/material.dart';
import 'package:myapp/pages/page_accueil.dart';
import 'package:myapp/pages/page_compteur.dart';
import 'package:myapp/utils/app_constants.dart';
import 'package:myapp/utils/routeur.dart';
import 'package:myapp/utils/theme_perso.dart';
void main(){
  runApp(MonAppli());

}

class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.nomDeApplication,
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: ThemePerso.modeClair,
      darkTheme: ThemePerso.modeSombre,
      initialRoute: Routeur.routeInitiale,
      onUnknownRoute: (settings) =>
        MaterialPageRoute(builder: (Context)=> PageAccueil()),

      routes: Routeur.routes,
    );
  }
}





