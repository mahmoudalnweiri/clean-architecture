import 'package:clean_archiricture_app/app/app.dart';
import 'package:clean_archiricture_app/app/dependency_injection.dart';
import 'package:material_ui/material_ui.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureAppModule();
  runApp(MyApp());
}
