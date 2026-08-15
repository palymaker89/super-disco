class PopularPeopleResponse {
  final int page;
  final List<Person> results;
  final int totalPages;
  final int totalResults;

  const PopularPeopleResponse({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory PopularPeopleResponse.fromJson(Map<String, dynamic> json) {
    final rawResults = json['results'];

    return PopularPeopleResponse(
      page: (json['page'] as num?)?.toInt() ?? 1,
      results: rawResults is List
          ? rawResults
              .whereType<Map<String, dynamic>>()
              .map(Person.fromJson)
              .toList()
          : <Person>[],
      totalPages: (json['total_pages'] as num?)?.toInt() ?? 0,
      totalResults: (json['total_results'] as num?)?.toInt() ?? 0,
    );
  }
}

class Person {
  final int id;
  final String name;
  final String? profilePath;
  final double popularity;
  final String? knownForDepartment;
  final List<KnownFor> knownFor;

  const Person({
    required this.id,
    required this.name,
    required this.profilePath,
    required this.popularity,
    required this.knownForDepartment,
    required this.knownFor,
  });

  factory Person.fromJson(Map<String, dynamic> json) {
    final rawKnownFor = json['known_for'];

    return Person(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? 'Unknown',
      profilePath: json['profile_path'] as String?,
      popularity: (json['popularity'] as num?)?.toDouble() ?? 0,
      knownForDepartment:
          json['known_for_department'] as String?,
      knownFor: rawKnownFor is List
          ? rawKnownFor
              .whereType<Map<String, dynamic>>()
              .map(KnownFor.fromJson)
              .toList()
          : <KnownFor>[],
    );
  }
}

class KnownFor {
  final int id;
  final String? title;
  final String? overview;
  final String? posterPath;
  final String? mediaType;
  final String? releaseDate;
  final double voteAverage;

  const KnownFor({
    required this.id,
    required this.title,
    required this.overview,
    required this.posterPath,
    required this.mediaType,
    required this.releaseDate,
    required this.voteAverage,
  });

  factory KnownFor.fromJson(Map<String, dynamic> json) {
    return KnownFor(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: (json['title'] ?? json['name']) as String?,
      overview: json['overview'] as String?,
      posterPath: json['poster_path'] as String?,
      mediaType: json['media_type'] as String?,
      releaseDate: json['release_date'] as String?,
      voteAverage:
          (json['vote_average'] as num?)?.toDouble() ?? 0,
    );
  }
}