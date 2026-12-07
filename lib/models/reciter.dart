class Reciter {
  final String id;
  final String name;
  final String serverUrl;

  Reciter({required this.id, required this.name, required this.serverUrl});

  factory Reciter.fromJson(Map<String, dynamic> json) {
    return Reciter(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      serverUrl: json['server'] ?? '',
    );
  }
}
