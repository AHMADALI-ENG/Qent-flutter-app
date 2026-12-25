import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../core/api/dio_consumer.dart';
import '../model/car.dart';
import '../model/sale_car.dart';

part 'sale_state.dart';

class SaleCubit extends Cubit<SaleState> {
  final DioConsumer api;

  SaleCubit(this.api) : super(SaleInitial());

  Future<void> fetchCarsSale() async{
    emit(SaleCarLoading());
    try {
      final cars = await api.getAllSaleCars();
      print("&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&${cars}");
      emit(SaleCarLoaded(List.from(cars)));
    } catch (e) {
      emit(SaleCarFailure(e.toString()));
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
