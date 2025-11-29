import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/styles/app_colors.dart';
import 'package:news_app/core/styles/app_text_styles.dart';
import 'package:news_app/core/widgets/spacing_widgets.dart';
import 'package:news_app/features/article_details_screen.dart/cubit/article_details_cubit.dart';
import 'package:news_app/features/article_details_screen.dart/cubit/article_details_states.dart';

import 'package:news_app/features/home_screen/models/top_headlines_model.dart';

class ArticleDetailsScreen extends StatelessWidget {
  final Article article;
  const ArticleDetailsScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ArticleDetailsCubit()..loadArticle(article),
      child: BlocBuilder<ArticleDetailsCubit, ArticleDetailsStates>(
        builder: (context, state) {
          if (state is ArticleDetailsLoadedState) {
            final article = state.article;
            return Scaffold(
              body: SizedBox(
                width: double.infinity,
                height: double.infinity,
                child: Stack(
                  children: [
                    CachedNetworkImage(
                      width: 430.w,
                      height: 316.h,
                      imageUrl: article.urlToImage ??
                          "https://thumbs.dreamstime.com/b/news-newspapers-folded-stacked-word-wooden-block-puzzle-dice-concept-newspaper-media-press-release-42301371.jpg",
                      fit: BoxFit.fill,
                    ),
                    Positioned(
                      top: 300.h,
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height * 0.8,
                        padding: EdgeInsets.only(top: 24.h, left: 24.w, right: 24.w),
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(24.r),
                          ),
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(article.title ?? " ", style: AppTextStyles.titleStyle),
                              const HeightSpace(8),
                              Text(
                                "${article.author}. ${DateFormat('yyyy-MM-dd  kk:mm').format(article.publishedAt!)}",
                                style: AppTextStyles.grey14RegularStyle,
                              ),
                              const HeightSpace(24),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * .9,
                                child: Text(
                                  article.description ?? " ",
                                  style: AppTextStyles.black14SemiBold,
                                ),
                              ),
                              const HeightSpace(8),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          } else {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator(color: AppColors.yellowColor)),
            );
          }
        },
      ),
    );
  }
}