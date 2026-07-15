import 'dart:convert';

import 'package:http/http.dart';
import 'package:http/http.dart' as http;

class ApiServices {
  static final ApiServices _singleton = ApiServices._internal();
  ApiServices._internal();
  factory ApiServices() => _singleton;
  Future<dynamic> getData(String url) async {
    try {
      final Response = await http.get(Uri.parse(url));

      if (Response.statusCode == 200) {
        return jsonDecode(Response.body);
      } else {
        throw ("erreur de chargement:code : ${Response.statusCode}.Raison:${Response.reasonPhrase}");
      }
    } catch (e, stackTrace) {
      print("$e ---- $stackTrace");
    }
  }
}
