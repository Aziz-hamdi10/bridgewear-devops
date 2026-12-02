import 'dart:io';
import 'dart:typed_data';

import 'package:projectdevwebpart/Webpart/pages/checkpasswordscreen.dart';
import 'package:projectdevwebpart/Webpart/pages/signup.dart';
import 'package:projectdevwebpart/Webpart/pages/updateproductscreen.dart';
import 'package:projectdevwebpart/config.dart';
import 'package:projectdevwebpart/controlleur/usercontrolleur.dart';
import 'package:projectdevwebpart/screens/addproductscreen.dart';
import 'package:projectdevwebpart/screens/inputs.dart';
import 'package:projectdevwebpart/screens/modifpasswordscreen.dart';
import 'package:projectdevwebpart/services/data.dart';
import 'package:projectdevwebpart/widget/CustomConfirmation.dart';
import 'package:projectdevwebpart/widget/CustomErormsg.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:projectdevwebpart/screens/edit_screen.dart';
import 'package:projectdevwebpart/widget/forward_button.dart';
import 'package:projectdevwebpart/widget/setting_item.dart';
import 'package:projectdevwebpart/widget/setting_switch.dart';
import 'package:flutter/material.dart';
class Seetingappbar extends StatelessWidget implements PreferredSizeWidget {
  @override

  Widget build(BuildContext context) {
    MediaQueryData mediaQueryData = MediaQuery.of(context);
    double screenWidth = mediaQueryData.size.width;
    double screenHeight = mediaQueryData.size.height;
    double fontSize = MediaQuery.of(context).size.shortestSide * 0.05;
    double marginValue = MediaQuery.of(context).size.width * 0.02;
    return  AppBar(
      automaticallyImplyLeading: false, 

      title:Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.settings,color: Colors.white,size: fontSize,),
          SizedBox(width: screenWidth*0.02,),
          Text("Seeting",style: TextStyle(fontSize: fontSize),),
        ],
      ),
      centerTitle: true,
      elevation: 1,

    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
class Seetingbody extends StatefulWidget {
  const Seetingbody({super.key});

  @override
  State<Seetingbody> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<Seetingbody> {
    XFile? imageFile;
    Uint8List webimage=Uint8List(8);

   void pickImage2(ImageSource source) async {
  final ImagePicker picker = ImagePicker();
   imageFile = await picker.pickImage(source: ImageSource.gallery);

  if (ImagePicker != null) {
    var f=await imageFile!.readAsBytes();
    setState(() {
    
      webimage=f;
    });
  }
  }
  void pickImage(ImageSource source) async {
    XFile? pickedImage = await ImagePickerHelper().pickCropImage(
      cropAspectRatio: CropAspectRatio(ratioX: 16, ratioY: 16),
      imageSource: source,
    );

    if (pickedImage != null) {
      setState(() {
        imageFile = pickedImage;
        print(imageFile!.path);
      });
    }
  }

  bool isDarkMode = false;
  TextEditingController _firstname=TextEditingController();
    TextEditingController _lastname=TextEditingController();
        TextEditingController _phone=TextEditingController();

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
              email: context.read<DataService>().user!.id,
              oldpassword: true,
            ),
          ),
        );
      },
    );
  }

@override
  void initState() {
    super.initState();
    _firstname.text=context.read<DataService>().user!.firstname;
        _lastname.text=context.read<DataService>().user!.secondname;
    _phone.text=context.read<DataService>().user!.phone;

  }
  @override
  Widget build(BuildContext context) {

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
    return  SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.all(marginValue),
          child: Container(
              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.all(Radius.circular(20))
                                ),
            child: Padding(
          padding:  EdgeInsets.all(marginValue*2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                    Stack(
                      alignment: Alignment.topRight,
                      children: [
                        Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                        ClipOval(
                          child:Container(
                            child:_isDesktop&&imageFile != null?
                            Image.memory(
                          webimage,
                          width: screenWidth * 0.25,
                          height: screenWidth * 0.25,
                        )
                             
                            : imageFile != null ?
                            Image(
                              image: FileImage(File(imageFile!.path)),
                              fit: BoxFit.cover,
                              height: screenWidth * 0.25,
                              width: screenWidth * 0.25,
                            ) :
                            Image.network(
                              url+"/getimage/"+context.read<DataService>().user!.picture,
                                 height: screenWidth * 0.25,
                              width: screenWidth * 0.25,
                            ),
                          )

                        ),
                        TextButton(
                          onPressed: () {
                                              pickImage2(ImageSource.gallery);

                            
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.lightBlueAccent,
                          ),
                          child: const Text("Upload Image"),
                        ),

                  ],
                ),
              ),
                                           if(context.read<DataService>().user!.role=='admin')
                                           InkWell(
                                            onTap: (){
                                              openCenteredModal(context);
                                            },
                                            child: Icon(Icons.settings,size: fontSize,))

                      ],
                    ),
            
                 Padding(
                   padding: const EdgeInsets.all(8.0),
                   child: Row(
                     children: [
                       Expanded(
                         child: inputlogin(changepage: (x){
                                                                                setState(() {
                                                                                });
                                                                       },verif: isNameValid,
                                                                        errmsg: "Need to be at least 4 caracteres",cl:Colors.grey,icon: Icons.email,input: _firstname, label: "First Name :", pass: false,change: null),
                       ),
                     SizedBox(width: screenWidth*0.05,)
                 ,                     Expanded(
                         child: inputlogin(changepage: (x){
                                                                                setState(() {
                                                                                });
                                                                       },verif: isNameValid,
                                                                        errmsg: "Need to be at least 4 caracteres",cl:Colors.grey,icon: Icons.email,input: _lastname, label: "Last Name :", pass: false,change: null),
                       ),
                      
                     ],
                   ),
                 )
               ,
               inputlogin(changepage: (x){
                                                                                setState(() {
                                                                                });
                                                                       },verif: isEmailValid,
                                                                        errmsg: "Wrong  Email",cl:Colors.grey,icon: Icons.email,input: _phone, label: "Phone Number :", pass: false,change: null),
                          Padding(
                            padding:  EdgeInsets.all(marginValue*2),
                            child: InkWell(
                                      onTap: (){
                                         _openCenteredModal(context);
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                          
                                          borderRadius: BorderRadius.circular(10.0), // Adjust the radius as needed
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.grey.withOpacity(0.5), // Change the shadow color as needed
                                              spreadRadius: 5,
                                              blurRadius: 7,
                                              offset: Offset(0, 3), // Change the offset as needed
                                            ),
                                          ],
                                        ),
                          
                                        child: Padding(
                                                padding:  EdgeInsets.all(marginValue*2),
                                                child: Row(
                                                  children: [
                            Icon(Icons.key),
                            SizedBox(width: screenWidth*0.02,),
                          
                            Expanded(
                              child: Container(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Change password",style: TextStyle(fontWeight: FontWeight.bold),),
                                    Text("It's a good idea to use a strong password that you're not using elsewhere",style: TextStyle(),overflow: TextOverflow.clip,),
                          
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: screenWidth*0.02,),
                            Icon(Icons.arrow_forward_ios)
                                                  ],
                                                ),
                                              )
                                              ,
                                            ),
                                    ),
                          ),
                                   Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                     children: [
                                       Container(
                          width: screenWidth*0.4,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ElevatedButton(
                              onPressed: () async {
                                      customconfimation(context, 'Confirmation', 'Are you sure you want to Modify your profile ?', () {
                    modifyUserProfile(
                        context.read<DataService>().user!.id,
                        context.read<DataService>().user!.email,
                        _firstname.text,
                        _lastname.text,
                        _phone.text,
                        imageFile,
                            (u){
                            Navigator.pop(context);
                          setState(() {
                            context.read<DataService>().user=u;
                            ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    backgroundColor: Colors.green,
                                    content:                               Customerrormsg(icon: Icons.done,message: "Profile modified successfully",bgcolor: Colors.green,)

                                ))
                            ;
                          });
                        }

                    );
                  });

                                
                          },
                              child: Padding(
                                padding: EdgeInsets.all(marginValue),
                                child:Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                        Text("Submit",style: TextStyle(color: Colors.white,fontSize: fontSize*0.5),),
                              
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
      ),

    );
  }
}
  void openCenteredModal(BuildContext context) {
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
    TextEditingController _emailController=TextEditingController();
    double marginValue = screenWidth* 0.02;
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            width: screenWidth,
            padding: EdgeInsets.all(20),
            child: checkpassworscreen(
              email: _emailController.text
            ),
          ),
        );
      },
    );
  }
