import 'dart:io';

import 'package:car_store/core/api/token_manager.dart';
import 'package:car_store/model/car.dart';
import 'package:car_store/model/register.dart';
import 'package:car_store/model/rental_car.dart';
import 'package:car_store/model/sale_car.dart';
import 'package:dio/dio.dart';

import '../../model/login.dart';
import '../errors/exceptions.dart';
import 'api_consumer.dart';
import 'api_interceptors.dart';
import 'end_points.dart';

class DioConsumer extends ApiConsumer {
  final Dio dio;

  DioConsumer({required this.dio}) {
    dio.options.baseUrl = EndPoint.baseUrl;
    dio.interceptors.add(ApiInterceptor());
    dio.interceptors.add(
      LogInterceptor(request: true, responseBody: true, error: true),
    );
  }

  @override
  Future delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    bool isFormData = false,
  }) async {
    try {
      final response = await dio.delete(
        path,
        data: isFormData ? FormData.fromMap(data) : data,
        queryParameters: queryParameters,
      );
      return response.data;
    } on DioException catch (e) {
      handleDioExceptions(e);
    }
  }

  @override
  Future get(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await dio.get(
        path,
        data: data,
        queryParameters: queryParameters,
      );
      return response.data;
    } on DioException catch (e) {
      handleDioExceptions(e);
    }
  }

  @override
  Future patch(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    bool isFormData = false,
  }) async {
    try {
      final response = await dio.patch(
        path,
        data: isFormData ? FormData.fromMap(data) : data,
        queryParameters: queryParameters,
      );
      return response.data;
    } on DioException catch (e) {
      handleDioExceptions(e);
    }
  }

  @override
  Future post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    bool isFormData = false,
  }) async {
    try {
      final response = await dio.post(
        path,
        data: isFormData ? FormData.fromMap(data) : data,
        queryParameters: queryParameters,
      );
      return response.data;
    } on DioException catch (e) {
      handleDioExceptions(e);
    }
  }

  Future<RegisterResponse> registerUser({
    required String name,
    required String email,
    required String password,
    required String divingLicenseNumber,
    required String phoneNumber,
    required String gender,
  }) async {
    try {
      final response = await dio.post(
        EndPoint.register,
        data: {
          "name": name,
          "email": email,
          "password": password,
          "divingLicenseNumber": divingLicenseNumber,
          "phoneNumber": phoneNumber,
          "gender": gender,
        },
      );
      return RegisterResponse.fromJson(response.data);
    } on DioException catch (e) {
      if (e != null && e.response?.data != null) {
        final errorMessage = e.response?.data['message'] ?? "Unknown error";
        throw Exception(errorMessage);
      } else {
        throw Exception("Network error: ${e.message}");
      }
    }
  }

  Future<LoginResponse> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      final response = await dio.post(
        EndPoint.login,
        data: {"email": email, "password": password},
      );
      return LoginResponse.fromJson(response.data);
    } on DioException catch (e) {
      if (e != null && e.response?.data != null) {
        final errorMessage = e.response?.data['message'] ?? "Unknown error";
        throw Exception(errorMessage);
      } else {
        throw Exception("Network error: ${e.message}");
      }
    }
  }

  Future<List<RentalCar>> getAllRentalCars() async {
    try {
      final response = await dio.get(EndPoint.rentalCar);
      print(EndPoint.rentalCar);
      // print("5555555555555555555555555555555555555555555555555${response.data}");

      final List<dynamic> data = response.data['data'] as List;
      print("RRRRRRRRrrrrrrrrrrrrrrrrrrrrrrrrrrrrrRRRRRRRRRRR$data");
      final re = data.map((e) => RentalCar.fromJson(e)).toList();
      print("5555555555555555555555555555555555555555555555555$data");
      return re;
    } on DioException catch (e) {
      final errorMessage = e.response?.data['message'] ?? "Unknown error";
      throw Exception(errorMessage);
    }
  }

  Future<List<SaleCar>> getAllSaleCars() async {
    try {
      final response = await dio.get(EndPoint.saleCar);
      // print("5555555555555555555555555555555555555555555555555${response.data}");

      final List<dynamic> data = response.data['data'] as List;
      print("RRRRRRRRrrrrrrrrrrrrrrrrrrrrrrrrrrrrrRRRRRRRRRRR$data");
      final re = data.map((e) => SaleCar.fromJson(e)).toList();
      print("5555555555555555555555555555555555555555555555555$data");
      return re;
    } on DioException catch (e) {
      final errorMessage = e.response?.data['message'] ?? "Unknown error";
      throw Exception(errorMessage);
    }
  }

  Future<Map<String, dynamic>> addCarSaleForSale({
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
  })
  async {
    try {
      final formData = FormData();
      formData.fields.addAll([
        MapEntry("brand", brand),
        MapEntry("model", model),
        MapEntry("location", location),
        MapEntry("price", price.toString()),
        MapEntry("year", year.toString()),
        MapEntry("carRegistrationNumber", carRegistrationNumber),
        MapEntry("colors", colors.toString()),
        MapEntry("fuelType", fuelType),
        MapEntry("capacity", capacity.toString()),
        MapEntry("engineOutput", engineOutput.toString()),
        MapEntry("maxSpeed", maxSpeed.toString()),
        MapEntry("advanceFeatures", advanceFeatures.toString()),
        MapEntry("singleChargeRange", singleChargeRange.toString()),
        MapEntry("description", description),
        MapEntry("purpose", purpose),
      ]);
      for (var img in images) {
        formData.files.add(
          MapEntry(
            "images",
            await MultipartFile.fromFile(
              img.path,
              filename: img.path.split('/').last,
            ),
          ),
        );
      }

      final token = await TokenManager.getToken();
      if (token == null) {
        throw Exception('No token found. Please login again.');
      }
      final response = await dio.post(
        EndPoint.addCar,
        data: formData,
        options: Options(headers: {"Authorization": "Bearer $token"}, contentType: "multipart/form-data"),
      );
      return response.data;
    } on DioException catch (e) {
      final errorMessage = e.response?.data['message'] ?? "Unknown error";
      throw Exception(errorMessage);
    }
  }

  Future<Options> _getAuthOptions() async {
    final token = await TokenManager.getToken();
    return Options(
      headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      },
    );
  }
  /// 1. جلب قائمة المفضلة مع التوكين
  Future<List<RentalCar>> getFavoriteCars({String? purpose}) async {
    try {
      final options = await _getAuthOptions();
      final Map<String, dynamic> queryParams = {};

      if (purpose != null && purpose.isNotEmpty && purpose != 'All') {
        queryParams['purpose'] = purpose.toLowerCase();
      }

      final response = await dio.get(
        EndPoint.favorites,
        queryParameters: queryParams,
        options: options,
      );

      final List<dynamic> data = response.data['data'] as List;
      return data.map((e) => RentalCar.fromJson(e)).toList();
    } on DioException catch (e) {
      final errorMessage = e.response?.data['message'] ?? "Access denied or Network error";
      throw Exception(errorMessage);
    }
  }

  /// 2. إضافة سيارة للمفضلة مع التوكين
  Future<bool> addToFavorite(String carId) async {
    try {
      final options = await _getAuthOptions();
      final response = await dio.post(
        EndPoint.favorites,
        data: {"carId": carId},
        options: options,
      );
      return response.data['success'] ?? false;
    } on DioException catch (e) {
      final errorMessage = e.response?.data['message'] ?? "Failed to add to favorites";
      throw Exception(errorMessage);
    }
  }

  /// 3. حذف سيارة من المفضلة مع التوكين
  Future<bool> removeFromFavorite(String carId) async {
    try {
      final options = await _getAuthOptions();
      final response = await dio.delete(
        '${EndPoint.favorites}/$carId',
        options: options,
      );
      return response.data['success'] ?? false;
    } on DioException catch (e) {
      final errorMessage = e.response?.data['message'] ?? "Failed to remove from favorites";
      throw Exception(errorMessage);
    }
  }

  /// 4. التحقق من وجود السيارة في المفضلة مع التوكين
  Future<bool> checkIfFavorite(String carId) async {
    try {
      final options = await _getAuthOptions();
      final response = await dio.get(
        '${EndPoint.favorites}/check/$carId',
        options: options,
      );
      return response.data['isFavorite'] ?? false;
    } on DioException catch (e) {
      final errorMessage = e.response?.data['message'] ?? "Check status error";
      throw Exception(errorMessage);
    }
  }

  // Future<Car> getCarById(String catId) async {
  //   final response = await dio.post(EndPoint.carId, data: {"id" : catId});
  //   final data = response.data["data"];
  //   return Car.fromJson(data);
  // }
// final formData = FormData.fromMap({
//   "brand" : brand,
//   "model" : model,
//   "location" : location,
//   "price" : price.toString(),
//   "year" : year.toString(),
//   "carRegistrationNumber" : carRegistrationNumber,
//   "colors" : colors.toString(),
//   "fuelType" : fuelType,
//   "capacity" : capacity.toString(),
//   "engineOutput" : engineOutput.toString(),
//   "maxSpeed" : maxSpeed.toString(),
//   "advanceFeatures" : advanceFeatures.toString(),
//   "singleChargeRange" : singleChargeRange.toString(),
//   "description" : description,
//   "imagePaths" : [
//     for(var img in images)
//       await MultipartFile.fromFile(img.path, filename: img.uri.pathSegments.last),
//     ],
//   "purpose" : purpose,
// });


}
