import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/constants/constants.dart';
import 'package:news_app/core/features/home_screen/models/top_headlines_model.dart';
import 'package:news_app/core/features/home_screen/widgets/article_card_widget.dart';
import 'package:news_app/core/features/search_result_screen/services/search_result_services.dart';
import 'package:news_app/core/styles/app_colors.dart';
import 'package:news_app/core/styles/app_text_styles.dart';
import 'package:news_app/core/widgets/spacing_widgets.dart';

class SearchResultScreen extends StatelessWidget {
  final String query;
  const SearchResultScreen({super.key,required this.query});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        title: Text("search_result".tr(), style: AppTextStyles.black14SemiBold),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              if (context.locale.languageCode == 'en') {
                context.setLocale(Locale('ar'));
              } else {
                context.setLocale(Locale('en'));
              }
              ApiConstants.lang = context.locale.languageCode;
            },
            icon: Icon(Icons.language),
            color: AppColors.yellowColor,
          ),
        ],
      ),

      body: FutureBuilder(
        future: SearchResultServices().searchItemByName(query),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.yellowColor),
            );
          }
          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }
          if (snapshot.hasData) {
            ArticlesModel topHeadlinesModel = snapshot.data! as ArticlesModel;
            if (topHeadlinesModel.totalResults == 0) {
              return Center(child: Text("no_result".tr()));
            }
            return Column(
              children: [
                const HeightSpace(24),
                Expanded(
                  child: ListView.builder(
                    itemCount: topHeadlinesModel.articles!.length,
                    itemBuilder: (context, index) {
                      Article article = topHeadlinesModel.articles![index];
                      return ArticleCardWidget(
                        article: article
                      );
                    },
                  ),
                ),
              ],
            );
          }
          return Center(
            child: Text(
              "Something went wrong",
              style: AppTextStyles.black14SemiBold,
            ),
          );
        },
      ),
    );
  }
}
