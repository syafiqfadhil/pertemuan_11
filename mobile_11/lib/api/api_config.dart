/// Alamat backend API (notification_api).
///
/// - Emulator Android : http://10.0.2.2:5000/api   (10.0.2.2 = "localhost" milik laptop)
/// - HP fisik (WiFi)  : `http://IP-LAPTOP:5000/api`  (lihat IP yang dicetak saat `python app.py`)
///
/// Bisa diganti tanpa mengubah kode:
///   flutter run --dart-define=API_BASE_URL=http://192.168.1.10:5000/api
class ApiConfig {
  ApiConfig._();

  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://jinx-swab-gonad.ngrok-free.dev/api',
  );

  /// Batas waktu menunggu respons server.
  static const Duration timeout = Duration(seconds: 15);
}
