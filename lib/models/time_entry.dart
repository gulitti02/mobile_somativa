// Minimal model for a time entry
class TimeEntry {
  final String id;
  final String userId;
  final DateTime timestamp;
  final double lat;
  final double lng;

  TimeEntry({
    required this.id,
    required this.userId,
    required this.timestamp,
    required this.lat,
    required this.lng,
  });
}
