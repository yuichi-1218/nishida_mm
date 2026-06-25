class SongModel {
  final String id;
  final String title;
  final String artist;
  final String duration;
  final String albumArtUrl;

  const SongModel({
    required this.id,
    required this.title,
    required this.artist,
    required this.duration,
    required this.albumArtUrl,
  });
}
