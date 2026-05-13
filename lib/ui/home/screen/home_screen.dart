import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news/core/resources/assets_manager.dart';
import 'package:news/core/resources/strings_manager.dart';
import 'package:news/repository/articles_search_repo.dart';
import 'package:news/ui/articles/screen/articles_screen.dart';
import 'package:news/ui/categories/screen/categories_screen.dart';
import 'package:news/ui/home/widgets/home_drawer.dart';
import 'package:news/ui/home/widgets/search_widget.dart';

import '../../../data/model/category_model.dart';

class HomeScreen extends StatefulWidget {
  ArticlesSearchRepo articlesSearchRepo;
  HomeScreen(this.articlesSearchRepo,{super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  CategoryModel? selectedCategory;
  bool isSearching = false;
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:isSearching? SearchWidget(onClose: () {
          setState(() {
            isSearching = false;
            searchQuery = "";
          });
        }, onChanged: (value) {
          widget.articlesSearchRepo.articleSearch(searchQuery);
          setState(() {
            searchQuery = value;
          });
        },): Text(
          selectedCategory == null
              ? StringsManager.home
              : selectedCategory!.title,
          style: Theme.of(context).appBarTheme.titleTextStyle,
        ),
        actions: [
            if(!isSearching)
              IconButton(
                onPressed: (){
                  setState(() {
                    isSearching = !isSearching;
                  });
                },
                icon: SvgPicture.asset(
                  AssetsManager.search,
                  width: 24.w,
                  height: 24.h,
                  colorFilter: ColorFilter.mode(
                    Theme.of(context).colorScheme.primary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
        ],
      ),
      drawer:isSearching? null:  HomeDrawer(goToHome),
      body:isSearching? ArticlesScreen(null, isSearching: isSearching, searchQuery: searchQuery): selectedCategory == null
          ? CategoriesScreen(onCategoryClick)
          : ArticlesScreen(selectedCategory!, isSearching: isSearching,),
    );
  }

  void onCategoryClick(CategoryModel newCategory) {
    selectedCategory = newCategory;
    setState(() {});
  }

  void goToHome() {
    selectedCategory = null;
    Navigator.pop(context);
    setState(() {});
  }
}
