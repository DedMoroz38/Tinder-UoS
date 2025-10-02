import 'package:dating_front/core/network/dio_client.dart';
import 'package:dating_front/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:dating_front/features/auth/data/repositories_impl/auth_repository_impl.dart';
import 'package:dating_front/features/auth/domain/repositories/auth_repository.dart';
import 'package:dating_front/features/auth/domain/usecases/login_user.dart';
import 'package:dating_front/features/auth/domain/usecases/register_user.dart';
import 'package:dating_front/features/home/data/card_service.dart';
import 'package:dating_front/features/profile/data/datasources/ProfileRemoteDataSource.dart';
import 'package:dating_front/features/profile/data/repositories_impl/profile_repository_impl.dart';
import 'package:dating_front/features/profile/domain/repositories/profile_repository.dart';
import 'package:dating_front/features/profile/domain/usecases/get_profile.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:dating_front/features/auth/domain/usecases/get_courses.dart';
import 'package:dating_front/features/auth/domain/repositories/course_repository.dart';
import 'package:dating_front/features/auth/data/repositories_impl/course_repository_impl.dart';

final sl = GetIt.instance;

void init() {
  // Use cases
  sl.registerLazySingleton(() => LoginUser(sl()));
  sl.registerLazySingleton(() => RegisterUser(sl()));
  sl.registerLazySingleton(() => GetCourses(sl()));
  sl.registerLazySingleton(() => GetProfile(sl()));

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(sl(), sl()));
  sl.registerLazySingleton<CourseRepository>(
      () => CourseRepositoryImpl(remoteDataSource: sl()));
  sl.registerLazySingleton<ProfileRepository>(
      () => ProfileRepositoryImpl(sl()));
  
  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<ProfileRemoteDataSource>(
      () => ProfileRemoteDataSourceImpl(sl()));

  // Services
  sl.registerLazySingleton(() => CardService(sl()));

  // Core
  sl.registerLazySingleton(() => DioClient());

  // External
  sl.registerLazySingleton(() => const FlutterSecureStorage());
} 