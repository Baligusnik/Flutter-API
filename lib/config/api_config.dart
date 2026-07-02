class ApiConfig {
  // TODO: Ganti BASE_URL dengan URL Laravel/API dari dosen
  static const String baseUrl = 'https://domain-dosen.com';

  // TODO: Ganti endpoint login sesuai endpoint yang diberikan dosen
  static const String loginEndpoint = '/api/login';

  static const String dashboardSsoEndpoint = '/sso-login';

  static Uri loginUri() => Uri.parse('$baseUrl$loginEndpoint');

  static Uri dashboardSsoUri(String token) {
    // TODO: Jika dosen memberikan token khusus dashboard, isi token tersebut di bagian ini
    // TODO: Jangan hardcode token asli di production, gunakan penyimpanan aman
    return Uri.parse('$baseUrl$dashboardSsoEndpoint').replace(
      queryParameters: {'token': token},
    );
  }
}
