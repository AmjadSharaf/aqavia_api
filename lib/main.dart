import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:proapiaqavia/data/datasources/post_remote_data_source.dart';
import 'package:proapiaqavia/presentation/view/home_screen.dart';
import 'core/network/api_service.dart';
import 'core/network/dio_client.dart';

import 'presentation/cubit/post_cubit.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerSingleton<DioClient>(DioClient());
  getIt.registerSingleton<ApiService>(ApiService(getIt<DioClient>()));
  getIt.registerSingleton<PostRemoteDataSource>(
    PostRemoteDataSource(getIt<ApiService>()),
  );
}

void main() {
  setupDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(primarySwatch: Colors.blue),
      home: BlocProvider(
        create: (context) => PostCubit(getIt<PostRemoteDataSource>()),
        child: const HomeScreen(),
      ),
    );
  }
}
