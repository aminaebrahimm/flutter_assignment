import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/characters_provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/character_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // load characters on open
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CharactersProvider>(context, listen: false).loadCharacters();
    });
  }

  @override
  Widget build(BuildContext context) {
    final charsProv = Provider.of<CharactersProvider>(context);
    final authProv = Provider.of<AuthProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Characters'),
        backgroundColor: Colors.indigo,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authProv.signOut();
              Navigator.pushReplacementNamed(context, '/login');
            },
          )
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => Provider.of<CharactersProvider>(context, listen: false).loadCharacters(),
        child: Builder(builder: (context) {
          if (charsProv.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (charsProv.error != null) {
            return Center(child: Text('Error: ${charsProv.error}'));
          }
          final list = charsProv.characters;
          if (list.isEmpty) return const Center(child: Text('No data found'));

          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 12),
            itemCount: list.length,
            itemBuilder: (context, index) {
              final c = list[index];
              // ✅ Animation لكل عنصر
              return TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: Duration(milliseconds: 450 + index * 40),
                builder: (context, value, child) {
                  return Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, 30 * (1 - value)),
                      child: child,
                    ),
                  );
                },
                child: CharacterTile(character: c),
              );
            },
          );
        }),
      ),
    );
  }
}
