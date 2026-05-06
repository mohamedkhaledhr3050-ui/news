import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news/model/articles_response/article.dart';
import 'package:news/ui/articles/articlesStates/articles_states.dart';
import 'package:news/ui/articles/viewModel/articles_view_model.dart';
import 'package:news/ui/articles/widgets/article_item.dart';

class ArticlesList extends StatelessWidget {
  final String sourceId;
  final String? searchQuery;

  const ArticlesList(this.sourceId, {super.key, this.searchQuery});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ArticlesViewModel()..getArticles(sourceId, searchQuery),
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

// return FutureBuilder(
//   future: (searchQuery != null && searchQuery!.isNotEmpty)? ApiManager.articlesSearch(searchQuery!):ApiManager.getArticles(sourceId),
//   builder: (context, snapshot) {
//     if(snapshot.connectionState == ConnectionState.waiting){
//       return Center(
//         child: CircularProgressIndicator(),
//       );
//     }
//
//     if(snapshot.hasError){
//       return Column(
//         children: [
//           Text(snapshot.error.toString()),
//           ElevatedButton(onPressed: (){}, child:Text("Try Again") )
//         ],
//       );
//     }
//     var response = snapshot.data;
//     List<Article>articles = response?.articles??[];
//     return ListView.separated(
//       itemBuilder: (context, index) => ArticleItem(article: articles[index],),
//       separatorBuilder: (context, index) => SizedBox(height: 16.h,),
//       itemCount: articles.length,
//     );
//   },
// );

// return ChangeNotifierProvider(
//   create: (context) => ArticlesViewModel()..getArticles(sourceId, searchQuery),
//   child: Consumer<ArticlesViewModel>(
//     builder: (context, viewModel, child) {
//       if(viewModel.isLoading){
//         return Center(child: CircularProgressIndicator(),);
//       }
//
//       else if(viewModel.errorMessage != null){
//         return SizedBox(
//           width: double.infinity,
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(viewModel.errorMessage!, style: Theme.of(context).textTheme.titleMedium,),
//               ElevatedButton(onPressed: () {
//                 viewModel.getArticles(sourceId, searchQuery);
//               }, child: Text("Try Again")),
//             ],
//           ),
//         );
//       }
//
//       List<Article>articles = viewModel.articles??[];
//       return ListView.separated(
//         itemBuilder: (context, index) => ArticleItem(article: articles[index],),
//         separatorBuilder: (context, index) => SizedBox(height: 16.h,),
//         itemCount: articles.length,
//       );
//
//     },
//   ),
// );
