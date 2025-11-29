import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/article_details_screen.dart/cubit/article_details_states.dart';
import 'package:news_app/features/home_screen/models/top_headlines_model.dart';


class ArticleDetailsCubit extends Cubit<ArticleDetailsStates> {
  ArticleDetailsCubit() : super(ArticleDetailsInitialState());

  void loadArticle(Article article) {
    emit(ArticleDetailsLoadedState(article));
  }
}