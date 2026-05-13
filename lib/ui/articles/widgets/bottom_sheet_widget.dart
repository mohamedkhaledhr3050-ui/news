import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news/core/resources/strings_manager.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../data/model/articles_response/article.dart';

class BottomSheetWidget extends StatelessWidget {
  final Article article;
  const BottomSheetWidget({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.circular(16.r)
      ),
      padding: REdgeInsets.all(8),
      child: Column(
        spacing: 8,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
              child: CachedNetworkImage(
                imageUrl: article.urlToImage??"",
                placeholder: (context, url) => Center(child: CircularProgressIndicator(),),
                errorWidget: (context, url, error) => Center(child: Icon(Icons.error, size: 40.sp,),),
                width: double.infinity,
                height: 220.h,
                fit: BoxFit.cover,
              )
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Text(article.description??"", style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500
              ),),
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r)
                ),
                backgroundColor: Theme.of(context).colorScheme.secondary,
              ),
              onPressed: ()=>_launchUrl(context),
              child: Text(StringsManager.viewFullArticle, style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: 16.sp
              ),),
            ),
          )
        ],
      ),
    );
  }

  Future<void> _launchUrl(BuildContext context) async {
    final rawUrl = article.url;

    if (rawUrl == null || rawUrl.isEmpty) {
      _showError(context);
      return;
    }

    final Uri url = Uri.parse(rawUrl);

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      _showError(context);
    }
  }

  void _showError(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Could not open the article')),
    );
  }

}
