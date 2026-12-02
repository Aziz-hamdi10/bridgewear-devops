import 'dart:async';
import 'dart:convert';
import 'package:projectdevwebpart/Webpart/pages/dashboard.dart';
import 'package:projectdevwebpart/config.dart';
import 'package:projectdevwebpart/controlleur/usercontrolleur.dart';
import 'package:projectdevwebpart/screens/activateaccoundscreen.dart';
import 'package:projectdevwebpart/screens/emailsendscreen.dart';
import 'package:projectdevwebpart/screens/forgetpassword.dart';
import 'package:projectdevwebpart/screens/modifpasswordscreen.dart';
import 'package:projectdevwebpart/widget/CustomErormsg.dart';
import 'package:http/http.dart' as http;

import 'package:projectdevwebpart/const/colors.dart';
import 'package:projectdevwebpart/screens/Intro.dart';
import 'package:projectdevwebpart/screens/accueil.dart';
import 'package:projectdevwebpart/screens/buttons.dart';
import 'package:projectdevwebpart/screens/inputs.dart';
import 'package:projectdevwebpart/Webpart/pages/loading.dart';
import 'package:projectdevwebpart/services/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../models/user.dart';

bool isUsernameValid(String username) {
  return username.isNotEmpty && username.length >= 3
  ;
}

bool isEmailValid(String email) {
  RegExp emailRegex = RegExp(r"^[a-zA-Z0-9]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
  return emailRegex.hasMatch(email);
}

String? isPasswordValid(String password) {
  return password.isNotEmpty && password.length >= 6?null:"Wrong Password";
}

bool isNameValid(String name) {
  return name.isNotEmpty&&name.length >= 4;
}

bool isPhoneNumberValid(String phoneNumber) {
  RegExp phoneRegex = RegExp(r'^\+216\d{8}$');
  return phoneRegex.hasMatch(phoneNumber);
}

class logiun extends StatefulWidget {
  const logiun({super.key});

  @override
  State<logiun> createState() => _logiunState();
}
  List<TextEditingController> _controllers = List.generate(6, (index) => TextEditingController());
  FocusNode _currentFocusNode = FocusNode();
class _logiunState extends State<logiun> {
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
            child: modifpasswordscreen(
              email: _emailController.text
            ),
          ),
        );
      },
    );
  }

  int pos=0;
  String?erormsg;
  bool loading=false;
  bool view=true;
  bool eroremail=false;
  bool erorpassword=false;
  String errormsg="";
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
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
    double marginValue = screenWidth * 0.02;
    return Scaffold(
      backgroundColor: bgcolorprimary,
      body: SingleChildScrollView(
        child:Stack(
          children: [
Container(
                   decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/Group 68.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
              
              
              
              
                      
                    Container(
                      width: screenWidth,
                      height: screenHeight,
                       decoration: BoxDecoration(
                       ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 50),
                        child: Column(
                            textDirection: TextDirection.ltr,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                               Container(
                                width: screenWidth*0.5,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.all(Radius.circular(20))
                                ),
                                 child: Padding(
                                   padding:  EdgeInsets.all(marginValue*2),
                                   child:pos==0? Column(
                                     children: [
                                      Image.asset(
                                        "/images/brdlogo.png"
                                      ),
                                       Text(
                                        'Login to Account',
                                        style: TextStyle(
                                          color:Colors.black,
                                          fontSize: fontSize*0.7,
                                          fontFamily: 'Poppins',
                                          fontWeight: FontWeight.w600,
                                        ),
                                                                   ),
                                                                   
                                              
                                              
                                                                              SizedBox(
                                                                 height: screenHeight*0.03,
                                                               ),
                                                                                                Text(
                                        'Please enter your email and password to continue',
                                        style: TextStyle(
                                          color:Colors.black.withOpacity(0.6),
                                          fontSize: fontSize*0.45,
                                          fontFamily: 'Poppins',
                                          fontWeight: FontWeight.w600,
                                        ),
                                                                   ),
                                              
                                              
                                                                              SizedBox(
                                                                 height: screenHeight*0.03,
                                                               ),
                                                               inputlogin(changepage: (x){
                                                                        setState(() {
                                                                          pos=x;
                                                                        });
                                                               },verif: isEmailValid,
                                                                errmsg: "Wrong  Email",cl:Colors.grey,icon: Icons.email,input: _emailController, label: "Email address :", pass: false,change: null)
                                                                ,SizedBox(
                                                                 height: screenHeight*0.01,
                                                               ),
                                                               inputlogin(forgotpasswrd: true,changepage: (x){
setState(() {
                                                                          pos=x;
                                                                        });
                                                               },errmsg: "Wrong password",cl:Colors.grey,icon: Icons.lock,input: _passController, label: "Password", pass: view,change:(){
                                                                 setState(() {
                                    view=!view;
                                                                 });
                                                               }),
                                                               SizedBox(
                                                                 height: screenHeight*0.01,
                                                               ),
                                                               if(errormsg.isNotEmpty)
                                                               Center(
                                                                 child: Text(errormsg,style: TextStyle(fontSize: fontSize*0.7,color: Colors.red),),
                                                               ),
                                    
                                                               SizedBox(
                                                                 height: screenHeight*0.02,
                                                               ),
                                                               Center(
                                                                 child: ClipRRect(
                                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                                    child: SizedBox(
                                      width: screenWidth*0.5,
                                      height: screenHeight*0.08,
                                      child: ElevatedButton(
                                        onPressed: () {
                                        if (_emailController.text.isEmpty || _emailController.text.isEmpty) {
                                                ScaffoldMessenger.of(context).showSnackBar(
                                                             SnackBar(
                                        backgroundColor: Colors.red,
                                        content:                               Customerrormsg(icon: Icons.cancel_outlined,message:"Required Data !",bgcolor: Colors.red,)
                                    
                                                             ))
                                                ;
                                        } else {
                                                setState(() {
                                                           loading=true;
                                                });
                                                login(_emailController.text, _emailController.text, _passController.text, (errorMessage) {
                                                           setState(() {
                                                             loading=true;
                                    
                                                             ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                                           backgroundColor: Colors.red,
                                                           content:                               Customerrormsg(icon: Icons.cancel_outlined,message:errorMessage,bgcolor: Colors.red,)
                                    
                                        ));
                                                           });
                                                },(user,token) async {
                                    
                                    
                                                           if(user['state']=="notActive"){
                                    
                                                             await sendcode(user['email'], (errorMessage, cl) {
                                      setState(() {
                                        loading=true;
                                    
                                        ScaffoldMessenger.of(context).showSnackBar(
                                                SnackBar(
                                                           backgroundColor: cl,
                                                           content: Customerrormsg(icon: Icons.check, message: errorMessage, bgcolor: cl),
                                                ),
                                        );
                                      });
                                                             },).then((value) => {
                                                            
                                      loading=false,
                                      pos=2,
                                                           
                                                             });
                                    
                                                           }
                                                           else
                                                           if((user['state']=="Blocked")){
                                                                                          ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                                           backgroundColor: Colors.red,
                                                           content:                               Customerrormsg(icon: Icons.cancel_outlined,message:"Account Bloked !",bgcolor: Colors.red,)
                                    
                                        ));
                                        setState(() {
                                          loading=false;
                                        });
                                                           }
                                                           else
                                                           {
                                                          
                                    
                                                             Navigator.popUntil(
                                      context,
                                                (route) => route.isFirst,
                                                             );
                                                             if (user['role'] == "admin"||user['role'] == "Moderator") {
                                                                 setState(() {
                                                                          saveTokenToSharedPreferences(token);

                                      context.read<DataService>().user=User.fromJson(user);
                                      context.read<DataService>().token=token;
                                                             });
                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                                builder: (context) => Dashboard(iduser: user['_id'],token:token ),
                                        ),
                                      );
                                                             }
                                    
                                                           else{
                                                            setState(() {
                                                              loading=false;
                                                            });
                                                                               ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                                           backgroundColor: Colors.red,
                                                           content:                               Customerrormsg(icon: Icons.cancel_outlined,message:"Wrong Account",bgcolor: Colors.red,)
                                    
                                        ));
                                                  }}
                                                           
                                                }).then((value) =>{
                                                           loading=false
                                                });
                                    
                                        }
                                    
                                    
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor:Colors.blueAccent,
                                        ),
                                        child:  Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                                          children: [
                                            Text(
                                              'Sign In',
                                              style: TextStyle(
                                                color:bgcolorprimary,
                                                fontSize: fontSize*0.7,
                                                fontFamily: 'Poppins',
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            if(loading)
                                            CircularProgressIndicator(color: Colors.white,),
                                    
                                          ],
                                        ),
                                      ),
                                    ),
                                                                 ),
                                                               ),
                                                     
                                                       
                                     ],
                                   ):pos==1?Column(

              children: [
Row(
  children: [
    InkWell(
      onTap: (){
        setState(() {
          pos=0;
        });
      },
      child : Icon(Icons.arrow_back,size: fontSize,)
    )
  ],
),
                         Center(
                           child: Padding(
                             padding:  EdgeInsets.all(marginValue),
                             child: SvgPicture.asset("assets/icons/forgotpassword3.svg",height: screenHeight*0.2,),
                           ),
                         ),
                SizedBox(height: screenHeight*0.01,)   ,
                Padding(
                  padding:  EdgeInsets.all(marginValue),
                  child: Container(
                      width: screenWidth*0.4,
                      child: Text("Don't worry sometimes people can forgot too . enter your email and we will send you a password reset link .",style: TextStyle(fontSize: fontSize*0.5,fontWeight: FontWeight.w800,color: Colors.grey) )),
                )
                ,
                                   SizedBox(height: screenHeight*0.005,)   ,

                Padding(
                  padding:  EdgeInsets.all(marginValue),
                  child: TextField(
                    obscureText: false,
                    controller: _emailController,
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      color: Colors.blueAccent,
                      fontSize: fontSize * 0.7,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                    ),
                    decoration: InputDecoration(
                      labelText: "E-mail",
                      labelStyle: TextStyle(
                        color: erormsg!=null ? Colors.red : Colors.blueAccent,
                        fontSize: fontSize * 0.7,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                      ),
                      enabledBorder:  OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        borderSide: BorderSide(
                          width: 1,
                          color:Colors.blueAccent,
                        ),
                      ),

                      prefixIcon: Icon(Icons.send, color:erormsg!=null?Colors.red: Colors.blueAccent,),

                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        borderSide: BorderSide(
                          width: 1,
                          color:Colors.red,

                        ),

                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        borderSide: BorderSide(
                          width: 1,
                          color:primary,
                        ),
                      ),
                      errorText: erormsg!=null?erormsg:null,
                      errorStyle: TextStyle(
                        fontSize: fontSize*0.5,
                        fontWeight: FontWeight.w600,
                      ),

                    ),

                    onChanged: (value) {
                    },
                  ),
                )
,
                SizedBox(height: screenHeight*0.005,),

                Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: ElevatedButton(
                          onPressed: () {
                            if((erormsg==""||erormsg==null)&&_emailController.text.isNotEmpty) {
                              setState(() {
                                loading = true;
                              });
                            sendcode(_emailController.text, (msg, cl) => {
                            ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                            backgroundColor: cl,
                            content: Customerrormsg(icon: Icons.check, message: msg, bgcolor: cl),
                            ),
                            ),
if(cl==Colors.green){
      setState(() {
                                          loading = false;
                                          pos++;
                                        }),
}
                            })
                                .then((value) => {
                                       setState(() {
                                          loading = false;
                                
                                        }),
                                    
                                    });
                          } else{
                              ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      backgroundColor: Colors.red,
                                      content:                               Customerrormsg(icon: Icons.cancel_outlined,message:"Required Email !",bgcolor: Colors.red,)

                                  ))
                              ;
                            }
                          },
                          child: Padding(
                            padding: EdgeInsets.all(marginValue),
                            child:Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Text("Submit",style: TextStyle(color: Colors.white,fontSize: fontSize*0.7),),
                                if(loading)
                                CircularProgressIndicator(color: Colors.white,)
                              ],
                            ),

                          ),
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all<Color>(  Colors.blueAccent),
                            overlayColor: MaterialStateProperty.all<Color>(Colors.transparent),

                            shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),


              ],
            ):Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
  children: [
    InkWell(
      onTap: (){
        setState(() {
          pos--;
        });
      },
      child : Icon(Icons.arrow_back,size: fontSize,)
    )
  ],
),
                Center(
                  child: Padding(
                    padding: EdgeInsets.all(marginValue ),
                    child: SvgPicture.asset("assets/icons/emailsended.svg", height: screenHeight * 0.2),
                  ),
                ),
                SizedBox(height: screenHeight * 0.01),
                Padding(
                  padding: EdgeInsets.all(marginValue),
                  child: Container(
                    width: screenWidth * 0.9,
                    child: Text("Password Reset Email Sent", textAlign: TextAlign.center,style: TextStyle(fontSize: fontSize*0.8,fontWeight: FontWeight.bold),), // Align text in the center
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(marginValue),
                  child: Container(
                    width: screenWidth * 0.9,
                    child: Text(
                      "Your account Security is Our Priority! We've sent You a Secure Link to Safety Change Your Password and Keep Your Acconut Protected.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: fontSize * 0.5, fontWeight: FontWeight.w800, color: Colors.grey),
                    ),
                  ),
                ),
                SizedBox(height: screenHeight * 0.02),

                Wrap(
                    runSpacing: 10,
                    spacing: 10,
                  children: List.generate(
                    6,
                        (index) => SizedBox(
                      width: screenWidth*0.03,
                      child: TextField(
                        controller: _controllers[index],
                        focusNode: index == 0 ? _currentFocusNode : null,
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        maxLength: 1,
                        onChanged: (value) {
                          if (value.isNotEmpty && index < 5) {
                            FocusScope.of(context).nextFocus();
                          } else if (value.isEmpty && index > 0) {
                            FocusScope.of(context).previousFocus();
                          }
                        },
                        decoration: InputDecoration(
                          counterText: '',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: screenHeight * 0.02),
                Row(
                  children: [
                Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              loading=true;
                            });
                            sendcode(_emailController.text, (msg, cl) => {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor: cl,
                                  content: Customerrormsg(icon: Icons.check, message: msg, bgcolor: cl),
                                ),
                              )

                            })
                                .then((value) => {
                              setState(() {
                                loading = false;
                              }),
                            });                          },
                          child: Padding(
                            padding: EdgeInsets.all(marginValue*0.4 ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Text("Resend Email", style: TextStyle(color: Colors.grey, fontSize: fontSize * 0.5)),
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
                      SizedBox(width: screenWidth*0.04,),
                       Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ElevatedButton(
                          onPressed: () {
      activateUser(_emailController.text,getAllControllerValues(_controllers), (msg, cl, icon) =>
      {

        if(cl==Colors.green){
    _openCenteredModal(context),
        }else{
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                  backgroundColor: cl,
                  content:                               Customerrormsg(icon: icon,message:msg,bgcolor:cl,)

              )),
        }
      });

                          },
                          child: Padding(
                            padding: EdgeInsets.all(marginValue*0.4 ),
                            child: Text("Done", style: TextStyle(color: Colors.white, fontSize: fontSize * 0.5)),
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
     
            
            )
            ,
                               ),
                     ],
                          ),
               
                      ),
                    ),
                 
                  ],
                ),
              )
         
          ],
        ) ,
      )
      ,
    );
  }
}

class signupscroll extends StatefulWidget {
  final String email;
  final int position;
  const signupscroll({super.key, this.email="",this.position=0});
  @override
  _signupscrollsState createState() => _signupscrollsState();
}

class _signupscrollsState extends State<signupscroll> {
  late PageController _pageController;
  int _currentPageIndex = 0;
  User user=User(id: "",firstname: "", secondname: "", email: "", phone: "", picture: "", password: "",role: "client");
  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentPageIndex);
    _currentPageIndex=widget.position;
    _onPageChanged(widget.position);
    _onItemTapped(widget.position);
    email.text=widget.email;
  }
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentPageIndex = index;
    });
  }

  Future<void> _onItemTapped(int index) async {
    bool canNavigate = false;

    switch (_currentPageIndex) {
      case 0:
          if(isEmailValid(email.value.text)&&isPasswordValid(password.value.text)==null&&isPasswordValid(confirm.value.text)==null&&password.text==confirm.text){
          canNavigate = true;
          user.password=password.text;

        }
        else{

           canNavigate = false;

        }
        break;
      case 1:
        if(isEmailValid(email.value.text)&&isNameValid(nom.value.text)&&isNameValid(prenom.value.text)&&isPhoneNumberValid(phone.value.text)&&password.text==confirm.text){
    user.email = email.text;
    user.firstname = nom.text;
    user.secondname = prenom.text;
    user.phone = phone.text;
    setState(() {
      loading=true;

    });
          await registerUser(user, (errorMessage, cl) {
            setState(() {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: cl,
                  content: Customerrormsg(icon: Icons.check, message: errorMessage, bgcolor: cl),
                ),
              );
            });
          },).then((value) => {
loading=false,
              canNavigate = true,
          });

        }
        else{
          canNavigate = false;

        }
      case 2:
        canNavigate = true;
        break;
    }

    if (canNavigate) {
      _pageController.animateToPage(
        index,
        duration: Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              backgroundColor: Colors.red,
              content:                               Customerrormsg(icon: Icons.cancel,message:'Please complete the required fields or fix the validation error.',bgcolor: Colors.red,)

          ))
      ;

    }
  }


  String? validatePassword(String? password) {
    if (password == null || password.isEmpty) {
      return 'Password is required';
    } else if (password.length < 6) {
      return 'Password must be at least 6 characters long';
    }
    return null;
  }
  bool validatePassword2(String? password) {
    if (password == null || password.isEmpty) {
      return false;
    } else if (password.length < 6) {
      return false;
    }
    return true;
  }

  String? validateConfirmPassword(String? confirmPassword, ) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return 'Confirm Password is required';
    } else if (confirmPassword != password.text) {
      return 'Passwords do not match';
    }
    return null;
  }
  String? erormsg;
  void updateVerification(String value,Function fn) async {
    setState(() {
      erormsg=fn(value);
    });
  }
  String? validatename(String? name) {
    if (name == null || name.isEmpty) {
      return 'name is required';
    } else if (name.length < 6) {
      return 'name must be at least 6 characters long';
    }
    return null;
  }

  TextEditingController nom = TextEditingController();
  TextEditingController prenom = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController pic = TextEditingController();
  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirm = TextEditingController();
  List<TextEditingController> _controllers = List.generate(6, (index) => TextEditingController());
  FocusNode _currentFocusNode = FocusNode();
  bool loading=false;
  @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQueryData = MediaQuery.of(context);
    double screenWidth = mediaQueryData.size.width;
    double screenHeight = mediaQueryData.size.height;
    double fontSize = MediaQuery.of(context).size.shortestSide * 0.06;
    double marginValue = MediaQuery.of(context).size.width * 0.02;

    return Scaffold(

      body: PageView(
        controller: _pageController,
        onPageChanged: _onPageChanged,
        physics: NeverScrollableScrollPhysics(),

        children: [
          Container(
              color: bgcolorprimary,
              child: SingleChildScrollView(
                child:
                Column(

                  children: [

                   Container(

                     child: Image.asset(
                          "images/BridgeWear6.png",
                          height: screenHeight*0.5,
                          width: screenWidth,
                        ),
                   ),


                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 50),
                      child: Column(

                        textDirection: TextDirection.ltr,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Sign up',
                            style: TextStyle(
                              color:primarytheme,
                              fontSize: fontSize,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(
                            height: screenHeight*0.05,
                          ),
                          inputsignup(errmsg2:"Used Email !" ,errmsg:validateEmail ,verif:checkEmailAvailability,cl:primarytheme,input: email, label: "Email", pass: false),
                          SizedBox(
                            height: screenHeight*0.03,
                          ),
                          Row(
                            children: [
                              Expanded(child:
                              TextField(
                                obscureText: true,
                                controller: password,
                                textAlign: TextAlign.left,
                                style: TextStyle(
                                  color: primary,
                                  fontSize: fontSize * 0.7,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w400,
                                ),
                                decoration: InputDecoration(
                                  labelText: "Password",
                                  labelStyle: TextStyle(
                                    color: erormsg!=null ? Colors.red : primary,
                                    fontSize: fontSize * 0.7,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w600,
                                  ),
                                  enabledBorder:  OutlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(10)),
                                    borderSide: BorderSide(
                                      width: 1,
                                      color:primary,
                                    ),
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
                                    borderSide: BorderSide(
                                      width: 1,
                                      color:primary,
                                    ),
                                  ),
                                  errorText: erormsg!=null?erormsg:null,
                                  errorStyle: TextStyle(
                                    fontSize: fontSize*0.5,
                                    fontWeight: FontWeight.w600,
                                  ),

                                ),

                                onChanged: (value) {
                                  updateVerification(value,validatePassword);
                                },
                              )
                              ),
                              SizedBox(width: screenWidth*0.05,),
                              Expanded(child:

                              TextField(
                                obscureText: true,
                                controller: confirm,
                                textAlign: TextAlign.left,
                                style: TextStyle(
                                  color: primary,
                                  fontSize: fontSize * 0.7,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w400,
                                ),
                                decoration: InputDecoration(
                                  labelText: "Confirm Password",
                                  labelStyle: TextStyle(
                                    color: erormsg!=null ? Colors.red : primary,
                                    fontSize: fontSize * 0.7,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w600,
                                  ),
                                  enabledBorder:  OutlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(10)),
                                    borderSide: BorderSide(
                                      width: 1,
                                      color:primary,
                                    ),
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
                                    borderSide: BorderSide(
                                      width: 1,
                                      color:primary,
                                    ),
                                  ),
                                  errorText: erormsg!=null?erormsg:null,
                                  errorStyle: TextStyle(
                                    fontSize: fontSize*0.5,
                                    fontWeight: FontWeight.w600,
                                  ),

                                ),

                                onChanged: (value) {
  updateVerification(value,validateConfirmPassword);
                                },
                              )
                              )

                            ],
                          ),
                          SizedBox(
                            height: screenHeight*0.03,
                          ),

                          Row(
                            children: [
                              Expanded(child: ClipRRect(
                                borderRadius: const BorderRadius.all(Radius.circular(10)),
                                child: SizedBox(
                                  height: screenHeight*0.08,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      _onItemTapped(1);
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor:primarytheme,
                                    ),
                                    child:  Text(
                                      'Next ',
                                      style: TextStyle(
                                        color: bgcolorprimary,
                                        fontSize: fontSize*0.7,
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ),
                              ),),
                            ],
                          )
                          ,
                          SizedBox(
                            height: screenHeight*0.02,
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                               Text(
                                'Already Have an account ?',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: fontSize*0.6,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                              SizedBox(
                                width: screenWidth*0.01,
                              ),
                              InkWell(
                                onTap: () {
                                  Navigator.pushNamed(context, "/login");
                                },
                                child:  Text(
                                  'Login',
                                  style: TextStyle(
                                    color:primarytheme,
                                    fontSize: fontSize*0.6,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),


                        ],
                      ),
                    ),
                  ],
                ),
              )
          ),
          Container(
              color:primary,
              child: SingleChildScrollView(
                child:
                Column(

                  children: [

                    Padding(
                      padding: const EdgeInsets.only(top: 0),
                      child: Image.asset(
                        "images/BridgeWear5.png",
                        height: screenHeight*0.5,
                        width: screenWidth,
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 50),
                      child: Column(

                        textDirection: TextDirection.ltr,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Step 2 of 3',
                            style: TextStyle(
                              color: bgcolorprimary,
                              fontSize: fontSize,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            'Please enter your data!',
                            style: TextStyle(
                              color: bgcolorprimary,
                              fontSize: fontSize*0.5,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(
                            height: screenHeight*0.03,
                          ),
                          Row(
                            children: [
                              Expanded(child:
                              inputsignup(errmsg2:" at least 5 characters" ,errmsg:validatename,verif: isNameValid,cl:bgcolorprimary,input: nom, label: "Second Name", pass: false),
                              ),
                              SizedBox(width: screenWidth*0.05,),
                              Expanded(child: inputsignup(errmsg2: " at least 5 characters",errmsg:validatename,verif: isNameValid,cl: bgcolorprimary,input: prenom,label: "First Name",pass: false,),)

                            ],
                          ),
                          SizedBox(
                            height: screenHeight*0.03,
                          ),
                          Row(
                            children: [
                              Expanded(child:
                              inputsignup(errmsg2: "Phone need to be +216 00-000-000",errmsg:validatename,verif: isPhoneNumberValid,cl:bgcolorprimary,input: phone, label: "Phone", pass: false),
                              ),

                            ],
                          ),
                          SizedBox(
                            height: screenHeight*0.03,
                          ),

                          Row(
                            children: [
                              Expanded(child: ClipRRect(
                                borderRadius: const BorderRadius.all(Radius.circular(10)),
                                child: SizedBox(
                                  height: screenHeight*0.08,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      if(!loading){
                                      _onItemTapped(2);
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: bgcolorprimary,
                                    ),
                                    child:  Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                                      children: [
                                        Text(
                                          'Continuer ',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: fontSize*0.7,
                                            fontFamily: 'Poppins',
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        if(loading)
                                        CircularProgressIndicator(color: primary,),
                                      ],
                                    ),
                                  ),
                                ),
                              ),),
                            ],
                          )
                          ,
                          SizedBox(
                            height: screenHeight*0.02,
                          ),




                        ],
                      ),
                    ),
                  ],
                ),


              )
          ),
          Container(
            color: bgcolorprimary,
            child: Center(
              child: SingleChildScrollView(
                child:
                Column(

                  children: [

                    Padding(
                        padding: const EdgeInsets.only(top: 0),
                        child: Container(
                          height: screenHeight*0.3,
                          child:   Image.asset(
                            "images/step333.png",
                            height: screenHeight*0.2,
                            width: screenWidth*0.4,

                          ),
                        )

                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 50),
                      child: Column(

                        textDirection: TextDirection.ltr,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'Confirmer Your Email',
                                style: TextStyle(
                                  color:primarytheme,
                                  fontSize: fontSize*0.7,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                         
                          Row(
                            children: [
                              Text('We will send a 6 digit code to '+ email.text ,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: fontSize*0.45,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text('X-X-X-X-X-X',
                                style: TextStyle(
                                  color:primarytheme,
                                  fontSize: fontSize*0.45,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(
                            height: screenHeight*0.01,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: List.generate(
                              6,
                                  (index) => SizedBox(
                                width: screenWidth*0.005,
                                child: TextField(
                                  controller: _controllers[index],
                                  focusNode: index == 0 ? _currentFocusNode : null,
                                  textAlign: TextAlign.center,
                                  keyboardType: TextInputType.number,
                                  maxLength: 1,
                                  onChanged: (value) {
                                    if (value.isNotEmpty && index < 5) {
                                      FocusScope.of(context).nextFocus();
                                    } else if (value.isEmpty && index > 0) {
                                      FocusScope.of(context).previousFocus();
                                    }
                                  },
                                  decoration: InputDecoration(
                                    counterText: '',
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: screenHeight*0.01,
                          ),

                          Row(
                            children: [
                              Expanded(child: ClipRRect(
                                borderRadius: const BorderRadius.all(Radius.circular(10)),
                                child: SizedBox(
                                  height: screenHeight*0.05,
                                  child: ElevatedButton(
                                    onPressed: () {
                            activateUser(email.value.text,getAllControllerValues(_controllers), (msg, cl, icon) =>{
                                ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    backgroundColor: cl,
                                    content:                               Customerrormsg(icon: icon,message:msg,bgcolor:cl,)

                                )),
                            if(cl==Colors.green){

                              Navigator.popUntil(
                              context,
                                  (route) => route.isFirst,
                            ),
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => logiun(),
                              ),
                            )
                              }
                            });
                                                                           },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor:primarytheme,
                                    ),
                                    child:  Text(
                                      'Valider l ',
                                      style: TextStyle(
                                        color: bgcolorprimary,
                                        fontSize: fontSize*0.7,
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                              ),),
                            ],
                          )
                          ,
                          SizedBox(
                            height: screenHeight*0.02,
                          ),



                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(16.0),
        color: _currentPageIndex==1?primarytheme:bgcolorprimary,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            3,
                (index) => GestureDetector(
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 4.0),
                width: screenWidth * 0.05,
                height: screenHeight * 0.01,

                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentPageIndex == index ? index!=1?primarytheme:Colors.black : Colors.grey,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
String getAllControllerValues(List<TextEditingController> controllers) {
  String values = "";
  for (TextEditingController controller in controllers) {
    values+=controller.text;
  }
  return values;
}