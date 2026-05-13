import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:news/core/remote/api/api_manager.dart';
import 'package:news/data/dataSource/sources_dao.dart';
import 'package:news/data/model/sources_response/sources_response.dart';

@Named("api")
@Injectable(as: SourcesDao)

class SourcesApiDaoImpl implements SourcesDao{
  ApiManager apiManager;
  SourcesApiDaoImpl(this.apiManager); //constructor injection

  @override
  Future<SourcesResponse> fetchSources(String categoryId) async {
    SourcesResponse sourcesResponse = await ApiManager().getSources(categoryId);
    if(sourcesResponse.status != "error"){
      var sourcesBox = await Hive.openBox<SourcesResponse>("sources");
      await sourcesBox.put(categoryId, sourcesResponse);
      await sourcesBox.close();
    }
    return sourcesResponse;
  }
  
}