/// Build-time configuration. Never put secrets here: APKs can be unpacked.
class AppConfig {
  static const apiBaseUrl = String.fromEnvironment('API_BASE_URL');

  static bool isAllowedUrl(String url, {required bool release}) {
    final uri = Uri.tryParse(url);
    if (uri == null || uri.host.isEmpty) return false;
    return uri.scheme == 'https' || (!release && uri.scheme == 'http');
  }
}
