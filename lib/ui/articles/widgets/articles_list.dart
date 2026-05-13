import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news/core/DI/di.dart';
import 'package:news/ui/articles/articlesStates/articles_states.dart';
import 'package:news/ui/articles/viewModel/articles_view_model.dart';
import 'package:news/ui/articles/widgets/article_item.dart';

import '../../../data/model/articles_response/article.dart';

class ArticlesList extends StatelessWidget {
  final String sourceId;
  final String? searchQuery;

  const ArticlesList(this.sourceId, {super.key, this.searchQuery});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt.get<ArticlesViewModel>()..getArticles(sourceId, searchQuery),
      child: BlocBuilder<ArticlesViewModel, ArticlesStates>(
        builder: (context, state) {
          switch (state) {
            case LoadingState():
              {
                return Center(child: CircularProgressIndicator());
              }
            case ErrorState():
              {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      state.message,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    ElevatedButton(
                      onPressed: () {
                        context.read<ArticlesViewModel>().getArticles(
                          sourceId,
                          searchQuery,
                        );
                      },
                      child: Text("Try Again"),
                    ),
                  ],
                );
              }
            case SuccessState():
              {
                List<Article> articles = state.articles;
                return ListView.separated(
                  itemBuilder: (context, index) =>
                      ArticleItem(article: articles[index]),
                  separatorBuilder: (context, index) => SizedBox(height: 16.h),
                  itemCount: articles.length,
                );
              }
          }
        },
      ),
    );
  }
}
