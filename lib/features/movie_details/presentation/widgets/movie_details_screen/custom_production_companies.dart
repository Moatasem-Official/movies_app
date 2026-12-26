import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../../../core/utils/app_constants.dart';
import '../../../domain/entities/movie_details_entity.dart';
import '../../../../../generated/l10n.dart';

class CustomProductionCompanies extends StatelessWidget {
  final MovieDetailsEntity movieDetailsEntity;

  const CustomProductionCompanies(
      {super.key, required this.movieDetailsEntity});

  @override
  Widget build(BuildContext context) {
    final companies = movieDetailsEntity.productionCompanies;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).productionCompanies,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        companies.isEmpty
            ? Center(
                child: Text(S.of(context).noProductionCompaniesFound,
                    style: const TextStyle(
                      color: Color.fromARGB(255, 233, 233, 233),
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    )),
              )
            : SizedBox(
                height: 80, // Fixed height for the horizontal list
                child: ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemCount: companies.length,
                  itemBuilder: (context, index) {
                    final company = companies[index];
                    final logoPath = company['logo_path'];

                    return Container(
                      margin: const EdgeInsets.only(right: 12),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white
                            .withValues(alpha: 0.9), // Light background for company logos
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: logoPath != null && logoPath.isNotEmpty
                            // When logo URL is available
                            ? CachedNetworkImage(
                                imageUrl:
                                    '${AppConstants.imagePathUrl}$logoPath',
                                width: 100, // Fixed image width
                                fit: BoxFit.contain,
                                // Fallback to company name if the logo image fails to load
                                errorWidget: (context, error, stackTrace) {
                                  return Center(
                                    child: Text(
                                      company['name'],
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  );
                                },
                              )
                            // Fallback to company name when no logo is provided
                            : SizedBox(
                                width: 100,
                                child: Center(
                                  child: Text(
                                    company['name'],
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                      ),
                    );
                  },
                ),
              ),
      ],
    );
  }
}
