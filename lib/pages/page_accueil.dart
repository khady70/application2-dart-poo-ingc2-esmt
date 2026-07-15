import 'package:flutter/material.dart';
//PageAccueil est une classe qui hérite de StatelessWidget, ce qui signifie qu'elle ne peut pas changer d'état au cours du temps.
class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});
 //@override est un mot clé qui permet de dire que la methode build() est une methode
  @override
  //la methode build() est une methode qui construit l'interface utilisateur de l'application
  
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: Drawer(
        child: ListView(
          children:[
            SizedBox(
              height: 80,
              child:DrawerHeader(
                decoration: BoxDecoration(color:Colors.blueAccent),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset("assets/images/logo.jpg"),
                    
                    Text("Menu"),
                  ],

                )
              ),
            ),
            ListTile(
              tileColor: Colors.amber,
              trailing: Icon(Icons.chevron_right),
              title: Text("profil"),
              onTap: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  "/profil",
                  (predicate) => false,
                );
              },
            ),

            ListTile(
              tileColor: Colors.amber,
              trailing: Icon(Icons.chevron_right),
              title: Text("parametres"),
              onTap: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  "/parametres",
                  (predicate) => false,
                );
              },
            ),
            SizedBox(height: 20),
          ],

        ),
      ),
      appBar: AppBar(
        backgroundColor:Color.fromARGB(255, 72, 185, 76),
        foregroundColor: Colors.white,
        centerTitle: true,
        //leading: Icon(Icons.person),
        leading: IconButton(
          icon: const Icon(Icons.person),
          tooltip:"Profil",
          onPressed:() {
            print("page de profil ici");
            Navigator.pushNamed(context, "/profil");
           
          },
        ),
        //actions est un paramètre qui permet de définir les actions à effectuer 
        //lorsque l'utilisateur clique sur les icônes de la barre d'application.
        //iconButton est un widget qui permet d'afficher une icône cliquable dans la barre d'application.
        //tooltip est un paramètre qui permet de définir le texte qui s'affiche lorsque l'utilisateur survole l'icône.
        //onPressed est un paramètre qui permet de définir l'action à effectuer lorsque l'utilisateur clique sur l'icône.
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            tooltip:"Rechercher",
            onPressed:() {
              //instruction pour naviguer la page de recherche
              print("page de recherche ici");
            },
          ),
           IconButton(
            icon: const Icon(Icons.settings),
            tooltip:"Paramètres",
            onPressed:() {
              //instruction pour naviguer la page de recherche
              print("page de parametres ici");
            },
          ),
        ],

        title: const Text("Page d'accueil"),
      ),
      //mainAxisAlignment est un paramètre qui permet de définir l'alignement des widgets
      // sur l'axe principal (vertical ici).
      //crossAxisAlignment est un paramètre qui permet de définir l'alignement des widgets s
      //ur l'axe secondaire (horizontal ici).
      //children est un paramètre qui permet de définir la liste des widgets à afficher dans la column.


      body:  Center(
        child: Container(
          margin: EdgeInsets.all(20),
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius:BorderRadius.all(Radius.circular(20)),
            border: Border.all(color:Colors.green, width: 4),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              spacing: 20,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment:CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: [
                Container(
                  margin: EdgeInsets.all(10),
                  child: Card(
                    elevation: 10,
                    child: Image  .asset("assets/images/logo.jpg", width: 200, height: 200)
                  ),
                ),
                Container(width: 200,height:200,color: Colors.red),
                Container(
                  margin: EdgeInsets.all(20),
                  child: ClipRRect(borderRadius: BorderRadius.circular(50),
                    child: Image.asset("assets/images/logo.jpg", width: 200, height: 200)
                  ),
                ),
                Container(width: 200,height:200,color: Colors.purple),
                Text("Bienvenue !"),
                Text("Bienvenue sur la page d'accueil"),
                Container(
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black, width: 3),
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                  ),
                  child: Image.asset("assets/images/logo.jpg", width: 200, height: 200)
                ),
               
              ],
             
            ),
          ),
        ),
      ),
    );
  }
}
