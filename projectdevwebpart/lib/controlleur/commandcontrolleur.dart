import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui';
import 'package:projectdevwebpart/models/color.dart';
import 'package:projectdevwebpart/models/commande.dart';
import 'package:flutter/material.dart';
import 'package:http_parser/http_parser.dart';

import 'package:projectdevwebpart/config.dart';
import 'package:projectdevwebpart/models/product.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
Future<void> modifyorderstate(String token,String ordeid, String state, Function(String,Color,IconData)fn) async {
    final url = Uri.parse(updateorderurl+ordeid);
    final headers = {'Content-Type': 'application/json'};
    final body = jsonEncode({'newState': state});

    try {
      final response = await http.put(url,    headers: <String, String>{
        'Content-Type': 'application/json',
        'Authorization': token,
      }, body: body);

    if (response.statusCode == 200) {
      fn('Order modified successfully',Colors.green,Icons.check);
    } else {
  
      fn('Failed to modify Order',Colors.red,Icons.cancel_outlined);
    }
  } catch (e) {
    fn('Error',Colors.red,Icons.cancel_outlined);

  }
}

Future<void> getcommand(Function (List<commande>) remplir,String iduser  )  async {
  final response = await http.get(Uri.parse(getallbyidordesrurl+iduser));

  if (response.statusCode == 200) {
    final List<dynamic> jsonData = json.decode(response.body);
    List<commande> commandes = jsonData.map((json) => commande.fromJson(json)).toList();
    remplir(commandes);
  } else {
    remplir([]);
  }
}

Future<void> getsalles(Function (List<commande>) remplir,String iduser  )  async {
  final response = await http.get(Uri.parse(getsalesurl+iduser));

  if (response.statusCode == 200) {
    final List<dynamic> jsonData = json.decode(response.body);
    List<commande> commandes = jsonData.map((json) => commande.fromJson(json)).toList();
    remplir(commandes);
  } else {
    remplir([]);
  }
}
Future<void> getcmdbystate(Function (List<commande>) remplir,String token,String state  )  async {
  final response = await http.get(Uri.parse('$getallorderbyetaturl?etat=$state'),
    headers: <String, String>{
      'Content-Type': 'application/json',
      'Authorization': token,
    },
  );

  if (response.statusCode == 200) {
    final List<dynamic> jsonData = json.decode(response.body);
    List<commande> commandes = jsonData.map((json) => commande.fromJson(json)).toList();
    remplir(commandes);
  } else {
    remplir([]);
  }
}

Future<void> getcmdliv(Function (List<commande>) remplir,String token,String iduser)  async {
  final response = await http.get(Uri.parse('$getcmddulr'+iduser),
    headers: <String, String>{
      'Content-Type': 'application/json',
      'Authorization': token,
    },
  );

  if (response.statusCode == 200) {
    final List<dynamic> jsonData = json.decode(response.body);
    List<commande> commandes = jsonData.map((json) => commande.fromJson(json)).toList();
    remplir(commandes);
  } else {
    remplir([]);
  }
}

Future<void> getallcmd(Function (List<commande>) remplir )  async {
  final response = await http.get(Uri.parse(getallorderurl));

  if (response.statusCode == 200) {
    final List<dynamic> jsonData = json.decode(response.body);
    print(jsonData);
    List<commande> commandes = jsonData.map((json) => commande.fromJson(json)).toList();
    remplir(commandes);
  } else {
    remplir([]);
  }
}

Future<void> getcommandbyidcmd(Function (commande) remplir,String iduser  )  async {
  final response = await http.get(Uri.parse(getorderbyidurl+iduser));

  if (response.statusCode == 200) {
    final  jsonData = json.decode(response.body);
    commande commandes =  commande.fromJson(jsonData);

    remplir(commandes);
  } else {
    print("error");
  }
}
Future<void> addcommand(commande cmd,Function(String,Color) message) async {
  try {

    final response = await http.post(
      Uri.parse(addorderurl),
      headers: <String, String>{
        'Content-Type': 'application/json',
      },
      body: jsonEncode(cmd.toJson()),
    );

    if (response.statusCode == 201) {
      message('order added successfully',Colors.green);
      Map<String, dynamic> jsonData = json.decode(response.body);

    } else {

      message('Failed to add order.' ,Colors.red);
      print(response.body);
    }
  } catch (error) {
    print('Error: $error');
  }
}
Future<XFile?> getImageXFile(String imageUrl) async {
  try {
    // Fetch the image data from the server
    final response = await http.get(Uri.parse(url+"/getimage/1709772086290.png"));

    if (response.statusCode == 200) {
      // Convert the response body to Uint8List
      Uint8List imageData = response.bodyBytes;
      XFile xFile = XFile.fromData(imageData);


      return xFile;
    } else {
      print('Failed to fetch image. Status code: ${response.statusCode}');
      return null;
    }
  } catch (error) {
    print('Error: $error');
    return null;
  }
}
Future<double> gettotalselling(String token)  async {
  final response = await http.get(Uri.parse(totalsellingpriceurl));

  if (response.statusCode == 200) {
    final jsonResponse = jsonDecode(response.body);
      final double totalSellingPrice = jsonResponse['totalSellingPrice'];
      return totalSellingPrice;
  
  } else {
      return 0;

    throw Exception('Failed to load Total Selling Price');

  }
}
Future<double> gettottalprofit(String token)  async {
  final response = await http.get(Uri.parse(totalprofiturl));

  if (response.statusCode == 200) {
    final jsonResponse = jsonDecode(response.body);
      final double totalSellingPrice = jsonResponse['totalprofil'];
      return totalSellingPrice;
  
  } else {
      return 0;

    throw Exception('Failed to load Total profit');

  }
}
Future<int> getnmuberorders(String etat) async {
  final apiUrl = getnumberordersbyrole; 

  try {
    final response = await http.post(
      Uri.parse(apiUrl),
      headers: <String, String>{
        'Content-Type': 'application/json',
      },
      body: jsonEncode({'etat': etat}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['ordercount'];
    } else {
      throw Exception('Failed to load order count');
    }
  } catch (error) {
    throw Exception('Error fetching order count: $error');
  }
}
