import 'package:news/data/model/sources_response/sources_response.dart';

abstract interface class SourcesRepo {
  Future<SourcesResponse> fetchSources(String categoryId);
}
