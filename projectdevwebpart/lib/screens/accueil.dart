import 'dart:convert';

import 'package:projectdevwebpart/Webpart/pages/notification.dart';
import 'package:projectdevwebpart/Webpart/pages/productdetails.dart';
import 'package:projectdevwebpart/config.dart';
import 'package:projectdevwebpart/controlleur/colorcontrolleur.dart';
import 'package:projectdevwebpart/controlleur/productcontrolleur.dart';
import 'package:projectdevwebpart/controlleur/sizecontrolleur.dart';
import 'package:projectdevwebpart/controlleur/tokencontroller.dart';
import 'package:projectdevwebpart/controlleur/usercontrolleur.dart';
import 'package:projectdevwebpart/models/notification.dart';
import 'package:projectdevwebpart/models/size.dart';
import 'package:projectdevwebpart/models/user.dart';
import 'package:projectdevwebpart/Webpart/pages/Seeting.dart';
import 'package:projectdevwebpart/screens/addproductscreen.dart';
import 'package:projectdevwebpart/services/data.dart';
import 'package:flutter_svg/flutter_svg.dart';


import 'package:projectdevwebpart/widget/bottomnavbar.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:projectdevwebpart/screens/likes.dart';
import 'package:projectdevwebpart/screens/menu2.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'package:provider/provider.dart';



final _navBarItems = [
  SalomonBottomBarItem(
    icon:  SvgPicture.asset("assets/icons/Home.svg"),
    activeIcon:  SvgPicture.asset("assets/icons/Home-active.svg",color: Colors.blueAccent,),
    title:  Text("Home"),
  ),
  SalomonBottomBarItem(
    icon: SvgPicture.asset("assets/icons/Heart.svg") ,
    activeIcon:  SvgPicture.asset("assets/icons/Heart.svg",color: Colors.blueAccent,),
    title: const Text("Likes"),
  ),
  SalomonBottomBarItem(
    icon: Icon(Icons.center_focus_strong),

    title: Text('POST'), // Empty string inside Text widget
  ),
  SalomonBottomBarItem(
    icon: SvgPicture.asset("assets/icons/Notification.svg") ,
    activeIcon:  SvgPicture.asset("assets/icons/Notification-active.svg",color: Colors.blueAccent,),
    title: const Text("Notification"),
  ),
  SalomonBottomBarItem(
    icon: const Icon(Icons.settings),
    title: const Text("Seeting"),
  ),
];

