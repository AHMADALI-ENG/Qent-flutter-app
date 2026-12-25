part of 'search_cubit.dart';

@immutable
sealed class SearchState {}

final class SearchInitial extends SearchState {}
final class SearchLoading extends SearchState{}
final class SearchLoaded extends SearchState {
  final List<RentalCar> result;

  SearchLoaded(this.result);
}
final class SearchError extends SearchState{
  final String message;

  SearchError(this.message);
}
