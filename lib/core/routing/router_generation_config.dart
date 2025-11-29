import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/features/article_details_screen.dart/article_details_screen.dart';
import 'package:news_app/features/home_screen/cubit/home_cubit.dart';
import 'package:news_app/features/home_screen/models/top_headlines_model.dart';
import 'package:news_app/features/home_screen/ui/home_screen.dart';
import 'package:news_app/features/search_result_screen/cubit/search_result_cubit.dart';
import 'package:news_app/features/search_result_screen/ui/search_result_screen.dart';
import 'package:news_app/core/routing/app_routes.dart';

class RouterGenerationConfig {
  static GoRouter goRouter = GoRouter(
    initialLocation: AppRoutes.homeScreen,
    routes: [
      GoRoute(
        path: AppRoutes.homeScreen,
        name: AppRoutes.homeScreen,
        builder: (context, state) =>
            BlocProvider(create: (context) => HomeCubit(), child: HomeScreen()),
      ),
      GoRoute(
        path: AppRoutes.searchResultsScreen,
        name: AppRoutes.searchResultsScreen,
        builder: (context, state) {
          String query = state.extra as String;
          return BlocProvider(
            create: (context) => SearchResultCubit(),
            child: SearchResultScreen(query: query),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.articleDetailsScreen,
        name: AppRoutes.articleDetailsScreen,
        builder: (context, state) {
          Article article = state.extra as Article;
          return ArticleDetailsScreen(article: article);
        },
      ),
    ],
  );
}
