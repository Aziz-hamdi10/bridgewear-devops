import 'package:projectdevwebpart/config.dart';
import 'package:projectdevwebpart/models/color.dart';
import 'package:projectdevwebpart/models/size.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:typed_data';
import 'package:http_parser/http_parser.dart';
import 'package:http/http.dart' as http;

Future<void> addfrais(double value,Function(String,Color) added) async {
  try {
  final response = await http.post(
      Uri.parse(addfraisurl),
      headers: <String, String>{
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        "value":value,
      }),
    );


    if (response.statusCode == 201) {
            final jsonData = json.decode(response.body);

      added('cost added !',Colors.green);
    } else if (response.statusCode == 200) {
      added('Error !',Colors.red);
    } else {
      print('Failed to add Size ${response.statusCode}');
    }
  } catch (error) {
    print('Internal Server Error: $error');
  }
}
