import 'package:projectdevwebpart/Webpart/pages/dashboard.dart';
import 'package:projectdevwebpart/controlleur/colorcontrolleur.dart';
import 'package:projectdevwebpart/controlleur/productcontrolleur.dart';
import 'package:projectdevwebpart/controlleur/tokencontroller.dart';
import 'package:projectdevwebpart/controlleur/usercontrolleur.dart';
import 'package:projectdevwebpart/screens/accueil.dart';
import 'package:projectdevwebpart/screens/introScreen.dart';
import 'package:projectdevwebpart/services/data.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';

class loadingscreen extends StatefulWidget {

  @override
  State<loadingscreen> createState() => _loadingscreenState();
}

class _loadingscreenState extends State<loadingscreen> {
  Future<void>getdata() async{
    String? token = tokenSimplePreferences.gettoken();
    context.read<DataService>().token=token;

  }

  @override
  void initState() {
    
    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Expanded(
          child: Container(

              child: Image.asset('images/BridgeWear6.png')
          ),
        ),
      ),
    );
  }
}
