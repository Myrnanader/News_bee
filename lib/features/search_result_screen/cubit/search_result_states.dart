import 'package:news_app/features/home_screen/models/top_headlines_model.dart';

abstract class SearchResultStates {}

class SearchResultInitialState extends SearchResultStates {}

class SearchResultLoadingState extends SearchResultStates {}

class SearchResultSuccessState extends SearchResultStates {
  final ArticlesModel articles;
  SearchResultSuccessState(this.articles);
}

class SearchResultErrorState extends SearchResultStates {
  final String error;
  SearchResultErrorState(this.error);
}