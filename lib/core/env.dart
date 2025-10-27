class Env {
  // Emulyator üçün 10.0.2.2; backend /api/v1-dirsə, onu da default-a əlavə edə bilərsən
  static const apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.0.2.2:8081', // lazım olsa: http://10.0.2.2:8081/api/v1
  );
}
