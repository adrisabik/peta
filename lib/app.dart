import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:peta_mobile/core/router/app_router.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:peta_mobile/core/themes/app_theme.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late GoRouter router;

  @override
  void initState() {
    super.initState();
    router = AppRouter.create(context);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'PETA',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.light,
      theme: AppTheme.lightTheme(context),
      darkTheme: AppTheme.darkTheme(context),
      locale: const Locale('id', 'ID'),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('id'), Locale('en')],
      routerConfig: router,
    );
  }
}
