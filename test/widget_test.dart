import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movies_app/core/cubits/lang/cubit/locale_cubit.dart';
import 'package:movies_app/core/cubits/theme/cubit/theme_cubit.dart';
import 'package:movies_app/core/entities/display_different_movies_types_entity.dart';
import 'package:movies_app/core/models/display_different_movies_types_model.dart';
import 'package:movies_app/core/models/result_model.dart';
import 'package:movies_app/core/utils/app_constants.dart';
import 'package:movies_app/core/utils/app_helpers.dart';
import 'package:movies_app/core/utils/service_locator.dart';
import 'package:movies_app/features/movie_details/domain/entities/movie_details_entity.dart';
import 'package:movies_app/features/movie_details/presentation/widgets/movie_details_screen/custom_icon_text.dart';
import 'package:movies_app/features/movie_details/presentation/widgets/movie_details_screen/custom_primary_info.dart';
import 'package:movies_app/features/watch_list/data/models/hive_movie_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('AppConstants security & configuration', () {
    test('does not bundle hardcoded TMDB credentials by default', () {
      expect(AppConstants.kApiKey, isEmpty);
      expect(AppConstants.kReadAccessToken, isEmpty);
    });

    test('defines expected TMDB base URLs and Hive box names', () {
      expect(AppConstants.kApiBaseUrl, 'https://api.themoviedb.org/3/');
      expect(AppConstants.imagePathUrl, 'https://image.tmdb.org/t/p/w500');
      expect(AppConstants.watchListBoxName, 'movies_watchlist');
      expect(AppConstants.genreDetails.containsKey(28), isTrue);
      expect(AppConstants.genreDetails[28]?['icon'], isA<IconData>());
      expect(AppConstants.genreDetails[28]?['color'], isA<Color>());
    });
  });

  group('AppHelpers', () {
    test('formats movie runtime cleanly across edge cases', () {
      expect(AppHelpers.formatRuntime(null), 'Runtime not available');
      expect(AppHelpers.formatRuntime(0), 'Runtime not available');
      expect(AppHelpers.formatRuntime(45), '45m');
      expect(AppHelpers.formatRuntime(120), '2h');
      expect(AppHelpers.formatRuntime(148), '2h 28m');
    });

    test('parses valid ISO dates and returns null for invalid input', () {
      expect(AppHelpers.parseDate('2025-11-18'), DateTime(2025, 11, 18));
      expect(AppHelpers.parseDate('not-a-date'), isNull);
      expect(AppHelpers.parseDate(null), isNull);
    });

    test('formats currency values with thousand separators', () {
      expect(AppHelpers.formatCurrency(1500000), '1,500,000');
      expect(AppHelpers.formatCurrency(500), '500');
    });
  });

  group('Models & Entities', () {
    const sampleJson = <String, dynamic>{
      'backdrop_path': '/backdrop.jpg',
      'genre_ids': [28, 12],
      'id': 550,
      'original_language': 'en',
      'original_title': 'Fight Club',
      'overview': 'An insomniac office worker...',
      'popularity': 85.4,
      'poster_path': '/poster.jpg',
      'release_date': '1999-10-15',
      'title': 'Fight Club',
      'vote_average': 8.4,
      'vote_count': 28000,
    };

    test('ResultModel round-trips JSON serialization', () {
      final model = ResultModel.fromJson(sampleJson);
      expect(model.id, 550);
      expect(model.title, 'Fight Club');
      expect(model.genreIds, [28, 12]);
      expect(model.toJson(), sampleJson);
    });

    test('DisplayDifferentMoviesTypesModel parses paginated response', () {
      final pageModel = DisplayDifferentMoviesTypesModel.fromJson(const {
        'page': 1,
        'dates': {'maximum': '2025-12-01', 'minimum': '2025-11-01'},
        'results': [sampleJson],
      });

      expect(pageModel.page, 1);
      expect(pageModel.dates?.maximum, '2025-12-01');
      expect(pageModel.results, hasLength(1));
      expect(pageModel.results.first.title, 'Fight Club');
    });

    test('HiveMovieModel maps cleanly to and from ResultEntity', () {
      const entity = ResultEntity(
        backdropPath: '/backdrop.jpg',
        genreIds: [18],
        id: 680,
        originalLanguage: 'en',
        originalTitle: 'Pulp Fiction',
        overview: 'Crime stories in Los Angeles.',
        popularity: 92.1,
        posterPath: '/pulp.jpg',
        releaseDate: '1994-09-10',
        title: 'Pulp Fiction',
        voteAverage: 8.5,
        voteCount: 27000,
      );

      final hiveModel = HiveMovieModel.fromEntity(entity);
      expect(hiveModel.toEntity(), equals(entity));
    });
  });

  group('ThemeCubit, LocaleCubit & Dio setup', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('ThemeCubit defaults to dark and persists changes', () async {
      final prefs = await SharedPreferences.getInstance();
      final cubit = ThemeCubit(prefs);

      expect(cubit.state, ThemeMode.dark);
      cubit.changeTheme(ThemeMode.light);
      expect(cubit.state, ThemeMode.light);
      expect(prefs.getString('theme'), ThemeMode.light.toString());

      await cubit.close();
    });

    test('LocaleCubit defaults to English and persists locale switch',
        () async {
      final prefs = await SharedPreferences.getInstance();
      final cubit = LocaleCubit(prefs);

      expect(cubit.state, const Locale('en'));
      cubit.changeLocale(const Locale('ar'));
      expect(cubit.state, const Locale('ar'));
      expect(prefs.getString('locale'), 'ar');

      await cubit.close();
    });

    test('getDioInfo configures interceptors cleanly', () {
      final dio = getDioInfo();
      expect(dio, isA<Dio>());
      expect(dio.interceptors.length, greaterThanOrEqualTo(2));
    });
  });

  group('Movie details widgets', () {
    testWidgets('CustomIconText renders icon and text', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            backgroundColor: Colors.black,
            body: CustomIconText(
              icon: Icons.star_rounded,
              text: '8.4/10',
              iconColor: Colors.amber,
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.star_rounded), findsOneWidget);
      expect(find.text('8.4/10'), findsOneWidget);
    });

    testWidgets('CustomPrimaryInfo displays year, rating, and formatted runtime',
        (tester) async {
      const details = MovieDetailsEntity(
        adult: false,
        backdropPath: '/backdrop.jpg',
        belongsToCollection: null,
        budget: 63000000,
        genres: [],
        homepage: 'https://example.com',
        id: 550,
        imdbId: 'tt0137523',
        originCountry: ['US'],
        originalLanguage: 'en',
        originalTitle: 'Fight Club',
        overview: 'Overview text',
        popularity: 80.0,
        posterPath: '/poster.jpg',
        productionCompanies: [],
        productionCountries: [],
        releaseDate: '1999-10-15',
        revenue: 100853753,
        runtime: 139,
        spokenLanguages: [],
        status: 'Released',
        tagline: 'Mischief. Mayhem. Soap.',
        title: 'Fight Club',
        video: false,
        voteAverage: 8,
        voteCount: 28000,
      );

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            backgroundColor: Colors.black,
            body: CustomPrimaryInfo(movieDetailsEntity: details),
          ),
        ),
      );

      expect(find.text('1999'), findsOneWidget);
      expect(find.text('8.0/10'), findsOneWidget);
      expect(find.text('2h 19m'), findsOneWidget);
    });
  });
}
