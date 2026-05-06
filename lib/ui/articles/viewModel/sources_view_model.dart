import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/core/remote/api/api_manager.dart';
import 'package:news/ui/articles/sourcesState/sources_state.dart';

class SourcesViewModel extends Cubit<SourcesState>{
  SourcesViewModel():super(LoadingState());

  Future<void> getSources(String categoryId)async{
    try{
      //loading state
      emit(LoadingState());

      var response = await ApiManager.getSources(categoryId);
      if(response.status != "error"){
        //success state
        emit(SuccessState(response.sources??[]));
      }
      else{
        //server error state
        emit(ErrorState(response.message??""));
      }
    }
    catch(e){
      //runtime error state
      emit(ErrorState("No Internet Connection"));
    }
  }
}