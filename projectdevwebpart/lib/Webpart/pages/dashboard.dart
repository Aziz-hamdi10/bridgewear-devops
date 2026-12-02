import 'package:projectdevwebpart/Webpart/pages/usersscreen.dart';
import 'package:projectdevwebpart/Webpart/widgets/brandscreen.dart';
import 'package:projectdevwebpart/Webpart/widgets/categoriescreen.dart';
import 'package:projectdevwebpart/Webpart/widgets/colorsscreen.dart';
import 'package:projectdevwebpart/Webpart/widgets/sizescreen.dart';
import 'package:projectdevwebpart/controlleur/brandcontrolleur.dart';
import 'package:projectdevwebpart/controlleur/colorcontrolleur.dart';
import 'package:projectdevwebpart/controlleur/sizecontrolleur.dart';
import 'package:projectdevwebpart/controlleur/usercontrolleur.dart';
import 'package:projectdevwebpart/models/user.dart';
import 'package:projectdevwebpart/Webpart/pages/Seeting.dart';
import 'package:projectdevwebpart/services/data.dart';

import 'package:flutter/material.dart';
import 'package:projectdevwebpart/Webpart/components/charts.dart';
import 'package:projectdevwebpart/Webpart/components/status_list.dart';
import 'package:projectdevwebpart/Webpart/constaints.dart';
import 'package:projectdevwebpart/Webpart/layout/main_layout.dart';
import '../components/order_table.dart';

import 'package:provider/provider.dart';



class Dashboard extends StatefulWidget {
  final String iduser;
  final String token;
  Dashboard({Key? key, required this.iduser,required this.token}) : super(key: key);

  @override
  _DashboardState createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {

  List<User>listdelievry=[];
    List<User>listmoderateur=[];
  List<User>listclients=[];
  int loading=0;
  String index="Dashboard";
getindex(){
  if(context.read<DataService>().user!=null)
  if( context.read<DataService>().user!.role.toLowerCase()=="moderator"){
    setState(() {
      index="Customers";

    });
       }
}
getdata()async{
  await  getuserbytoken(widget.token!, (p0) => {
       context.read<DataService>().user=p0,
       
     
    }).then((value) => {
      getindex()
    });
}
   @override
  void initState() {
    super.initState();
   getdata();
    getcolors( (list) =>{

      context.read<DataService>().listcolors=list
    });

        getsizes2( (list) =>{

       context.read<DataService>().listsize2=list
    });
       getsizes( (list) =>{

       context.read<DataService>().listsize=list
    });
    getUsersByToken(widget.iduser, (p0) =>{
      listdelievry=p0
    });
    getusers(widget.iduser, (p0) => {
listclients=p0
    });
    getmoderateurs(widget.iduser, (p0) =>{
listmoderateur=p0
    });
  }
  

  @override
  Widget build(BuildContext context) {
 
    return MainLayout(
      fn: (newindex){
setState(() {
  index=newindex;
});
      },
      index: index,

      iduser: widget.iduser,
child: index == "Dashboard" 
    ? DashboardWidgets() 
    : index.toLowerCase() == "brands" 
        ? brandscreen():index.toLowerCase() == "settings"?Seetingbody():index.toLowerCase() == "delievry"?livreurwidget( listuser: listdelievry,role: "delievry",):index.toLowerCase() == "moderators"?modwidget( listuser: listmoderateur,role: "Moderator",):index.toLowerCase() == "colors"?ColorsScreen():index.toLowerCase() == "category"?categoriescreen():index.toLowerCase() == "sizes"?SizeScreen(): Clientwidget(listuser: listclients,role: "Customer"),    );
  }
}
class DashboardWidgets extends StatefulWidget {
  
  DashboardWidgets({Key? key}) : super(key: key);

  @override
  _DashboardWidgetsState createState() => _DashboardWidgetsState();
}

class _DashboardWidgetsState extends State<DashboardWidgets> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StatusList(),
          
        SizedBox(
          height: componentPadding,
        ),
      ],
    );
  }
}
