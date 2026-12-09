import 'package:geolocator/geolocator.dart';

import '../constants.dart';

class LocationResult {
  final double latitude;
  final double longitude;
  final bool isFallback;

  const LocationResult({
    required this.latitude,
    required this.longitude,
    required this.isFallback,
  });
}

class LocationService {
  // Mengambil koordinat GPS saat ini dengan fallback koordinat kampus jika izin ditolak
  Future<LocationResult> getCurrentLocation() async {
    try {
      final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return const LocationResult(
          latitude: AppConstants.campusLatitude,
          longitude: AppConstants.campusLongitude,
          isFallback: true,
        );
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return const LocationResult(
            latitude: AppConstants.campusLatitude,
            longitude: AppConstants.campusLongitude,
            isFallback: true,
          );
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return const LocationResult(
          latitude: AppConstants.campusLatitude,
          longitude: AppConstants.campusLongitude,
          isFallback: true,
        );
      }

      final Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 5),
        ),
      );

      return LocationResult(
        latitude: position.latitude,
        longitude: position.longitude,
        isFallback: false,
      );
    } catch (_) {
      return const LocationResult(
        latitude: AppConstants.campusLatitude,
        longitude: AppConstants.campusLongitude,
        isFallback: true,
      );
    }
  }
}
