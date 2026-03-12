class Player {
  final String name;
  Player({required this.name});

  Player copyWith({String? name}) => Player(name: name ?? this.name);

  Map<String, dynamic> toJson() => {
        'name': name,
      };

  factory Player.fromJson(Map<String, dynamic> json) =>
      Player(name: json['name'] as String);
}
