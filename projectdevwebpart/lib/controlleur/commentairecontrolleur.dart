import 'dart:ui';

import 'package:projectdevwebpart/config.dart';
import 'package:projectdevwebpart/models/commentaire.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:typed_data';
import 'package:http_parser/http_parser.dart';
Future<void> ajoutcommentaire(Commentaire cmt ,Function(String,Color) added) async {
  final url = Uri.parse(addcommentaireurl);
  final headers = {'Content-Type': 'application/json'};
  final body = jsonEncode({'userid': cmt.user?.id, 'productid': cmt.idproduct,'message':cmt.message});

  try {
    final response = await http.post(url, headers: headers, body: body);

    if (response.statusCode == 201) {
      added('Commentaire added !',Colors.green);
    } else if (response.statusCode == 200) {
      added('Error !',Colors.red);
    } else {
      print('Failed to add/remove product from wishlist: ${response.statusCode}');
    }
  } catch (error) {
    print('Internal Server Error: $error');
  }
}
