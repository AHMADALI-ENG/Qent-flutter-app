import 'package:car_store/cubit/store_cubit.dart';
import 'package:car_store/view/home_screen.dart';
import 'package:car_store/view/login_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../widget/bottom_nav_bar_widget.dart';
import '../widget/custom_button_icon.dart';
import '../widget/custom_material_button.dart';
import '../widget/custom_text_field.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController phoneNumber = TextEditingController();
  TextEditingController licenseNumber = TextEditingController();

  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 2),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  'assets/images/LogoWhite.jpg',
                  width: 100,
                  height: 60,
                ),
                BlocConsumer<StoreCubit, StoreState>(
                  listener: (context, state) {
                    if (state is RegisterLoaded) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(state.response.message)),);
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => BottomNavBarWidget()));
                    } else if (state is RegisterFailure) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(state.message.replaceAll("Exception:", ""))));
                    }
                  },
                  builder: (context, state) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: 30),
                        Text(
                          'Sign Up',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 25),
                        CustomTextField(
                          controller: name,
                          obSecureText: false,
                          text: 'Full Name',
                        ),
                        SizedBox(height: 15),
                        CustomTextField(
                          controller: email,
                          obSecureText: false,
                          text: 'Email Address',
                          type: TextInputType.emailAddress,
                        ),
                        SizedBox(height: 15),
                        CustomTextField(
                          controller: password,
                          obSecureText: true,
                          text: 'Password',
                          type: TextInputType.visiblePassword,
                          icon1: Icons.visibility_off,
                          icon2: Icons.visibility,
                        ),
                        SizedBox(height: 15),
                        CustomTextField(
                          controller: phoneNumber,
                          obSecureText: false,
                          text: 'phone Number',
                          type: TextInputType.phone,
                        ),
                        SizedBox(height: 15),
                        CustomTextField(
                          controller: licenseNumber,
                          obSecureText: false,
                          text: 'License Number',
                          type: TextInputType.phone,
                        ),
                        SizedBox(height: 20),
                        BlocConsumer<StoreCubit, StoreState>(
                          builder: (context, state) {
                            var cubit = BlocProvider.of<StoreCubit>(context);
                            return CustomMaterialButton(
                              isLoading: isLoading,
                              onPressed: () {
                                cubit.register(name: name.text, email: email.text, password: password.text, divingLicenseNumber: licenseNumber.text, phoneNumber: phoneNumber.text, gender: 'male');
                                // Navigator.of(context).push(MaterialPageRoute(builder: (context) => BottomNavBarWidget()));
                              },
                              text: 'Sign Up',
                              colorText: Colors.white,
                              color: Colors.black,
                            );
                            // if(state is RegisterLoading){
                            //   isLoading = true;
                            //   return CustomMaterialButton(
                            //     isLoading: isLoading,
                            //     onPressed: () {},
                            //     text: 'Sign Up',
                            //     colorText: Colors.white,
                            //     color: Colors.black,
                            //   );
                            // } else if(state is RegisterLoaded){
                            //   isLoading= false;
                            //   cubit.registerUser(name: name.text, email: email.text, password: password.text, divingLicenseNumber: licenseNumber.text, phoneNumber: phoneNumber.text, gender: 'male');
                            //   Navigator.of(context).push(MaterialPageRoute(builder: (context) => BottomNavBarWidget()));
                            //   return CustomMaterialButton(
                            //     isLoading: isLoading,
                            //     onPressed: () {},
                            //     text: 'Sign Up',
                            //     colorText: Colors.white,
                            //     color: Colors.black,
                            //   );
                            //
                            // } else{
                            //   isLoading= false;
                            //   return CustomMaterialButton(
                            //     isLoading: isLoading,
                            //     onPressed: () {
                            //       cubit.registerUser(name: name.text, email: email.text, password: password.text, divingLicenseNumber: licenseNumber.text, phoneNumber: phoneNumber.text, gender: 'male');
                            //       Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => BottomNavBarWidget()));
                            //     },
                            //     text: 'Sign Up',
                            //     colorText: Colors.white,
                            //     color: Colors.black,
                            //   );

                          }, listener: (BuildContext context, StoreState state) {
                            if(state is RegisterLoading){
                              isLoading = true;
                            }
                            if(state is RegisterLoaded){
                              isLoading = false;
                            }
                            if(state is RegisterFailure){
                              isLoading = false;
                            }
                        },
                        ),
                        SizedBox(height: 15),
                        CustomMaterialButton(
                          isLoading: false,
                          onPressed: () {
                            // Navigator.of(context).push(
                            //   MaterialPageRoute(
                            //     builder: (context) => LoginScreen(),
                            //   ),
                            // );
                            // cubit.registerUser(name: 'lol',
                            //     email: 'lol@gmail.com',
                            //     password: '1234563q53666666662',
                            //     divingLicenseNumber: '123456789098',
                            //     phoneNumber: '0923458371',
                            //     gender: 'female');
                          },
                          text: 'Login',
                          colorText: Colors.black,
                          color: Colors.grey[200],
                        ),
                        SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: Divider(thickness: 1, color: Colors.grey),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10.0,
                              ),
                              child: Text(
                                "OR",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Divider(thickness: 1, color: Colors.grey),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        CustomButtonIcon(
                          image: Image.asset("assets/images/apple logo.png"),
                          text: 'Apple Pay',
                          colorText: Colors.black,
                          color: Colors.grey[100],
                        ),
                        SizedBox(height: 15),
                        CustomButtonIcon(
                          image: Image.asset("assets/images/Google logo.png"),
                          text: 'Google Pay',
                          colorText: Colors.black,
                          color: Colors.grey[100],
                        ),
                        SizedBox(height: 35),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Already have an account?  ",
                              style: TextStyle(fontSize: 12),
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => LoginScreen(),
                                  ),
                                );
                              },
                              child: Text(
                                "Login",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
