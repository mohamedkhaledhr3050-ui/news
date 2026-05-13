import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news/repository/articles_repo.dart';
import 'package:news/repository/articles_search_repo.dart';
import '../../../data/model/articles_response/articles_response.dart';
import '../articlesStates/articles_states.dart';

@injectable

class ArticlesViewModel extends Cubit<ArticlesStates>{

  ArticlesRepo articlesRepo;
  ArticlesSearchRepo articlesSearchRepo;

  ArticlesViewModel(this.articlesRepo, this.articlesSearchRepo):super(LoadingState());

  Future<void>getArticles(String sourceId, String? searchQuery)async{
    try{
      emit(LoadingState());

      ArticlesResponse? response;
      if(searchQuery != null && searchQuery.isNotEmpty){
        response = await articlesSearchRepo.articleSearch(searchQuery);
      }
      else{
        response = await articlesRepo.fetchArticles(sourceId);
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