class ApiEndpoints {
  // Base URL - Change this to your backend URL
  static const String baseUrl = 'http://localhost:3000/api';
  // For Android Emulator use: http://10.0.2.2:3000/api
  // For iOS Simulator use: http://localhost:3000/api
  // For physical device use your computer's IP: http://192.168.x.x:3000/api

  // Auth Endpoints
  static const String signUp = '/auth/signup';
  static const String signIn = '/auth/signin';
  static const String refreshToken = '/auth/refresh';
  static const String logout = '/auth/logout';

  // User Endpoints
  static const String profile = '/users/profile';
  static const String updateProfile = '/users/profile';
  static const String linkRequest = '/users/link-request';
  static const String approveLink = '/users/approve-link';
  static const String children = '/users/children';
  static String removeChild(String childId) => '/users/children/$childId';

  // Subject Endpoints
  static const String createSubject = '/subjects';
  static String getSubjects(String studentId) => '/subjects/$studentId';
  static String getSubjectDetail(String subjectId) => '/subjects/detail/$subjectId';
  static String updateSubjectStatus(String subjectId) => '/subjects/$subjectId/status';
  static String updateSubject(String subjectId) => '/subjects/$subjectId';
  static String deleteSubject(String subjectId) => '/subjects/$subjectId';
  static String getSubjectHistory(String subjectId) => '/subjects/$subjectId/history';

  // Analytics Endpoints
  static String getAnalytics(String studentId) => '/analytics/$studentId';
}
