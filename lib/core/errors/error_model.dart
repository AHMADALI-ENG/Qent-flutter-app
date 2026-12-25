
import '../api/end_points.dart';

class ErrorModel {
  final bool success;
  final String message;

  ErrorModel({required this.success, required this.message});
  factory ErrorModel.fromJson(Map<String,dynamic> jsonData)
  {
    return ErrorModel(success: jsonData["success"], message: jsonData["message"]);
  }
}