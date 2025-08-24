// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:inventory/core/constant/colors.dart';
import 'package:inventory/core/constant/images.dart';
import 'package:inventory/views/screens/HomeScreen.dart';
import 'package:inventory/views/screens/Inventry.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      shadowColor: AppColors().backgroundwhite,
      surfaceTintColor: AppColors().backgroundwhite,
      backgroundColor: AppColors().backgroundwhite,
      child: ListView(
        children: [
          SizedBox(
            height: 10,
          ),
          Row(
            children: [
              SizedBox(
                width: 40,
              ),
              Image.asset(
                AppImages.appicon,
                height: 60,
              ),
              Text(
                'KANBAN',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: AppColors().textcolorblue),
              )
            ],
          ),
          SizedBox(
            height: 20,
          ),
          GestureDetector(
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => HomePage()));
              },
              child: Row(
                children: [
                  SizedBox(
                    width: 50,
                  ),
                  Icon(
                    Icons.home_outlined,
                    size: 30,
                    color: AppColors().textcolorblue,
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    "Dashboard",
                    style: TextStyle(
                      color: AppColors().textcolorblue,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ],
              )),
          SizedBox(
            height: 40,
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const Inventry()));
            },
            child: Row(
              children: [
                SizedBox(
                  width: 50,
                ),
                Icon(
                  Icons.inventory_2,
                  size: 30,
                  color: AppColors().backgroundblack,
                ),
                SizedBox(
                  width: 20,
                ),
                Text(
                  "Inventory",
                  style: TextStyle(
                    color: AppColors().backgroundblack,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 40,
          ),
          GestureDetector(
            onTap: () {},
            child: Row(
              children: [
                SizedBox(
                  width: 50,
                ),
                Icon(
                  Icons.bar_chart,
                  size: 30,
                  color: AppColors().backgroundblack,
                ),
                SizedBox(
                  width: 20,
                ),
                Text(
                  "Reports",
                  style: TextStyle(
                    color: AppColors().backgroundblack,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 40,
          ),
          GestureDetector(
            onTap: () {},
            child: Row(
              children: [
                SizedBox(
                  width: 50,
                ),
                Icon(
                  Icons.person_2_rounded,
                  size: 30,
                  color: AppColors().backgroundblack,
                ),
                SizedBox(
                  width: 20,
                ),
                Text(
                  "Suppliers",
                  style: TextStyle(
                    color: AppColors().backgroundblack,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 40,
          ),
          GestureDetector(
            onTap: () {},
            child: Row(
              children: [
                SizedBox(
                  width: 50,
                ),
                Icon(
                  Icons.shopping_bag,
                  size: 30,
                  color: AppColors().backgroundblack,
                ),
                SizedBox(
                  width: 20,
                ),
                Text(
                  "Orders",
                  style: TextStyle(
                    color: AppColors().backgroundblack,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 40,
          ),
          GestureDetector(
            onTap: () {},
            child: Row(
              children: [
                SizedBox(
                  width: 50,
                ),
                Icon(
                  Icons.list_alt,
                  size: 30,
                  color: AppColors().backgroundblack,
                ),
                SizedBox(
                  width: 20,
                ),
                Text(
                  "Manage Store",
                  style: TextStyle(
                    color: AppColors().backgroundblack,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 160,
          ),
          GestureDetector(
            onTap: () {},
            child: Row(
              children: [
                SizedBox(
                  width: 50,
                ),
                Icon(
                  Icons.settings,
                  size: 30,
                  color: AppColors().backgroundblack,
                ),
                SizedBox(
                  width: 20,
                ),
                Text(
                  "Settings",
                  style: TextStyle(
                    color: AppColors().backgroundblack,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 40,
          ),
          GestureDetector(
            onTap: () {},
            child: Row(
              children: [
                SizedBox(
                  width: 50,
                ),
                Icon(
                  Icons.logout,
                  size: 30,
                  color: AppColors().backgroundblack,
                ),
                SizedBox(
                  width: 20,
                ),
                Text(
                  "Logout",
                  style: TextStyle(
                    color: AppColors().backgroundblack,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
