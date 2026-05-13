import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news/ui/articles/widgets/bottom_sheet_widget.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../../../data/model/articles_response/article.dart';

class ArticleItem extends StatefulWidget {
  final Article article;

  const ArticleItem({required this.article, super.key});

  @override
  State<ArticleItem> createState() => _ArticleItemState();
}

class _ArticleItemState extends State<ArticleItem> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.symmetric(horizontal: 16),
      child: InkWell(
        onTap: ()=> showArticleBottomSheet(),
        child: Container(
          padding: REdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: Theme.of(context).colorScheme.primary
            )
          ),
          child: Column(
            spacing: 10.h,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: CachedNetworkImage(
                  imageUrl: widget.article.urlToImage ?? "",
                  placeholder: (context, url) => Center(child: CircularProgressIndicator(),),
                  errorWidget: (context, url, error) => Center(child: Icon(Icons.error, size: 40.sp,),),
                  width: double.infinity,
                  height: 220.h,
                  fit: BoxFit.cover,
                ),
              ),
              Text(widget.article.title??"", style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: 16.sp
              ),),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: Text("By : ${widget.article.author}", style: Theme.of(context).textTheme.titleSmall,)),
                  Text(timeago.format(DateTime.parse(widget.article.publishedAt??"")), style: Theme.of(context).textTheme.titleSmall,),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  void showArticleBottomSheet(){
    showModalBottomSheet(
      context: context,
      builder: (context)=> Padding(
        padding: REdgeInsets.all(16),
        child: BottomSheetWidget(article: widget.article,),
      ),
      useSafeArea: true,
      backgroundColor: Colors.transparent,
    );
  }
}
