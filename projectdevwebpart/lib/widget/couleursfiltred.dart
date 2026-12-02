import 'package:projectdevwebpart/models/color.dart';
import 'package:projectdevwebpart/services/data.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Colorsfiltred extends StatefulWidget {
  final List<color>listcouleursfiltred;

  const Colorsfiltred({Key? key,required this.listcouleursfiltred}) : super(key: key);

  @override
  State<Colorsfiltred> createState() => _CustomcolorsState();
}

class _CustomcolorsState extends State<Colorsfiltred> {
  @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQueryData = MediaQuery.of(context);
    double screenWidth = mediaQueryData.size.width;
    double screenHeight = mediaQueryData.size.height;
    double fontSize = MediaQuery.of(context).size.shortestSide * 0.05;
    double marginValue = MediaQuery.of(context).size.width * 0.02;
    return Column(
      children: [
        Padding(
            padding:  EdgeInsets.all(marginValue),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Colors",
                      style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold),
                    ),

                    if(this.widget.listcouleursfiltred.isNotEmpty)
                      Container(

                        child: Padding(
                          padding: EdgeInsets.all(marginValue),
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                this.widget.listcouleursfiltred.clear();

                              });
                            },
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "All Delete",
                                  style: TextStyle(decoration: TextDecoration.underline,fontSize: fontSize * 0.6, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: screenWidth * 0.01),
                                Icon(Icons.delete,color: Colors.red,size: fontSize,)
                              ],
                            ),
                          ),
                        ),
                      )
                  ],
                ),
                Wrap(
                  runSpacing: marginValue, // Set the runSpacing property to define the spacing between lines
                  children: List.generate(this.widget.listcouleursfiltred.length, (index) {
                    return Padding(
                      padding: EdgeInsets.all(marginValue),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.blueAccent.withOpacity(0.5),
                          border: Border.all(color: Colors.black.withOpacity(0.5)),
                          borderRadius: BorderRadius.all(Radius.circular(50)),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(marginValue),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                this.widget.listcouleursfiltred[index].name,
                                style: TextStyle(fontSize: fontSize * 0.6, fontWeight: FontWeight.bold),
                              ),
                              SizedBox(width: screenWidth * 0.01),
                              InkWell(
                                onTap: () {
                                  setState(() {
                                    this.widget.listcouleursfiltred.remove(this.widget.listcouleursfiltred[index]);
                                  });
                                },
                                child: Icon(Icons.cancel),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            )

        ),
        const SizedBox(
          height: 20,
        ),
        Column(
          children: [

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child:Row(
                children: [
                  SizedBox(width: screenHeight*0.025,),

                  Wrap(
                    spacing:screenWidth*0.02,
                    children:
                    List.generate(context.read<DataService>().listcolors.length, (index) {
                      List<color> listcolors=    context.read<DataService>().listcolors;
                      bool exist=this.widget.listcouleursfiltred.contains(listcolors[index]);
                      return colorcontainer(c: listcolors[index], change:(){
                        if(!this.widget.listcouleursfiltred.contains(listcolors[index]))
                          setState(() {
                            this.widget.listcouleursfiltred.add(listcolors[index]);
                            exist=true;

                          });
                        else{
                          setState(() {
                            this.widget.listcouleursfiltred.remove(listcolors[index]);
                            exist=false;
                          });

                        }
                      }, exist:exist);
                    })




                    ,
                  ),


                ],
              ),
            )


          ],
        )
      ],
    );
  }
}
class colorcontainer extends StatefulWidget {
  final color c;
  final Function change;
  final bool exist ;
  const colorcontainer({super.key,required this.c,required this.change,required this.exist});

  @override
  State<colorcontainer> createState() => _colorcontainerState();
}

class _colorcontainerState extends State<colorcontainer> {
  @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQueryData = MediaQuery.of(context);
    double screenWidth = mediaQueryData.size.width;
    double screenHeight = mediaQueryData.size.height;
    double fontSize = MediaQuery.of(context).size.shortestSide * 0.05;
    double marginValue = MediaQuery.of(context).size.width * 0.02;
    return Stack(
      alignment: Alignment.topRight,
      children: [
        InkWell(
          onTap: () {
            this.widget.change();

          },
          child: Container(
            decoration: BoxDecoration(

                shape: BoxShape.circle,
                color: Colors.grey.withOpacity(0.3),
                border: Border.all(color:this.widget.exist?Colors.blueAccent:Colors.transparent,width: screenWidth*0.005)
            ),
            child: CircleAvatar(
              radius: screenWidth*0.1,
              backgroundColor: this.widget.c.coleur,

            ),
          ),
        ),
        if(this.widget.exist)
          CircleAvatar(
            radius: fontSize * 0.5,
            backgroundColor: Colors.blueAccent,
            child: FittedBox(
              fit: BoxFit.scaleDown, // This ensures the icon fits within the CircleAvatar
              child: Icon(Icons.check, color: Colors.white),
            ),
          )

      ],
    );
  }
}
