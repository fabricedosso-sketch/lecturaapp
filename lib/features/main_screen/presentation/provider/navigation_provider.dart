import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AppTab { home, onRead, read, profile }

class NavigationNotifier extends Notifier<AppTab> {
  @override
  AppTab build() => AppTab.home;

  void goTo(AppTab tab) => state = tab;
  void goToHome() => state = AppTab.home;
  void goToOnRead() => state = AppTab.onRead;
  void goToRead() => state = AppTab.read;
  void goToProfile() => state = AppTab.profile;
}

final navigationProvider =
    NotifierProvider<NavigationNotifier, AppTab>(() => NavigationNotifier());