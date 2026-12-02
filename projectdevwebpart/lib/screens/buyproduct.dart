

import 'package:projectdevwebpart/config.dart';
import 'package:projectdevwebpart/controlleur/commandcontrolleur.dart';
import 'package:projectdevwebpart/models/adress.dart';
import 'package:projectdevwebpart/models/commande.dart';
import 'package:projectdevwebpart/models/fraist.dart';
import 'package:projectdevwebpart/models/product.dart';
import 'package:projectdevwebpart/screens/DebitCardScreen.dart';
import 'package:projectdevwebpart/screens/buttons.dart';

import 'package:projectdevwebpart/services/data.dart';
import 'package:projectdevwebpart/widget/CustomErormsg.dart';
import 'package:projectdevwebpart/widget/changeadresswidget.dart';
import 'package:projectdevwebpart/widget/paymentmethod.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class buyproduct extends StatefulWidget {
  final Product prd;

  const buyproduct({super.key,required this.prd});
  @override
  State<buyproduct> createState() => _buyproductState();
}

class _buyproductState extends State<buyproduct> {
  TextEditingController codepromo=TextEditingController();
  int index=0;
  Address adr=Address(street: "street", city: "city", state: "state", postalCode: "postalCode");
  @override
  Widget build(BuildContext context) {
    // Set the color of the status bar
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      statusBarIconBrightness: Brightness.dark,
    ));
    MediaQueryData mediaQueryData = MediaQuery.of(context);
    double screenWidth = mediaQueryData.size.width;
    double screenHeight = mediaQueryData.size.height;
    double fontSize = MediaQuery.of(context).size.shortestSide * 0.05;
    double marginValue = MediaQuery.of(context).size.width * 0.02;
    List<commande> listcommande=context.read<DataService>().listcommandes;
    return Scaffold(
      appBar: AppBar(




        title: Text("Buying",style: TextStyle(color: Colors.black),),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon:  Icon(Icons.arrow_back_ios_sharp,color: Colors.black,

        )
          ,
          onPressed:  () {
            Navigator.pop(context);
          },),

      ),
      body: SafeArea(
          child:

          SingleChildScrollView(
            child: Center(
              child: Padding(
                  padding:  EdgeInsets.all(marginValue),
                  child:  Column(
                    children: [
                      Container(
                        height: screenHeight*0.15,
                        width: screenWidth*0.9,

                        decoration: BoxDecoration(
                          color: Colors.white,

                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5), // Change the shadow color as needed
                              spreadRadius: 5,
                              blurRadius: 7,
                              offset: Offset(0, 3), // Change the offset as needed
                            ),

                          ],
                        ),
                        child:Column(
                          children: [
                            Expanded(
                              child: Container(

                                child: Row(
                                  children: [
                                    Padding(
                                      padding:EdgeInsets.all(marginValue),
                                      child: Expanded(child:
                                      ClipRRect(  // Use ClipRRect to apply border radius to the image
                                        borderRadius: BorderRadius.all(Radius.circular(10)),
                                        child: Image.network(
                                          url+"/getimage/"+widget.prd.imgaenames[index], // Assuming you want to display the first image

                                        ),
                                      )),
                                    ),


                                    Flexible(
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            this.widget.prd.name + "  " + this.widget.prd.SeelingPrice.toStringAsFixed(1) + " DT",
                                            style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold),
                                          ),
                                          SizedBox(height: screenHeight * 0.01),
                                          Text(
                                            this.widget.prd.Brand.title + " - Size " + this.widget.prd.Size.name,
                                            style: TextStyle(fontSize: fontSize * 0.7, color: Colors.grey, fontWeight: FontWeight.w500),
                                          ),
                                          Text(
                                            "State : " + this.widget.prd.state,
                                            style: TextStyle(fontSize: fontSize * 0.7, color: Colors.grey, fontWeight: FontWeight.w500),
                                          ),
                                          Row(
                                            children: [
                                              Text(
                                                "Color : " + this.widget.prd.cl!.name,
                                                style: TextStyle(fontSize: fontSize * 0.7, color: Colors.grey, fontWeight: FontWeight.w500),
                                              ),
                                              SizedBox(width: screenWidth * 0.01),
                                              Icon(Icons.circle, size: fontSize * 0.9, color: this.widget.prd.cl?.coleur),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),


                                  ],
                                ),
                              ),
                            ),
                          ],
                        ) ,
                      ),
                      SizedBox(height: screenHeight*0.01,),
                      paymentmethod(price: this.widget.prd.SeelingPrice),
                      SizedBox(height: screenHeight*0.02,),

                      Container(
                        width: screenWidth*0.9,

                        decoration: BoxDecoration(
                          color: Colors.white,

                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5), // Change the shadow color as needed
                              spreadRadius: 5,
                              blurRadius: 7,
                              offset: Offset(0, 3),
                              // Change the offset as needed
                            ),

                          ],
                        ),
                        child: Padding(
                          padding:  EdgeInsets.all(marginValue),
                          child:   Column(

                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [

                              Row( mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("Home Adress" ,style: TextStyle(fontSize: fontSize*0.8,fontWeight: FontWeight.bold),),
                                  Container(

                                    child: Padding(
                                    padding:  EdgeInsets.all(marginValue),
                                    child: InkWell(
                                        onTap: () {

                                          showModalBottomSheet(
                                              context: context,
                                              builder: (context) =>
                                                  ChangeAddress(fn: (state,city,postalcode,street){
                                                    setState(() {
                                                      adr.state=state;
                                                     adr.city=city;
                                                  adr.postalCode=postalcode;
                                                adr.street=street;
                                                    });
                                                    Navigator.pop(context);


                                                  }))
                                          ;
                                        },
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                                          children: [
                                            Text("Change",style:
                                            TextStyle(fontWeight: FontWeight.w500,fontSize: fontSize*0.7,
                                                color:Colors.blueAccent,decoration: TextDecoration.underline),
                                            ),

                                            Icon(Icons.change_circle_outlined,color:Colors.blueAccent)
                                              ,

                                          ],
                                        )
                                    ),
                                  ),

                                  )],
                              ),

                              Text(adr.postalCode+" "+adr.street,style: TextStyle(fontSize: fontSize*0.6,color: Colors.grey,fontWeight: FontWeight.w500),),

                              Text(adr.state,style: TextStyle(fontSize: fontSize*0.6,color: Colors.grey,fontWeight: FontWeight.w500),),

                              Text(adr.city,style: TextStyle(fontSize: fontSize*0.6,color: Colors.grey,fontWeight: FontWeight.w500),),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                adr.isEqual(context.read<DataService>().adr)?
                                  Text("Default delivery adress" ,style: TextStyle(color: Colors.blueAccent,fontSize: fontSize*0.8,fontWeight: FontWeight.bold),)
                                  :
                          Text("Make it Default delivery adress ?" ,style: TextStyle(color: Colors.grey,fontSize: fontSize*0.8,fontWeight: FontWeight.bold),),
                                  adr.isEqual(context.read<DataService>().adr)?

              Icon(Icons.check_circle,color: Colors.blue,size: fontSize,):
                                  Icon(Icons.check_circle_outline,color: Colors.grey,size: fontSize,)
                                ],
                              ),


                            ],

                          ),
                        ),

                      ),
                      SizedBox(height: screenHeight*0.02,),
                      Container(
                        height: screenHeight*0.15,
                        width: screenWidth*0.9,

                        decoration: BoxDecoration(
                          color: Colors.white,

                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5), // Change the shadow color as needed
                              spreadRadius: 5,
                              blurRadius: 7,
                              offset: Offset(0, 3),
                              // Change the offset as needed
                            ),

                          ],
                        ),
                        child: Padding(
                          padding:  EdgeInsets.all(marginValue),
                          child:   Column(

                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [

                              Text("Promo Code" ,style: TextStyle(fontSize: fontSize*0.8,fontWeight: FontWeight.bold),),
                              TextField(
                                  controller: codepromo,
                                  textAlign: TextAlign.left,
                                  style: TextStyle(
                                    color: Colors.black.withOpacity(0.7),
                                    fontSize: fontSize * 0.7,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  decoration: InputDecoration(
                                      icon: Icon(Icons.qr_code,size: fontSize*1.2,color: Colors.black,),

                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(10)),
                                        borderSide: BorderSide(
                                            width: screenWidth * 0.0015,
                                            color: Colors.black.withOpacity(0.5)
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(10)),
                                        borderSide: BorderSide(
                                            width: screenWidth * 0.0015,
                                            color: Colors.blueAccent.withOpacity(0.5)
                                        ),
                                      )
                                      ,
                                      suffixIcon: Padding(
                                        padding:  EdgeInsets.all(marginValue),
                                        child: ElevatedButton(
                                          onPressed: () {

                                          },
                                          style: ButtonStyle(
                                            backgroundColor: MaterialStateProperty.all<Color>(codepromo.text.length==5? Colors.blueAccent:Colors.white),
                                            side: MaterialStateProperty.all<BorderSide>(
                                              BorderSide(color:codepromo.text.length==5?Colors.blueAccent: Colors.white, width: screenWidth*0.002),
                                            ),
                                          ),
                                          child: Text("Apply",style: TextStyle(
                                              fontSize: fontSize*0.7,color:codepromo.text.length==5?Colors.white: Colors.black.withOpacity(0.7)
                                          ),),

                                        ),
                                      )
                                  )


                              )
                            ],

                          ),
                        ),

                      ),

                      SizedBox(height: screenHeight*0.02,),

                      Container(
                        height: screenHeight*0.2,
                        width: screenWidth*0.9,

                        decoration: BoxDecoration(
                          color: Colors.white,

                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5), // Change the shadow color as needed
                              spreadRadius: 5,
                              blurRadius: 7,
                              offset: Offset(0, 3),
                              // Change the offset as needed
                            ),

                          ],
                        ),
                        child: Padding(
                          padding:  EdgeInsets.all(marginValue),
                          child:   Column(

                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [

                              Text("Price Details" ,style: TextStyle(fontSize: fontSize*0.8,fontWeight: FontWeight.bold),),
                              Divider(),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                                children: [
                                  Text("Price ",style: TextStyle(fontSize: fontSize*0.6,color: Colors.grey,fontWeight: FontWeight.w500),),
                                  Text(this.widget.prd.SeelingPrice.toStringAsFixed(3)+" DT",style: TextStyle(fontSize: fontSize*0.6,color: Colors.grey,fontWeight: FontWeight.w500),),
                                ],
                              ),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                                children: [
                                  Text("Discount",style: TextStyle(fontSize: fontSize*0.6,color: Colors.grey,fontWeight: FontWeight.w500),),
                                  Text("0 DT",style: TextStyle(fontSize: fontSize*0.6,color: Colors.grey,fontWeight: FontWeight.w500),),

                                ],
                              ),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                                children: [
                                  Text("Delievery Charge",style: TextStyle(fontSize: fontSize*0.6,color: Colors.grey,fontWeight: FontWeight.w500),),
                                  Text("8 DT",style: TextStyle(fontSize: fontSize*0.6,color: Colors.grey,fontWeight: FontWeight.w500),),
                                ],
                              ),
                              Divider(),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("Total ammount" ,style: TextStyle(color: Colors.blueAccent,fontSize: fontSize*0.8,fontWeight: FontWeight.bold),),
                                  Text(this.widget.prd.SeelingPrice.toStringAsFixed(3)+" DT" ,style: TextStyle(color: Colors.blueAccent,fontSize: fontSize*0.8,fontWeight: FontWeight.bold),),

                                ],
                              ),


                            ],

                          ),
                        ),

                      ),
                      button(onclick:(){
                        commande cmd=commande(cout: frais(value: 10, id: "id"),prixtotal: 0,datefinished: null,datetaked: null,idbuyer: context.read<DataService>().user!.id,id: "",datecancel: null, dateadd: DateTime.now(), datedelievry: null, dateconfirm: null, etat: "Waiting Confirmation", prd: this.widget.prd);
                        context.read<DataService>().listcommandes.add(cmd);
                        addcommand(cmd, (message,color) {
                          setState(() {
                            Navigator.popUntil(context, (route) => route.isFirst);
                            ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    backgroundColor: color,
                                    content:                               Customerrormsg(icon: Icons.check,message:message,bgcolor: color,)

                                ))
                            ;
                          });
                        });


                      }, color: Colors.blueAccent.withOpacity(0.7), width: screenWidth*0.4, label: "Buy it ", height: screenHeight*0.05)

                    ],
                  )
              ),
            ),
          )






      ),
    );

  }
}
