class Person {
  final String id;
  final String name;
  final String designation;
  final String? photo;
  final bool isPhotoNetwork;
  final List<Link> links;

  const Person({
    required this.id,
    required this.name,
    required this.designation,
    this.photo,
    this.isPhotoNetwork = false,
    this.links = const [],
  });

  factory Person.fromJson(Map<String, dynamic> json) {
    return Person(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      designation: json['designation'] ?? '',
      photo: json['photo'],
      isPhotoNetwork: json['isPhotoNetwork'] ?? false,
      links:
          (json['links'] as List<dynamic>?)
              ?.map((e) => Link.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class Link {
  final String type;
  final String url;

  const Link({required this.type, required this.url});

  factory Link.fromJson(Map<String, dynamic> json) {
    return Link(type: json['type'] ?? '', url: json['url'] ?? '');
  }
}
