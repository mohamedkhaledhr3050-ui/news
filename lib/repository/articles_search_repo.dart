import 'package:news/data/model/articles_response/articles_response.dart';

abstract interface class ArticlesSearchRepo {
  Future<ArticlesResponse?>articleSearch(String searchQuery);
}