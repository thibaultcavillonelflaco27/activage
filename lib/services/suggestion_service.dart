import '../models/activity.dart';

class SuggestionService {
  static final Map<String, List<String>> synonyms = {
    "sport": [
      "sport",
      "foot",
      "football",
      "basket",
      "tennis",
      "running",
      "gym",
    ],
    "culture": [
      "culture",
      "expo",
      "musée",
      "theatre",
      "théâtre",
      "ciné",
      "cinema",
    ],
    "food": ["food", "resto", "restaurant", "brunch", "cuisine", "bar"],
    "artisanat": ["artisanat", "poterie", "atelier", "diy", "handmade"],
  };

  static String norm(String s) => s.toLowerCase().trim();

  static List<Activity> suggest(List<Activity> all, List<String> interests) {
    final base = interests.map(norm).where((e) => e.isNotEmpty).toList();

    final expanded = <String>{...base};
    for (final i in base) {
      for (final entry in synonyms.entries) {
        if (entry.key == i || entry.value.contains(i)) {
          expanded.add(entry.key);
          expanded.addAll(entry.value.map(norm));
        }
      }
    }

    final results = all.where((a) {
      final c = norm(a.category);
      final t = norm(a.title);
      final d = norm(a.description);

      return expanded.any(
        (k) => c.contains(k) || t.contains(k) || d.contains(k),
      );
    }).toList();

    // fallback propre si rien ne match
    if (results.isEmpty) {
      return all.take(5).toList();
    }
    return results;
  }
}
