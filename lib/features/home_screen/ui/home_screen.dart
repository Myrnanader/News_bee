import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/constants/constants.dart';
import 'package:news_app/features/home_screen/cubit/home_cubit.dart';
import 'package:news_app/features/home_screen/cubit/home_states.dart';
import 'package:news_app/features/home_screen/models/top_headlines_model.dart';
import 'package:news_app/features/home_screen/repo/home_repo.dart';
import 'package:news_app/features/home_screen/widgets/article_card_widget.dart';
import 'package:news_app/features/home_screen/widgets/custom_category_item_widget.dart';
import 'package:news_app/features/home_screen/widgets/search_text_feild_widget.dart';
import 'package:news_app/features/home_screen/widgets/top_headline_item_widget.dart';
import 'package:news_app/core/routing/app_routes.dart';
import 'package:news_app/core/styles/app_colors.dart';
import 'package:news_app/core/styles/app_text_styles.dart';
import 'package:news_app/core/widgets/spacing_widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    //HomeScreenServices().getTopHeadlineArticle();
    super.initState();
    context.read<HomeCubit>().getTopHeadlines();

    // DioHelper.getRequest(
    //   endPoint: ApiEndpoints.topHeadlinesEndpoint,
    //   query: {
    //     "apiKey" : ApiConstants.newsApiKey,
    //     "country" : "us"
    //   },
    // );
  }

  @override
  Widget build(BuildContext context) {
    String selectedCategory = '';
    List<String> categories = [
      'travel',
      'technology',
      'business',
      'entertainment',
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        toolbarHeight: 120.h,
        title: Text(
          "explore".tr(),
          style: AppTextStyles.titleStyle.copyWith(
            color: AppColors.yellowColor,
            fontSize: 32.sp,
          ),
        ),
        actions: [
          SearchTextFieldWidget(),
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
      body: BlocBuilder<HomeCubit, HomeStates>(
        builder: (context, state) {
          if (state is LoadingTopHeadlinesState) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.yellowColor),
            );
          } else if (state is ErrorTopHeadlinesState) {
            return Center(child: Text(state.error.toString()));
          } else if (state is SuccessTopHeadlinesState) {
            ArticlesModel topHeadlinesModel = state.topHeadlines;
            return Column(
              children: [
                const HeightSpace(16),
                Padding(
                  padding: EdgeInsetsDirectional.only(start: 32.w),
                  child: SizedBox(
                    height: 40.h,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        final category = categories[index];
                        return CustomCategoryItemWidget(
                          title: category.tr(),
                          isSelected: selectedCategory == category,
                          onPressed: () {
                            setState(() {
                              selectedCategory = category;
                            });
                            GoRouter.of(context).pushNamed(
                              AppRoutes.searchResultsScreen,
                              extra: category,
                            );
                          },
                        );
                      },
                    ),
                  ),
                ),
                const HeightSpace(24),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32.w),
                  child: Column(
                    children: [
                      TopHeadlineItemWidget(
                        title: topHeadlinesModel.articles![0].title ?? " ",
                        authorName:
                            topHeadlinesModel.articles![0].author ??
                            Text(
                              "Unkown author",
                              style: AppTextStyles.titleStyle.copyWith(
                                color: AppColors.yellowColor,
                              ),
                            ).toString(),
                        date: DateFormat(
                          'yyyy-MM-dd  kk:mm',
                        ).format(topHeadlinesModel.articles![0].publishedAt!),
                        imageUrl: topHeadlinesModel.articles![0].urlToImage,
                      ),
                    ],
                  ),
                ),

                const HeightSpace(24),
                Expanded(
                  child: ListView.builder(
                    itemCount: topHeadlinesModel.articles!.length,
                    itemBuilder: (context, index) {
                      Article article = topHeadlinesModel.articles![index];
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
                style: AppTextStyles.titleStyle.copyWith(
                  color: AppColors.yellowColor,
                ),
              ),
            );
          }
        },
      ),
    );
  }
}
