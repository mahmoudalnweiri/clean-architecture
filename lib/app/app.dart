import 'package:clean_archiricture_app/presentation/resources/routes_manager.dart';
import 'package:clean_archiricture_app/presentation/resources/theme_manager.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatefulWidget {
  // Named Constructor
  const MyApp._internal();

  // singleton or single instance
  static final MyApp _instance = MyApp._internal();

  // factory constructor
  factory MyApp() => _instance;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateRoute: RouteGenerator.getRoute,
      initialRoute: Routes.splashRoute,
      theme: getApplicationTheme(),
      
    );
  }
}
