import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/* 
// Created by Maxwell Sigrest
// IGME 340 Build to Spec Project 1
// Finished 2/22/2026
*/ 

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: project1()
    );
  }
}

//Stateful widget created to hold all code
class project1 extends StatefulWidget {
  const project1({super.key});

  @override
  State<project1> createState() => _project1State();
}

class _project1State extends State<project1> {
  //lorem string as placeholder using for all text in project
  String lorem = "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec quam felis, ultricies nec, pellentesque eu, pretium quis, sem. Nulla consequat massa quis enim. Donec pede justo, fringilla vel, aliquet nec, vulputate eget, arcu. In enim justo, rhoncus ut, imperdiet a, venenatis vitae, justo. Nullam dictum felis eu pede mollis pretium. Integer tincidunt. Cras dapibus. Vivamus elementum semper nisi. Aenean vulputate eleifend tellus. Aenean leo ligula, porttitor eu, consequat vitae, eleifend ac, enim. Aliquam lorem ante, dapibus in, viverra quis, feugiat a,";

  @override
  Widget build(BuildContext context) {
    //Container for static background that you can see in mid-app
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/valley.jpg'),
          fit: BoxFit.cover,
        )
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        //App bar holds pickaxe SVG, main title, and icon button with about dialog
        appBar: AppBar(
          title: Text(
            'TREES & WOOD',
            style: TextStyle(
              fontFamily: 'retro',
              color: Colors.white,
            ),
          ),
          backgroundColor: Color(0xFFA19FA2),
          leading: Padding(
            padding: const EdgeInsets.only(left: 20),
            child: SvgPicture.asset(
              'assets/images/pickaxe.svg',
              colorFilter: ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn,
              )
            )
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.account_circle),
              color: Colors.black,
              onPressed: () {
                showDialog(
                  context: context, 
                  barrierDismissible: false,
                  builder: (context) {
                    return AlertDialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24)
                      ),
                      title: Text(
                        'ABOUT',
                        style: TextStyle(
                          fontFamily: 'retro',
                          fontWeight: FontWeight.bold,
                          color: Colors.black
                        ),
                      ),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 10),
                          Text(
                            "CREATED BY DOWER CHIN",
                            style: TextStyle(fontFamily: 'retro'),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "BASED ON THE WORK DONE IN 235'S\NDESIGN TO SPEC HOMEWORK.",
                            style: TextStyle(fontFamily: 'retro'),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "SEPTEMBER 2024",
                            style: TextStyle(fontFamily: 'retro'),
                          ),
                        ],
                      ),
                      actions: [
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20)
                            )
                          ),
                          child: Text(
                            "OK",
                            style: TextStyle(
                              fontFamily: 'retro',
                            ),
                          )
                        )
                      ],
                    );
                  }
                );
              }
            )
          ],
        ),
        body: SingleChildScrollView(
          //Column holds main parts of flutter app
          child: Column(
            children: [
              //First container holds oak tree png, background gradient, and white border
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF828C8E),
                      Color(0xFF374947)
                    ],
                    begin: AlignmentGeometry.topLeft,
                    end: AlignmentGeometry.bottomRight
                  ),
                  border: Border.all(
                    color: Colors.white,
                    width: 4.0
                  )
                ),
                child: Image(
                  image: AssetImage('assets/images/oaktree.png'),
                  width: double.infinity,
                ),
              ),
              //Second container holds lorem filler text, and title with custom font
              Container(
                color: Color(0xFF868686),
                width: double.infinity,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 10, top: 10),
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: Title(
                          color: Colors.white,
                          child: Text(
                            "The Oak Tree",
                            style: TextStyle(
                              fontFamily: 'retro',
                              fontSize: 17,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(10),
                      child: Text(
                        lorem,
                        style: TextStyle(
                          color: Colors.white
                        )
                      )
                    ),
                  ],
                )
              ),
              //empty container to show static background implimented above
              Container(
                height: 400,
              ),
              //container to hold all buildItem instances, for background and border styling
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.white,
                      width: 4
                    )
                  ),
                  color: Color(0xFF35353D),
                ),
                child: Column(
                  children: [
                    //call buildItem method 4 times, passing context, title, and images for use
                    buildItem(context, "Plank", 'assets/images/planks.png'), //plank
                    buildItem(context, "Stick", 'assets/images/stick.png'), //stick
                    buildItem(context, "Chest", 'assets/images/chest.png'), //chest
                    buildItem(context, "Stair", 'assets/images/stairs.png'), //stair
                  ],
                )
              ),
              //last container contains footer, with static image, and text in column with credits
              Container(
                width: double.infinity,
                height: 232,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/trees.jpg')
                  )
                ),
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.topCenter,
                      child: Text(
                        "TREES ARE PRETTY COOL.\nRIGHT?",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: "retro",
                          color: Colors.white,
                          fontSize: 16
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Text(
                        "COPYRIGHT 2024\nRIT SCHOOL OF INTERACTIVE GAMES\nAND MEDIA",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: "retro",
                          color: Colors.white,
                          fontSize: 16
                        ),
                      )
                    ),
                  ],
                )
              ),
            ]
          ),
        ),
      ),
    );
  }
  // build item method that contains a row with inkwell and text
  Row buildItem(BuildContext context, String title, String image) {
    return Row(
      children: [
        //inkwell with title and image, creates alert dialog when pressed
        InkWell(
          onTap:() {
            showDialog(context: context, barrierDismissible: false, builder: (context) {
              return AlertDialog(
                backgroundColor: Color(0xFF686868),
                title: Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'retro',
                    color: Colors.white
                  ),
                ),
                content: SizedBox(
                  width: double.maxFinite,
                  child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                      color: Color(0xFF324D44),
                      border: Border.all(
                        color: Colors.white,
                        width: 4,
                      ),
                    ),
                    child: Image(
                      image: AssetImage(image),
                    ),
                  ),
                  Container(
                    height: 366,
                    color: Colors.white,
                    padding: const EdgeInsets.only(bottom: 20, top: 10, right: 20, left: 20),
                    child: SingleChildScrollView(
                      child: Text(
                        lorem,
                        style: TextStyle(
                          color: Colors.black,
                          fontFamily: 'retro',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
                actions: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white
                    ),
                    child: Text(
                      "Close",
                      style: TextStyle(
                        fontFamily: 'retro'
                      ),
                    )
                  )
                ],
              );
            });
          },
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Color(0xFF324D44),
              border: Border.all(
                color: Colors.white,
                width: 4,
              )
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 4.0),
                  child: Text(
                    title,
                    style: TextStyle(
                      fontFamily: 'retro',
                      color: Colors.white,
                      fontSize: 8
                    ),
                  ),
                ),
                Image(
                  image: AssetImage(image),
                  width: 70,
                  height: 70,
                ),
              ],
            ),
          ),
        ),
        //scrollable text container in row
        Container(
          margin: const EdgeInsets.only(top: 10, bottom: 10),
          padding: const EdgeInsets.all(10),
          height: 113,
          width: 290,
          color: Color(0xFF686868),
          child: SingleChildScrollView(
            child: Text(
              lorem,
              style: TextStyle(
                color: Colors.white,
                fontFamily: 'retro',
                fontSize: 10,
              ),
            ),
          )
        )
      ],
    );
  }
}
