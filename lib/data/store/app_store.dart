/// Demo replacement for `optx/data/store/app_store.dart` with a fake user.
class DemoUser {
  const DemoUser({required this.fullName, required this.propertyName});

  final String fullName;
  final String propertyName;
}

class AppStore {
  static final AppStore _appStore = AppStore._();
  factory AppStore() => _appStore;
  AppStore._();

  String _userId = 'demo-user-001';
  DemoUser _user = const DemoUser(
    fullName: 'Demo User',
    propertyName: 'Demo Property',
  );

  String getUserID() => _userId;
  DemoUser getUser() => _user;

  void setUser(String id, DemoUser user) {
    _userId = id;
    _user = user;
  }
}
