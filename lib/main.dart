import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_ce/hive.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:news/core/DI/di.dart';
import 'package:news/core/providers/theme_provider.dart';
import 'package:news/core/remote/api/api_manager.dart';
import 'package:news/core/remote/local/prefs_manager.dart';
import 'package:news/core/resources/app_theme.dart';
import 'package:news/core/resources/routes_manager.dart';
import 'package:news/data/dataSource_Implementation/articleSearchDao_impl/articles_search_api_dao_impl.dart';
import 'package:news/data/model/sources_response/source.dart';
import 'package:news/data/model/sources_response/sources_response.dart';
import 'package:news/data/repository_Implementation/articles_search_repo_impl.dart';
import 'package:news/ui/home/screen/home_screen.dart';
import 'package:provider/provider.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  ApiManager.init();
  configureDependencies();
  await Hive.initFlutter();
  Hive.registerAdapter(SourcesResponseAdapter());
  Hive.registerAdapter(SourceAdapter());
  await PrefsManager.init();
  runApp(
    ChangeNotifierProvider(
      child: const MyApp(),
      create: (context) => ThemeProvider()..initTheme(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ThemeProvider>(context);
    return ScreenUtilInit(
      designSize: Size(393, 852),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: provider.mode,
          debugShowCheckedModeBanner: false,
          title: 'News App',
          initialRoute: RoutesManager.home,
          routes: {RoutesManager.home: (_) => HomeScreen(ArticlesSearchRepoImpl(ArticlesSearchApiDaoImpl(ApiManager())))},
        );
      },
    );
  }
}
