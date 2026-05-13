// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../data/dataSource/articles_dao.dart' as _i631;
import '../../data/dataSource/articles_search_dao.dart' as _i57;
import '../../data/dataSource/sources_dao.dart' as _i737;
import '../../data/dataSource_Implementation/ArticlesDao_impl/articles_api_dao_impl.dart'
    as _i754;
import '../../data/dataSource_Implementation/articleSearchDao_impl/articles_search_api_dao_impl.dart'
    as _i810;
import '../../data/dataSource_Implementation/sourcesDao_impl/sources_api_dao_impl.dart'
    as _i795;
import '../../data/dataSource_Implementation/sourcesDao_impl/sources_cache_dao_impl.dart'
    as _i521;
import '../../data/repository_Implementation/articles_rep_impl.dart' as _i347;
import '../../data/repository_Implementation/articles_search_repo_impl.dart'
    as _i107;
import '../../data/repository_Implementation/sources_repo_impl.dart' as _i1034;
import '../../repository/articles_repo.dart' as _i707;
import '../../repository/articles_search_repo.dart' as _i106;
import '../../repository/sources_repo.dart' as _i396;
import '../../ui/articles/viewModel/articles_view_model.dart' as _i15;
import '../../ui/articles/viewModel/sources_view_model.dart' as _i856;
import '../remote/api/api_manager.dart' as _i384;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i384.ApiManager>(() => _i384.ApiManager());
    gh.factory<_i737.SourcesDao>(
      () => _i521.SourcesCacheDaoImpl(),
      instanceName: 'cache',
    );
    gh.factory<_i57.ArticlesSearchDao>(
      () => _i810.ArticlesSearchApiDaoImpl(gh<_i384.ApiManager>()),
    );
    gh.factory<_i631.ArticlesDao>(
      () => _i754.ArticlesApiDaoImpl(gh<_i384.ApiManager>()),
    );
    gh.factory<_i737.SourcesDao>(
      () => _i795.SourcesApiDaoImpl(gh<_i384.ApiManager>()),
      instanceName: 'api',
    );
    gh.factory<_i106.ArticlesSearchRepo>(
      () => _i107.ArticlesSearchRepoImpl(gh<_i57.ArticlesSearchDao>()),
    );
    gh.factory<_i707.ArticlesRepo>(
      () => _i347.ArticlesRepImpl(gh<_i631.ArticlesDao>()),
    );
    gh.factory<_i396.SourcesRepo>(
      () => _i1034.SourcesRepoImpl(
        gh<_i737.SourcesDao>(instanceName: 'api'),
        gh<_i737.SourcesDao>(instanceName: 'cache'),
      ),
    );
    gh.factory<_i856.SourcesViewModel>(
      () => _i856.SourcesViewModel(gh<_i396.SourcesRepo>()),
    );
    gh.factory<_i15.ArticlesViewModel>(
      () => _i15.ArticlesViewModel(
        gh<_i707.ArticlesRepo>(),
        gh<_i106.ArticlesSearchRepo>(),
      ),
    );
    return this;
  }
}
