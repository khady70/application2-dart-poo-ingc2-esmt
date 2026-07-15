import 'package:flutter/cupertino.dart';
import 'package:myapp/pages/page_accueil.dart';
import 'package:myapp/pages/page_compteur.dart';

abstract class Routeur {
  static const String routeInitiale = '/page-compteur';
  static final Map<String, WidgetBuilder> routes= {
   "/page-compteur" : (context)=> const PageCompteur(),
    "/page-accueil" : (context)=> const PageAccueil(),
  };
}
