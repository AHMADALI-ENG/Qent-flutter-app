class LoginResponse{
  final bool success;
  final Map<String,dynamic> user;
  final String token;
  final String message;

  LoginResponse({required this.success, required this.user, required this.token, required this.message});


  factory LoginResponse.fromJson(Map<String,dynamic> json){
    return LoginResponse(success: json["success"], user: json["user"], token: json["token"], message: json["message"]);
  }

}