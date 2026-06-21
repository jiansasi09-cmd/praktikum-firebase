import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';

import 'login_screen.dart';
import 'dashboard_screen.dart';


class SplashScreen extends StatefulWidget {

  @override
  State<SplashScreen> createState() => _SplashScreenState();

}


class _SplashScreenState extends State<SplashScreen> {


  @override
  void initState() {

    super.initState();

    startSplash();

  }



  void startSplash() async {


    await Future.delayed(
      Duration(seconds: 3),
    );


    SharedPreferences prefs =
        await SharedPreferences.getInstance();


    bool isLogin =
        prefs.getBool("isLogin") ?? false;



    if (isLogin) {


      Navigator.pushReplacement(

        context,

        MaterialPageRoute(

          builder: (_) => DashboardScreen(),

        ),

      );


    } else {


      Navigator.pushReplacement(

        context,

        MaterialPageRoute(

          builder: (_) => LoginScreen(),

        ),

      );


    }

  }




  @override
  Widget build(BuildContext context) {


    return Scaffold(


      body: Container(


        width: double.infinity,

        height: double.infinity,


        child: Column(


          mainAxisAlignment:
              MainAxisAlignment.center,


          children: [



            Image.asset(

              "assets/Logo.jpg",

              width: 150,

            ),



            SizedBox(height:20),



            Text(

              "SpaceNews Core",

              style: TextStyle(

                fontSize:20,

                fontWeight:
                    FontWeight.bold,

              ),

            ),



            SizedBox(height:30),



            CircularProgressIndicator(),



          ],

        ),


      ),

    );

  }

}