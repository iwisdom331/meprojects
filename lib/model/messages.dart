class VideoMessage {
  final String title;
  final String thumbnailPath;
  final String url;

  VideoMessage({
    required this.title,
    required this.thumbnailPath,
    required this.url,
  });
}

class AudioMessage {
  final String title;
  final String thumbnailPath;
  final String url;

  AudioMessage(
      {required this.title,
      required this.thumbnailPath,
      required this.url,
      required duration});

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'thumbnailPath': thumbnailPath,
      'url': url,
    };
  }

  factory AudioMessage.fromJson(Map<String, dynamic> json) {
    return AudioMessage(
      title: json['title'],
      duration: json['duration'],
      url: json['url'],
      thumbnailPath: '',
    );
  }
}

class BookOfTheMonth {
  final String title;
  final String imagePath;
  final String author;
  final String pdfUrl;

  BookOfTheMonth(
      {required this.title,
      required this.imagePath,
      required this.author,
      required this.pdfUrl});
}
