import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:trademore_app/providers/video.dart';

class FirestoreServices {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> addVideoMessages(List<VideoMessages> videoMessages) async {
    final batch = _db.batch();
    for (var videoMessage in videoMessages) {
      final docRef = _db.collection('videoMessages').doc();
      batch.set(docRef, videoMessage.toMap());
    }
    await batch.commit();
  }

  Stream<List<VideoMessages>> getVideoMessages() {
    return _db.collection('videoMessages').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return VideoMessages.fromMap(doc.data());
      }).toList();
    });
  }
}
