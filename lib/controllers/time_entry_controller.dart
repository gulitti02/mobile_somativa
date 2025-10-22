import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/location_service.dart';

class TimeEntryController extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final LocationService _location = LocationService();
  bool isLoading = false;
  String? error;

  Future<bool> registerTimeEntry(String userId) async {
    isLoading = true;
    notifyListeners();
    try {
      final pos = await _location.getCurrent();
      final within = await _location.isWithinWork();
      if (!within) {
        error = 'Você não está na área de trabalho (100m).';
        return false;
      }

      final data = {
        'userId': userId,
        'timestamp': FieldValue.serverTimestamp(),
        'location': {'lat': pos.latitude, 'lng': pos.longitude},
      };
      await _firestore.collection('time_entries').add(data);
      return true;
    } catch (e) {
      error = e.toString();
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Stream<DocumentSnapshot<Map<String, dynamic>>?> getLast(String userId) {
    return _firestore
        .collection('time_entries')
        .where('userId', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .limit(1)
        .snapshots()
        .map((snap) => snap.docs.isEmpty ? null : snap.docs.first);
  }
}
