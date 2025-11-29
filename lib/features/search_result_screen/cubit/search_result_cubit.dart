import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/search_result_screen/cubit/search_result_states.dart';
import 'package:news_app/features/search_result_screen/repo/search_result_repo.dart';

class SearchResultCubit extends Cubit<SearchResultStates> {
  SearchResultCubit() : super(SearchResultInitialState());

  final SearchResultRepo repo = SearchResultRepo();

  Future<void> searchItem(String query) async {
    emit(SearchResultLoadingState());
    try {
      final result = await repo.searchItemByName(query);
      emit(SearchResultSuccessState(result));
    } catch (e) {
      emit(SearchResultErrorState(e.toString()));
    }
  }
}