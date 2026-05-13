import 'package:news/data/model/articles_response/articles_response.dart';

abstract interface class ArticlesSearchDao {
  Future<ArticlesResponse?> articlesSearch(String searchQuery);
}
