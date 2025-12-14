import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:trademore_app/providers/firestore_service.dart';

class VideoMessages {
  final String title;
  final String thumbnailPath;
  final String url;

  VideoMessages(
      {required this.title, required this.thumbnailPath, required this.url});

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'thumbnailPath': thumbnailPath,
      'url': url,
    };
  }

  factory VideoMessages.fromMap(Map<String, dynamic> map) {
    return VideoMessages(
      title: map['title'],
      thumbnailPath: map['thumbnailPath'],
      url: map['url'],
    );
  }
}

final firestoreServiceProvider = Provider<FirestoreServices>((ref) {
  return FirestoreServices();
});

final videoMessagesProvider = StreamProvider<List<VideoMessages>>((ref) {
  return ref.read(firestoreServiceProvider).getVideoMessages();
});
