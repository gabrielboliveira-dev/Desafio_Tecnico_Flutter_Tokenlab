import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import 'data/datasources/movie_api_datasource.dart';
import 'data/repositories/movie_repository_impl.dart';

import 'domain/repositories/movie_repository.dart';

import 'presentation/pages/movie_grid_page.dart';
import 'presentation/providers/movie_details_provider.dart';
import 'presentation/providers/movie_grid_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<http.Client>(create: (_) => http.Client()),

        Provider<MovieApiDataSource>(
          create: (context) =>
              MovieApiDataSourceImpl(client: context.read<http.Client>()),
        ),

        Provider<MovieRepository>(
          create: (context) => MovieRepositoryImpl(
            dataSource: context.read<MovieApiDataSource>(),
          ),
        ),

        ChangeNotifierProvider<MovieGridProvider>(
          create: (context) =>
              MovieGridProvider(repository: context.read<MovieRepository>()),
        ),

        ChangeNotifierProvider<MovieDetailsProvider>(
          create: (context) =>
              MovieDetailsProvider(repository: context.read<MovieRepository>()),
        ),
      ],

      child: MaterialApp(
        title: 'Tokenlab Movies',
        theme: ThemeData(
          primarySwatch: Colors.indigo,
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF121212),
          appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF1F1F1F)),
          cardColor: const Color(0xFF1F1F1F),
          useMaterial3: true,
        ),
        home: const MovieGridPage(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
