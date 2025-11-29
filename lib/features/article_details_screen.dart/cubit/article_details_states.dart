import 'package:news_app/features/home_screen/models/top_headlines_model.dart';

abstract class ArticleDetailsStates {}

class ArticleDetailsInitialState extends ArticleDetailsStates {}

class ArticleDetailsLoadedState extends ArticleDetailsStates {
  final Article article;
  ArticleDetailsLoadedState(this.article);
}