import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/auth_service.dart';
import 'welcome_screen.dart';
import 'register_screen.dart';
import 'forgot_password.dart';


class LoginScreen extends StatefulWidget {

  @override
  State<LoginScreen> createState() => _LoginScreenState();

}



class _LoginScreenState extends State<LoginScreen> {


  final emailController = TextEditingController();
  final passController = TextEditingController();


  final AuthService auth = AuthService();



  void login() async {


    var user = await auth.login(

      emailController.text,

      passController.text,

    );



    if (user != null) {



      SharedPreferences prefs =

          await SharedPreferences.getInstance();



      await prefs.setBool(

        "isLogin",

        true,

      );





      // LOGIN BERHASIL → WELCOME

      Navigator.pushReplacement(

        context,

        MaterialPageRoute(

          builder: (_) => WelcomeScreen(),

        ),

      );



    } else {



      ScaffoldMessenger.of(context).showSnackBar(

        SnackBar(

          content: Text(

            "Login gagal",

          ),

        ),

      );



    }


  }






  @override
  Widget build(BuildContext context) {


    return Scaffold(


      body: Padding(


        padding: EdgeInsets.all(20),



        child: Column(


          mainAxisAlignment:

              MainAxisAlignment.center,



          children: [





            // LOGO

            Image.asset(

              "assets/Logo.jpg",

              width:100,

            ),





            SizedBox(height:20),





            Text(

              "LOGIN",

              style: TextStyle(

                fontSize:25,

                fontWeight:

                    FontWeight.bold,

              ),

            ),





            SizedBox(height:20),





            TextField(


              controller: emailController,


              decoration: InputDecoration(


                labelText: "Email",


                border: OutlineInputBorder(),

              ),


            ),





            SizedBox(height:15),





            TextField(


              controller: passController,


              obscureText: true,


              decoration: InputDecoration(


                labelText: "Password",


                border: OutlineInputBorder(),

              ),


            ),






            SizedBox(height:20),






            ElevatedButton(


              onPressed: login,


              child: Text(

                "Login",

              ),


            ),






            // FORGOT PASSWORD


            TextButton(


              onPressed: () {



                Navigator.push(


                  context,


                  MaterialPageRoute(


                    builder: (_) => ForgotPassword(),


                  ),


                );



              },


              child: Text(

                "Forgot Password?",

              ),


            ),







            // REGISTER


            TextButton(


              onPressed: () {



                Navigator.push(


                  context,


                  MaterialPageRoute(


                    builder: (_) => RegisterScreen(),


                  ),


                );



              },


              child: Text(


                "Apakah sudah punya akun? Login",


              ),


            ),





          ],


        ),


      ),


    );


  }


}