class Activity {
  final String title;
  final String category; // ex: Sport, Culture, Food...
  final double lat;
  final double lng;
  final String description;

  Activity({
    required this.title,
    required this.category,
    required this.lat,
    required this.lng,
    required this.description,
  });
}
