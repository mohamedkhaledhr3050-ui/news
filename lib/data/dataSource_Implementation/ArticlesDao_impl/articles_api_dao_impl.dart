import 'package:injectable/injectable.dart';
import 'package:news/core/remote/api/api_manager.dart';
import 'package:news/data/dataSource/articles_dao.dart';
import 'package:news/data/model/articles_response/articles_response.dart';

@Injectable(as: ArticlesDao)

class ArticlesApiDaoImpl implements ArticlesDao{
  ApiManager apiManager;
  ArticlesApiDaoImpl(this.apiManager);

  @override
  Future<ArticlesResponse> fetchArticles(String sourceId) {
    return apiManager.getArticles(sourceId);
  }

}