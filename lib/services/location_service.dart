import 'package:geolocator/geolocator.dart';

class LocationService {
  // Work location (example) - replace with real coordinates
  static const double workLat = -23.550520;
  static const double workLng = -46.633308;
  static const double allowedMeters = 100.0;

  Future<Position> getCurrent() async => await Geolocator.getCurrentPosition();

  double distanceBetween(Position p) =>
      Geolocator.distanceBetween(p.latitude, p.longitude, workLat, workLng);

  Future<bool> isWithinWork() async {
    final p = await getCurrent();
    return distanceBetween(p) <= allowedMeters;
  }
}
