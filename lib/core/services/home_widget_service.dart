import 'package:home_widget/home_widget.dart';

class HomeWidgetService {
  static final HomeWidgetService instance = HomeWidgetService._();
  HomeWidgetService._();

  Future<void> updateUnreadCount(int count) async {
    try {
      await HomeWidget.saveWidgetData<int>('unread_count', count);
      await HomeWidget.updateWidget(
        name: 'SMailWidgetProvider',
        iOSName: 'SMailWidget',
      );
    } catch (e) {
      // Gracefully handle platforms where home_widget is not available
    }
  }
}
