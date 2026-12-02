import 'package:projectdevwebpart/Webpart/pages/dashboard.dart';
import 'package:projectdevwebpart/controlleur/productcontrolleur.dart';
import 'package:projectdevwebpart/controlleur/usercontrolleur.dart';
import 'package:projectdevwebpart/models/user.dart';
import 'package:projectdevwebpart/screens/Intro.dart';
import 'package:projectdevwebpart/Webpart/pages/Profile.dart';
import 'package:projectdevwebpart/screens/accueil.dart';
import 'package:projectdevwebpart/screens/introScreen.dart';
import 'package:projectdevwebpart/screens/loadingscreen.dart';
import 'package:projectdevwebpart/Webpart/pages/signup.dart';
import 'package:projectdevwebpart/services/data.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
void main() {
  runApp(  ChangeNotifierProvider(
    create: (context) => DataService(),
    child: MyApp(),
  ),);
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return

      MultiProvider(
          providers: [
            ChangeNotifierProvider<DataService>(
              create: (_) => DataService(),
            ),
          ],
          child:
          MaterialApp(
            home: SplashScreen(),
            initialRoute: '/',
            debugShowCheckedModeBanner: false,
            onGenerateRoute: (settings) {
              switch (settings.name) {
                case '/login':
                  return RightToLeftRoute(logiun());
                case '/':
                  return RightToLeftRoute(logiun());



              }
            },
          ));
  }
}
class RightToLeftRoute<T> extends PageRouteBuilder<T> {
  final Widget child;

  RightToLeftRoute(this.child)
      : super(
    pageBuilder: (
        BuildContext context,
        Animation<double> animation,
        Animation<double> secondaryAnimation,
        ) {
      return child;
    },
    transitionsBuilder: (
        BuildContext context,
        Animation<double> animation,
        Animation<double> secondaryAnimation,
        Widget child,
        ) {
      const begin = Offset(1.0, 0.0);
      const end = Offset.zero;
      const curve = Curves.easeInOut;

      var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

      var offsetAnimation = animation.drive(tween);

      return SlideTransition(
        position: offsetAnimation,
        child: child,
      );
    },
  );
}

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  SharedPreferences? _prefs;
  User? _user;
  String? _token;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadSharedPreferences();
  }

  Future<void> _loadSharedPreferences() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token != null) {
        _token = token;
        await getuserbytoken(token, (user) {
          setState(() {
            _user = user;
            _isLoading = false;
          });
        }).then((value) =>
        {
          getProductliked((user) {
            setState(() {
              context
                  .read<DataService>()
                  .listproductliked = user;
            });
            setState(() {
              _isLoading = false;
            });
          }, _user!.id)

        });} else {
        setState(() {
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return loadingscreen();
    } else if (_error != null) {
      return logiun();
    } else {
      if (_token != null) {
        if (_user != null) {
          if (_user!.role.toLowerCase() == "admin"||_user!.role.toLowerCase() == "moderator") {
            return Dashboard(iduser: _user!.id,token: _token!,);
          }
          else {
            return logiun();
          }
        } else {
          return logiun();
        }
      } else {
        return logiun();
      }
    }
  }
}
class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            // Simulating login process
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setString('userData', 'user123'); // Storing user data
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()),
            );
          },
          child: Text('Login'),
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
      ),
      body: Center(
        child: Text('Welcome to Home Screen!'),
      ),
    );
  }
}
