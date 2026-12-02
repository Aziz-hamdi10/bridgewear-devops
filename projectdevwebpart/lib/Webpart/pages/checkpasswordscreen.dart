import 'package:projectdevwebpart/Webpart/pages/Seeting.dart';
import 'package:projectdevwebpart/Webpart/pages/addfraiscmd.dart';
import 'package:projectdevwebpart/controlleur/usercontrolleur.dart';
import 'package:projectdevwebpart/Webpart/pages/signup.dart';
import 'package:projectdevwebpart/screens/modifpasswordscreen.dart';
import 'package:projectdevwebpart/services/data.dart';
import 'package:projectdevwebpart/widget/CustomConfirmation.dart';
import 'package:projectdevwebpart/widget/CustomErormsg.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class checkpassworscreen extends StatefulWidget {
  final String email;
  final bool oldpassword;
  const checkpassworscreen({super.key,required this.email,this.oldpassword=false});

  @override
  State<checkpassworscreen> createState() => _modifpasswordscreenState();
}

class _modifpasswordscreenState extends State<checkpassworscreen> {
  TextEditingController password = TextEditingController();

  String? erormsg;
  String? errormsgp;

  bool loading=false;
  void updateVerification(String value,Function fn) async {
    setState(() {
      erormsg=fn(value);
    });
  }

  void updateVerificationpassword(String email,String password) async {
    bool result = await checkpassword(context.read<DataService>().user!.id,password);
    setState(() {
if(result){

  errormsgp=null;
}
else{
  errormsgp="Wrong password";
}
});
  }
  String? validatePassword(String? password) {
    if (password == null || password.isEmpty) {
      return 'Password is required';
    } else if (password.length < 6) {
      return 'Password must be at least 6 characters long';
    }
    return null;
  }
  String? validateConfirmPassword(String? confirmPassword, ) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return 'Confirm Password is required';
    } else if (confirmPassword != password.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQueryData = MediaQuery.of(context);
    double screenWidth = mediaQueryData.size.width;
    double screenHeight = mediaQueryData.size.height;
    if(screenWidth>screenHeight){
      double x=screenWidth;
      screenWidth=screenHeight;
      screenWidth=x;
    }
    double fontSize = MediaQuery.of(context).size.shortestSide * 0.05;
    double marginValue = MediaQuery.of(context).size.width * 0.02;
    return Scaffold(
      appBar: AppBar(title: Text("Verif Password",style: TextStyle(color: Colors.black),),centerTitle: true,
      elevation: 0,
      backgroundColor: Colors.white,),
      body: Container(
            child:                           Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
        
                   Container(
                      width: screenWidth*0.7,


                      child: Padding(
                        padding:  EdgeInsets.all(marginValue),
                        child:                      TextField(
                          controller: password,
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: fontSize * 0.7,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                          ),
                          obscureText: true,

                          decoration: InputDecoration(
                            labelText: "Current Password",
                            labelStyle: TextStyle(
                              color: errormsgp!=null ? Colors.red : Colors.grey,
                              fontSize: fontSize * 0.7,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                            ),



                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(10)),
                              borderSide: BorderSide(
                                width: 1,
                                color:Colors.red,

                              ),

                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(10)),

                            ),
                            errorText: errormsgp!=null?errormsgp:null,
                            errorStyle: TextStyle(
                              fontSize: fontSize*0.5,
                              fontWeight: FontWeight.w600,
                            ),

                          ),

                          onChanged: (value) {
                            updateVerificationpassword(context.read<DataService>().user!.email,value);
                          },

                        ),

                      ),

                    ),
                   SizedBox(width: screenWidth*0.1,),


             
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                                  Container(
                          width: screenWidth*0.2,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Padding(
                                padding: EdgeInsets.all(marginValue),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Text("Cancel", style: TextStyle(color: Colors.grey, fontSize: fontSize * 0.5)),
                                    if(loading)
                                      CircularProgressIndicator(color: Colors.blueAccent,)
                                  ],
                                ),
                              ),
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all<Color>(Colors.white),
                                overlayColor: MaterialStateProperty.all<Color>(Colors.transparent),
                                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0), // Adjust border radius as needed
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                  
                        Container(
                          width: screenWidth*0.2,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ElevatedButton(
                              onPressed: () async {
                      customconfimation(context, 'Are you sure  ?', 'Are you sure you want to acces to this ?', () {
                                 if(errormsgp!=null){
                                   setState(() {
                    deleteuserData("userData");
                                        deleteuserData("token");

                    context.read<DataService>().user = null;
                  });
                  Navigator.popUntil(
                    context,
                    (route) => route.isFirst,
                  );
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => logiun(),
                    ),
                  );
                                   ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    backgroundColor: Colors.red,
                                    content:                               Customerrormsg(icon: Icons.done,message: "Wrong Password !",bgcolor: Colors.red,)

                                ))
                            ;
                                 }
                                 else{
                                  Navigator.pop(context);
                                                                    Navigator.pop(context);         
                                                                    _openCenteredModal(context);

                                 }
                                      }
                                       );
                                    
                                   
                          
                          },
                              child: Padding(
                                padding: EdgeInsets.all(marginValue),
                                child:Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    Text("Submit",style: TextStyle(color: Colors.white,fontSize: fontSize*0.5),),
                                    if(loading)
                                      CircularProgressIndicator(color: Colors.white,)
                                  ],
                                ),

                              ),
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all<Color>(Colors.blueAccent),
                                overlayColor: MaterialStateProperty.all<Color>(Colors.transparent),

                                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0), // Adjust border radius as needed
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                


                  ],
                ),
              ),
            ),

          ),

    );
  }
}


void _openCenteredModal(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
           MediaQueryData mediaQueryData = MediaQuery.of(context);
    double screenWidth = mediaQueryData.size.width;
    double screenHeight = mediaQueryData.size.height;
    final Size _size = MediaQuery.of(context).size;
    final bool _isDesktop = _size.width >= 600;
    if (screenHeight < screenWidth) {
      screenWidth = mediaQueryData.size.height;
      screenHeight = mediaQueryData.size.width;
    }
    double fontSize = MediaQuery.of(context).size.shortestSide * 0.05;

    double marginValue = screenWidth* 0.02;
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            width: screenWidth,
            padding: EdgeInsets.all(20),
            child: ajouterfraisscreen(
 
            ),
          ),
        );
      },
    );
  }
