import 'package:flutter/material.dart';
import '../../../../../core/entities/display_different_movies_types_entity.dart';
import '../../../domain/entities/movie_details_entity.dart';
import 'custom_actions_and_status.dart';
import 'custom_chip_list.dart';
import 'custom_primary_info.dart';
import 'custom_production_companies.dart';
import 'custom_stats_table.dart';
import '../../../../../generated/l10n.dart';

class CustomSubTitleDetails extends StatelessWidget {
  const CustomSubTitleDetails({super.key, required this.movieDetailsEntity});

  final MovieDetailsEntity movieDetailsEntity;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section 1: Primary info (release year, rating, runtime)
            CustomPrimaryInfo(movieDetailsEntity: movieDetailsEntity),
            const SizedBox(height: 20),

            // Section 2: Watchlist toggle button and release status
            CustomActionsAndStatus(movieDetailsEntity: movieDetailsEntity),
            const SizedBox(height: 20),

            // Visual divider
            Divider(color: Colors.white.withValues(alpha: 0.2), thickness: 1),
            const SizedBox(height: 20),

            // Section 3: Statistics table (budget, revenue, etc.)
            CustomStatsTable(movieDetailsEntity: movieDetailsEntity),
            const SizedBox(height: 20),

            CustomProductionCompanies(
              movieDetailsEntity: movieDetailsEntity,
            ),
            const SizedBox(height: 20),

            // Section 4: Chip lists (production countries and spoken languages)
            CustomChipList(
              title: S.of(context).productionCountries,
              items: movieDetailsEntity.productionCountries
                  .map((e) => e['name'].toString())
                  .toList(),
            ),
            const SizedBox(height: 16),
            CustomChipList(
              title: S.of(context).spokenLanguages,
              items: movieDetailsEntity.spokenLanguages
                  .map((e) => e.name.toString())
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

extension MovieDetailsMapper on MovieDetailsEntity {
  ResultEntity toResultEntity() {
    return ResultEntity(
      id: id,
      title: title,
      posterPath: posterPath,
      overview: overview,
      releaseDate: releaseDate,
      voteAverage: double.parse(voteAverage.toString()),
      backdropPath: backdropPath,
      genreIds: genres.map((e) => e.id).toList(),
      originalLanguage: originalLanguage,
      originalTitle: originalTitle,
      popularity: double.parse(popularity.toString()),
      voteCount: int.parse(voteCount.toString()),
    );
  }
}
