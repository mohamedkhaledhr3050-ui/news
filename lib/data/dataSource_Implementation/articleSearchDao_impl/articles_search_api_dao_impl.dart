import 'package:injectable/injectable.dart';
import 'package:news/core/remote/api/api_manager.dart';
import 'package:news/data/dataSource/articles_search_dao.dart';
import 'package:news/data/model/articles_response/articles_response.dart';

@Injectable(as:ArticlesSearchDao )
class ArticlesSearchApiDaoImpl implements ArticlesSearchDao{
  ApiManager apiManager;
  ArticlesSearchApiDaoImpl(this.apiManager);

  @override
  Future<ArticlesResponse?> articlesSearch(String searchQuery) {
    return apiManager.articlesSearch(searchQuery);
  }

}