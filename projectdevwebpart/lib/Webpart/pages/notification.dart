
import 'package:projectdevwebpart/Webpart/pages/productdetails.dart';
import 'package:projectdevwebpart/Webpart/pages/userscreen.dart';
import 'package:projectdevwebpart/config.dart';
import 'package:projectdevwebpart/controlleur/notificationcontrolleur.dart';
import 'package:projectdevwebpart/models/notification.dart';
import 'package:projectdevwebpart/Webpart/pages/Profile.dart';
import 'package:projectdevwebpart/screens/accueil.dart';
import 'package:projectdevwebpart/services/data.dart';
import 'package:projectdevwebpart/widget/bottomnavbar.dart';
import 'package:projectdevwebpart/widget/commanddetail.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class notificationappbar extends StatelessWidget implements PreferredSizeWidget {
  @override

  Widget build(BuildContext context) {
    MediaQueryData mediaQueryData = MediaQuery.of(context);
    double screenWidth = mediaQueryData.size.width;
    double screenHeight = mediaQueryData.size.height;
    double fontSize = MediaQuery.of(context).size.shortestSide * 0.05;
    double marginValue = MediaQuery.of(context).size.width * 0.02;
    return  AppBar(
      automaticallyImplyLeading: false,

      title:Text("Notification",style: TextStyle(fontSize: fontSize),),
      centerTitle: true,
      elevation: 1,

    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

class Notificationbody extends StatefulWidget {

  @override
  _NotificationPageState createState() => _NotificationPageState();
}

class _NotificationPageState extends State<Notificationbody> {
  List<notification> notifications = [



  ];
  void initState() {
    super.initState();


    getnotifications((list) => {
      setState(() {
        notifications=list;
      })
    },context.read<DataService>().user!.id);






  }

  @override
  Widget build(BuildContext context) {

    MediaQueryData mediaQueryData = MediaQuery.of(context);
    double screenWidth = mediaQueryData.size.width;
    double screenHeight = mediaQueryData.size.height;
    double fontSize = MediaQuery.of(context).size.shortestSide * 0.05;
    double marginValue = MediaQuery.of(context).size.width * 0.02;

    return Stack(

      children: [


        Padding(
          padding:  EdgeInsets.all(marginValue*0.5),
          child: Center(
            child:               ListView(
              children: [
                Center(
                  child: Padding(
                    padding:  EdgeInsets.all(marginValue*0.5),
                    child: Wrap(
                      spacing: screenWidth*0.05, // Adjust spacing as needed
                      runSpacing: screenHeight*0.02, // Adjust run spacing as needed
                      children: List.generate(
                        notifications.length,
                            (index) {
                          return InkWell(
                            onTap: () {
                              if(notifications[index].title.toLowerCase()=="order"){

                              }
                         
                         else {    if(notifications[index].title.toLowerCase()=="like"||notifications[index].title.toLowerCase()=="comment")
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>  productdetails(p: notifications[index].link.toLowerCase()),
                              ));
                              else{
                                if(notifications[index].title.toLowerCase()=="command"){
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>  commanddetail(c: notifications[index].link.toLowerCase())),
                                  );
                                }
                                else{
                           showDialog(
               context: context,
  builder: (BuildContext context) {
    return      AlertDialog(
      content: Container(
      width: screenWidth*0.45,
        child: userscren(user: notifications[index].link)),
     
    );});
                                }
                              }}
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(Radius.circular(10)),
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5), 
                                    spreadRadius: 2, 
                                    blurRadius: 5, 
                                    offset: Offset(0, 3), 
                                  ),
                                ],
                              ),


                              child: Padding(
                                padding:  EdgeInsets.all(marginValue*0.5),
                                child: Container(
                                  child:                                   Row(
                                    mainAxisAlignment: MainAxisAlignment.start
                                    ,

                                    children: [
                                      Stack(
                                        alignment: Alignment.bottomRight,
                                        children: [
                                          // User Profile Picture
                                          ClipOval(
                                            child: Container(
                                              child: notifications[index].usernotif.picture.endsWith(".svg+xml") ?
                                              SvgPicture.network(
                                                width: screenWidth * 0.05,
                                                                                                height: screenWidth * 0.05,

                                                 url + "/getimage/" + notifications[index].usernotif.picture,
                                              ) :
                                              Image.network(
                                                width: screenWidth * 0.05,
                                                                                                height: screenWidth * 0.05,

                                                url + "/getimage/" + notifications[index].usernotif.picture,
                                              ),
                                            ),
                                          ),

                                          ClipOval(
                                            child: Container(
                                              width: fontSize*0.7,
                                              height: fontSize*0.7,
                                              color: notifications[index].title.toLowerCase() == "blocked" ?
                                             Colors.red :
                                              notifications[index].title.toLowerCase() == "active" ?
                                              Colors.green :
                                              notifications[index].title.toLowerCase() == "command" ?
                                              Colors.green :
Colors.blueAccent,                                              child: Padding(
                                                padding: EdgeInsets.all(4.0),
                                                child: Icon( notifications[index].title.toLowerCase() == "active"?Icons.arrow_upward: notifications[index].title.toLowerCase() == "order"?Icons.add_card_outlined:Icons.block,color: Colors.white,size: fontSize*0.5,),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Padding(
                                        padding:  EdgeInsets.all(marginValue*0.5),
                                        child: Container(
                                           
                                            child: Text(notifications[index].usernotif.firstname +" "+notifications[index].message,style: TextStyle(fontSize: fontSize*0.4,color: Colors.black),)),
                                      ),
                                    ],
                                  ),

                                )
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ],
            )
            ,
          ),
        ),




      ],
    );

  }
}
