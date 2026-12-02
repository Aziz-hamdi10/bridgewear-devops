import 'package:projectdevwebpart/controlleur/usercontrolleur.dart';
import 'package:projectdevwebpart/models/user.dart';

class frais {
    String id;

  double value;

  frais({

    required this.value,
    required this.id,


  });
  factory frais.fromJson(Map<String, dynamic> json) {
    return frais(
      id: json['_id']??"",
      value: json['value'].toDouble()??10,

    );
  }

}