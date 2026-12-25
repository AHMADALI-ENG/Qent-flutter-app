import 'package:car_store/view/splash_screen2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../widget/custom_material_button.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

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
                "assets/images/b10dd66fc7e312cf3daae478cc6afd3a638c4f1d.jpg",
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
                      "Welcome to\n Qent",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    CustomMaterialButton(
                      isLoading: false,
                      onPressed: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (context) => SplashScreen2(),
                          ),
                        );
                      },
                      text: 'Get Started',
                      color: Colors.grey[900], colorText: Colors.white,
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
