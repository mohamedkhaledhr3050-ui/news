import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:news/data/dataSource/sources_dao.dart';
import 'package:news/data/model/sources_response/sources_response.dart';

@Named('cache')
@Injectable(as: SourcesDao)
class SourcesCacheDaoImpl implements SourcesDao{
  @override
  Future<SourcesResponse> fetchSources(String categoryId)async {
    var sourcesBox = await Hive.openBox<SourcesResponse>("sources");
    SourcesResponse sourcesResponse = sourcesBox.get(categoryId)??SourcesResponse(
      sources: []
    );
    await Hive.close();
    return sourcesResponse;
  }

}