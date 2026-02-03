import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import '../providers/trip_provider.dart';
import '../models/location_point.dart';
import '../utils/constants.dart';
import '../widgets/control_panel.dart';

class OpenStreetMapScreen extends StatefulWidget {
  const OpenStreetMapScreen({Key? key}) : super(key: key);

  @override
  State<OpenStreetMapScreen> createState() => _OpenStreetMapScreenState();
}

class _OpenStreetMapScreenState extends State<OpenStreetMapScreen> {
  final MapController _mapController = MapController();

  List<Marker> _buildMarkers(LocationPoint vehiclePosition) {
    return [
      // Pickup marker
      Marker(
        point: LatLng(AppConstants.pickup.latitude, AppConstants.pickup.longitude),
        width: 40,
        height: 40,
        child: const Icon(
          Icons.location_on,
          color: Colors.green,
          size: 40,
        ),
      ),
      // Drop marker
      Marker(
        point: LatLng(AppConstants.drop.latitude, AppConstants.drop.longitude),
        width: 40,
        height: 40,
        child: const Icon(
          Icons.location_on,
          color: Colors.red,
          size: 40,
        ),
      ),
      // Vehicle marker
      Marker(
        point: LatLng(vehiclePosition.latitude, vehiclePosition.longitude),
        width: 40,
        height: 40,
        child: const Icon(
          Icons.directions_car,
          color: Colors.blue,
          size: 40,
        ),
      ),
    ];
  }

  List<Polyline> _buildPolylines() {
    return [
      Polyline(
        points: [
          LatLng(AppConstants.pickup.latitude, AppConstants.pickup.longitude),
          LatLng(AppConstants.drop.latitude, AppConstants.drop.longitude),
        ],
        color: Colors.blue,
        strokeWidth: 4,
        isDotted: true,
      ),
    ];
  }

  void _animateToPosition(LocationPoint position) {
    _mapController.move(
      LatLng(position.latitude, position.longitude),
      AppConstants.followZoom,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini Tracker Map'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Consumer<TripProvider>(
        builder: (context, tripProvider, child) {
          // Follow vehicle if enabled
          if (tripProvider.followVehicle) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _animateToPosition(tripProvider.currentPosition);
            });
          }

          return Stack(
            children: [
              FlutterMap(
                mapController: _mapController,
                options: MapOptions(
                  initialCenter: LatLng(
                    AppConstants.pickup.latitude,
                    AppConstants.pickup.longitude,
                  ),
                  initialZoom: AppConstants.defaultZoom,
                  minZoom: 5,
                  maxZoom: 18,
                ),
                children: [
                  TileLayer(
                    urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.example.mini_tracker_map',
                    errorTileCallback: (tile, error, stackTrace) {
                      // Handle tile loading errors
                      debugPrint('Error loading tile: $error');
                    },
                  ),
                  PolylineLayer(
                    polylines: _buildPolylines(),
                  ),
                  MarkerLayer(
                    markers: _buildMarkers(tripProvider.currentPosition),
                  ),
                ],
              ),

              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: const ControlPanel(),
              ),

              if (!_isConnected())
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    color: Colors.orange,
                    padding: const EdgeInsets.all(8),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.wifi_off, color: Colors.white, size: 16),
                        SizedBox(width: 8),
                        Text(
                          'No internet connection - Map tiles may not load',
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  bool _isConnected() {
    return true;
  }
}