import 'package:flutter/material.dart';

class PageProfil extends StatelessWidget {
  const PageProfil({super.key});
 //@override indique qu'on redéfinit une méthode qui existe déjà dans la classe parente (StatelessWidget)
  @override
  //build() est LA méthode obligatoire de tout widget : elle retourne ce qui doit être affiché à l'écran.
  //"BuildContext context" est un objet qui donne des infos sur la position 
  //de ce widget dans l'arbre de l'application (on s'en sert souvent pour naviguer, par exemple).
  //Scaffold est un widget qui fournit une structure de base pour l'application,
  // avec une appBar, un body, un drawer, etc.
  //drawer est un panneau coulissant qui peut contenir des liens vers d'autres pages de l'application.
  //child est un paramètre qui permet de définir le contenu du drawer, ici un ListView.
  //children est une liste de widgets qui seront affichés dans le ListView.
  //listView est un widget qui permet d'afficher une liste de widgets défilante.
  //const drawerHeader est un widget qui permet d'afficher un en-tête dans le drawer.
  //decoration est un parametre qui permet de définir l'apparence du drawerHeader, ici un fond bleu.
  //boxDecoration est un widget qui permet de définir l'apparence d'un widget, ici un fond bleu.
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer:Drawer(
        child: ListView(
          children:[
            SizedBox(
              height:80,
              child: DrawerHeader(
                decoration: BoxDecoration(
                    color:Colors.blue,
                    
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset("assets/images/logo.jpg"),
                    Text(
                      "Menu",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    )
                  ],    
                ),
              ),
            ),
            //listTile est un widget qui permet d'afficher un élément de liste avec un titre, 
            //une icône et une action.
            //onTap est un paramètre qui permet de définir l'action à effectuer lorsque 
            //l'utilisateur clique sur l'élément de liste.

            ListTile(
              tileColor: Colors.amber,
              title: Text("Accueil", style: TextStyle(color: Colors.blue)), 
              trailing: Icon(Icons.chevron_right),
              onTap:(){
               //Navigator.pop(context) permet de fermer le drawer lorsqu'on clique sur un élément de liste.
                Navigator.pushNamed(context, "/accueil");
              },
              
            ),
            ListTile(
              title: Text("Profil", style: TextStyle(color: Colors.blue)),
              trailing: Icon(Icons.chevron_right),
              onTap:(){
                Navigator.pushNamed(context, "/profil");
              },
            ),
            //Divider(color: Colors.white),
            SizedBox(height: 20),
            ListTile(
              tileColor: Colors.amber,
              title:  Text("Paramètres", style: TextStyle(color: Colors.blue)),
              trailing:  Icon(Icons.chevron_right),
              onTap:(){
               Navigator.pushNamed(context, "/parametres");
              }, 
            ),

            
            
          ],

        ),
      ) ,

       
      //appBar est un paramètre qui permet de définir la barre d'application en haut(le header) de l'écran.
      appBar:AppBar(
        title: const Text("Page de profil"),
      ),
      //body est un paramètre qui permet de définir le contenu principal de l'écran.
      //column est un widget qui permet d'afficher une liste de widgets verticalement et de manière centrée
      //mainAxisAlignment est un paramètre qui permet de définir l'alignement des widgets sur l'axe principal (vertical ici).
      //children est un paramètre qui permet de définir la liste des widgets à afficher dans la column.
      //Text est un widget qui permet d'afficher du texte à l'écran.
      body: const Center(
        child:Column(
          mainAxisAlignment:MainAxisAlignment.center,
          children:[
            Text("Page de profil"),
          ],
        ),

      ),
    );
  }
}
