import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: wire up providers when implemented
    return Scaffold(
      appBar: AppBar(
        title: const Text('Imposter Game'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                _showPlayerModal(context);
              },
              child: const Text('Set Players'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                _showCategoryModal(context);
              },
              child: const Text('Categories'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                _showRulesModal(context);
              },
              child: const Text('Rules'),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Imposter Hint'),
                const SizedBox(width: 8),
                Switch(
                  value: false,
                  onChanged: (v) {
                    // toggle setting
                  },
                ),
              ],
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: null, // TODO enable when ready
              child: const Text('Start Game'),
            ),
          ],
        ),
      ),
    );
  }

  void _showPlayerModal(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Players'),
        content: const Text('Player management UI will go here.'),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Close')),
        ],
      ),
    );
  }

  void _showCategoryModal(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Categories'),
        content: const Text('Category selection UI will go here.'),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Close')),
        ],
      ),
    );
  }

  void _showRulesModal(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Rules'),
        content: const Text('Game rules will be displayed here.'),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Close')),
        ],
      ),
    );
  }
}
