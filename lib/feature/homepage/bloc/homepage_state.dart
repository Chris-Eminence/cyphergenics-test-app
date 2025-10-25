// states/homepage_state.dart
part of 'homepage_bloc.dart';


abstract class HomepageState {
  const HomepageState();
}

class HomepageInitial extends HomepageState {
  const HomepageInitial();
}

class HomepageLoading extends HomepageState {
  const HomepageLoading();
}

class HomepageLoaded extends HomepageState {
  final List<Crypto> cryptos;
  final bool hasReachedMax;
  final int currentPage;

  const HomepageLoaded({
    required this.cryptos,
    required this.hasReachedMax,
    required this.currentPage,
  });
}

class HomepageError extends HomepageState {
  final String message;

  const HomepageError(this.message);
}