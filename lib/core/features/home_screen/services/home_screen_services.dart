import 'dart:developer';

import 'package:news_app/core/constants/constants.dart';
import 'package:news_app/core/features/home_screen/models/top_headlines_model.dart';
import 'package:news_app/core/networking/api_endpoints.dart';
import 'package:news_app/core/networking/dio_helper.dart';

class HomeScreenServices {
  getTopHeadlineArticle() async {
    try {
      final response = await DioHelper.getRequest(
        endPoint: ApiEndpoints.topHeadlinesEndpoint,
        query: {"apiKey": ApiConstants.newsApiKey, "country": "us"},
      );

      if (response.statusCode == 200) {
        ArticlesModel topHeadlinesModel = ArticlesModel.fromJson(
          response.data,
        );
        log(topHeadlinesModel.totalResults.toString());
        return topHeadlinesModel;
      }
    } catch (e) {
      log(e.toString());
      return Future.error(e.toString());
    }
  }
}
