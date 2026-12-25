import 'package:dio/dio.dart';

class DioHelper{

  final Dio dio = Dio(
    BaseOptions(
     baseUrl: 'http://192.168.1.6:3000/api/user',
      connectTimeout: Duration(minutes: 10),
      receiveTimeout: Duration(minutes: 10),
      headers: {"Content-Type" : 'application/json'}
    ),
  );

  void setToken(String token){
    dio.options.headers["Authorization"] = "Bearer $token";

  }

  Future<List<dynamic>> getUserNotification() async{

    try {
      final response = await dio.get('/getUserNotifications');
      if (response.statusCode == 200 && response.data["success"]) {
        print(response.data["notifications"]);
        return response.data["notifications"];
      } else {
        throw Exception("فشششششششششششل");
      }
    } on DioException catch(e){
      throw Exception(" ${e.message}خطأأأأأأأأأأأأأأأأأأأأأأأأأأأأأأ");
    }

  }
}