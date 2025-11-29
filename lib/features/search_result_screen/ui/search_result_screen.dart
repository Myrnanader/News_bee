import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:news_app/core/constants/constants.dart';
import 'package:news_app/core/styles/app_colors.dart';
import 'package:news_app/core/styles/app_text_styles.dart';
import 'package:news_app/core/widgets/spacing_widgets.dart';
import 'package:news_app/features/home_screen/models/top_headlines_model.dart';
import 'package:news_app/features/home_screen/widgets/article_card_widget.dart';
import 'package:news_app/features/search_result_screen/cubit/search_result_cubit.dart';
import 'package:news_app/features/search_result_screen/cubit/search_result_states.dart';

class SearchResultScreen extends StatefulWidget {
  final String query;
  const SearchResultScreen({super.key, required this.query});

  @override
  State<SearchResultScreen> createState() => _SearchResultScreenState();
}

class _SearchResultScreenState extends State<SearchResultScreen> {
  @override
  void initState() {
    super.initState();
    context.read<SearchResultCubit>().searchItem(widget.query);
  }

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
                context.setLocale(const Locale('ar'));
              } else {
                context.setLocale(const Locale('en'));
              }
              ApiConstants.lang = context.locale.languageCode;
            },
            icon: const Icon(Icons.language),
            color: AppColors.yellowColor,
          ),
        ],
      ),
      body: BlocBuilder<SearchResultCubit, SearchResultStates>(
        builder: (context, state) {
          if (state is SearchResultLoadingState) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.yellowColor),
            );
          } else if (state is SearchResultErrorState) {
            return Center(child: Text(state.error));
          } else if (state is SearchResultSuccessState) {
            ArticlesModel model = state.articles;
            if (model.totalResults == 0) {
              return Center(child: Text("no_result".tr()));
            }
            return Column(
              children: [
                const HeightSpace(24),
                Expanded(
                  child: ListView.builder(
                    itemCount: model.articles!.length,
                    itemBuilder: (context, index) {
                      Article article = model.articles![index];
                      return ArticleCardWidget(article: article);
                    },
                  ),
                ),
              ],
            );
          } else {
            return Center(
              child: Text(
                "Something went wrong",
                style: AppTextStyles.black14SemiBold,
              ),
            );
          }
        },
      ),
    );
  }
}