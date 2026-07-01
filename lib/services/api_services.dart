import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiServices {
  static  dynamic getData(String url) async {
    try {
      //var apichaine = "https://jsonplaceholder.typicode.com/users";
      //la methode get est asychrone
      //await permet de rester sur la ligne tant qu'on n'a pas une reponse 
      var response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        var value = jsonDecode(response.body); //json.decode()
        return value;
      } else {
        throw ("code: ${response.statusCode} Raison: ${response.reasonPhrase}");
      }
    } catch (e, stackTrace) {
      print("$e $stackTrace");
    }
  }
}
