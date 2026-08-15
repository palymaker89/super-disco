import '../models/popular_people.dart';

sealed class PopularPeopleState {
  const PopularPeopleState();
}

class PopularPeopleInitial extends PopularPeopleState {
  const PopularPeopleInitial();
}

class PopularPeopleLoading extends PopularPeopleState {
  const PopularPeopleLoading();
}

class PopularPeopleSuccess extends PopularPeopleState {
  final PopularPeopleResponse data;

  const PopularPeopleSuccess(this.data);
}

class PopularPeopleFailure extends PopularPeopleState {
  final String message;

  const PopularPeopleFailure(this.message);
}