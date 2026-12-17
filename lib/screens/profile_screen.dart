import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '/providers/auth_provider.dart';
import '/providers/watchlist_provider.dart';
import '/providers/movie_activity_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Sign Out'),
          content: const Text('Are you sure you want to sign out?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );

    if (shouldLogout != true || !context.mounted) {
      return;
    }

    try {
      await context.read<AuthProvider>().logout();

      if (!context.mounted) return;

      context.go('/register');
    } catch (error) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not sign out. Please try again.')),
      );

      debugPrint('Logout error: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final watchlistProvider = context.watch<WatchlistProvider>();
    final activityProvider = context.watch<MovieActivityProvider>();

    final username = authProvider.username;
    final email = authProvider.user?.email;

    final watchlistCount = watchlistProvider.watchlist.length;
    final watchedCount = activityProvider.watchedMovies.length;
    final likedCount = activityProvider.likedMovies.length;

    return Scaffold(
      appBar: AppBar(title: const Text('My Profile'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 20),

          CircleAvatar(
            radius: 50,
            child: Text(
              username != null && username.isNotEmpty
                  ? username[0].toUpperCase()
                  : '?',
              style: const TextStyle(fontSize: 35),
            ),
          ),

          const SizedBox(height: 16),

          Center(
            child: Text(
              username != null && username.isNotEmpty
                  ? 'Welcome, $username!'
                  : 'Welcome Back!',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),

          const SizedBox(height: 8),

          if (email != null)
            Center(
              child: Text(
                'Signed in as $email',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),

          const SizedBox(height: 32),

          Card(
            child: ListTile(
              leading: const Icon(Icons.bookmark),
              title: const Text('My Watchlist'),
              subtitle: Text('$watchlistCount movies saved'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => context.push('/watchlist'),
            ),
          ),

          const SizedBox(height: 12),

          Card(
            child: ListTile(
              leading: const Icon(Icons.visibility_outlined),
              title: const Text('Watched Movies'),
              subtitle: Text('$watchedCount movies watched'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => context.push('/watched'),
            ),
          ),

          const SizedBox(height: 12),

          Card(
            child: ListTile(
              leading: const Icon(Icons.favorite_border),
              title: const Text('Liked Movies'),
              subtitle: Text('$likedCount movies liked'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => context.push('/liked'),
            ),
          ),

          const SizedBox(height: 24),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _logout(context),
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
