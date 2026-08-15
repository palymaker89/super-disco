import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/popular_people_api.dart';
import 'popular_people_state.dart';

class PopularPeopleCubit extends Cubit<PopularPeopleState> {
  final PopularPeopleApi api;

  PopularPeopleCubit({
    required this.api,
  }) : super(const PopularPeopleInitial());

  Future<void> loadPopularPeople() async {
    emit(const PopularPeopleLoading());

    try {
      final data = await api.getPopularPeople();

      if (data.results.isEmpty) {
        emit(
          const PopularPeopleFailure(
            'No popular people were returned.',
          ),
        );
        return;
      }

      emit(PopularPeopleSuccess(data));
    } catch (error) {
      emit(
        PopularPeopleFailure(
          error.toString().replaceFirst('Exception: ', ''),
        ),
      );
    }
  }

  @override
  Future<void> close() {
    api.dispose();
    return super.close();
  }
}