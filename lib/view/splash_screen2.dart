import 'package:car_store/view/login_screen.dart';
import 'package:car_store/view/splash_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../widget/custom_material_button.dart';

class SplashScreen2 extends StatelessWidget {
  const SplashScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[600],
      body: SafeArea(
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                "assets/images/680ee4807b290ad3c709536e0e5711ebac10adc7.jpg",
              ),
              fit: BoxFit.fitHeight,
            ),
          ),
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.black, Colors.black87],
                    begin: Alignment.topCenter,
                    end: Alignment.center,
                  ),
                  // color: Colors.black.withAlpha(120),
                ),
                // color: Colors.black.withAlpha(120),
              ),
              Padding(
                padding: const EdgeInsets.all(36.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12.0),
                      child: CircleAvatar(
                        backgroundImage: AssetImage(
                          'assets/images/logoBlack.jpg',
                        ),
                        radius: 30,
                      ),
                    ),
                    Text(
                      "Lets Start\nA New Experience\nWith Car rental.",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    SizedBox(
                      child: Text(
                        'Discover your next adventure with Quent. '
                        'we\'re here to provide you with a seamless car rental experience Let\'s '
                        'get started on your journey',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    SizedBox(height: 40),
                    CustomMaterialButton(
                      isLoading: false,
                      onPressed: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (context) => LoginScreen(),
                          ),
                        );
                      },
                      text: 'Get Started',
                      color: Colors.grey[900],
                      colorText: Colors.white,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
