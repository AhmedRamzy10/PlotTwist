import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '/providers/movie_provider.dart';
import '/widgets/movie_horizontal_list.dart';

import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MovieProvider>().fetchPopularMovies();
      context.read<MovieProvider>().fetchTrendingMovies();
    });
  }

  @override
  Widget build(BuildContext context) {
    final movieProvider = context.watch<MovieProvider>();

    return Scaffold(
      appBar: AppBar(title: Center(child: Text('PlotTwist'))),

      body: RefreshIndicator(
        onRefresh: () async {
          await Future.wait([
            context.read<MovieProvider>().fetchPopularMovies(),
            context.read<MovieProvider>().fetchTrendingMovies(),
          ]);
        },
        child:
            movieProvider.isLoading &&
                movieProvider.popularMovies.isEmpty &&
                movieProvider.trendingMovies.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : movieProvider.errorMessage != null &&
                  movieProvider.popularMovies.isEmpty &&
                  movieProvider.trendingMovies.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(movieProvider.errorMessage!),
                    SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {
                        movieProvider.fetchPopularMovies();
                        movieProvider.fetchTrendingMovies();
                      },
                      child: Text('Retry'),
                    ),
                  ],
                ),
              )
            : ListView(
                padding: EdgeInsets.all(16),
                children: [
                  Text(
                    'Popular Movies',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12),

                  MovieHorizontalList(
                    title: 'Popular Movies',
                    movies: movieProvider.popularMovies,
                    onMovieTap: (movie) {
                      context.push('/movie/${movie.id}', extra: movie);
                    },
                  ),

                  SizedBox(height: 28),

                  Text(
                    'Trending This Week',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12),

                  MovieHorizontalList(
                    title: 'Trending Movies',
                    movies: movieProvider.trendingMovies,
                    onMovieTap: (movie) {
                      context.push('/movie/${movie.id}', extra: movie);
                    },
                  ),

                  if (movieProvider.errorMessage != null) ...[
                    SizedBox(height: 16),
                    Text(
                      movieProvider.errorMessage!,
                      style: TextStyle(color: Colors.redAccent),
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}
