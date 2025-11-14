import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'models/cuaca_model.dart';
import 'services/api_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const CuacaScreen(),
    );
  }
}

class CuacaScreen extends StatelessWidget {
  const CuacaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final apiService = ApiService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Prakiraan Cuaca Sungailiat'),
        centerTitle: true,
      ),

      body: FutureBuilder<List<CuacaModel>>(
        future: apiService.fetchCuacaHariIni(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } 
          else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } 
          else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Tidak ada data cuaca'));
          } 
          else {
            final cuacaList = snapshot.data!;

            return ListView.builder(
              itemCount: cuacaList.length,
              itemBuilder: (context, index) {
                final cuaca = cuacaList[index];

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: ListTile(
                    leading: cuaca.imageUrl.endsWith('.svg')
                        ? SvgPicture.network(
                            cuaca.imageUrl,
                            width: 50,
                            placeholderBuilder: (context) =>
                                const CircularProgressIndicator(),
                          )
                        : Image.network(cuaca.imageUrl, width: 50),

                    title: Text(
                      cuaca.weatherDesc,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.blue,
                      ),
                    ),

                    subtitle: Text(
                      "Jam: ${cuaca.localDatetime.substring(11, 16)} WIB\n"
                      "Suhu: ${cuaca.temperature}°C | "
                      "Kelembapan: ${cuaca.humidity}%",
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
