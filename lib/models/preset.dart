import 'package:imposter_game/models/player.dart';

class PlayerPreset {
  final String id;
  final String name;
  final List<Player> players;

  PlayerPreset({required this.id, required this.name, required this.players});

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'players': players.map((p) => p.toJson()).toList(),
      };

  factory PlayerPreset.fromJson(Map<String, dynamic> json) => PlayerPreset(
        id: json['id'] as String,
        name: json['name'] as String,
        players: (json['players'] as List<dynamic>)
            .map((e) => Player.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}
