import 'package:injectable/injectable.dart';
import 'package:news/core/remote/api/internet_checker.dart';
import 'package:news/data/dataSource/sources_dao.dart';
import 'package:news/data/model/sources_response/sources_response.dart';
import 'package:news/repository/sources_repo.dart';

@Injectable(as:SourcesRepo )
class SourcesRepoImpl implements SourcesRepo{
  SourcesDao apiSourcesDao;
  SourcesDao cacheSourcesDao;
  SourcesRepoImpl(@Named('api')this.apiSourcesDao, @Named('cache')this.cacheSourcesDao);

  @override
  Future<SourcesResponse> fetchSources(String categoryId) async {
    bool isConnected = await InternetChecker.checkInternetConnection();
    if(isConnected){
      return apiSourcesDao.fetchSources(categoryId);
    }
    else{
      return cacheSourcesDao.fetchSources(categoryId);
    }
  }
  
}