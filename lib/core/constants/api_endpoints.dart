class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'https://api.mithaq.local/api/v1';

  // Auth (Laravel Sanctum)
  static const String login = '/auth/login';
  static const String logout = '/auth/logout';
  static const String activateAccount = '/auth/activate-invited';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';
  static const String me = '/auth/me';

  // Spaces & Invitations
  static const String joinByCode = '/spaces/join';

  // Documents, Tasks & Versioning
  static const String documents = '/documents';
  static const String myTasks = '/tasks/me';
  static String documentDetails(String id) => '/documents/$id';
  static String uploadVersion(String id) => '/documents/$id/versions';
  static String validateCompleteness(String id) => '/documents/$id/validate';
  static String submitForReview(String id) => '/documents/$id/submit';
  static String exportDocument(String id, String format) =>
      '/documents/$id/export?format=$format';

  // Evaluation & Local Python NLP
  static const String assignedReviews = '/evaluations/assigned';
  static String saveReviewNotes(String id) => '/evaluations/$id/notes';
  static String submitDecision(String id) => '/evaluations/$id/decision';
  static String aiSimilarity(String id) => '/evaluations/$id/ai/similarity';
  static String aiSummary(String id) => '/evaluations/$id/ai/summary';

  // Institutional Archive & Notifications
  static const String archive = '/archive';
  static const String notifications = '/notifications';
  static String markNotificationRead(String id) => '/notifications/$id/read';
  static const String markAllNotificationsRead = '/notifications/read-all';
}
