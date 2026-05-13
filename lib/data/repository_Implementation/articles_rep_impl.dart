import 'package:injectable/injectable.dart';
import 'package:news/data/dataSource/articles_dao.dart';
import 'package:news/data/model/articles_response/articles_response.dart';
import 'package:news/repository/articles_repo.dart';

@Injectable(as: ArticlesRepo)

class ArticlesRepImpl implements ArticlesRepo{
  ArticlesDao articlesDao;
  ArticlesRepImpl(this.articlesDao);

  @override
  Future<ArticlesResponse> fetchArticles(String sourceId) {
    return articlesDao.fetchArticles(sourceId);
  }

}