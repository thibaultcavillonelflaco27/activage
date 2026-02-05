import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../data/mock_activities.dart';
import '../models/user_profile.dart';
import '../services/suggestion_service.dart';
import '../widgets/activity_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const LatLng defaultCenter = LatLng(48.8566, 2.3522);

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<UserProfile>();
    final suggested = SuggestionService.suggest(
      mockActivities,
      profile.interests,
    );

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "Salut ${profile.firstName.isEmpty ? "" : profile.firstName}",
          ),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.map), text: "Carte"),
              Tab(icon: Icon(Icons.star), text: "Suggestions"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            FlutterMap(
              options: const MapOptions(
                initialCenter: defaultCenter,
                initialZoom: 13,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      "https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}.png",
                  subdomains: const ['a', 'b', 'c', 'd'],
                  userAgentPackageName: 'com.example.activage',
                ),
                MarkerLayer(
                  markers: mockActivities.map((a) {
                    return Marker(
                      point: LatLng(a.lat, a.lng),
                      width: 44,
                      height: 44,
                      child: const Icon(
                        Icons.location_on,
                        size: 36,
                        color: Color(0xFF4A90A4), // Bleu doux (DA)
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),

            suggested.isEmpty
                ? const Center(child: Text("Aucune suggestion pour l’instant."))
                : ListView.separated(
                    itemCount: suggested.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) =>
                        ActivityTile(activity: suggested[index]),
                  ),
          ],
        ),
      ),
    );
  }
}
