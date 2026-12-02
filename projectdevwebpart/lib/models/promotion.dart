import 'dart:ui';



class promotion {
  String title;
  String id;
  DateTime datestart;
  DateTime dateend;
  String etat;
    double percentage;
String iddepartement;


  // Constructor
  promotion({
    required this.iddepartement,
    required this.id,
required this.etat,
    required this.title,
    required this.datestart,
    required this.dateend,
    required this.percentage


  });
  factory promotion.fromJson(Map<String, dynamic> json) {
    return promotion(
            iddepartement:json["iddepartement"],

      percentage: json["percentage"]??10,
      id:json["_id"],
      title: json["title"],
            etat: (DateTime.parse(json['datestart']).isBefore(DateTime.now())&&DateTime.parse(json['dateend']).isAfter(DateTime.now()))?"active":"notactive",

      datestart: json['datestart'] != null
        ? DateTime.parse(json['datestart'])
        : DateTime.now(),  
            dateend: json['dateend'] != null
        ? DateTime.parse(json['dateend'])
        : DateTime.now(),  
    );
  }

 Map<String, dynamic> toJson() {
    return {
      'percentage': percentage,
      '_id': id,
      'title': title,
      'etat': etat,
      'datestart': datestart.toString(),
      'dateend': dateend.toString(),
            'iddepartement': iddepartement,

    };
  }
}