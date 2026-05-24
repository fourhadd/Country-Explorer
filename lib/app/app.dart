// app/app.dart
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../features/country/data/datasources/country_remote_data_source.dart';
import '../features/country/data/repositories/country_repository_impl.dart';
import '../features/country/domain/usecases/get_countries_usecase.dart';
import '../features/country/domain/usecases/get_country_detail_usecase.dart';
import '../features/country/presentation/cubit/country_cubit.dart';
import '../features/country/presentation/pages/home_page.dart';

class CountryApp extends StatelessWidget {
  const CountryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider<CountryCubit>(
              create: (context) {
                final dio = Dio();
                final remoteDataSource = CountryRemoteDataSourceImpl(dio: dio);
                final repository = CountryRepositoryImpl(
                  remoteDataSource: remoteDataSource,
                );
                final getCountriesUseCase = GetCountriesUseCase(repository);
                final getCountryDetailUseCase = GetCountryDetailUseCase(
                  repository,
                );

                return CountryCubit(
                  getCountriesUseCase: getCountriesUseCase,
                  getCountryDetailUseCase: getCountryDetailUseCase,
                )..getCountries();
              },
            ),
          ],
          child: const MaterialApp(
            debugShowCheckedModeBanner: false,
            home: HomePage(),
          ),
        );
      },
    );
  }
}
