import 'base_movie_images_entity.dart';

class MovieLogoEntity extends BaseImageEntity {
  final double aspectRatio;
  final int height;
  final String? iso_639_1;
  final int voteAverage;
  final int voteCount;
  final int width;

  MovieLogoEntity({
    required this.aspectRatio,
    required this.height,
    required this.iso_639_1,
    required String? filePath,
    required this.voteAverage,
    required this.voteCount,
    required this.width,
  }) : super(filePath: filePath);
}
