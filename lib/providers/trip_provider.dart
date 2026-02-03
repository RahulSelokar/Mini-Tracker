import 'dart:async';
import 'package:flutter/material.dart';
import '../models/location_point.dart';
import '../models/trip_status.dart';
import '../utils/constants.dart';
import '../utils/map_utils.dart';

class TripProvider with ChangeNotifier {

  TripStatus _status = TripStatus.idle;
  TripStatus get status => _status;
  LocationPoint _currentPosition = AppConstants.pickup;
  LocationPoint get currentPosition => _currentPosition;

  bool _followVehicle = true;
  bool get followVehicle => _followVehicle;

  Timer? _timer;
  double _progress = 0.0; 
  int _elapsedSeconds = 0;
  int _pausedAtSeconds = 0;


  double get totalDistance =>
      MapUtils.calculateDistance(AppConstants.pickup, AppConstants.drop);

  double get remainingDistance {
    return MapUtils.calculateDistance(_currentPosition, AppConstants.drop);
  }

  int get remainingSeconds {
    return (AppConstants.tripDurationSeconds - _elapsedSeconds).clamp(0, AppConstants.tripDurationSeconds);
  }

  String get formattedCurrentLocation => _currentPosition.toString();
  String get formattedRemainingDistance => MapUtils.formatDistance(remainingDistance);
  String get formattedETA => MapUtils.formatTime(remainingSeconds);

  // Start trip
  void startTrip() {
    if (_status == TripStatus.completed) {
      resetTrip();
    }

    _status = TripStatus.running;
    
    if (_progress == 0.0) {
      _elapsedSeconds = 0;
    } else {
      _elapsedSeconds = _pausedAtSeconds;
    }

    _startTimer();
    notifyListeners();
  }

  // Pause trip
  void pauseTrip() {
    if (_status == TripStatus.running) {
      _status = TripStatus.paused;
      _pausedAtSeconds = _elapsedSeconds;
      _stopTimer();
      notifyListeners();
    }
  }

  // Reset trip
  void resetTrip() {
    _status = TripStatus.idle;
    _progress = 0.0;
    _elapsedSeconds = 0;
    _pausedAtSeconds = 0;
    _currentPosition = AppConstants.pickup;
    _stopTimer();
    notifyListeners();
  }

  // Toggle follow vehicle
  void toggleFollowVehicle() {
    _followVehicle = !_followVehicle;
    notifyListeners();
  }

  // Start internal timer
  void _startTimer() {
    _timer?.cancel();
    
    _timer = Timer.periodic(
      Duration(milliseconds: AppConstants.updateIntervalMs),
      (timer) {
        _updatePosition();
      },
    );
  }

  // Stop timer
  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }


  void _updatePosition() {

    _elapsedSeconds += AppConstants.updateIntervalMs ~/ 1000;
    _progress += AppConstants.updateIntervalMs / (AppConstants.tripDurationSeconds * 1000);
    
    if (_progress >= 1.0) {
      _progress = 1.0;
      _currentPosition = AppConstants.drop;
      _status = TripStatus.completed;
      _stopTimer();
    } else {
      _currentPosition = MapUtils.interpolate(
        AppConstants.pickup,
        AppConstants.drop,
        _progress,
      );
    }

    notifyListeners();
  }

  @override
  void dispose() {
    _stopTimer();
    super.dispose();
  }
}