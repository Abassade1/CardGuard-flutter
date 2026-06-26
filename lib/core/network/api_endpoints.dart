abstract final class ApiEndpoints {
  static const baseUrl = 'https://api.cardguard.ca/v1';

  // Auth
  static const authLogin = '/auth/login';
  static const authSignup = '/auth/signup';
  static const authGoogle = '/auth/google';
  static const authForgotPassword = '/auth/forgot-password';
  static const authResetPassword = '/auth/reset-password';
  static const authChangePassword = '/auth/change-password';
  static const authLogout = '/auth/logout';
  static const authRefresh = '/auth/refresh';

  // Resources
  static const subscriptions = '/subscriptions';
  static const alerts = '/alerts';
  static const cards = '/cards';
  static const profile = '/profile';
  static const bankConnect = '/bank/connect';
  static const bankDisconnect = '/bank/disconnect';

  // Notifications
  static const notificationSettings = '/settings/notifications';
  static const registerPushToken = '/notifications/register';
}
