// lib/screens/police/map_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class PoliceMapScreen extends StatelessWidget {
  const PoliceMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Incident Map")),
      body: FlutterMap(
        options: MapOptions(
          initialCenter: LatLng(23.8103, 90.4125), // Dhaka
          initialZoom: 13.0,
        ),
        children: [
          TileLayer(
            urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
            userAgentPackageName: 'com.example.smartshop',
          ),
          MarkerLayer(
            markers: [
              // Example Marker 1
              Marker(
                width: 40,
                height: 40,
                point: LatLng(23.8103, 90.4125),
                child: const Icon(Icons.location_pin, color: Colors.red, size: 40),
              ),
              // Example Marker 2 (High Risk)
              Marker(
                width: 40,
                height: 40,
                point: LatLng(23.8223, 90.4225),
                child: const Icon(Icons.location_pin, color: Colors.yellow, size: 40),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
