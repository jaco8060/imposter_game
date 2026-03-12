class Category {
  final String name;
  final List<String> words;

  Category({required this.name, required this.words});

  Category copyWith({String? name, List<String>? words}) =>
      Category(name: name ?? this.name, words: words ?? this.words);

  Map<String, dynamic> toJson() => {
        'name': name,
        'words': words,
      };

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        name: json['name'] as String,
        words: List<String>.from(json['words'] as List<dynamic>),
      );
}
