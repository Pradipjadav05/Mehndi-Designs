import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';

class AnalyticsService {
  AnalyticsService({FirebaseAnalytics? analytics}) : _analytics = analytics;

  final FirebaseAnalytics? _analytics;

  FirebaseAnalytics? get _instance {
    if (Firebase.apps.isEmpty) {
      return null;
    }

    return _analytics ?? FirebaseAnalytics.instance;
  }

  Future<void> logAppOpen() async {
    await _instance?.logAppOpen();
  }

  Future<void> logDesignView(String designId) {
    return _instance?.logEvent(
          name: 'design_view',
          parameters: {'design_id': designId},
        ) ??
        Future<void>.value();
  }

  Future<void> logCategoryOpen(String categoryId) {
    return _instance?.logEvent(
          name: 'category_open',
          parameters: {'category_id': categoryId},
        ) ??
        Future<void>.value();
  }

  Future<void> logNotificationPermission(String authorizationStatus) {
    return _instance?.logEvent(
          name: 'notification_permission',
          parameters: {'status': authorizationStatus},
        ) ??
        Future<void>.value();
  }

  Future<void> logDownload(String designId) {
    return _instance?.logEvent(
          name: 'design_download',
          parameters: {'design_id': designId},
        ) ??
        Future<void>.value();
  }

  Future<void> logShare(String designId) {
    return _instance?.logEvent(
          name: 'design_share',
          parameters: {'design_id': designId},
        ) ??
        Future<void>.value();
  }

  Future<void> logFavorite(String designId, {required bool added}) {
    return _instance?.logEvent(
          name: added ? 'favorite_add' : 'favorite_remove',
          parameters: {'design_id': designId},
        ) ??
        Future<void>.value();
  }

  Future<void> logSearch(String query) {
    return _instance?.logSearch(searchTerm: query) ?? Future<void>.value();
  }

  Future<void> logSearchResultTap(String designId, String query) {
    return _instance?.logEvent(
          name: 'design_view',
          parameters: {'design_id': designId, 'search_query': query},
        ) ??
        Future<void>.value();
  }
}
