import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news/repository/sources_repo.dart';
import 'package:news/ui/articles/sourcesState/sources_state.dart';

@injectable

class SourcesViewModel extends Cubit<SourcesState>{

  SourcesRepo sourcesRepo;

  SourcesViewModel(this.sourcesRepo):super(LoadingState());

  Future<void> getSources(String categoryId)async{
    try{
      //loading state
      emit(LoadingState());

      var response = await sourcesRepo.fetchSources(categoryId);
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