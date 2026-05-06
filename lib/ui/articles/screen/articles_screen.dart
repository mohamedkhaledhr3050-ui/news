import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news/model/category_model.dart';
import 'package:news/ui/articles/sourcesState/sources_state.dart';
import 'package:news/ui/articles/viewModel/sources_view_model.dart';

import 'package:news/ui/articles/widgets/articles_list.dart';

import '../../../model/sources_response/source.dart';

class ArticlesScreen extends StatefulWidget {
  final CategoryModel? category;
  final bool isSearching;
  final String? searchQuery;

  const ArticlesScreen(
    this.category, {
    super.key,
    required this.isSearching,
    this.searchQuery,
  });

  @override
  State<ArticlesScreen> createState() => _ArticlesScreenState();
}

class _ArticlesScreenState extends State<ArticlesScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isSearching &&
        widget.searchQuery != null &&
        widget.searchQuery!.isNotEmpty) {
      return ArticlesList("", searchQuery: widget.searchQuery);
    }

    // 2. حالة إننا لسه فاتحين السيرش بس متبناش حاجة (عشان ميعملش Crash)
    if (widget.isSearching &&
        (widget.searchQuery == null || widget.searchQuery!.isEmpty)) {
      return const Center(child: Text("Start searching for news..."));
    }

    // 3. حالة عرض الـ Category (تأكد إنها مش null)
    if (widget.category == null) {
      return const Center(child: Text("Select a category to view news"));
    }

    return BlocProvider(
      create: (context) =>
          SourcesViewModel()..getSources(widget.category?.id ?? ""),
      child: BlocBuilder<SourcesViewModel, SourcesState>(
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
                    ElevatedButton(onPressed: () {
                      context.read<SourcesViewModel>().getSources(widget.category?.id??"");
                    }, child: Text("Try Again")),
                  ],
                );
              }
            case SuccessState():
              {
                List<Source> sources = state.sources;
                return DefaultTabController(
                  length: sources.length,
                  child: Column(
                    children: [
                      if (!widget.isSearching)
                        TabBar(
                          labelStyle: Theme.of(
                            context,
                          ).textTheme.labelSmall?.copyWith(fontSize: 16.sp),
                          unselectedLabelStyle: Theme.of(
                            context,
                          ).textTheme.labelSmall,
                          dividerHeight: 0,
                          tabAlignment: TabAlignment.start,
                          isScrollable: true,
                          tabs: sources
                              .map((source) => Tab(text: source.name))
                              .toList(),
                        ),
                      SizedBox(height: 16.h),
                      Expanded(
                        child: TabBarView(
                          children: sources
                              .map(
                                (source) => SafeArea(
                                  child: ArticlesList(source.id ?? ""),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ],
                  ),
                );
              }
          }
        },
      ),
    );
  }
}

// return FutureBuilder(
//   future: ApiManager.getSources(widget.category!.id),
//   builder: (context, asyncSnapshot) {
//     if(asyncSnapshot.connectionState == ConnectionState.waiting){
//       // loading state
//       return Center(
//         child: CircularProgressIndicator(),
//       );
//     }
//
//     if(asyncSnapshot.hasError){
//       //error state
//       return Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text(asyncSnapshot.error.toString()),
//           ElevatedButton(onPressed: (){}, child: Text("Try Again"))
//         ],
//       );
//     }
//
//     //success state
//     var response = asyncSnapshot.data;
//     List<Source> sources = response?.sources??[];
//     return DefaultTabController(
//       length: sources.length,
//       child: Column(
//         children: [
//           if(!widget.isSearching)
//             TabBar(
//               labelStyle: Theme.of(
//                 context,
//               ).textTheme.labelSmall?.copyWith(fontSize: 16.sp),
//               unselectedLabelStyle: Theme.of(context).textTheme.labelSmall,
//               dividerHeight: 0,
//               tabAlignment: TabAlignment.start,
//               isScrollable: true,
//               tabs: sources
//                   .map((source) => Tab(text: source.name))
//                   .toList(),
//             ),
//           SizedBox(height: 16.h),
//           Expanded(
//             child: TabBarView(
//               children: sources
//                   .map((source) => SafeArea(child: ArticlesList(source.id??"")))
//                   .toList(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// );
