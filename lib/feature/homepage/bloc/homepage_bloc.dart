// bloc/homepage_bloc.dart
import 'dart:async';
import 'package:bloc/bloc.dart';

import '../models/crypto_model.dart';
import '../repo/fetch_list_of_crypto_repo.dart';

part 'homepage_event.dart';
part 'homepage_state.dart';

class HomepageBloc extends Bloc<HomepageEvent, HomepageState> {
  static const int _itemsPerPage = 10;
  List<Crypto> _allCryptos = [];

  HomepageBloc() : super(const HomepageInitial()) {
    on<HomepageFetch>(_onHomepageFetch);
    on<HomepageLoadMore>(_onHomepageLoadMore);
  }

  Future<void> _onHomepageFetch(
      HomepageFetch event,
      Emitter<HomepageState> emit,
      ) async {
    try {
      emit(const HomepageLoading());

      final response = await CryptoService.fetchCryptos();
      _allCryptos = response.result;

      // Take only first 10 items for initial load
      final initialCryptos = _allCryptos.take(_itemsPerPage).toList();
      final hasReachedMax = _allCryptos.length <= _itemsPerPage;

      emit(HomepageLoaded(
        cryptos: initialCryptos,
        hasReachedMax: hasReachedMax,
        currentPage: 1,
      ));
    } catch (e) {
      emit(HomepageError(e.toString()));
    }
  }

  Future<void> _onHomepageLoadMore(
      HomepageLoadMore event,
      Emitter<HomepageState> emit,
      ) async {
    if (state is! HomepageLoaded) return;

    final currentState = state as HomepageLoaded;
    if (currentState.hasReachedMax) return;

    try {
      final nextPage = currentState.currentPage + 1;
      final startIndex = (nextPage - 1) * _itemsPerPage;

      if (startIndex >= _allCryptos.length) {
        emit(HomepageLoaded(
          cryptos: currentState.cryptos,
          hasReachedMax: true,
          currentPage: currentState.currentPage,
        ));
        return;
      }

      final endIndex = startIndex + _itemsPerPage;
      final newCryptos = _allCryptos.sublist(
        startIndex,
        endIndex > _allCryptos.length ? _allCryptos.length : endIndex,
      );

      final updatedCryptos = [...currentState.cryptos, ...newCryptos];
      final hasReachedMax = endIndex >= _allCryptos.length;

      emit(HomepageLoaded(
        cryptos: updatedCryptos,
        hasReachedMax: hasReachedMax,
        currentPage: nextPage,
      ));
    } catch (e) {
      emit(HomepageError(e.toString()));
    }
  }
}