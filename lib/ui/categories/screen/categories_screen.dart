import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news/core/resources/strings_manager.dart';
import 'package:news/ui/categories/widgets/category_item.dart';

import '../../../data/model/category_model.dart';

class CategoriesScreen extends StatelessWidget {
  void Function(CategoryModel) selectedCategory;

  CategoriesScreen(this.selectedCategory, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            StringsManager.welcome,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 16.h),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) => CategoryItem(
                categoryModel: CategoryModel.categories[index],
                index: index,
                selectedCategory: selectedCategory,
              ),
              separatorBuilder: (context, index) => SizedBox(height: 16.h),
              itemCount: CategoryModel.categories.length,
            ),
          ),
        ],
      ),
    );
  }
}
