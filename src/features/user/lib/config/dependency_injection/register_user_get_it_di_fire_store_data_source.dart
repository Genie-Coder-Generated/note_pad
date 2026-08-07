import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:user/user.dart';
// import 'package:register/register.dart';

import 'package:user/data/data_sources/fire_storage_data_sources/i_data_sources/i_user_image_service.dart';
import 'package:user/data/data_sources/fire_storage_data_sources/user_image_service_fire_storage_data_source_impl.dart';
import 'package:user/domain/repositories/i_repositories/i_user_image_repository.dart';
import 'package:user/domain/repositories/user_image_repository_fire_storage_data_source_impl.dart';

void registerUserGetItDIFireStoreDataSource() {
  /// ----------------- User Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IUserServiceFireStoreDataSource>(
      () => UserServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IUserRepository>(() =>
      UserRepositoryFireStoreDataSourceImpl(
          iUserServiceFireStoreDataSource: sl()));

  // Image Service
  sl.registerLazySingleton<IUserImageService>(() =>
      UserImageServiceFireStorageDataSourceImpl(iFireStorageService: sl()));

  // Image Repository
  sl.registerLazySingleton<IUserImageRepository>(
      () => UserImageRepositoryFireStorageDataSourceImpl(
            iUserImageService: sl(),
            iUserServiceFireStoreDataSource: sl(),
          ));
}
