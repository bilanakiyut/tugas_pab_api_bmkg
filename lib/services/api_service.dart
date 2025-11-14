import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/cuaca_model.dart';

class ApiService {
  static const String baseUrl =
      'https://api.bmkg.go.id/publik/prakiraan-cuaca?adm4=19.01.01.1001';

  Future<List<CuacaModel>> fetchCuacaHariIni() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      List<dynamic> allCuaca =
          (data['data'][0]['cuaca'] as List).expand((e) => e).toList();

      // filter hanya tanggal hari ini
      String today = DateTime.now().toIso8601String().substring(0, 10);

      List<CuacaModel> hasil = allCuaca
          .where((item) =>
              item['local_datetime'].substring(0, 10) == today)
          .map((item) => CuacaModel.fromJson(item))
          .toList();

      return hasil;
    } else {
      throw Exception('Gagal memuat data cuaca');
    }
  }
}
