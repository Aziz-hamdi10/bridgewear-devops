import 'package:projectdevwebpart/controlleur/fraiscontrolleur.dart';
import 'package:projectdevwebpart/controlleur/usercontrolleur.dart';
import 'package:projectdevwebpart/Webpart/pages/signup.dart';
import 'package:projectdevwebpart/screens/modifpasswordscreen.dart';
import 'package:projectdevwebpart/services/data.dart';
import 'package:projectdevwebpart/widget/CustomConfirmation.dart';
import 'package:projectdevwebpart/widget/CustomErormsg.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ajouterfraisscreen extends StatefulWidget {

  const ajouterfraisscreen({super.key});

  @override
  State<ajouterfraisscreen> createState() => _modifpasswordscreenState();
}

class _modifpasswordscreenState extends State<ajouterfraisscreen> {
  TextEditingController password = TextEditingController();

  String? erormsg;
  String? errormsgp;

  bool loading=false;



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
    return Container(
      height: screenHeight*0.4,
            child:                           Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
 Container(
  width: screenWidth*0.6,
   child: Padding(
     padding:  EdgeInsets.all(marginValue),
     child: TextField(
            controller: _controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
                   fillColor: Colors.blueAccent.withOpacity(0.03), 
            filled: true,
              labelText: 'Enter a number',
              suffixText: '%',
            ),
            textAlign: TextAlign.left,
                  style:  TextStyle(
                    color: Colors.grey,
                    fontSize: fontSize*0.8,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                  ),
                  
            onChanged: (value) {
            },
          ),
   ),
 ),             SizedBox(width: screenWidth*0.1,),


             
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
                      customconfimation(context, 'Add Cost?', 'Are you sure you want to add Cost ?', () {
                     
                                        addfrais(double.parse(_controller.text), (msg, cl) => {
  ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    backgroundColor: cl,
                                    content:                               Customerrormsg(icon: Icons.done,message: msg,bgcolor: cl,)

                                ))
                            
                                        });
                                        Navigator.pop(context);
                                                                         Navigator.pop(context);

                               
                                      }
                                       );
                                    
                                   
                          
                          },
                              child: Padding(
                                padding: EdgeInsets.all(marginValue),
                                child:Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    Text("Add cost",style: TextStyle(color: Colors.white,fontSize: fontSize*0.5),),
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

          );

  }
}

  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        controller: _controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: 'Enter a number',
          suffixText: '%',
        ),
        onChanged: (value) {

        },
      ),
    );
  }
