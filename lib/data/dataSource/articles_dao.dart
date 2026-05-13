import 'package:news/data/model/articles_response/articles_response.dart';

abstract interface class ArticlesDao {
  Future<ArticlesResponse> fetchArticles(String sourceId);
}