// ignore_for_file: sort_child_properties_last, prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:graphic/graphic.dart';
import 'package:inventory/core/constant/colors.dart';
import 'package:inventory/core/constant/images.dart';
import 'package:inventory/views/widgets/buttons.dart';
import 'package:inventory/views/widgets/drawer.dart';
import 'package:inventory/views/widgets/tables.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<ScaffoldState> _scaffoldkey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors().greybackgound,
      key: _scaffoldkey,
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            Container(
              width: 260,
              child: AppDrawer(),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Align(
                alignment: Alignment.topCenter,
                child: Column(
                  children: [
                    Container(
                      width: 1275,
                      height: 70,
                      color: AppColors().backgroundwhite,
                      child: Row(
                        children: [
                          SizedBox(
                            width: 30,
                          ),
                          SizedBox(
                            width: 400,
                            height: 40,
                            child: TextField(
                              decoration: InputDecoration(
                                  prefix: Icon(
                                    Icons.search,
                                    color: Colors.black,
                                  ),
                                  labelText: 'Search product, supplier, order',
                                  border: OutlineInputBorder()),
                            ),
                          ),
                          SizedBox(
                            width: 700,
                          ),
                          IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.notifications_outlined)),
                          IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.person_2,
                                size: 30,
                              ))
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Card(
                          color: AppColors().backgroundwhite,
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: SizedBox(
                            width: 800,
                            height: 190,
                            child: Padding(
                              padding: EdgeInsets.all(20),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(right: 600),
                                    child: Text(
                                      "Sales Overview",
                                      style: TextStyle(fontSize: 20),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Column(
                                        children: [
                                          IconButton(
                                              onPressed: () {},
                                              icon: Icon(
                                                Icons.stacked_bar_chart_sharp,
                                                size: 40,
                                                color:
                                                    AppColors().textcolorblue,
                                              )),
                                          Row(
                                            children: [
                                              Text(
                                                "\$820",
                                                style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 20),
                                              ),
                                              SizedBox(
                                                width: 60,
                                              ),
                                              Text("Sales")
                                            ],
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        width: 30,
                                      ),
                                      Container(
                                        height: 80,
                                        width: 0.5,
                                        color: Colors.black,
                                      ),
                                      SizedBox(
                                        width: 20,
                                      ),
                                      Column(
                                        children: [
                                          IconButton(
                                              onPressed: () {},
                                              icon: Icon(
                                                Icons.line_axis,
                                                size: 40,
                                                color:
                                                    AppColors().purplebackgound,
                                              )),
                                          Row(
                                            children: [
                                              Text(
                                                "\$18,300",
                                                style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 20),
                                              ),
                                              SizedBox(
                                                width: 50,
                                              ),
                                              Text("Revenue"),
                                            ],
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        width: 30,
                                      ),
                                      Container(
                                        height: 80,
                                        width: 0.5,
                                        color: Colors.black,
                                      ),
                                      SizedBox(
                                        width: 30,
                                      ),
                                      Column(
                                        children: [
                                          IconButton(
                                              onPressed: () {},
                                              icon: Icon(
                                                Icons.monetization_on,
                                                size: 40,
                                                color:
                                                    AppColors().orangebackgound,
                                              )),
                                          Row(
                                            children: [
                                              Text(
                                                "\$868",
                                                style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 20),
                                              ),
                                              SizedBox(
                                                width: 50,
                                              ),
                                              Text("profit"),
                                            ],
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        width: 20,
                                      ),
                                      Container(
                                        height: 80,
                                        width: 0.5,
                                        color: Colors.black,
                                      ),
                                      SizedBox(
                                        width: 20,
                                      ),
                                      Column(
                                        children: [
                                          IconButton(
                                              onPressed: () {},
                                              icon: Icon(
                                                Icons.attach_money_sharp,
                                                size: 40,
                                                color:
                                                    AppColors().greenbackgound,
                                              )),
                                          Row(
                                            children: [
                                              Text(
                                                "\$17,332",
                                                style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 20),
                                              ),
                                              SizedBox(
                                                width: 40,
                                              ),
                                              Text("Cost"),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                        Card(
                          color: AppColors().backgroundwhite,
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: SizedBox(
                            width: 450,
                            height: 190,
                            child: Padding(
                              padding: EdgeInsets.all(20),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "Inventory Summary",
                                    style: TextStyle(fontSize: 15),
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Column(
                                        children: [
                                          IconButton(
                                              onPressed: () {},
                                              icon: Icon(
                                                Icons.stacked_bar_chart_sharp,
                                                size: 40,
                                                color:
                                                    AppColors().textcolorblue,
                                              )),
                                          Text(
                                            "868",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 20),
                                          ),
                                          Text("Quantity at hand")
                                        ],
                                      ),
                                      SizedBox(
                                        width: 20,
                                      ),
                                      Container(
                                        height: 80,
                                        width: 0.5,
                                        color: Colors.black,
                                      ),
                                      SizedBox(
                                        width: 20,
                                      ),
                                      Column(
                                        children: [
                                          IconButton(
                                              onPressed: () {},
                                              icon: Icon(
                                                Icons.line_axis,
                                                size: 40,
                                                color:
                                                    AppColors().purplebackgound,
                                              )),
                                          Text(
                                            "200",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 20),
                                          ),
                                          Text("To be recieved")
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Card(
                          color: AppColors().backgroundwhite,
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: SizedBox(
                            width: 800,
                            height: 190,
                            child: Padding(
                              padding: EdgeInsets.all(20),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(right: 600),
                                    child: Text(
                                      "Sales Overview",
                                      style: TextStyle(fontSize: 20),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Column(
                                        children: [
                                          IconButton(
                                              onPressed: () {},
                                              icon: Icon(
                                                Icons.stacked_bar_chart_sharp,
                                                size: 40,
                                                color:
                                                    AppColors().textcolorblue,
                                              )),
                                          Row(
                                            children: [
                                              Text(
                                                "\$820",
                                                style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 20),
                                              ),
                                              SizedBox(
                                                width: 60,
                                              ),
                                              Text("Sales")
                                            ],
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        width: 30,
                                      ),
                                      Container(
                                        height: 80,
                                        width: 0.5,
                                        color: Colors.black,
                                      ),
                                      SizedBox(
                                        width: 20,
                                      ),
                                      Column(
                                        children: [
                                          IconButton(
                                              onPressed: () {},
                                              icon: Icon(
                                                Icons.line_axis,
                                                size: 40,
                                                color:
                                                    AppColors().purplebackgound,
                                              )),
                                          Row(
                                            children: [
                                              Text(
                                                "\$18,300",
                                                style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 20),
                                              ),
                                              SizedBox(
                                                width: 50,
                                              ),
                                              Text("Revenue"),
                                            ],
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        width: 30,
                                      ),
                                      Container(
                                        height: 80,
                                        width: 0.5,
                                        color: Colors.black,
                                      ),
                                      SizedBox(
                                        width: 30,
                                      ),
                                      Column(
                                        children: [
                                          IconButton(
                                              onPressed: () {},
                                              icon: Icon(
                                                Icons.monetization_on,
                                                size: 40,
                                                color:
                                                    AppColors().orangebackgound,
                                              )),
                                          Row(
                                            children: [
                                              Text(
                                                "\$868",
                                                style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 20),
                                              ),
                                              SizedBox(
                                                width: 50,
                                              ),
                                              Text("profit"),
                                            ],
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        width: 20,
                                      ),
                                      Container(
                                        height: 80,
                                        width: 0.5,
                                        color: Colors.black,
                                      ),
                                      SizedBox(
                                        width: 20,
                                      ),
                                      Column(
                                        children: [
                                          IconButton(
                                              onPressed: () {},
                                              icon: Icon(
                                                Icons.attach_money_sharp,
                                                size: 40,
                                                color:
                                                    AppColors().greenbackgound,
                                              )),
                                          Row(
                                            children: [
                                              Text(
                                                "\$17,332",
                                                style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 20),
                                              ),
                                              SizedBox(
                                                width: 40,
                                              ),
                                              Text("Cost"),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                        Card(
                          color: AppColors().backgroundwhite,
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: SizedBox(
                            width: 450,
                            child: Padding(
                              padding: EdgeInsets.all(20),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "Inventory Summary",
                                    style: TextStyle(fontSize: 20),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Column(
                                        children: [
                                          IconButton(
                                              onPressed: () {},
                                              icon: Icon(
                                                Icons.stacked_bar_chart_sharp,
                                                size: 40,
                                                color:
                                                    AppColors().textcolorblue,
                                              )),
                                          Text(
                                            "868",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 20),
                                          ),
                                          Text("Quantity at hand")
                                        ],
                                      ),
                                      SizedBox(
                                        width: 20,
                                      ),
                                      Container(
                                        height: 80,
                                        width: 0.5,
                                        color: Colors.black,
                                      ),
                                      SizedBox(
                                        width: 20,
                                      ),
                                      Column(
                                        children: [
                                          IconButton(
                                              onPressed: () {},
                                              icon: Icon(
                                                Icons.line_axis,
                                                size: 40,
                                                color:
                                                    AppColors().purplebackgound,
                                              )),
                                          Text(
                                            "200",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 20),
                                          ),
                                          Text("To be recieved")
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Card(
                          child: SizedBox(
                            height: 300,
                            width: 800,
                            child: Container(),
                          ),
                        ),
                        Card(
                          child: SizedBox(
                            height: 300,
                            width: 450,
                            child: Container(),
                          ),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Card(
                          child: SizedBox(
                            width: 800,
                            child: Column(
                              children: [
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                        "Top Selling",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 20),
                                      ),
                                    )
                                  ],
                                ),
                                Table1(),
                              ],
                            ),
                          ),
                        ),
                        Card(
                          child: SizedBox(
                            width: 450,
                           
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                        "Low Quantity Stock",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 20),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text("See All"),
                                    )
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 2,horizontal: 10),
                                      child: Image.asset(
                                        AppImages.appicon,
                                        height: 50,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(2, 2, 60, 2),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Tata Salt",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold),
                                          ),
                                          Text("Remaining Items: 10 packs")
                                        ],
                                      ),
                                    ),
                                    Padding(padding: EdgeInsets.symmetric(vertical: 20, horizontal: 30),child: Container(decoration: BoxDecoration(), child: Text("Low",style: TextStyle(color: AppColors().orangebackgound ),)))
                                    
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 2,horizontal: 10),
                                      child: Image.asset(
                                        AppImages.appicon,
                                        height: 50,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(2, 2, 60, 2),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Tata Salt",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold),
                                          ),
                                          Text("Remaining Items: 10 packs")
                                        ],
                                      ),
                                    ),
                                    Padding(padding: EdgeInsets.symmetric(vertical: 20, horizontal: 30),child: Container(decoration: BoxDecoration(), child: Text("Low",style: TextStyle(color: AppColors().orangebackgound ),)))
                                    
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 2,horizontal: 10),
                                      child: Image.asset(
                                        AppImages.appicon,
                                        height: 50,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(2, 2, 60, 2),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Tata Salt",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold),
                                          ),
                                          Text("Remaining Items: 10 packs")
                                        ],
                                      ),
                                    ),
                                    Padding(padding: EdgeInsets.symmetric(vertical: 20, horizontal: 30),child: Container(decoration: BoxDecoration(), child: Text("Low",style: TextStyle(color: AppColors().orangebackgound ),)))
                                    
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 2,horizontal: 10),
                                      child: Image.asset(
                                        AppImages.appicon,
                                        height: 50,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(2, 2, 60, 2),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Tata Salt",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold),
                                          ),
                                          Text("Remaining Items: 10 packs")
                                        ],
                                      ),
                                    ),
                                    Padding(padding: EdgeInsets.symmetric(vertical: 20, horizontal: 30),child: Container(decoration: BoxDecoration(), child: Text("Low",style: TextStyle(color: AppColors().orangebackgound ),)))
                                    
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 2,horizontal: 10),
                                      child: Image.asset(
                                        AppImages.appicon,
                                        height: 50,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(2, 2, 60, 2),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Tata Salt",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold),
                                          ),
                                          Text("Remaining Items: 10 packs")
                                        ],
                                      ),
                                    ),
                                    Padding(padding: EdgeInsets.symmetric(vertical: 20, horizontal: 30),child: Container(decoration: BoxDecoration(), child: Text("Low",style: TextStyle(color: AppColors().orangebackgound ),)))
                                    
                                  ],
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
