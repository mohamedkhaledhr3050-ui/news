import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/core/remote/api/api_manager.dart';
import 'package:news/model/articles_response/articles_response.dart';

import '../articlesStates/articles_states.dart';
class ArticlesViewModel extends Cubit<ArticlesStates>{
  ArticlesViewModel():super(LoadingState());

  Future<void>getArticles(String sourceId, String? searchQuery)async{
    try{
      emit(LoadingState());

      ArticlesResponse? response;
      if(searchQuery != null && searchQuery.isNotEmpty){
        response = await ApiManager.articlesSearch(searchQuery);
      }
      else{
        response = await ApiManager.getArticles(sourceId);
      }

      if(response?.status != "error"){
        emit(SuccessState(response?.articles??[]));
      }
      else{
        emit(ErrorState(response?.message??""));
      }
    }
    catch(e){
      emit(ErrorState("No Internet Connection"));
    }
  }
}