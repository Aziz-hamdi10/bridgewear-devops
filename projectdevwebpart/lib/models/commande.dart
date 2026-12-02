import 'dart:ui';

import 'package:projectdevwebpart/controlleur/productcontrolleur.dart';
import 'package:projectdevwebpart/models/adress.dart';
import 'package:projectdevwebpart/models/fraist.dart';
import 'package:projectdevwebpart/models/product.dart';
import 'package:projectdevwebpart/screens/menu2.dart';

class commande {
  String etat;
  DateTime? dateconfirm;
  DateTime? datedelievry;
  DateTime? datecancel;
    DateTime? datetaked;
  DateTime? datefinished;

  String idbuyer;
  String id;
  DateTime dateadd;
  Product prd;
  double prixtotal;
  frais cout;

  commande({
    required this.cout,
    required this.prixtotal,
    required this.idbuyer,
    required this.prd,
    required this.etat,
    required this.dateconfirm,
    required this.datedelievry,
    required this.datecancel,
    required this.id,
    required this.dateadd,
    required this.datefinished,
    required this.datetaked,


  });
  Map<String, dynamic> toJson() {

    return {
      "etat": etat,
      "idbuyer": idbuyer,
      "product":prd.id
    };
  }
  factory commande.fromJson(Map<String, dynamic> json) {
    return commande(
      prd: Product.fromJsonorder(json),
      cout :frais.fromJson(json['order']['frais'])??frais(value: 10, id: "id"),
      id: json['order']['_id']??"1",
      etat: json['order']['etat'],
      idbuyer: json['order']['idbuyer'],
            prixtotal: json['order']['prixtotal'],
      dateconfirm:  json['order']['dateconfirm'] != null
        ? DateTime.parse(json['order']['dateconfirm'])
        : null, 
      datedelievry: json['order']['dateconfirm'] != null
        ? DateTime.parse(json['order']['dateconfirm'])
        : null, 
datecancel: json['order']['datecancel'] != null
        ? DateTime.parse(json['order']['datecancel'])
        : null,
              dateadd: DateTime.parse(json['order']['dateadd']),
              datefinished: json['order']['datefinished'] != null
        ? DateTime.parse(json['order']['datefinished'])
        : null,
              datetaked: json['order']['datetaked'] != null
        ? DateTime.parse(json['order']['datetaked'])
        : null,
        
    );
  }

}


