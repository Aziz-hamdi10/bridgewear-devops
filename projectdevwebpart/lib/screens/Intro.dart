import 'dart:async';

import 'package:flutter/material.dart';
class intro extends StatefulWidget {
  final Color backgroundcolor;
  final List<String> images;
  final String titre;
  final List<String> description;
  final String next;

  intro({required this.next,required this.images,required this.titre, required this.description,required this.backgroundcolor});
  @override
  State<intro> createState() => _introState();
}

class _introState extends State<intro> {

  int _currentPage = 0;
  bool showText=true;
  final PageController _pageController = PageController();
  void _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
  }
  List<Widget> imageWidgets = [];


  void startAutoScroll() {
  Timer.periodic(Duration(seconds: 5), (timer) {


  if (_currentPage <imageWidgets.length) {
  _currentPage++;
  } else {
  _currentPage = 0;
  }
  _pageController.animateToPage(
  _currentPage,
  duration: Duration(milliseconds: 500),
  curve: Curves.easeInOut,
  );


  });
  }
  @override
  void initState() {
    super.initState();
    for (String path in this.widget.images) {
      imageWidgets.add(Image.asset(path));
    }
    startAutoScroll();
  }



  @override
  Widget build(BuildContext context) {

    MediaQueryData mediaQueryData = MediaQuery.of(context);
    double screenWidth = mediaQueryData.size.width;
    double screenHeight = mediaQueryData.size.height;
    double fontSize = MediaQuery.of(context).size.shortestSide * 0.05;
    double marginValue = MediaQuery.of(context).size.width * 0.02;



    return Scaffold(

        body:  Container(
          color: this.widget.backgroundcolor,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Container(
          height: screenHeight*0.55
            ,child: Container(
                  child: PageView(
                    controller: _pageController,
                    onPageChanged: _onPageChanged,

                    children:  imageWidgets,
                  ),
                ))

              ),
              Padding(
                padding:  EdgeInsets.all(marginValue),
                child: Stack(
                  children: [

                    Container(
                      height: screenHeight * 0.3,
                      width: screenWidth * 0.8,
                      decoration: BoxDecoration(
                        color: this.widget.backgroundcolor==Colors.white ? Color.fromRGBO(19, 150, 206, 0.9):Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Padding(
                        padding:  EdgeInsets.all(marginValue),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(0, 5, 0, 20),
                              child: Container(

                                width: screenWidth*0.4,
                                child: Flexible(
                                  child: Text(
                                    this.widget.titre,
                                    style: TextStyle(
                                      color: this.widget.backgroundcolor==Colors.white ? Colors.white:Colors.black,

                                      fontWeight: FontWeight.bold,
                                      fontFamily: "RussoOne",
                                      fontSize:fontSize ,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              width: screenWidth * 0.6,
                              child: Flexible(
                                child:  Text(
                                      this.widget.description[_currentPage],
                                      style: TextStyle(
                                        color: this.widget.backgroundcolor == Colors.white
                                            ? Colors.white
                                            : Colors.black,
                                        fontFamily: "Sansation-light",
                                        fontSize: fontSize*0.7,
                                      ),
                                    )


                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    Positioned(
                      top: 10.0, // adjust as needed
                      right: 10.0, // adjust as needed
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, "/login");
                          // You can navigate to a new screen, open a URL, or perform any desired action.
                        },
                        child: Text(
                          "Passer",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            letterSpacing: 0.5,
                            color: widget.backgroundcolor == Colors.white ? Colors.black : Color.fromRGBO(19, 150, 206, 1),
                            fontFamily: "Sansita",
                            fontSize: screenWidth * 0.04,
                          ),
                        ),
                      )

                    ),
                    Positioned(
                      bottom: 20,
                      left: 20,
                      child:   Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        imageWidgets.length,
                            (index) => GestureDetector(
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: 4.0),
                            width:screenWidth*0.02,
                            height:screenHeight*0.05,

                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _currentPage == index ?Color.fromRGBO(4, 97, 103, 1): Colors.grey,
                            ),
                          ),
                        ),
                      ),
                    ),),
                    Positioned(
                      bottom: 20.0,
                      right: 20.0,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context,this.widget.next);
                        },
                        child: Image(
                          image: AssetImage("images/nextt.png"),
                        ),
                      ),
                    )

                  ],
                ),
              )






            ],
          ),
        )
    );
  }
}










