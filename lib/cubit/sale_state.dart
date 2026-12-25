part of 'sale_cubit.dart';

@immutable
sealed class SaleState {}

final class SaleInitial extends SaleState {}
class SaleCarLoading extends SaleState{}
class SaleCarLoaded extends SaleState{
  final List<SaleCar> cars;

  SaleCarLoaded(this.cars);

}
class SaleCarFailure extends SaleState{
  final String message;

  SaleCarFailure(this.message);
}

// class CarByIdLoading extends SaleState{}
// class CarByIdLoaded extends SaleState{
//   final Car car;
//
//   CarByIdLoaded(this.car);
//
// }
// class CarByIdFailure extends SaleState{
//   final String message;
//
//   CarByIdFailure(this.message);
//
// }