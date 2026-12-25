import 'package:car_store/core/api/token_manager.dart';
import 'package:car_store/cubit/store_cubit.dart';
import 'package:car_store/view/reset_password_screen.dart';
import 'package:car_store/view/signup_screen.dart';
import 'package:car_store/widget/custom_material_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../widget/bottom_nav_bar_widget.dart';
import '../widget/custom_button_icon.dart';
import '../widget/custom_text_field.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool checked = true;
  TextEditingController password = TextEditingController();
  TextEditingController email = TextEditingController();

  bool isLoading = false;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 2.0),
          child: SingleChildScrollView(
            child: BlocConsumer<StoreCubit, StoreState>(
              listener: (context, state) async {
                if (state is LoginLoaded) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(state.response.message)),);
                  final token =  state.response.token;
                  await TokenManager.saveToken(token);
                  print("token: ${state.response.token}########3#############");
                  Navigator.pushReplacement(context, MaterialPageRoute(
                      builder: (context) => BottomNavBarWidget()));
                } else if (state is LoginFailure) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.message.replaceAll("Exception:", ""))));
                }
              },
              builder: (BuildContext context, StoreState state) {return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    'assets/images/LogoWhite.jpg',
                    width: 100,
                    height: 60,
                  ),
                  SizedBox(height: 50),
                  Text(
                    'Welcome Back\nReady to hit the road.',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  CustomTextField(
                    controller: email,
                    type: TextInputType.emailAddress,
                    obSecureText: false,
                    text: 'Email',
                  ),
                  SizedBox(height: 15),
                  CustomTextField(
                    controller: password,
                    type: TextInputType.visiblePassword,
                    obSecureText: true,
                    icon1: Icons.visibility_off,
                    icon2: Icons.visibility,
                    text: 'Password',
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              checked = !checked;
                              setState(() {});
                            },
                            child: Icon(
                              checked
                                  ? Icons.check_box
                                  : Icons.check_box_outline_blank,
                              size: 18,
                            ),
                          ),
                          SizedBox(width: 5),
                          Text("Remember Me", style: TextStyle(fontSize: 13)),
                        ],
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => ResetPasswordScreen(),
                            ),
                          );
                        },
                        child: Text(
                          "Forget Password",
                          style: TextStyle(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 25),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      BlocConsumer<StoreCubit, StoreState>(
                        builder: (context, state) {
                          var cubit = BlocProvider.of<StoreCubit>(context);
                          return CustomMaterialButton(
                            isLoading: isLoading,
                            onPressed: () {
                              cubit.login(email: email.text, password: password.text);
                            },
                            text: 'Login',
                            colorText: Colors.white,
                            color: Colors.black,
                          );
                        }, listener: (BuildContext context, StoreState state) {
                        if(state is LoginLoading){
                          isLoading = true;
                        }
                        if(state is LoginLoaded){
                          isLoading = false;
                        }
                        if(state is LoginFailure){
                          isLoading = false;
                        }
                      },
                      ),
                      SizedBox(height: 15),
                      CustomMaterialButton(
                        isLoading: false,
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => SignupScreen(),
                            ),
                          );
                        },
                        text: 'Sign up',
                        colorText: Colors.black,
                        color: Colors.grey[200],
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                          child: Divider(thickness: 1, color: Colors.grey)),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: Text(
                          "OR",
                          style: TextStyle(
                            color: Colors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                          child: Divider(thickness: 1, color: Colors.grey)),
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
                  SizedBox(height: 50),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account?  ",
                        style: TextStyle(fontSize: 12),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => SignupScreen(),
                            ),
                          );
                        },
                        child: Text(
                          "Sign Up",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ],
              );},

            ),
          ),
        ),
      ),
    );
  }
}
