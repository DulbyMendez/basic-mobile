import 'package:get_it/get_it.dart';
import 'package:basic_mobile/core/storage/secure_storage_service.dart';
import 'package:basic_mobile/core/storage/local_storage_service.dart';
import 'package:basic_mobile/core/network/api_client.dart';
import 'package:basic_mobile/core/network/api_config.dart';
import 'package:basic_mobile/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:basic_mobile/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:basic_mobile/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:basic_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:basic_mobile/features/auth/domain/usecases/login_usecase.dart';
import 'package:basic_mobile/features/auth/domain/usecases/logout_usecase.dart';
import 'package:basic_mobile/features/auth/domain/usecases/check_auth_status_usecase.dart';
import 'package:basic_mobile/features/auth/domain/usecases/get_remembered_credentials_usecase.dart';
import 'package:basic_mobile/features/auth/domain/usecases/save_remembered_credentials_usecase.dart';

/// Service locator instance
final sl = GetIt.instance;

/// Initialize dependency injection
Future<void> init() async {
  // Initialize LocalStorageService first
  final localStorageService = LocalStorageService();
  await localStorageService.init();
  
  // Register core services
  sl.registerLazySingleton<SecureStorageService>(
    () => SecureStorageService(),
  );
  
  sl.registerLazySingleton<LocalStorageService>(
    () => localStorageService,
  );
  
  // Auth feature - Data sources
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(
      secureStorage: sl(),
      localStorage: sl(),
    ),
  );
  
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(),
  );
  
  // Auth feature - Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      localDataSource: sl(),
      remoteDataSource: sl(),
    ),
  );
  
  // Auth feature - Use cases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));
  sl.registerLazySingleton(() => CheckAuthStatusUseCase(sl()));
  sl.registerLazySingleton(() => GetRememberedCredentialsUseCase(sl()));
  sl.registerLazySingleton(() => SaveRememberedCredentialsUseCase(sl()));
  
  // Network - API Client
  // Note: onTokenExpired callback can be set when creating ApiClient instances
  // for specific use cases that need to trigger logout
  sl.registerLazySingleton<ApiClient>(
    () => ApiClient(
      baseUrl: ApiConfig.baseUrl,
      secureStorage: sl(),
      authLocalDataSource: sl(),
      // onTokenExpired will be handled by the interceptor clearing the session
      // Individual features can provide their own callback if needed
    ),
  );
}

