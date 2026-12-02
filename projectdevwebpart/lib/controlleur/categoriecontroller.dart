import 'dart:ui';

import 'package:projectdevwebpart/config.dart';
import 'package:projectdevwebpart/controlleur/productcontrolleur.dart';
import 'package:projectdevwebpart/models/brand.dart';
import 'package:projectdevwebpart/models/color.dart';
import 'package:projectdevwebpart/models/categorie.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:typed_data';
import 'package:http_parser/http_parser.dart';
import 'package:http/http.dart' as http;
import 'dart:ui';
import 'package:image_picker/image_picker.dart';
Future<void> getcategories(Function (List<categorie>) remplir  )  async {
  final response = await http.get(Uri.parse(getdepartementsurl));

  if (response.statusCode == 200) {
    final List<dynamic> jsonData = json.decode(response.body);

    List<categorie> cats = jsonData.map((json) => categorie.fromJson(json)).toList();
    remplir(cats);
  } else {
    throw Exception('Failed to load categories');
  }
}
bool searchcatByName(String name, List<categorie> listcategorie) {

 
    return listcategorie.any((item) => item.name.toLowerCase() == name.toLowerCase());
  
}
Future<void> addcategory(String name ,Function(String,Color,categorie?) added,XFile? image) async {
var request = http.MultipartRequest('POST', Uri.parse(url + "/departement/adddepartement"));
  request.fields['title'] = name;

    List<int> bytes = await image!.readAsBytes();
    request.files.add(http.MultipartFile.fromBytes('departementimage', bytes, filename: image!.name,contentType:  new MediaType('image',getMimeType(image))));
  


  try {
    var response = await request.send();
    var responseBody = await response.stream.bytesToString();
    if (response.statusCode == 201) {
      added('Category added !',Colors.green,categorie.fromJson(jsonDecode(responseBody)));
    } else if (response.statusCode == 200) {
      added('Error !',Colors.red,null);
    } else {
      print('Failed to add Category ${response.statusCode}');
    }
  } catch (error) {
    print('Internal Server Error: $error');
  }
}
Future<void> modifcat2(String idcateg, String name,XFile? newimage,Function(String,Color,IconData,categorie?)fn) async {
 
  var request = http.MultipartRequest('PUT', Uri.parse(url + "/departement/modify-departement/"+idcateg));

  request.fields['title'] = name;


  if (newimage!=null) {
      List<int> bytes = await newimage!.readAsBytes();
      request.files.add(http.MultipartFile.fromBytes('departementimage', bytes, filename: newimage!.name,contentType:  new MediaType('image',getMimeType(newimage))));
    
  }

  try {
    var response = await request.send();
    if (response.statusCode == 200) {
            final responseBody = await response.stream.bytesToString();
                  final jsonData = json.decode(responseBody);
      fn('Brand modified successfully',Colors.green,Icons.check,categorie.fromJson(jsonData));
    } else {
      if (response.stream != null) {
        print(await response.stream.bytesToString());
      }
      fn('Failed to modify brand',Colors.red,Icons.cancel_outlined,null);

    }
  } catch (e) {
    fn('Errorbr'+e.toString(),Colors.red,Icons.cancel_outlined,null);

  }
}


Future<void> modifycategorie(String categoryid, String name,XFile? newimage,Function(String,Color,IconData,categorie?)fn) async {
 
  var request = http.MultipartRequest('PUT', Uri.parse(url + "/departement/modify-departement/"+categoryid));

  request.fields['title'] = name;


  if (newimage!=null) {
      List<int> bytes = await newimage!.readAsBytes();
      request.files.add(http.MultipartFile.fromBytes('departementimage', bytes, filename: newimage!.name,contentType:  new MediaType('image',getMimeType(newimage))));
    
  }

  try {
    var response = await request.send();
    if (response.statusCode == 200) {
          var responseBody = await response.stream.bytesToString();
                                    final jsonData = json.decode(responseBody);


      fn('Category modified successfully',Colors.green,Icons.check,categorie.fromJson(jsonData));
    } else {
      if (response.stream != null) {
        print(await response.stream.bytesToString());

      }
      fn('Failed to modify Category',Colors.red,Icons.cancel_outlined,null);

    }
  } catch (e) {
    fn('Error',Colors.red,Icons.cancel_outlined,null);

  }
}

Future<void> deletecategory(Function (String,Color,IconData icon) delete,String id )  async {
  final response = await http.delete(Uri.parse(deletcategoryurl+id));

  if (response.statusCode == 200) {

    delete("Category Deleted with Success",Colors.green,Icons.check);
  } else {
    delete("Error",Colors.red,Icons.error);
  }
}