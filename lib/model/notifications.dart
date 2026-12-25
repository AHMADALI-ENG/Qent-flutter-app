class Notification{
  final String title;
  final String message;

  Notification({required this.title, required this.message});

  factory Notification.fromJson(Map<String,dynamic> json){
    return Notification(title: json['msg'], message: json['_id']);
  }
}