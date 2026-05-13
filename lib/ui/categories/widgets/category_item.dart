import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news/core/resources/assets_manager.dart';
import 'package:news/core/resources/strings_manager.dart';

import '../../../data/model/category_model.dart';

class CategoryItem extends StatelessWidget {
  CategoryModel categoryModel;
  int index;
  void Function(CategoryModel)selectedCategory;
  CategoryItem({super.key, required this.categoryModel, required this.index, required this.selectedCategory});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ()=> selectedCategory(categoryModel),
      child: Directionality(
        textDirection: index.isOdd? TextDirection.rtl: TextDirection.ltr,
        child: Container(
          height: 198.04.h,
          padding: REdgeInsetsDirectional.only(end: 16),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24.r),
            color: Theme.of(context).colorScheme.primary
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(categoryModel.image, height: 198.04.h, fit: BoxFit.cover, width: 150.w,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(categoryModel.title, style: Theme.of(context).textTheme.titleLarge,),
                  Container(
                    padding: REdgeInsetsDirectional.only(bottom: 9, top: 9, start: 16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(84.r),
                    ),
                    child: Row(
                      children: [
                        Text(
                          StringsManager.viewAll,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(width: 10.w,),
                        CircleAvatar(
                          backgroundColor: Theme.of(context).colorScheme.secondary,
                          radius: 27.r,
                          child: SvgPicture.asset(
                            matchTextDirection: true,
                            AssetsManager.arrowRight,
                            height: 24.h,
                            width: 24.w,
                            colorFilter: ColorFilter.mode(
                              Theme.of(context).colorScheme.primary,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
