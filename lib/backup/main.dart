// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:inventory/views/screens/Authentication.dart';

void main() {
  runApp(const Kanban());
}


class Kanban extends StatelessWidget {
  const Kanban({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Onboard(),                                                                                                                                  
    );
  }
}