import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/player.dart';

class PlayerListNotifier extends StateNotifier<List<Player>> {
  PlayerListNotifier() : super([]);

  void add(Player player) {
    state = [...state, player];
  }

  void removeAt(int index) {
    final mutable = [...state];
    mutable.removeAt(index);
    state = mutable;
  }

  void update(int index, Player player) {
    final mutable = [...state];
    mutable[index] = player;
    state = mutable;
  }

  void clear() => state = [];
}

final playerListProvider =
    StateNotifierProvider<PlayerListNotifier, List<Player>>(
        (ref) => PlayerListNotifier());
