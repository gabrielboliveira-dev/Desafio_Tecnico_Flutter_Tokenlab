import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/movie_grid_provider.dart';
import '../widgets/movie_poster_widget.dart';
import '../pages/movie_details_page.dart';

class MovieGridPage extends StatefulWidget {
  const MovieGridPage({Key? key}) : super(key: key);

  @override
  State<MovieGridPage> createState() => _MovieGridPageState();
}

class _MovieGridPageState extends State<MovieGridPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MovieGridProvider>().fetchPopularMovies();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Filmes Populares'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Consumer<MovieGridProvider>(
        builder: (context, provider, child) {
          switch (provider.state) {
            case ViewState.loading:
              return const Center(child: CircularProgressIndicator());

            case ViewState.error:
              return Center(
                child: Text(
                  provider.errorMessage,
                  style: const TextStyle(color: Colors.red),
                  textAlign: TextAlign.center,
                ),
              );

            case ViewState.success:
              return GridView.builder(
                padding: const EdgeInsets.all(10),
                itemCount: provider.movies.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.7,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  final movie = provider.movies[index];

                  return MoviePosterWidget(
                    movie: movie,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              MovieDetailsPage(movieId: movie.id),
                        ),
                      );
                    },
                  );
                },
              );

            case ViewState.initial:
            default:
              return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}
