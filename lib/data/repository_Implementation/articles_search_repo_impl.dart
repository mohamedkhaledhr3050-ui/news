import 'package:injectable/injectable.dart';
import 'package:news/data/dataSource/articles_search_dao.dart';
import 'package:news/data/model/articles_response/articles_response.dart';
import 'package:news/repository/articles_search_repo.dart';

@Injectable(as: ArticlesSearchRepo)

class ArticlesSearchRepoImpl implements ArticlesSearchRepo{
  ArticlesSearchDao articlesSearchDao;
  ArticlesSearchRepoImpl(this.articlesSearchDao);

  @override
  Future<ArticlesResponse?> articleSearch(String searchQuery) {
    return articlesSearchDao.articlesSearch(searchQuery);
  }

}