class Car {
  final String id;
  final String brand;
  final String model;
  final int price;
  final int year;
  final List<String> imageUrl;
  final String location;
  final String carRegistrationNumber;
  final String fuelType;
  final List<dynamic> advanceFeatures;
  final int capacity;
  final int engineOutput;
  final int maxSpeed;
  final int singleChargeRange;
  Car({
    required this.id,
    required this.brand,
    required this.model,
    required this.price,
    required this.year,
    required this.imageUrl,
    required this.location,
    required this.carRegistrationNumber,
    required this.fuelType,
    required this.advanceFeatures,
    required this.capacity,
    required this.engineOutput,
    required this.maxSpeed,
    required this.singleChargeRange,
  });

  factory Car.fromJson(Map<String, dynamic> json) {
    return Car(
      id: json["_id"],
      brand: json["brand"],
      model: json["model"],
      price: json["price"],
      imageUrl: List<String>.from(json["images"]),
      location: json["location"],
      capacity: json["capacity"],
      year: json["year"],
      singleChargeRange: json["singleChargeRange"],
      advanceFeatures: json["advanceFeatures"],
      carRegistrationNumber: json["carRegistrationNumber"],
      engineOutput: json["engineOutput"],
      fuelType: json["fuelType"],
      maxSpeed: json["maxSpeed"],
    );
  }


}
