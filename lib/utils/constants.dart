import '../models/location_point.dart';

class AppConstants {
  // Trip locations (Guwahati coordinates)
  static const LocationPoint pickup = LocationPoint(
    latitude: 26.1548,
    longitude: 91.7889,
  );

  static const LocationPoint drop = LocationPoint(
    latitude: 26.1445,
    longitude: 91.7362,
  );

  // Trip duration
  static const int tripDurationSeconds = 60;

  // Update frequency (milliseconds)
  static const int updateIntervalMs = 100;

  // Map settings
  static const double defaultZoom = 14.0;
  static const double followZoom = 16.0;
}