import 'package:flutter/material.dart';
import 'package:news/core/remote/api/api_manager.dart';
import 'package:news/model/articles_response/article.dart';
import 'package:news/model/articles_response/articles_response.dart';

class ArticlesViewModel extends ChangeNotifier{
  String? errorMessage;
  bool isLoading = false;
  List<Article>?articles;

  Future<void> getArticles(String sourceId, String? searchQuery) async {
    isLoading = true;
    errorMessage = null;
    articles = null;
    notifyListeners();

    try{
      ArticlesResponse? response;
      if(searchQuery != null && searchQuery.isNotEmpty){
        response = await ApiManager.articlesSearch(searchQuery);
      }
      else{
        response = await ApiManager.getArticles(sourceId);
      }
      isLoading = false;

      if(response?.status != "error"){
        articles = response?.articles;
      }
      else{
        errorMessage = response?.message;
      }
      notifyListeners();
    }
    catch(e){
      isLoading = false;
      errorMessage = "No Internet Connection";
      notifyListeners();
    }
  }
}