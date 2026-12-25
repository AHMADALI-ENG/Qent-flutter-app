part of 'store_cubit.dart';

@immutable
sealed class StoreState {}

final class StoreInitial extends StoreState {}

class RegisterLoading extends StoreState {}

class RegisterLoaded extends StoreState {
  final RegisterResponse response;

  RegisterLoaded(this.response);
}

class RegisterFailure extends StoreState {
  final String message;

  RegisterFailure(this.message);
}

class LoginLoading extends StoreState {}

class LoginLoaded extends StoreState {
  final LoginResponse response;

  LoginLoaded(this.response);
}

class LoginFailure extends StoreState {
  final String message;

  LoginFailure(this.message);
}

class RentalCarLoading extends StoreState {}

class RentalCarLoaded extends StoreState {
  final List<RentalCar> cars;

  RentalCarLoaded(this.cars);
}

class RentalCarFailure extends StoreState {
  final String message;

  RentalCarFailure(this.message);
}

class AddCarLoading extends StoreState {}

class AddCarLoaded extends StoreState {
  final Map<String, dynamic> response;

  AddCarLoaded(this.response);
}

class AddCarFailure extends StoreState {
  final String message;

  AddCarFailure(this.message);
}

class FavoriteCarsLoading extends StoreState {}

class FavoriteCarsLoaded extends StoreState {
  final List<RentalCar> response;

  FavoriteCarsLoaded(this.response);
}

class FavoriteCarsFailure extends StoreState {
  final String message;

  FavoriteCarsFailure(this.message);
}

class AddFavoriteLoading extends StoreState {}

class AddFavoriteSuccess extends StoreState {
  final bool response;

  AddFavoriteSuccess(this.response);
}

class AddFavoriteFailure extends StoreState {
  final String message;

  AddFavoriteFailure(this.message);
}

class RemoveFavoriteLoading extends StoreState {}

class RemoveFavoriteSuccess extends StoreState {
  final bool response;

  RemoveFavoriteSuccess(this.response);
}

class RemoveFavoriteFailure extends StoreState {
  final String message;

  RemoveFavoriteFailure(this.message);
}

class CheckFavoriteState extends StoreState {
  final bool isFavorite;

  CheckFavoriteState({required this.isFavorite});

}

class CheckFavoriteFailure extends StoreState {
  final String message;

  CheckFavoriteFailure(this.message);

}

// class CarByIdLoading extends StoreState{}
// class CarByIdLoaded extends StoreState{
//   final Car car;
//
//   CarByIdLoaded(this.car);
//
// }
// class CarByIdFailure extends StoreState{
//   final String message;
//
//   CarByIdFailure(this.message);
//
// }

class NotificationLoading extends StoreState {}

class NotificationLoaded extends StoreState {
  // final List<dynamic> notification;
  //
  // NotificationLoaded(this.notification);
}

class NotificationError extends StoreState {
  final String response;

  NotificationError({required this.response});
}
