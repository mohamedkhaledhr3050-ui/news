
import '../../../data/model/sources_response/source.dart';

sealed class SourcesState {}

class LoadingState extends SourcesState{}

class ErrorState extends SourcesState{
  String message;
  ErrorState(this.message);
}

class SuccessState extends SourcesState{
  List<Source>sources;
  SuccessState(this.sources);
}
