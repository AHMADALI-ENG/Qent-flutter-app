import 'package:car_store/core/api/dio_consumer.dart';
import 'package:car_store/cubit/sale_cubit.dart';
import 'package:car_store/cubit/store_cubit.dart';
import 'package:car_store/view/booking_screen.dart';
import 'package:car_store/view/details_screen.dart';
import 'package:car_store/view/home_screen.dart';
import 'package:car_store/view/notification_screen.dart';
import 'package:car_store/view/profile_screen.dart';
import 'package:car_store/view/search_screen.dart';
import 'package:car_store/view/splash_screen.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
          StoreCubit(DioConsumer(dio: Dio()))
            ..fetchCars(),
        ),
        BlocProvider(
          create: (context) => SaleCubit(DioConsumer(dio : Dio()))..fetchCarsSale(),
        ),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          fontFamily: 'Roboto',
          // This is the theme of your application.
          //
          // TRY THIS: Try running your application with "flutter run". You'll see
          // the application has a purple toolbar. Then, without quitting the app,
          // try changing the seedColor in the colorScheme below to Colors.green
          // and then invoke "hot reload" (save your changes or press the "hot
          // reload" button in a Flutter-supported IDE, or press "r" if you used
          // the command line to start the app).
          //
          // Notice that the counter didn't reset back to zero; the application
          // state is not lost during the reload. To reset the state, use hot
          // restart instead.
          //
          // This works for code too, not just values: Most code changes can be
          // tested with just a hot reload.
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
        ),
        home: SplashScreen(),
      ),
    );
  }
}



