import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/preset.dart';

final presetListProvider =
    FutureProvider.autoDispose<List<PlayerPreset>>((ref) async {
  final prefs = await SharedPreferences.getInstance();
  final jsonString = prefs.getString('player_presets');
  if (jsonString == null) return [];
  final list = json.decode(jsonString) as List<dynamic>;
  return list
      .map((e) => PlayerPreset.fromJson(e as Map<String, dynamic>))
      .toList();
});

final addPresetProvider =
    Provider.autoDispose<Future<void> Function(PlayerPreset)>((ref) {
  return (PlayerPreset preset) async {
    final prefs = await SharedPreferences.getInstance();
    final current = ref.read(presetListProvider.future);
    final list = await current;
    final updated = [...list, preset];
    prefs.setString('player_presets', json.encode(updated));
    ref.invalidate(presetListProvider);
  };
});
