part of 'homepage_bloc.dart';

abstract class HomepageEvent {
  const HomepageEvent();
}

class HomepageFetch extends HomepageEvent {
  const HomepageFetch();
}

class HomepageLoadMore extends HomepageEvent {
  const HomepageLoadMore();
}