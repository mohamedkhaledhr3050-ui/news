
import '../../../data/model/articles_response/article.dart';

sealed class ArticlesStates {}

class LoadingState extends ArticlesStates{}

class ErrorState extends ArticlesStates{
  String message;
  ErrorState(this.message);
}

class SuccessState extends ArticlesStates{
  List<Article>articles;
  SuccessState(this.articles);
}