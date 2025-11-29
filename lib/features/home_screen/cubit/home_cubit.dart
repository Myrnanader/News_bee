import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/home_screen/cubit/home_states.dart';
import 'package:news_app/features/home_screen/repo/home_repo.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit() : super(HomeInitialState());
  final HomeRepo homeRepo = HomeRepo();

  Future<void> getTopHeadlines() async {
    emit(LoadingTopHeadlinesState());
    try {
      final response = await homeRepo.getTopHeadlineArticle();
      emit(SuccessTopHeadlinesState(response));
    } catch (e) {
      emit(ErrorTopHeadlinesState(e.toString()));
    }
  }
}
