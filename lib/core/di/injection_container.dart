// core/di/injection_container.dart
import 'package:dio/dio.dart';
import 'package:country_explorer/features/country/data/datasources/country_remote_data_source.dart';
import 'package:country_explorer/features/country/data/repositories/country_repository_impl.dart';
import 'package:country_explorer/features/country/domain/repositories/country_repository.dart';
import 'package:country_explorer/features/country/domain/usecases/get_countries_usecase.dart';
import 'package:country_explorer/features/country/domain/usecases/get_country_detail_usecase.dart';
import 'package:country_explorer/features/country/presentation/cubit/country_cubit.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  sl.registerLazySingleton<Dio>(() => Dio());
  sl.registerLazySingleton<CountryRemoteDataSource>(
    () => CountryRemoteDataSourceImpl(dio: sl()),
  );
  sl.registerLazySingleton<CountryRepository>(
    () => CountryRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton(() => GetCountriesUseCase(sl()));
  sl.registerLazySingleton(() => GetCountryDetailUseCase(sl()));
  sl.registerFactory(
    () =>
        CountryCubit(getCountriesUseCase: sl(), getCountryDetailUseCase: sl()),
  );
}
