import 'package:news_app/features/home_screen/models/top_headlines_model.dart';

abstract class HomeStates {}

class HomeInitialState extends HomeStates {}

class LoadingTopHeadlinesState extends HomeStates {}

class SuccessTopHeadlinesState extends HomeStates {
  final ArticlesModel topHeadlines;
  SuccessTopHeadlinesState(this.topHeadlines);
}

class ErrorTopHeadlinesState extends HomeStates {
  final String error;

  ErrorTopHeadlinesState(this.error);

}
