import 'package:bloc/bloc.dart';
import 'package:car_store/model/sale_car.dart';
import 'package:meta/meta.dart';

import '../model/rental_car.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  final List<RentalCar> rentalCar;

  SearchCubit(this.rentalCar) : super(SearchInitial());

  void search(String query) {
    try {
      emit(SearchLoading());
      final q = query.toLowerCase();
      final results1 = rentalCar
          .where(
            (car) =>
                car.brand.toLowerCase().contains(q) ||
                car.model.toLowerCase().contains(q) ||
                car.location.toLowerCase().contains(q),
          )
          .toList();
      emit(SearchLoaded(results1));
    }catch (e) {
      emit(SearchError(e.toString()));
    }
  }
}
