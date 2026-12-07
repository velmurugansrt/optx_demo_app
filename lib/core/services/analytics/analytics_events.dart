class AnalyticsEvents {
  AnalyticsEvents._();

  // Screen names
  static const String HOME_SCREEN = 'demo_home_screen';
  static const String POSTS_SCREEN = 'demo_posts_screen';
  static const String POST_DETAIL_SCREEN = 'demo_post_detail_screen';
  static const String USERS_SCREEN = 'demo_users_screen';
  static const String USER_DETAIL_SCREEN = 'demo_user_detail_screen';
  static const String TODOS_SCREEN = 'demo_todos_screen';
  static const String CREATE_POST_SCREEN = 'demo_create_post_screen';
  static const String ALBUMS_SCREEN = 'demo_albums_screen';
  static const String SETTINGS_SCREEN = 'demo_settings_screen';
  static const String ERROR_LAB_SCREEN = 'demo_error_lab_screen';
  static const String EVENT_LOG_SCREEN = 'demo_event_log_screen';

  // Events
  static const String HOME_MENU_TAP = 'home_menu_tap';
  static const String POSTS_REFRESH = 'posts_refresh';
  static const String POSTS_ITEM_TAP = 'posts_item_tap';
  static const String POST_DETAIL_LIKE_TAP = 'post_detail_like_tap';
  static const String USERS_ITEM_TAP = 'users_item_tap';
  static const String USER_DETAIL_EMAIL_TAP = 'user_detail_email_tap';
  static const String TODOS_TOGGLE = 'todos_toggle';
  static const String TODOS_FILTER_CHANGE = 'todos_filter_change';
  static const String CREATE_POST_SUBMIT = 'create_post_submit';
  static const String CREATE_POST_SUCCESS = 'create_post_success';
  static const String CREATE_POST_FAILURE = 'create_post_failure';
  static const String ALBUMS_ITEM_TAP = 'albums_item_tap';
  static const String SETTINGS_TOGGLE = 'settings_toggle';
  static const String SETTINGS_SET_USER = 'settings_set_user';
  static const String SETTINGS_SET_ATTRIBUTE = 'settings_set_attribute';
  static const String SETTINGS_STOP_SESSION = 'settings_stop_session';
  static const String ERROR_LAB_TRIGGER = 'error_lab_trigger';
  static const String API_REQUEST_FAILURE = 'api_request_failure';
}
