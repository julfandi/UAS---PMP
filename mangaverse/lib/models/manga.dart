class Manga {
  String title;
  String genre;
  String chapter;
  String description;

  Manga({
    required this.title,
    required this.genre,
    required this.chapter,
    required this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'genre': genre,
      'chapter': chapter,
      'description': description,
    };
  }

  factory Manga.fromMap(Map map) {
    return Manga(
      title: map['title'],
      genre: map['genre'],
      chapter: map['chapter'],
      description: map['description'],
    );
  }
}