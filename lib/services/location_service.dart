import 'package:geolocator/geolocator.dart';

class LocationService {
  // Work location (example)
  static const double workLat = -23.550520;
  static const double workLng = -46.633308;
  static const double allowedMeters = 100.0;

  // Verifica e solicita permissão
  Future<bool> _checkPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return false;
    }

    if (permission == LocationPermission.deniedForever) return false;

    return true;
  }

  // Pega a posição atual (apenas se tiver permissão)
  Future<Position?> getCurrent() async {
    final hasPermission = await _checkPermission();
    if (!hasPermission) return null;

    return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
  }

  double distanceBetween(Position p) =>
      Geolocator.distanceBetween(p.latitude, p.longitude, workLat, workLng);

  // Verifica se está dentro da área de trabalho
  Future<bool> isWithinWork() async {
    final pos = await getCurrent();
    if (pos == null) return false;
    return distanceBetween(pos) <= allowedMeters;
  }
}
