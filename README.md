# Movify | Movies App

## 📝 Description

Dive into the world of cinema with movies_app, a Flutter-based application designed to provide a seamless and engaging movie browsing experience. While details are currently concise, the foundation is set for a robust application, emphasizing quality assurance through comprehensive testing. Stay tuned for updates as we expand the feature set and unveil a visually stunning and functionally rich movie exploration platform.

## ✨ Features

- 🧪 Testing


## 🛠️ Tech Stack

- 💙 Flutter


## 📦 Key Dependencies

```
name: movies_app
description: "A new Flutter project."
publish_to: 'none'
version: 1.0.0+1
sdk: flutter
bloc: ^8.1.4
cached_network_image: ^3.4.1
carousel_slider: ^5.1.1
connectivity_plus: ^7.0.0
cupertino_icons: ^1.0.8
dartz: ^0.10.1
device_preview: ^1.1.0
dio: ^5.4.3+1
equatable: ^2.0.5
flutter_animate: ^4.5.2
```

## 📁 Project Structure

```
.
├── LICENSE
├── analysis_options.yaml
├── assets
│   ├── animations
│   │   └── Sound Equalizer Bars - Music.gif
│   ├── fonts
│   │   ├── Cairo-Regular.ttf
│   │   └── Poppins-Regular.ttf
│   ├── images
│   │   ├── 1852.jpg
│   │   └── 9693753.jpg
│   └── logo
│       ├── Grey Orange Minimalist Film Production Logo_3.png
│       └── Grey_Orange_Minimalist_Film_Production_Logo-removebg-preview.png
├── lib
│   ├── core
│   │   ├── cubits
│   │   │   ├── Movies_Module_States
│   │   │   │   ├── movies_module_states.dart
│   │   │   │   └── movies_module_states.freezed.dart
│   │   │   ├── lang
│   │   │   │   └── cubit
│   │   │   │       └── locale_cubit.dart
│   │   │   ├── network
│   │   │   │   └── cubit
│   │   │   │       ├── network_cubit.dart
│   │   │   │       ├── network_state.dart
│   │   │   │       └── network_state.freezed.dart
│   │   │   └── theme
│   │   │       └── cubit
│   │   │           └── theme_cubit.dart
│   │   ├── entities
│   │   │   ├── display_different_movies_types_entity.dart
│   │   │   └── movie_videos_entity.dart
│   │   ├── errors
│   │   │   ├── exceptions
│   │   │   │   ├── cache_exception.dart
│   │   │   │   ├── failure_mapper.dart
│   │   │   │   ├── network_exception.dart
│   │   │   │   └── network_exception.freezed.dart
│   │   │   └── failure.dart
│   │   ├── models
│   │   │   ├── dates_model.dart
│   │   │   ├── dates_model.g.dart
│   │   │   ├── display_different_movies_types_model.dart
│   │   │   ├── display_different_movies_types_model.g.dart
│   │   │   ├── movie_videos_model.dart
│   │   │   ├── movie_videos_model.g.dart
│   │   │   ├── result_model.dart
│   │   │   ├── result_model.g.dart
│   │   │   ├── result_video_model.dart
│   │   │   └── result_video_model.g.dart
│   │   ├── network
│   │   │   ├── error_model.dart
│   │   │   └── error_model.g.dart
│   │   └── utils
│   │       ├── app_constants.dart
│   │       ├── app_helpers.dart
│   │       ├── app_router.dart
│   │       ├── enums.dart
│   │       └── service_locator.dart
│   ├── features
│   │   ├── discover_movies
│   │   │   ├── data
│   │   │   │   ├── datasource
│   │   │   │   │   ├── discover_movies_local_data_source.dart
│   │   │   │   │   ├── discover_movies_local_data_source_impl.dart
│   │   │   │   │   ├── discover_movies_remote_data_source.dart
│   │   │   │   │   └── discover_movies_remote_data_source.g.dart
│   │   │   │   ├── models
│   │   │   │   │   ├── cached_category_genre_model.dart
│   │   │   │   │   ├── cached_category_genre_model.g.dart
│   │   │   │   │   ├── category_genre_model.dart
│   │   │   │   │   ├── category_genre_model.g.dart
│   │   │   │   │   ├── movies_categories_model.dart
│   │   │   │   │   └── movies_categories_model.g.dart
│   │   │   │   └── repository
│   │   │   │       └── discover_movies_feature_data_repo.dart
│   │   │   ├── domain
│   │   │   │   ├── entities
│   │   │   │   │   ├── category_genre_entity.dart
│   │   │   │   │   └── movies_categories_entity.dart
│   │   │   │   ├── repository
│   │   │   │   │   └── discover_movies_feature_domain_repo.dart
│   │   │   │   └── usecases
│   │   │   │       ├── get_cached_discover_movies_use_case.dart
│   │   │   │       ├── get_category_movies_use_case.dart
│   │   │   │       └── get_discover_movies_use_case.dart
│   │   │   └── presentation
│   │   │       ├── controllers
│   │   │       │   └── cubit
│   │   │       │       ├── category_movies_cubit.dart
│   │   │       │       └── discover_movies_cubit.dart
│   │   │       ├── helpers
│   │   │       │   ├── custom_snack_bar_widget.dart
│   │   │       │   └── movies_categories_language_converter.dart
│   │   │       ├── screens
│   │   │       │   ├── discover_movies_screen.dart
│   │   │       │   └── show_and_search_movies_of_category_screen.dart
│   │   │       └── widgets
│   │   │           ├── discover_skeletonizer_loading_widgets
│   │   │           │   ├── custom_category_movies_skeletonizer_loading_widget.dart
│   │   │           │   ├── discover_bone.dart
│   │   │           │   └── skeleton_genre_card.dart
│   │   │           └── show_and_search_movies_of_category_screen
│   │   │               ├── custom_category_app_bar.dart
│   │   │               ├── custom_category_search_bar.dart
│   │   │               └── custom_discover_genre_card.dart
│   │   ├── home
│   │   │   ├── data
│   │   │   │   ├── datasource
│   │   │   │   │   ├── home_local_data_source.dart
│   │   │   │   │   ├── home_local_data_source_impl.dart
│   │   │   │   │   ├── home_remote_data_source.dart
│   │   │   │   │   └── home_remote_data_source.g.dart
│   │   │   │   ├── models
│   │   │   │   │   ├── cached_movies_model.dart
│   │   │   │   │   └── cached_movies_model.g.dart
│   │   │   │   └── repository
│   │   │   │       └── home_feature_data_repo.dart
│   │   │   ├── domain
│   │   │   │   ├── repository
│   │   │   │   │   └── home_feature_domain_repo.dart
│   │   │   │   └── usecases
│   │   │   │       └── Movies_Home_Screen
│   │   │   │           ├── get_now_playing_cached_movies_use_case.dart
│   │   │   │           ├── get_now_playing_movies_use_case.dart
│   │   │   │           ├── get_popular_cached_movies_use_case.dart
│   │   │   │           ├── get_popular_movies_use_case.dart
│   │   │   │           ├── get_top_rated_cached_movies_use_case.dart
│   │   │   │           ├── get_top_rated_movies_use_case.dart
│   │   │   │           ├── get_upcomming__cached_movies_use_case.dart
│   │   │   │           └── get_upcomming_movies_use_case.dart
│   │   │   └── presentation
│   │   │       ├── controllers
│   │   │       │   └── movies_home_screen
│   │   │       │       └── cubits
│   │   │       │           ├── now_playing_movies_cubit.dart
│   │   │       │           ├── popular_movies_cubit.dart
│   │   │       │           ├── top_rated_movies_cubit.dart
│   │   │       │           └── upcomming_movies_cubit.dart
│   │   │       ├── screens
│   │   │       │   ├── app_home_screen.dart
│   │   │       │   └── movies_home_screen.dart
│   │   │       └── widgets
│   │   │           ├── home_skeletonizer_loading_widgets
│   │   │           │   ├── custom_home_slider_skeletonizer_loading_widget.dart
│   │   │           │   └── home_bone.dart
│   │   │           ├── movies_home_screen
│   │   │           │   ├── custom_elements_row_title.dart
│   │   │           │   ├── custom_slider.dart
│   │   │           │   └── custom_slider_stack_content.dart
│   │   │           └── public_widgets
│   │   │               └── custom_horizontal_list_view.dart
│   │   ├── movie_details
│   │   │   ├── data
│   │   │   │   ├── datasource
│   │   │   │   │   ├── movie_details_remote_data_source.dart
│   │   │   │   │   └── movie_details_remote_data_source.g.dart
│   │   │   │   ├── models
│   │   │   │   │   ├── genres_model.dart
│   │   │   │   │   ├── genres_model.g.dart
│   │   │   │   │   ├── movie_back_drop_model.dart
│   │   │   │   │   ├── movie_back_drop_model.g.dart
│   │   │   │   │   ├── movie_cast_model.dart
│   │   │   │   │   ├── movie_cast_model.g.dart
│   │   │   │   │   ├── movie_credits_model.dart
│   │   │   │   │   ├── movie_credits_model.g.dart
│   │   │   │   │   ├── movie_crew_model.dart
│   │   │   │   │   ├── movie_crew_model.g.dart
│   │   │   │   │   ├── movie_details_model.dart
│   │   │   │   │   ├── movie_details_model.g.dart
│   │   │   │   │   ├── movie_images_model.dart
│   │   │   │   │   ├── movie_images_model.g.dart
│   │   │   │   │   ├── movie_logo_model.dart
│   │   │   │   │   ├── movie_logo_model.g.dart
│   │   │   │   │   ├── movie_poster_model.dart
│   │   │   │   │   ├── movie_poster_model.g.dart
│   │   │   │   │   ├── spoken_language_model.dart
│   │   │   │   │   └── spoken_language_model.g.dart
│   │   │   │   └── repository
│   │   │   │       └── movie_details_feature_data_repo.dart
│   │   │   ├── domain
│   │   │   │   ├── entities
│   │   │   │   │   ├── base_movie_images_entity.dart
│   │   │   │   │   ├── genres_entity.dart
│   │   │   │   │   ├── movie_back_drop_entity.dart
│   │   │   │   │   ├── movie_cast_entity.dart
│   │   │   │   │   ├── movie_credits_entity.dart
│   │   │   │   │   ├── movie_crew_entity.dart
│   │   │   │   │   ├── movie_details_entity.dart
│   │   │   │   │   ├── movie_images_entity.dart
│   │   │   │   │   ├── movie_logo_entity.dart
│   │   │   │   │   ├── movie_poster_entity.dart
│   │   │   │   │   └── spoken_language_entity.dart
│   │   │   │   ├── repository
│   │   │   │   │   └── movie_details_feature_domain_repo.dart
│   │   │   │   └── usecases
│   │   │   │       └── Movie_Details_Screen
│   │   │   │           ├── get_movie_credits_use_case.dart
│   │   │   │           ├── get_movie_details_use_case.dart
│   │   │   │           ├── get_movie_images_use_case.dart
│   │   │   │           ├── get_movie_videos_use_case.dart
│   │   │   │           └── get_similar_movies_use_case.dart
│   │   │   └── presentation
│   │   │       ├── controllers
│   │   │       │   └── movie_details_screen
│   │   │       │       └── cubits
│   │   │       │           ├── movie_credits_cubit.dart
│   │   │       │           ├── movie_details_cubit.dart
│   │   │       │           ├── movie_images_cubit.dart
│   │   │       │           ├── movie_videos_cubit.dart
│   │   │       │           └── similar_movies_cubit.dart
│   │   │       ├── helpers
│   │   │       │   └── custom_table_row.dart
│   │   │       ├── screens
│   │   │       │   └── movie_details_screen.dart
│   │   │       └── widgets
│   │   │           ├── general_loading_shapes.dart
│   │   │           ├── movie_details_screen
│   │   │           │   ├── custom_actions_and_status.dart
│   │   │           │   ├── custom_actor_details_dialog.dart
│   │   │           │   ├── custom_actor_dialog_row_item.dart
│   │   │           │   ├── custom_app_bar.dart
│   │   │           │   ├── custom_bloc_builder_templete.dart
│   │   │           │   ├── custom_cast_card.dart
│   │   │           │   ├── custom_chip_list.dart
│   │   │           │   ├── custom_crew_card.dart
│   │   │           │   ├── custom_crew_dialog.dart
│   │   │           │   ├── custom_empty_elements_widget.dart
│   │   │           │   ├── custom_full_screen_movie_images_viewer.dart
│   │   │           │   ├── custom_genres.dart
│   │   │           │   ├── custom_icon_text.dart
│   │   │           │   ├── custom_loading_widget.dart
│   │   │           │   ├── custom_movie_credits.dart
│   │   │           │   ├── custom_movie_crew.dart
│   │   │           │   ├── custom_movie_images_gallery.dart
│   │   │           │   ├── custom_movie_images_grid.dart
│   │   │           │   ├── custom_movie_more_like_this.dart
│   │   │           │   ├── custom_no_internet_widget.dart
│   │   │           │   ├── custom_primary_info.dart
│   │   │           │   ├── custom_production_companies.dart
│   │   │           │   ├── custom_stats_table.dart
│   │   │           │   └── custom_sub_title_details.dart
│   │   │           ├── movie_videos_slider
│   │   │           │   ├── custom_card_content.dart
│   │   │           │   ├── custom_movie_videos_slider.dart
│   │   │           │   ├── custom_video_content.dart
│   │   │           │   └── custom_video_info.dart
│   │   │           └── skeletonizer_loading_widgets
│   │   │               ├── custom_cast_skeletonizer_loading_widget.dart
│   │   │               ├── custom_crew_skeletonizer_loading_widget.dart
│   │   │               ├── custom_gallery_skeletonizer_loading_widget.dart
│   │   │               ├── custom_genres_skeletonizer_loading_widget.dart
│   │   │               ├── custom_over_view_skeletonizer_loading_widget.dart
│   │   │               ├── custom_similar_skeletonizer_loading_widget.dart
│   │   │               ├── custom_skeletonizer_bon.dart
│   │   │               ├── custom_skeletonizer_sub_title_loading_widget.dart
│   │   │               └── custom_videos_skeletonizer_loading_widget.dart
│   │   ├── movie_videos
│   │   │   ├── data
│   │   │   │   ├── datasource
│   │   │   │   │   ├── movie_videos_remote_data_source.dart
│   │   │   │   │   └── movie_videos_remote_data_source.g.dart
│   │   │   │   └── repository
│   │   │   │       └── movie_videos_feature_data_repo.dart
│   │   │   ├── domain
│   │   │   │   ├── repository
│   │   │   │   │   └── movie_videos_feature_domain_repo.dart
│   │   │   │   └── usecases
│   │   │   │       └── get_all_movie_videos_use_case.dart
│   │   │   └── presentation
│   │   │       ├── controllers
│   │   │       │   └── cubit
│   │   │       │       └── all_movie_videos_cubit.dart
│   │   │       ├── screens
│   │   │       │   └── show_and_play_videos_screen.dart
│   │   │       └── widgets
│   │   │           ├── show_and_play_videos_screen
│   │   │           │   ├── custom_app_bar.dart
│   │   │           │   ├── custom_thumbnail.dart
│   │   │           │   ├── custom_video_card.dart
│   │   │           │   └── custom_videos_list.dart
│   │   │           └── skeletonizer_loading_widgets
│   │   │               ├── custom_movie_videos_skeletonizer_loading_widget.dart
│   │   │               └── custom_skeletonizer_videos_bon.dart
│   │   ├── movies_search
│   │   │   ├── data
│   │   │   │   ├── datasource
│   │   │   │   │   ├── movies_search_remote_data_source.dart
│   │   │   │   │   └── movies_search_remote_data_source.g.dart
│   │   │   │   └── repository
│   │   │   │       └── movies_search_feature_data_repo.dart
│   │   │   ├── domain
│   │   │   │   ├── repository
│   │   │   │   │   └── movies_search_feature_domain_repo.dart
│   │   │   │   └── usecases
│   │   │   │       └── get_searched_movies_use_case.dart
│   │   │   └── presentation
│   │   │       ├── controllers
│   │   │       │   └── cubit
│   │   │       │       └── movies_search_cubit.dart
│   │   │       ├── screens
│   │   │       │   └── search_all_movies_screen.dart
│   │   │       └── widgets
│   │   │           ├── custom_initial_search_widget.dart
│   │   │           ├── custom_movie_image_error_widget.dart
│   │   │           ├── custom_no_movies_widget.dart
│   │   │           ├── custom_search_app_bar.dart
│   │   │           ├── custom_search_bar.dart
│   │   │           ├── custom_search_movie_card.dart
│   │   │           ├── custom_search_movies_grid_result.dart
│   │   │           └── skeletonizer_loading_widgets
│   │   │               └── custom_movies_search_skeletonizer_grid_view_loading_widget.dart
│   │   ├── see_all_movies
│   │   │   ├── data
│   │   │   │   ├── datasource
│   │   │   │   │   ├── see_all_local_data_source.dart
│   │   │   │   │   ├── see_all_local_data_source_impl.dart
│   │   │   │   │   ├── see_all_remote_data_source.dart
│   │   │   │   │   └── see_all_remote_data_source.g.dart
│   │   │   │   ├── models
│   │   │   │   │   ├── cached_see_all_movies_model.dart
│   │   │   │   │   └── cached_see_all_movies_model.g.dart
│   │   │   │   └── repository
│   │   │   │       └── see_all_feature_data_repo.dart
│   │   │   ├── domain
│   │   │   │   ├── repository
│   │   │   │   │   └── see_all_feature_domain_repo.dart
│   │   │   │   └── usecase
│   │   │   │       ├── get_cached_see_all_movies_use_case.dart
│   │   │   │       ├── get_movie_similar_movies_use_case.dart
│   │   │   │       └── get_see_all_movies_use_case.dart
│   │   │   └── presentation
│   │   │       ├── controllers
│   │   │       │   └── cubit
│   │   │       │       └── see_all_movies_cubit.dart
│   │   │       ├── screen
│   │   │       │   └── see_all_elements_list_screen.dart
│   │   │       └── widgets
│   │   │           ├── See_All_Elements_List_Screen
│   │   │           │   └── custom_card.dart
│   │   │           └── skeletonizer_loading_widgets
│   │   │               ├── see_all_bone.dart
│   │   │               └── skeleton_custom_card.dart
│   │   ├── settings
│   │   │   └── presentation
│   │   │       ├── screens
│   │   │       │   └── settings_screen.dart
│   │   │       └── widgets
│   │   │           ├── custom_about_app_container.dart
│   │   │           ├── custom_app_rating.dart
│   │   │           ├── custom_appearance_container.dart
│   │   │           ├── custom_clear_watch_list_dialog.dart
│   │   │           ├── custom_language_dialog.dart
│   │   │           ├── custom_privacy_and_content_container.dart
│   │   │           ├── custom_rating_and_support_container.dart
│   │   │           ├── custom_report_a_bug_dialog.dart
│   │   │           ├── custom_settings_divider.dart
│   │   │           ├── custom_settings_section.dart
│   │   │           ├── custom_settings_title.dart
│   │   │           ├── custom_suggest_a_feature_dialog.dart
│   │   │           └── custom_theme_dialog.dart
│   │   ├── splash
│   │   │   └── presentation
│   │   │       └── screens
│   │   │           └── splash_screen.dart
│   │   └── watch_list
│   │       ├── data
│   │       │   ├── datasource
│   │       │   │   ├── movies_watch_list_local_data_source.dart
│   │       │   │   └── movies_watch_list_local_data_source_impl.dart
│   │       │   ├── models
│   │       │   │   ├── hive_movie_model.dart
│   │       │   │   └── hive_movie_model.g.dart
│   │       │   └── repository
│   │       │       └── movies_watch_list_feature_data_repo.dart
│   │       ├── domain
│   │       │   ├── repository
│   │       │   │   └── movies_watch_list_feature_domain_repo.dart
│   │       │   └── usecases
│   │       │       ├── add_movie_to_watch_list_use_case.dart
│   │       │       ├── clear_watch_list_use_case.dart
│   │       │       ├── get_all_watch_list_movies_use_case.dart
│   │       │       └── remove_movie_from_watch_list_use_case.dart
│   │       └── presentation
│   │           ├── controllers
│   │           │   └── cubit
│   │           │       ├── add_movie_to_watch_list_as_local_data_cubit.dart
│   │           │       ├── add_movie_to_watch_list_as_local_data_state.dart
│   │           │       └── add_movie_to_watch_list_as_local_data_state.freezed.dart
│   │           ├── screens
│   │           │   └── movies_watch_list_screen.dart
│   │           └── widgets
│   │               ├── custom_add_to_watch_list_card_icon.dart
│   │               ├── custom_empty_watch_list_widget.dart
│   │               ├── custom_watch_list_card.dart
│   │               ├── custom_watch_list_grid.dart
│   │               └── custom_watch_list_sliver_app_bar.dart
│   ├── generated
│   │   ├── intl
│   │   │   ├── messages_all.dart
│   │   │   ├── messages_ar.dart
│   │   │   └── messages_en.dart
│   │   └── l10n.dart
│   ├── l10n
│   │   ├── intl_ar.arb
│   │   └── intl_en.arb
│   └── main.dart
├── linux
│   ├── CMakeLists.txt
│   ├── flutter
│   │   ├── CMakeLists.txt
│   │   ├── generated_plugin_registrant.cc
│   │   ├── generated_plugin_registrant.h
│   │   └── generated_plugins.cmake
│   └── runner
│       ├── CMakeLists.txt
│       ├── main.cc
│       ├── my_application.cc
│       └── my_application.h
├── macos
│   ├── Flutter
│   │   ├── Flutter-Debug.xcconfig
│   │   ├── Flutter-Release.xcconfig
│   │   └── GeneratedPluginRegistrant.swift
│   ├── Runner
│   │   ├── AppDelegate.swift
│   │   ├── Assets.xcassets
│   │   │   └── AppIcon.appiconset
│   │   │       ├── Contents.json
│   │   │       ├── app_icon_1024.png
│   │   │       ├── app_icon_128.png
│   │   │       ├── app_icon_16.png
│   │   │       ├── app_icon_256.png
│   │   │       ├── app_icon_32.png
│   │   │       ├── app_icon_512.png
│   │   │       └── app_icon_64.png
│   │   ├── Base.lproj
│   │   │   └── MainMenu.xib
│   │   ├── Configs
│   │   │   ├── AppInfo.xcconfig
│   │   │   ├── Debug.xcconfig
│   │   │   ├── Release.xcconfig
│   │   │   └── Warnings.xcconfig
│   │   ├── DebugProfile.entitlements
│   │   ├── Info.plist
│   │   ├── MainFlutterWindow.swift
│   │   └── Release.entitlements
│   ├── Runner.xcodeproj
│   │   ├── project.pbxproj
│   │   ├── project.xcworkspace
│   │   │   └── xcshareddata
│   │   │       └── IDEWorkspaceChecks.plist
│   │   └── xcshareddata
│   │       └── xcschemes
│   │           └── Runner.xcscheme
│   ├── Runner.xcworkspace
│   │   ├── contents.xcworkspacedata
│   │   └── xcshareddata
│   │       └── IDEWorkspaceChecks.plist
│   └── RunnerTests
│       └── RunnerTests.swift
├── pubspec.lock
├── pubspec.yaml
├── test
│   └── widget_test.dart
├── web
│   ├── favicon.png
│   ├── icons
│   │   ├── Icon-192.png
│   │   ├── Icon-512.png
│   │   ├── Icon-maskable-192.png
│   │   └── Icon-maskable-512.png
│   ├── index.html
│   └── manifest.json
└── windows
    ├── CMakeLists.txt
    ├── flutter
    │   ├── CMakeLists.txt
    │   ├── generated_plugin_registrant.cc
    │   ├── generated_plugin_registrant.h
    │   └── generated_plugins.cmake
    └── runner
        ├── CMakeLists.txt
        ├── Runner.rc
        ├── flutter_window.cpp
        ├── flutter_window.h
        ├── main.cpp
        ├── resource.h
        ├── resources
        │   └── app_icon.ico
        ├── runner.exe.manifest
        ├── utils.cpp
        ├── utils.h
        ├── win32_window.cpp
        └── win32_window.h
```

## 🛠️ Development Setup

### Flutter Setup
1. Install [Flutter SDK](https://flutter.dev/docs/get-started/install)
2. Run: `flutter pub get`
3. Start the app: `flutter run`


## 👥 Contributing

Contributions are welcome! Here's how you can help:

1. **Fork** the repository
2. **Clone** your fork: `git clone https://github.com/Moatasem-Official/movies_app.git`
3. **Create** a new branch: `git checkout -b feature/your-feature`
4. **Commit** your changes: `git commit -am 'Add some feature'`
5. **Push** to your branch: `git push origin feature/your-feature`
6. **Open** a pull request

Please ensure your code follows the project's style guidelines and includes tests where applicable.

## 📜 License

This project is licensed under the LICENSE License.

---
