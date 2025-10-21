import 'package:flutter/services.dart';
import 'package:structure/utils/basic_exports.dart';
import 'package:structure/utils/routes/routes.dart';
import 'package:structure/view_model/providers/initilize_provider.dart';
import 'package:structure/view_model/theme_provider.dart/theme_provider.dart';
import 'package:structure/utils/basic_exports.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarBrightness: Brightness.light,
      // statusBarIconBrightness: Brightness.dark,
    ),
  );

  await ScreenUtil.ensureScreenSize();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) async {
    runApp(const ScreenUtilAppWrapper());
  });
}

class ScreenUtilAppWrapper extends StatelessWidget {
  const ScreenUtilAppWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      useInheritedMediaQuery: true,
      ensureScreenSize: true,
      builder: (context, child) {
        //ScreenUtil initialized, we can safely create the provider.
        return FutureBuilder(
          future: _initThemeProvider(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const MaterialApp(
                home: Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                ),
              );
            }

            final themeProvider = snapshot.data!;
            return MultiProvider(
              providers: [
                ChangeNotifierProvider.value(value: themeProvider),
                ...InitializeProvider.createChangeNotifierProvider,
              ],
              child: const MyApp(),
            );
          },
        );
      },
    );
  }

  Future<ThemeProvider> _initThemeProvider() async {
    final themeProvider = ThemeProvider();
    await themeProvider.loadTheme();
    return themeProvider;
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      title: 'Quran Learning App',

      theme: themeProvider.currentTheme,
      debugShowCheckedModeBanner: false,
      onGenerateRoute: Routes.onGenerateRoute,
      initialRoute: RouteName.splash,
    );
  }
}
