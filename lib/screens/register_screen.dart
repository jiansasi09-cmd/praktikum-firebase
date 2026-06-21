import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'login_screen.dart';


class RegisterScreen extends StatefulWidget {

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();

}



class _RegisterScreenState extends State<RegisterScreen> {


  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passController = TextEditingController();


  final AuthService auth = AuthService();




  void register() async {


    var user = await auth.register(

      emailController.text,

      passController.text,

    );



    if (user != null) {


      ScaffoldMessenger.of(context).showSnackBar(

        SnackBar(

          content: Text(
            "Register berhasil",
          ),

        ),

      );



      // REGISTER BERHASIL → LOGIN

      Navigator.pushReplacement(

        context,

        MaterialPageRoute(

          builder: (_) => LoginScreen(),

        ),

      );



    } else {


      ScaffoldMessenger.of(context).showSnackBar(

        SnackBar(

          content: Text(
            "Register gagal",
          ),

        ),

      );


    }


  }






  @override
  Widget build(BuildContext context) {


    return Scaffold(


      body: SingleChildScrollView(


        child: Padding(


          padding: EdgeInsets.all(20),



          child: Column(


            mainAxisAlignment:

                MainAxisAlignment.center,



            children: [



              SizedBox(height:60),




              // LOGO

              Image.asset(

                "assets/Logo.jpg",

                height:120,

              ),




              SizedBox(height:30),





              // NAMA

              TextField(

                controller: nameController,


                decoration: InputDecoration(

                  labelText:"Nama",

                  border:
                      OutlineInputBorder(),

                ),

              ),





              SizedBox(height:15),






              // EMAIL

              TextField(

                controller: emailController,


                decoration: InputDecoration(

                  labelText:"Email",

                  border:
                      OutlineInputBorder(),

                ),

              ),





              SizedBox(height:15),






              // PASSWORD

              TextField(

                controller: passController,


                obscureText:true,


                decoration: InputDecoration(

                  labelText:"Password",

                  border:
                      OutlineInputBorder(),

                ),

              ),






              SizedBox(height:20),






              // DAFTAR

              SizedBox(

                width:double.infinity,


                child: ElevatedButton(

                  onPressed: register,


                  child: Text(

                    "Daftar",

                  ),

                ),

              ),





              SizedBox(height:10),





              // LOGIN

              TextButton(

                onPressed: () {


                  Navigator.pushReplacement(

                    context,


                    MaterialPageRoute(

                      builder: (_) => LoginScreen(),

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


      ),


    );


  }


}