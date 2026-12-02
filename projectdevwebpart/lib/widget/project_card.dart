import 'package:projectdevwebpart/Webpart/constaints.dart';
import 'package:projectdevwebpart/Webpart/widgets/brandscreen.dart';
import 'package:projectdevwebpart/Webpart/widgets/categoriescreen.dart';
import 'package:projectdevwebpart/Webpart/widgets/colorsscreen.dart';
import 'package:projectdevwebpart/Webpart/widgets/sizescreen.dart';
import 'package:projectdevwebpart/config.dart';
import 'package:projectdevwebpart/controlleur/brandcontrolleur.dart';
import 'package:projectdevwebpart/controlleur/categoriecontroller.dart';
import 'package:projectdevwebpart/controlleur/colorcontrolleur.dart';
import 'package:projectdevwebpart/controlleur/promotioncontrolleur.dart';
import 'package:projectdevwebpart/controlleur/sizecontrolleur.dart';
import 'package:projectdevwebpart/models/brand.dart';
import 'package:projectdevwebpart/models/categorie.dart';
import 'package:projectdevwebpart/models/color.dart';
import 'package:projectdevwebpart/models/promotion.dart';
import 'package:projectdevwebpart/models/size.dart';
import 'package:projectdevwebpart/models/user.dart';
import 'package:projectdevwebpart/services/data.dart';
import 'package:projectdevwebpart/widget/CustomConfirmation.dart';
import 'package:projectdevwebpart/widget/CustomErormsg.dart';
import 'package:projectdevwebpart/widget/tableau.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProjectCardData {
  final double percent;
  final ImageProvider projectImage;
  final String projectName;
  final DateTime releaseTime;

  const ProjectCardData({
    required this.projectImage,
    required this.projectName,
    required this.releaseTime,
    required this.percent,
  });
}

class brandcard extends StatefulWidget {
  final Function change;
    final Function delete;

  final brand data;

  const brandcard({
    required this.change,
    required this.data,
    required  this.delete,
    Key? key,
  }) : super(key: key);

  @override
  _BrandCardState createState() => _BrandCardState();
}

class _BrandCardState extends State<brandcard> {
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

    if (!_isDesktop) {
      fontSize = MediaQuery.of(context).size.shortestSide * 0.06;
    }
    double marginValue = MediaQuery.of(context).size.width * 0.02;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _ProgressIndicator(
          center: _ProfilImage(image: widget.data.image),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.topLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TitleText(widget.data.title),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const _SubtitleText("Release time : "),
                    _ReleaseTimeText(widget.data.datedadd)
                  ],
                )
              ],
            ),
          ),
        ),
        InkWell(
          onTap: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return Dialog(
                  child: Material(
                    child: addbrandwidget(
                      br: widget.data,
                      change: (br) {
                        widget.change(br);
                      },
                    ),
                  ),
                );
              },
            );
          },
          child: Icon(Icons.change_circle, color: Colors.grey, size: fontSize),
        ),
        InkWell(
          onTap: () {
     customconfimation(context, 'Confirmation', 'Are you sure you want to delete '+widget.data.title+'?', () {
                Navigator.pop(context);

        deletbrand((msg, Color,icon) => {
                widget.delete(),

                ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                  backgroundColor: Color,
                  content: Customerrormsg(icon: icon,
                    message: msg,bgcolor: Color,)
              ))
            }, widget.data.id);

      });
           
          },
          child: Icon(Icons.delete, color: Colors.red, size: fontSize),
        )
      ],
    );
  }
}

class categoryCard extends StatefulWidget {
  final Function change;
    final Function delete;

  final categorie data;

  const categoryCard({
    required this.change,
    required this.data,
    required  this.delete,
    Key? key,
  }) : super(key: key);

  @override
  _categoryCardState createState() => _categoryCardState();
}

class _categoryCardState extends State<categoryCard> {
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

    if (!_isDesktop) {
      fontSize = MediaQuery.of(context).size.shortestSide * 0.06;
    }
    double marginValue = MediaQuery.of(context).size.width * 0.02;

    return InkWell(
       onTap: (){
         showDialog(
  context: context,
  builder: (BuildContext context) {
    return AlertDialog(
      title: Text("Promotion",style: TextStyle(fontSize: fontSize*0.7,fontWeight: FontWeight.bold),),
      content: PromotionCard(data: widget.data,delete: (){

      },change: (){
        
      }),
     
    );
  },
);
       },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _ProgressIndicator(
            center: _ProfilImage(image: widget.data.image),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.topLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _TitleText(widget.data.name),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const _SubtitleText("Release time : "),
                      _ReleaseTimeText(widget.data.dateadd)
                    ],
                  )
                ],
              ),
            ),
          ),
          InkWell(
            onTap: () {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return Dialog(
                    child: Material(
                      child: addcategoriewidget(
                        cr: widget.data,
                        change: (cat) {
                          widget.change(cat);
                        },
                      ),
                    ),
                  );
                },
              );
            },
            child: Icon(Icons.change_circle, color: Colors.grey, size: fontSize),
          ),
          InkWell(
            onTap: () {
       customconfimation(context, 'Confirmation', 'Are you sure you want to delete '+widget.data.name+'?', () {
                  Navigator.pop(context);
    
          deletecategory((msg, Color,icon) => {
                  widget.delete(),
    
                  ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    backgroundColor: Color,
                    content: Customerrormsg(icon: icon,
                      message: msg,bgcolor: Color,)
                ))
              }, widget.data.id);
    
        });
             
            },
            child: Icon(Icons.delete, color: Colors.red, size: fontSize),
          )
        ],
      ),
    );
  }
}



class PromotionCard extends StatefulWidget {
  final Function change;
    final Function delete;

  final categorie data;

  const PromotionCard({
    required this.change,
    required this.data,
    required  this.delete,
    Key? key,
  }) : super(key: key);

  @override
  _PromotionCardtate createState() => _PromotionCardtate();
}

class _PromotionCardtate extends State<PromotionCard> {
  List<promotion>listfiltred=[];
  getdata(Function fn)async{
    await getpromotion((p0) => {
      
      fn(p0)
    },widget.data.id);
  }
  @override
  void initState() {
    super.initState();
    getdata((p0){
setState(() {
              listfiltred=p0;

      }); 
    }
      
    );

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

    if (!_isDesktop) {
      fontSize = MediaQuery.of(context).size.shortestSide * 0.06;
    }
    double marginValue = MediaQuery.of(context).size.width * 0.02;

    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _ProgressIndicator(
              center: _ProfilImage(image: widget.data.image),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.topLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _TitleText(widget.data.name),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const _SubtitleText("Release time : "),
                        _ReleaseTimeText(widget.data.dateadd)
                      ],
                    )
                  ],
                ),
              ),
            ),
            InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return Dialog(
                      child: Material(
                        child: addcategoriewidget(
                          cr: widget.data,
                          change: () {
                            widget.change();
                          },
                        ),
                      ),
                    );
                  },
                );
              },
              child: Icon(Icons.change_circle, color: Colors.grey, size: fontSize),
            ),
            InkWell(
              onTap: () {
         customconfimation(context, 'Confirmation', 'Are you sure you want to delete '+widget.data.name+'?', () {
                    Navigator.pop(context);

            deletecategory((msg, Color,icon) => {
                    widget.delete(),

                    ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      backgroundColor: Color,
                      content: Customerrormsg(icon: icon,
                        message: msg,bgcolor: Color,)
                  ))
                }, widget.data.id);

          });
               
              },
              child: Icon(Icons.delete, color: Colors.red, size: fontSize),
            )
          ],
        ),
         SizedBox(height: screenHeight*0.005,),
         SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: DataTable(
                  headingRowColor: MaterialStateProperty.resolveWith(
                      (states) => Colors.grey.shade200),
                      columnSpacing: 30, 
                  dataRowHeight: 40, 
                  headingRowHeight: 50,
                  columns: [
                    DataColumn(label: Text("Promotion")),
                    DataColumn(label: Text("Date Start")),
                    DataColumn(label: Text("Date End")),
          
                    DataColumn(label: Text("state")),
                                        DataColumn(label: Text("percentage")),

                                        DataColumn(label: InkWell(
                                          onTap: (){
         showDialog(
          
  context: context,
  builder: (BuildContext context) {
    return Dialog(
      
      child: Material(
        
        child: addpromowidget(iddepartement: widget.data.id,changed:(u){
          setState(() {
            
            listfiltred.add(u);
          });
         
        } ),
      ),
    );
  },
);
                                          },
                                          child: Icon(Icons.add))),


                  ],
                  rows: List<DataRow>.generate(
                    listfiltred.length,
                    (index) => DataRow(
                      cells: [
                                                DataCell(Text(listfiltred[index].title)),

                     DataCell(Text(listfiltred[index].datestart.toString())),
                        DataCell(Text(listfiltred[index].dateend.toString())),
DataCell(        Expanded(
                          child: Container(
                           
                                child: Padding(
                                  padding:  EdgeInsets.all(10),
                                  child: Row(
                                        children: [
                                          Icon(Icons.circle, color: getcolor(listfiltred[index].etat)),
                                          SizedBox(width: screenWidth * 0.005),
                                          FittedBox(
                                            fit: BoxFit.scaleDown,
                                            child: Text(
                                              listfiltred[index].etat,
                                              style: TextStyle(color: getcolor(listfiltred[index].etat)),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                ),
                                 
                              ),
                        ),
                       ),                        
                                                                      DataCell(Text(listfiltred[index].percentage.toString()+" %",style: TextStyle(fontWeight: FontWeight.bold),)),

 DataCell(Row(
                                                  children: [
                                                    InkWell(child: Icon(Icons.delete,color: Colors.red,),
                                                    onTap: (){
                                                   
                            customconfimation(context, 'Delete Promotion ?', 'Are you sure you want to delete this Promotion?', () {
                           
                              deletepromotion((msg, Color,icon) => {
                                Navigator.pop(context),
                                setState(() {
                                                  listfiltred.remove(listfiltred[index]);

                                })

            
            }, listfiltred[index].id);
                                      }
                                       );
                   
                  
                                                    },
                                                    ),
                                                    if(listfiltred[index].etat.toLowerCase()!="active")
                                                    InkWell(
                                                        onTap: (){

  showDialog(
          
  context: context,
  builder: (BuildContext context) {
    return Dialog(
      
      child: Material(
        
        child: addpromowidget(p:listfiltred[index],iddepartement: widget.data.id,changed:(u){
          setState(() {
            
            listfiltred[index]=u;
          });
         
        } ),
      ),
    );
  },
);
                                                          
                                                        
                                                      },
                                                      child: Icon(Icons.arrow_upward,color: Colors.green,)),
                                               
   if(listfiltred[index].etat.toLowerCase()!="notactive")

                                                    InkWell(
                                                      onTap: (){
                                                           customconfimation(context, 'disable Promotion ?', 'Are you sure you want to disable this Promotion?', () {
                                                              promotion p =promotion(iddepartement: listfiltred[index].iddepartement,id:  listfiltred[index].id, etat:  (DateTime.now().isBefore(DateTime.now())&&DateTime.now().isAfter(DateTime.now()))?"active":"notactive", title:  listfiltred[index].title, datestart: DateTime.now(), dateend:DateTime.now(), percentage: listfiltred[index].percentage );
                modifpromo(p, (p0, p1) =>{
                          setState(() {
                                   listfiltred[index]=p;
                          })
                 });
                  Navigator.pop(context);
                                                      });

                                                           },

                                                    
                                                      child: Icon(Icons.arrow_circle_down_outlined,color: Colors.grey,)),

                                                  ],
                                                )),

                 ],
                    ),
                  ),
                ),
              ),
            ),
      
      
      ],
    );
  }
}


class Colorcard extends StatefulWidget {
  final Function change;
    final Function delete;

  final color data;

  const Colorcard({
    required this.change,
    required this.data,
    required  this.delete,
    Key? key,
  }) : super(key: key);

  @override
  _colorcardstate createState() => _colorcardstate();
}

class _colorcardstate extends State<Colorcard> {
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

    if (!_isDesktop) {
      fontSize = MediaQuery.of(context).size.shortestSide * 0.06;
    }
    double marginValue = MediaQuery.of(context).size.width * 0.02;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
       Container(
            decoration: BoxDecoration(

                shape: BoxShape.circle,
                color: Colors.grey.withOpacity(0.3),
            ),
            child: CircleAvatar(
              radius: screenWidth*0.05,
              backgroundColor: this.widget.data.coleur,

            ),
          ),
        const SizedBox(width: 10),
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.topLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TitleText(widget.data.name),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const _SubtitleText("Release time : "),
                    _ReleaseTimeText(widget.data!.dateadd)
                  ],
                )
              ],
            ),
          ),
        ),
        InkWell(
          onTap: () {
                   showDialog(
  context: context,
  builder: (BuildContext context) {
    return Dialog(
      child: Material(
        child: Container(
          height: screenHeight,
          width: screenWidth,
          child: addcolorwidget(changed:(cl){
            setState(() {
                          widget.change(cl);
            });

           
          } ,cl: widget.data),
        ),
      ),
    );
  },
);
          },
          child: Icon(Icons.change_circle, color: Colors.grey, size: fontSize),
        ),
        InkWell(
          onTap: () {
     customconfimation(context, 'Confirmation', 'Are you sure you want to delete '+widget.data.name+'?', () {
                Navigator.pop(context);

        deletecolor((msg, Color,icon) => {
                widget.delete(),

                ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                  backgroundColor: Color,
                  content: Customerrormsg(icon: icon,
                    message: msg,bgcolor: Color,)
              ))
            }, widget.data.id);

      });
           
          },
          child: Icon(Icons.delete, color: Colors.red, size: fontSize),
        )
      ],
    );
  }
}


class Sizecard extends StatefulWidget {
  final Function change;
    final Function delete;

  final size data;

  const Sizecard({
    required this.change,
    required this.data,
    required  this.delete,
    Key? key,
  }) : super(key: key);

  @override
  _Sizecardstate createState() => _Sizecardstate();
}

class _Sizecardstate extends State<Sizecard> {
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

    if (!_isDesktop) {
      fontSize = MediaQuery.of(context).size.shortestSide * 0.06;
    }
    double marginValue = MediaQuery.of(context).size.width * 0.02;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
                              decoration: BoxDecoration(

                                  shape: BoxShape.circle,
                                  color: Colors.grey.withOpacity(0.3),
                              ),
                              child: CircleAvatar(
                                radius: screenWidth*0.05,
                                backgroundColor: Colors.transparent,
                                child: FittedBox(
                          fit: BoxFit.scaleDown,
                              
                                  child: Padding(
                                    padding: const EdgeInsets.all(5.0),
                                    child: Text(widget.data.name.toUpperCase(),textAlign: TextAlign.center,style: TextStyle(color: Colors.black,fontSize: fontSize,fontWeight: FontWeight.bold),),
                                  )),

                              ),
                            ),
    const SizedBox(width: 10),
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.topLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TitleText(widget.data.name),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const _SubtitleText("Release time : "),
                    _ReleaseTimeText(widget.data.dateadd)
                  ],
                )
              ],
            ),
          ),
        ),
    
        InkWell(
          onTap: () {
     customconfimation(context, 'Confirmation', 'Are you sure you want to delete '+widget.data.name+'?', () {
                Navigator.pop(context);
                  deletesize((msg, Color,icon) => {
                widget.delete(),

                ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                  backgroundColor: Color,
                  content: Customerrormsg(icon: icon,
                    message: msg,bgcolor: Color,)
              ))
            }, widget.data.id);

  

      });
           
          },
          child: Icon(Icons.delete, color: Colors.red, size: fontSize),
        )
      ],
    );
  }
}

class _ProgressIndicator extends StatelessWidget {
  const _ProgressIndicator({
    required this.center,
    Key? key,
  }) : super(key: key);

  final Widget center;

  @override
  Widget build(BuildContext context) {
      MediaQueryData mediaQueryData = MediaQuery.of(context);
    double screenWidth = mediaQueryData.size.width;
    double screenHeight = mediaQueryData.size.height;
        final Size _size = MediaQuery.of(context).size;
    final bool _isDesktop = _size.width >= 600;
    if(screenHeight<screenWidth){
           screenWidth = mediaQueryData.size.height;
     screenHeight = mediaQueryData.size.width;

    }
    double fontSize = MediaQuery.of(context).size.shortestSide * 0.05;
    double marginValue = MediaQuery.of(context).size.width * 0.02;
     
  
    return CircularPercentIndicator(
      radius: screenWidth*0.1,
      lineWidth: 2.0,
      center: center,
      circularStrokeCap: CircularStrokeCap.round,
      backgroundColor: Colors.blueGrey,
      progressColor: Colors.grey,
    );
  }
}

class _ProfilImage extends StatelessWidget {
  const _ProfilImage({required this.image, Key? key}) : super(key: key);

  final String image;

  @override
  Widget build(BuildContext context) {
    return ClipOval(

                            child:
                            image.toLowerCase().endsWith('.svg+xml')?
                            SvgPicture.network(
                              url + "/getimage/" +image,
                              // Placeholder widget while loading, if needed
                              placeholderBuilder: (BuildContext context) => CircularProgressIndicator(),

                            ):
                            Image.network(
                              url+"/getimage/"+image, // Assuming you want to display the first image

                            ),
                          );
                       
  }
}

class _TitleText extends StatelessWidget {
  const _TitleText(this.data, {Key? key}) : super(key: key);

  final String data;

  @override
  Widget build(BuildContext context) {
    return Text(
      data,
      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: Colors.black,
        letterSpacing: 0.8,
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}

class _SubtitleText extends StatelessWidget {
  const _SubtitleText(this.data, {Key? key}) : super(key: key);

  final String data;
  @override
  Widget build(BuildContext context) {
    return Text(
      data,
      style: TextStyle(fontSize: 11, color:Colors.black),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}

class _ReleaseTimeText extends StatelessWidget {
  const _ReleaseTimeText(this.date, {Key? key}) : super(key: key);

  final DateTime date;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2.5),
      child: Text(
        DateFormat.yMMMd().format(date),
        style: const TextStyle(fontSize: 9, color: Colors.white),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
class addpromowidget extends StatefulWidget {
  final String iddepartement;
  final Function changed;
  final promotion? p ;
  const addpromowidget({
     required this.changed,
     this.p,
    required this.iddepartement,
    Key? key,
 
  }) : super(key: key);

  @override
  _addpromowidgetstate createState() => _addpromowidgetstate();
}

class _addpromowidgetstate extends State<addpromowidget> {
  @override
  void initState() {
    super.initState();
    if(widget.p!=null){

    _nameinputcontroller.text=widget.p!.title;
    datestart.text=DateTime.now().toString().split(" ")[0];
    dateend.text=widget.p!.dateend.toString();
    _percentcontrolleur.text=widget.p!.percentage.toString();

    }
   
  }
  String texterror="";
      TextEditingController name=TextEditingController();
            TextEditingController datestart=TextEditingController();

            TextEditingController dateend=TextEditingController();

    TextEditingController _nameinputcontroller = TextEditingController();
    TextEditingController _percentcontrolleur = TextEditingController();

     String _isnamevalid="";
  DateTime? _selectedDate;
  
Future<void> _selectDate(TextEditingController txt) async {
     DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _selectedDate)
      setState(() {
        txt.text = picked.toString().split(" ")[0];
                updateVerificationdatestart(txt.text);

      });
  }
  String? errmsg;
    String? errdates;
  String? errdatef;
  String? errpers;

 void updateVerification(String value) async {
      if ( value.isEmpty) {
        setState(() {
              errmsg= 'Name is required';

        });
  } else {
setState(() {
              errmsg= null;

        });
        if(widget.p!=null)
 {   if(widget.p!.title!=_nameinputcontroller.text)
    {
       bool result = await checkpromoAvailability(value);
    setState(() {
      if(result==false){
        errmsg="Name Used";
      }else{
        errmsg=null;
      }
    });
    }}
    else{
      bool result = await checkpromoAvailability(value);
    setState(() {
      if(result==false){
        errmsg="Name Used";
      }else{
        errmsg=null;
      }
    });
    }

      
     
 
  
  }

  
  }

 void updateVerificationdatestart(String value) async {
      if ( value.isEmpty) {
        setState(() {
              errdates= 'Date is required';

        });
  } else {
setState(() {
              errdates= null;

        });
        if(widget.p!=null)
 {   if(DateTime.now().isAfter(DateTime.parse(dateend.text)))
    {
    setState(() {
              errdates= "Date End need to more than Date Start";

        });
    
    }
    }
    else{
if(DateTime.now().isAfter(DateTime.parse(value)))
    {
    setState(() {
              errdates= "Date End need to more than Date Start";

        });
    
    }
  
    }

 
 }

  
  }
 void updateVerificationpers(final value) async {
      if ( value.isEmpty) {
        setState(() {
              errpers= 'percentage is required';

        });
  } else {
setState(() {
              errpers= null;

        });
      
int? numericValue = int.tryParse(value);

if (numericValue == null || (numericValue < 1 && numericValue > 100)) {
   {
    setState(() {
              errpers= "Percentage need to be Number between 1--100";

        });
    
    }
  
    }

 
 

  
  }
  }


  @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQueryData = MediaQuery.of(context);
    double screenWidth = mediaQueryData.size.width;
    double screenHeight = mediaQueryData.size.height;
    double fontSize = MediaQuery.of(context).size.shortestSide * 0.05;
    double marginValue = MediaQuery.of(context).size.width * 0.02;
  if(screenWidth>screenHeight){
           screenWidth = mediaQueryData.size.height;
       screenHeight = mediaQueryData.size.width;
      }
        final Size _size = MediaQuery.of(context).size;

        final bool _isDesktop = _size.width >= screenLg;

    return  Padding(
      padding:  EdgeInsets.all(0),
      child: Container(
        height: screenHeight*0.4,
        width: screenWidth*0.7,

            child:Column(
  mainAxisAlignment: MainAxisAlignment.start,
  crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
                                      padding:  EdgeInsets.all(marginValue),
child: Text(widget.p==null?"Add Promotion":"Active Promotion",style: TextStyle(
  fontWeight: FontWeight.bold,
  fontSize: fontSize
),), 
        
        ),
                Padding(
                            padding:  EdgeInsets.all(10.0),
                  child: TextField(
                    
                    controller: _nameinputcontroller,
                    
                    decoration: InputDecoration(
                      labelText: "Promotion Name",
                      filled: true,
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide.none
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.blue,
                        
                        )
                      ),
                      errorText: errmsg
                      
                    ),
                    
                    onChanged: (value){
                      updateVerification(value);
                    },
                  ),
                ),
                     Padding(
                            padding:  EdgeInsets.all(10.0),
                  child: TextField(
                    onChanged: (value){
                      updateVerificationpers(value);

                    },
                    controller: _percentcontrolleur,
                    decoration: InputDecoration(
                      labelText: "Promotion Percend %",
                      filled: true,
                      errorText: errpers,
                      prefixIcon: Icon(Icons.money),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide.none
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.blue,
                        
                        )
                      ),
                      
                    ),
                    onTap: (){
                    },
                  ),
                ),
           
        Padding(
          padding:  EdgeInsets.all(10.0),
          child: Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              
              children: [
                Expanded(
                  child: TextField(
                    controller: datestart,
                    onChanged: (value){
                      updateVerificationdatestart(value);
                    },
                    onEditingComplete: (){
                                            updateVerificationdatestart(datestart.text);

                    },
                    decoration: InputDecoration(
                      labelText: "Start Date",
                      errorText: errdates,
                      enabled: widget.p!=null?false:true,
                      filled: true,
                      prefixIcon: Icon(Icons.calendar_today),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide.none
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.blue,
                        
                        )
                      ),
                      
                    ),
                    readOnly: true,
                    onTap: (){
                      _selectDate(datestart);
                    },
                  ),
                ),
                SizedBox(width: screenWidth*0.05,),
                 Expanded(
                      

                   child: TextField(
                    controller: dateend,
                      onChanged: (value){
                      updateVerificationdatestart(value);
                    },
                    decoration: InputDecoration(
                      labelText: "End Date",
                                            errorText: errdates,
                      filled: true,
                      prefixIcon: Icon(Icons.calendar_today),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide.none
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.blue,
                         
                        )
                      ),
                      
                    ),
                    readOnly: true,
                    onTap: (){
                      _selectDate(dateend);
                    },
                               ),
                 ),
                 
              ],
            ),
          ),
        ),
       SizedBox(height: 20),
          
                      Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Close',style: TextStyle(color: Colors.red,fontSize: fontSize*0.5),),
            ),
              TextButton(
          onPressed: () {
            updateVerificationdatestart(datestart.text);
                        updateVerification(_nameinputcontroller.text);
                        updateVerificationpers(_percentcontrolleur.text);

        if(errdates==null&&errmsg==null&&errpers==null){
if(widget.p==null){

      customconfimation(context, 'Confirmation', 'Are you sure you want to add this Promotion ?', () {
        promotion p =promotion(iddepartement:widget.iddepartement,id: "id", etat:  (DateTime.parse(datestart.text).isBefore(DateTime.now())&&DateTime.parse(dateend.text).isAfter(DateTime.now()))?"active":"notactive", title: _nameinputcontroller.text, datestart: DateTime.parse(datestart.text), dateend: DateTime.parse(dateend.text), percentage:double.parse(_percentcontrolleur.text) );
                 addpromo(p, (p0, p1,p3) =>{
                                   widget.changed(p3)

                 });
                  Navigator.pop(context);
                                    Navigator.pop(context);

                  });
}
else{
    customconfimation(context, 'Confirmation', 'Are you sure you want to active this Promotion ?', () {
        promotion p =promotion(iddepartement:widget.iddepartement,id: widget.p!.id, etat:  (DateTime.parse(datestart.text).isBefore(DateTime.now())&&DateTime.parse(dateend.text).isAfter(DateTime.now()))?"active":"notactive", title: _nameinputcontroller.text, datestart: DateTime.parse(datestart.text), dateend: DateTime.parse(dateend.text), percentage:double.parse(_percentcontrolleur.text) );
                modifpromo(p, (p0, p1) =>{
                                   widget.changed(p)

                 });
                  Navigator.pop(context);
                                    Navigator.pop(context);

                  });
}
     }
       },
          child: Text(widget.p!=null?'Modif':'Add',style: TextStyle(fontSize: fontSize*0.5),),
        ),
          ],
        ),
                         
               
      ],
    )

      
      
          ),
    )
      ;
  }
    Color hexToColor(String hexColor) {
    return Color(int.parse(hexColor.substring(1, 7), radix: 16) + 0xFF000000);
  }

  String colorToHex(Color color) {
    return '#${color.value.toRadixString(16).substring(2)}';
  }

  bool isValidHexColor(String hexColor) {
    if (hexColor.isEmpty || hexColor.length != 7 || !hexColor.startsWith('#')) {
      return false;
    }
    try {
      Color(int.parse(hexColor.substring(1, 7), radix: 16) + 0xFF000000);
      return true;
    } catch (e) {
      return false;
    }
  }

}

