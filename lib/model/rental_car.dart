class RentalCar {
  final String id;
  final String brand;
  final String model;
  final int price;
  final int year;
  final List<String> imageUrl;
  final String location;
  final int capacity;
  bool isFavorite;
  RentalCar({
    required this.id,
    required this.brand,
    required this.model,
    required this.price,
    required this.year,
    required this.imageUrl,
    required this.location,
    required this.capacity,
    this.isFavorite = false,

  });

  factory RentalCar.fromJson(Map<String, dynamic> json) {
    return RentalCar(
      id: json["_id"],
      brand: json["brand"],
      model: json["model"],
      price: json["price"],
      imageUrl: List<String>.from(json["images"]),
      location: json["location"],
      capacity: json["capacity"], year: json["year"],
      isFavorite: json['isFavorite'] ?? false,
    );
  }
}
