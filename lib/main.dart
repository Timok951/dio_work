import 'package:dio/dio.dart';
import 'package:dio_work/models/jetfavorite.dart';
import 'package:dio_work/pages/intro_page.dart';
import 'package:dio_work/utils/loggin_interceptor.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(JetFavoriteAdapter());
  var jetbox = await Hive.openBox<JetFavorite>('Jets');
  setupService();
  runApp(const MyApp());
}

void setupService(){
  GetIt.instance.registerLazySingleton(() => Dio(
    BaseOptions (
      baseUrl: 'https://api.api-ninjas.com/v1/',
      headers: {'X-Api-Key': 'OX1DmiojD6z98npBHO6QVgm154EMvX50X12JPZrt'},
      ),
    )..interceptors.addAll([
      LogginInterceptor(), //add interseptor
      PrettyDioLogger(), //leave existing logger
    ])
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: IntroPage(),
      ),
    );
  }
}