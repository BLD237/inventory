// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:inventory/core/constant/colors.dart';
import 'package:inventory/core/constant/images.dart';
import 'package:inventory/views/screens/HomeScreen.dart';
import 'package:inventory/views/widgets/buttons.dart';

class Onboard extends StatefulWidget {
  const Onboard({super.key});

  @override
  State<Onboard> createState() => _OnboardState();
}

class _OnboardState extends State<Onboard> {
  final _emailcontroller = TextEditingController();
  final _passwordcontroller = TextEditingController();
  bool ischecked = false;
  bool isloading = false;
  @override
  void dispose() {
    _emailcontroller.dispose();
    _passwordcontroller.dispose();
    super.dispose();
  }

  void _login() {
    setState(() {
      isloading = true;
    });
    Future.delayed(Duration(seconds: 20), () {
      setState(() {
        isloading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Row(
      children: [
        Expanded(
            child: Padding(
          padding: const EdgeInsets.only(right: 100),
          child: Image.asset(AppImages.appicon),
        )),
        Expanded(
            child: Padding(
          padding: EdgeInsets.only(left: 10, top: 4),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                AppImages.appicon,
                height: 100,
              ),
              Text(
                "Log in to your Account",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              Text(
                "Welcome back, Please enter your credentials",
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.only(right: 350),
                child: Text(
                  "Email",
                  style: TextStyle(fontSize: 16),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              SizedBox(
                width: 400,
                height: 40,
                child: TextField(
                  controller: _emailcontroller,
                  decoration: InputDecoration(
                      labelText: 'Enater your Email',
                      border: OutlineInputBorder()),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: const EdgeInsets.only(right: 330),
                child: Text(
                  "Password",
                  style: TextStyle(fontSize: 16),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              SizedBox(
                width: 400,
                height: 40,
                child: TextField(
                  obscureText: true,
                  controller: _passwordcontroller,
                  decoration: InputDecoration(
                      labelText: 'Enter your Password',
                      border: OutlineInputBorder()),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 200),
                child: Row(
                  children: [
                    Checkbox(
                        activeColor: AppColors().buttonblue,
                        value: ischecked,
                        onChanged: (value) {
                          setState(() {
                            ischecked = value!;
                          });
                        }),
                    Text(
                      "Remeber me ",
                      style: TextStyle(fontSize: 16),
                    ),
                    SizedBox(
                      width: 60,
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "Forgot Password",
                        style: TextStyle(
                            fontSize: 16, color: AppColors().buttonblue),
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              AppButton(
                  buttonColor: AppColors().buttonblue,
                  buttonText: 'Login',
                  buttonHieght: 40,
                  buttonWidth: 400,
                  onpressed: () {
                    final email = _emailcontroller.text;
                    final password = _passwordcontroller.text;
                    if (email.isNotEmpty && password.isNotEmpty) {
                      _login();
                    } else {
                      Text(
                        "Remeber me ",
                        style: TextStyle(fontSize: 16),
                      );
                      print('Fill both fields');
                    }
                  },
                  radius: 5,
                  textcolor: AppColors().textcolorwhite),
              SizedBox(
                height: 10,
              ),
              if (isloading)
                Container(
                  child: Center(
                    child: CircularProgressIndicator(
                      backgroundColor: AppColors().buttonblue,
                      strokeWidth: 5,
                    ),
                  ),
                ),
              SizedBox(
                height: 20,
              ),
              AppButton(
                  buttonColor: AppColors().buttonred,
                  buttonText: 'Continue With Google',
                  buttonHieght: 40,
                  buttonWidth: 400,
                  onpressed: () {Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> HomePage()));},
                  radius: 5,
                  textcolor: AppColors().textcolorwhite)
            ],
          ),
        ))
      ],
    ));
  }
}
