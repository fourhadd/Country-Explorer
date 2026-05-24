// core/di/injection_container.dart
import 'package:get_it/get_it.dart';
import 'package:get_storage/get_storage.dart';
import 'package:country_explorer/core/network/dio_client.dart';
import 'package:country_explorer/features/country/data/datasources/country_local_data_source.dart';
import 'package:country_explorer/features/country/data/datasources/country_remote_data_source.dart';
import 'package:country_explorer/features/country/data/repositories/country_repository_impl.dart';
import 'package:country_explorer/features/country/domain/repositories/country_repository.dart';
import 'package:country_explorer/features/country/domain/usecases/get_countries_usecase.dart';
import 'package:country_explorer/features/country/domain/usecases/get_country_detail_usecase.dart';
import 'package:country_explorer/features/country/presentation/cubit/country_cubit.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  sl.registerSingleton<GetStorage>(GetStorage());

  sl.registerLazySingleton<DioClient>(() => DioClient());

  sl.registerLazySingleton<CountryRemoteDataSource>(
    () => CountryRemoteDataSourceImpl(dioClient: sl()),
  );

  sl.registerLazySingleton<CountryLocalDataSource>(
    () => CountryLocalDataSourceImpl(storage: sl()),
  );

  sl.registerLazySingleton<CountryRepository>(
    () => CountryRepositoryImpl(remoteDataSource: sl(), localDataSource: sl()),
  );

  sl.registerLazySingleton(() => GetCountriesUseCase(sl()));
  sl.registerLazySingleton(() => GetCountryDetailUseCase(sl()));

  sl.registerFactory(
    () =>
        CountryCubit(getCountriesUseCase: sl(), getCountryDetailUseCase: sl()),
  );
}
