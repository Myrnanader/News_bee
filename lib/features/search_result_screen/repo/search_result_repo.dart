import 'dart:developer';
import 'package:news_app/core/constants/constants.dart';
import 'package:news_app/core/networking/api_endpoints.dart';
import 'package:news_app/core/networking/dio_helper.dart';
import 'package:news_app/features/home_screen/models/top_headlines_model.dart';

class SearchResultRepo {
  Future<ArticlesModel> searchItemByName(String query) async {
    try {
      final response = await DioHelper.getRequest(
        endPoint: ApiEndpoints.searchEndpoint,
        query: {
          "apiKey": ApiConstants.newsApiKey,
          "q": query,
          "language": ApiConstants.lang,
        },
      );

      if (response.statusCode == 200) {
        ArticlesModel model = ArticlesModel.fromJson(response.data);
        log(model.totalResults.toString());
        return model;
      } else {
        throw Exception("Failed to load search results");
      }
    } catch (e) {
      log(e.toString());
      return Future.error(e.toString());
    }
  }
}