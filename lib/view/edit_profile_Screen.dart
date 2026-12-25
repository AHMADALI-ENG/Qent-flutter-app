import 'package:car_store/view/notification_screen.dart';
import 'package:car_store/widget/custom_material_button.dart';
import 'package:car_store/widget/custom_text_field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Column(
            children: [
              CustomAppBar(text: 'Edit Profile'),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Stack(
                          alignment: AlignmentDirectional.bottomEnd,
                          children: [
                            CircleAvatar(
                              backgroundImage: AssetImage(
                                'assets/images/75683fd57261c2ae940abab762a6e0130b36b3a9.jpg',
                              ),
                              radius: 45,
                            ),

                            Positioned(
                              bottom: -2,
                              right: 0,
                              child: CircleAvatar(
                                backgroundColor: Colors.white,
                                radius: 13,
                                child: Icon(
                                  Icons.camera_alt_outlined,
                                  color: Colors.black,
                                  size: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        'Ahmad Al Ali',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 25),
                      CustomTextField(obSecureText: false, text: ' First Name'),
                      SizedBox(height: 15),
                      CustomTextField(obSecureText: false, text: 'Last Name'),
                      SizedBox(height: 15),
                      CustomTextField(
                        obSecureText: false,
                        text: 'Email',
                        type: TextInputType.emailAddress,
                      ),
                      SizedBox(height: 15),
                      CustomTextField(
                        obSecureText: false,
                        text: 'Phone Number',
                        type: TextInputType.phone,
                      ),
                      SizedBox(height: 20),
                      CustomMaterialButton(
                        isLoading: false,
                        onPressed: () {},
                        text: 'Save Changes',
                        color: Colors.black,
                        colorText: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
