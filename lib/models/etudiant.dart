class Etudiant {
  //late String prenom;
  //late String nom;
  // late int matricule;
  //late double _moyenne; // variable private
  //declaration d'un variable avec final
  //final String prenom;
  //final String nom;
  //final int matricule;
  //double _moyenne= 0;
  //declaration d'un variable simple

  String prenom;
  String nom;
  int matricule;
  double _moyenne = 0;
  double note;

  //constucteur argument poditionnel
  //
  //Etudiant(this.prenom, this.nom, this.matricule, this._moyenne);
  //constructeur avec les arguments nomme
  Etudiant({
    required this.prenom,
    required this.nom,
    required this.matricule,
    required this.note,
  });

  // double get moyenne => _moyenne;
  double get moyenne {
    return _moyenne;
  }

  set moyenne(double x) {
    if (x >= 0 && x <= 20) {
      _moyenne = x;
    } else {
      print("la moyenne doit etre entre 0 et 20");
    }
  }

  @override
  String toString() {
    //TODO:implement toString
    return "Matricule: $matricule  $prenom $nom a $_moyenne de moyenne ";
  }

    static Etudiant fromMap(Map<String, dynamic> et) {
    return Etudiant(
      prenom: et["prenom"],
      nom: et["nom"],
      matricule: et["matricule"],
      note: et["note"],
    );
  }
}
