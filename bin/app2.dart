import 'package:app2/models/compte_utilisateur.dart';

void main() {
  CompteUtilisateur c1 = const  CompteUtilisateur(
    name: "Issac",
    username: "Gueye",
    email: "issac@gmail.com",
    id: 100,
  );

  CompteUtilisateur c2 = const CompteUtilisateur(
    name: "Ismaeil",
    username: "Gueye",
    email: "ismaeil@gmail.com",
    id: 100,
  );

  print(c1 == c2);
  print(identical(c1, c2));
}
