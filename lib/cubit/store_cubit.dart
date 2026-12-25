import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:car_store/DioHelper.dart';
import 'package:car_store/model/login.dart';
import 'package:car_store/model/notifications.dart';
import 'package:car_store/model/register.dart';
import 'package:car_store/model/rental_car.dart';
import 'package:car_store/model/sale_car.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:meta/meta.dart';

import '../core/api/dio_consumer.dart';
import '../core/api/end_points.dart';
import '../core/errors/exceptions.dart';
import '../model/car.dart';

part 'store_state.dart';

class StoreCubit extends Cubit<StoreState> {
  // final DioHelper dioHelper;
  final DioConsumer api;

  StoreCubit(this.api) : super(StoreInitial());

  // Future<void> fetchNotification() async{
  //   emit(NotificationLoading());
  //   try{
  //     final notification = await dioHelper.getUserNotification();
  //     emit(NotificationLoaded(notification));
  //   } catch(e){
  //     emit(NotificationError('error $e'));
  //     print('errrrrrrrrrrrrrrrrrrrrrrrror $e');
  //   }
  //
  // }

  // Future fetchNotification() async {
  //   try {
  //     emit(NotificationLoading());
  //     final response = await api.get(EndPoint.products);
  //     print(response);
  //     // product = (response as List)
  //     //     .map((jsonData) => Products.fromJson(jsonData))
  //     //     .toList();
  //     // print('***************$response');
  //     emit(NotificationLoaded());
  //     // print('cccccccccccccccccccccccccccccc${product.length}');
  //   } on ServerException catch (e) {
  //     emit(NotificationError(e.errorModel.errorMessage));
  //   }
  // }

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String divingLicenseNumber,
    required String phoneNumber,
    required String gender,
  }) async {
    emit(RegisterLoading());
    try {
      final RegisterResponse response = await api.registerUser(
        name: name,
        email: email,
        password: password,
        divingLicenseNumber: divingLicenseNumber,
        phoneNumber: phoneNumber,
        gender: gender,
      );

      print(
          "**********************************************************************************${response
              .message}**********************");
      emit(RegisterLoaded(response));
    } catch (e) {
      emit(RegisterFailure(e.toString()));
    }
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(LoginLoading());
    try {
      final LoginResponse response = await api.loginUser(
        email: email,
        password: password,
      );

      print(
          "**********************************************************************************${response
              .message}**********************");
      emit(LoginLoaded(response));
    } catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }

  Future<void> fetchCars() async {
    emit(RentalCarLoading());
    try {
      final cars = await api.getAllRentalCars();
      print(
          "&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&${cars}");
      emit(RentalCarLoaded(cars));
    } catch (e) {
      emit(RentalCarFailure(e.toString()));
    }
  }

  // Future<void> fetchCarsSale() async{
  //   emit(SaleCarLoading());
  //   try {
  //     final cars = await api.getAllSaleCars();
  //     print("&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&${cars}");
  //     emit(SaleCarLoaded(cars));
  //   } catch (e) {
  //     emit(SaleCarFailure(e.toString()));
  //   }
  //
  // }

  Future<void> addCarForSale({
    required String token,
    required String brand,
    required String model,
    required String location,
    required int price,
    required int year,
    required String carRegistrationNumber,
    required List<String> colors,
    required String fuelType,
    required int capacity,
    required int engineOutput,
    required int maxSpeed,
    required List<String> advanceFeatures,
    required int singleChargeRange,
    required List<File> images,
    required String description,
    required String purpose,
  }) async {
    emit(AddCarLoading());
    try {
      final data = await api.addCarSaleForSale(token: token,
          brand: brand,
          model: model,
          location: location,
          price: price,
          year: year,
          carRegistrationNumber: carRegistrationNumber,
          colors: colors,
          fuelType: fuelType,
          capacity: capacity,
          engineOutput: engineOutput,
          maxSpeed: maxSpeed,
          advanceFeatures: advanceFeatures,
          singleChargeRange: singleChargeRange,
          description: description,
          purpose: purpose,
          images: images);
      emit(AddCarLoaded(data));
    }catch (e) {
      emit(AddCarFailure(e.toString()));
    }
  }

  // --- 1. دالة جلب قائمة المفضلة ---
  Future<void> fetchFavoriteCars() async {
    emit(FavoriteCarsLoading());
    try {
      final cars = await api.getFavoriteCars();
      print("&&&&&&&&&&&&&&&&&&&& FAVORITE CARS LOADED &&&&&&&&&&&&&&&&&&&&${cars}");
      emit(FavoriteCarsLoaded(cars));
    } catch (e) {
      emit(FavoriteCarsFailure(e.toString()));
    }
  }

// --- 2. دالة إضافة سيارة للمفضلة ---
  Future<void> addCarToFavorites(String carId) async {
    emit(AddFavoriteLoading());
    try {
      final isSuccess = await api.addToFavorite(carId);
      print("&&&&&&&&&&&&&&&&&&&& CAR ADDED TO FAV: $isSuccess &&&&&&&&&&&&&&&&&&&&");
      emit(AddFavoriteSuccess(isSuccess));
    } catch (e) {
      emit(AddFavoriteFailure(e.toString()));
    }
  }

// --- 3. دالة حذف سيارة من المفضلة ---
  Future<void> removeCarFromFavorites(String carId) async {
    emit(RemoveFavoriteLoading());
    try {
      final isSuccess = await api.removeFromFavorite(carId);
      print("&&&&&&&&&&&&&&&&&&&& CAR REMOVED FROM FAV: $isSuccess &&&&&&&&&&&&&&&&&&&&");
      emit(RemoveFavoriteSuccess(isSuccess));
    } catch (e) {
      emit(RemoveFavoriteFailure(e.toString()));
    }
  }

// --- 4. دالة التحقق من وجود السيارة في المفضلة ---
  Future<bool?> checkIfCarIsFavorite(String carId) async {
    try {
      final isFav = await api.checkIfFavorite(carId);
      print("&&&&&&&&&&&&&&&&&&&& IS CAR FAV: $isFav &&&&&&&&&&&&&&&&&&&&");
      return isFav;
      // emit(CheckFavoriteState(isFavorite: isFav));
    } catch (e) {
      emit(CheckFavoriteFailure(e.toString()));
    }
    return null;
  }

  // داخل الـ Cubit المسؤول عن المفضلة
  Future<bool> toggleFavoriteSilent(String carId, bool isCurrentlyLiked) async {
    try {
      if (isCurrentlyLiked) {
        await api.removeFromFavorite(carId);
      } else {
        await api.addToFavorite(carId);
      }
      return true; // نجحت العملية
    } catch (e) {
      print("Favorite error: $e");
      return false; // فشلت العملية
    }
  }
  // Future<void> fetchCarById(String id) async {
  //   emit(CarByIdLoading());
  //   try {
  //     final car = await api.getCarById(id);
  //     emit(CarByIdLoaded(car));
  //   } catch (e) {
  //     emit(CarByIdFailure(e.toString()));
  //   }
  // }
}
