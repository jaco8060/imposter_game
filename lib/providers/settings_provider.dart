import 'package:flutter_riverpod/flutter_riverpod.dart';

class Settings {
  final bool imposterHintEnabled;
  Settings({this.imposterHintEnabled = false});

  Settings copyWith({bool? imposterHintEnabled}) =>
      Settings(imposterHintEnabled: imposterHintEnabled ?? this.imposterHintEnabled);
}

class SettingsNotifier extends StateNotifier<Settings> {
  SettingsNotifier() : super(Settings());

  void toggleImposterHint() {
    state = state.copyWith(imposterHintEnabled: !state.imposterHintEnabled);
  }
}

final settingsProvider =
    StateNotifierProvider<SettingsNotifier, Settings>((ref) => SettingsNotifier());
