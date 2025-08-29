import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:news/articles_search.dart';
import 'package:news/core/theme_provider.dart';
import 'package:news/core/themeing.dart';
import 'package:news/home_screen.dart';
import 'package:news/models/article_model.dart';
import 'package:news/models/source_model.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(SourceResponseAdapter());
  Hive.registerAdapter(SourceAdapter());
  Hive.registerAdapter(ArticleResponseAdapter());
  Hive.registerAdapter(ArticleAdapter());
  await EasyLocalization.ensureInitialized();
  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: Locale('en'),
      startLocale: Locale("en"),
      child: ChangeNotifierProvider(
          create: (context) => ThemeProvider(), child: MyApp()),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ThemeProvider>(context);
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          theme: Themeing.lightTheme(),
          darkTheme: Themeing.darkTheme(),
          themeMode: provider.themeMode,
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          debugShowCheckedModeBanner: false,
          routes: {
            HomeScreen.routeName: (context) => HomeScreen(),
            ArticlesSearch.routeName: (contetxt) => ArticlesSearch()
          },
          initialRoute: HomeScreen.routeName,
        );
      },
    );
  }
}
