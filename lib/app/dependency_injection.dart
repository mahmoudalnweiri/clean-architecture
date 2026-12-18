import 'package:clean_archiricture_app/app/shared_preferences.dart';
import 'package:clean_archiricture_app/data/data_source/remote_data_source.dart';
import 'package:clean_archiricture_app/data/network/app_api.dart';
import 'package:clean_archiricture_app/data/network/dio_factory.dart';
import 'package:clean_archiricture_app/data/network/internet_checker.dart';
import 'package:clean_archiricture_app/data/repository_implementation/repository_impl.dart';
import 'package:clean_archiricture_app/domain/repository/repository.dart';
import 'package:clean_archiricture_app/domain/usecase/login_usecase.dart';
import 'package:clean_archiricture_app/presentation/features/login/view_model/login_view_model.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {}

Future<void> configureAppModule() async {
  final sharedPreferences = await SharedPreferences.getInstance();

  getIt.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // ----------------------------- App ----------------------------- //
  getIt.registerLazySingleton<SharedPrefs>(
    () => SharedPrefs(sharedPrefs: getIt<SharedPreferences>()),
  );

  // ----------------------------- Data ----------------------------- //
  getIt.registerLazySingleton<InternetChecker>(
    () => InternetCheckerImpl(connection: InternetConnection()),
  );

  getIt.registerLazySingleton<Dio>(
    () => DioFactory(sharedPrefs: getIt<SharedPrefs>()).getDio(),
  );

  getIt.registerLazySingleton<AppServiceClient>(
    () => AppServiceClient(getIt<Dio>()),
  );

  getIt.registerLazySingleton<RemoteDataSourceImpl>(
    () => RemoteDataSourceImpl(appServiceClient: getIt<AppServiceClient>()),
  );

  // ----------------------------- Domain ----------------------------- //
  getIt.registerLazySingleton<Repository>(
    () => RepositoryImpl(
      remoteDataSource: getIt<RemoteDataSourceImpl>(),
      internetChecker: getIt<InternetChecker>(),
    ),
  );
}

void configureLoginModule() {
  //  We check whether the instance is already registered in getIt or not
  if (!getIt.isRegistered<LoginUsecase>()) {
    getIt.registerFactory<LoginUsecase>(
      () => LoginUsecase(repository: getIt<Repository>()),
    );
    getIt.registerFactory<LoginViewModel>(
      () => LoginViewModel(getIt<LoginUsecase>()),
    );
  }
}
