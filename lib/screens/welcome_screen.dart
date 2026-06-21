import 'package:flutter/material.dart';
import 'dashboard_screen.dart';


class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
           mainAxisAlignment:
                MainAxisAlignment.center,
            children: [
             // GAMBAR DARI INTERNET
             Image.network(
               "https://images.unsplash.com/photo-1504711434969-e33886168f5c",
                height:200,
              ),
              SizedBox(height:30),
              // TEKS WELCOME
              Text(
                "Welcome to SpaceNews Core Application",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize:20,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
              SizedBox(height:20),
              Text(
                "Your trusted international space news portal",
                textAlign: TextAlign.center,

              ),
              SizedBox(height:30),
             // LANJUT KE HOME
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DashboardScreen(),
                    ),
                  );
                },
                child: Text(
                  "Continue",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}