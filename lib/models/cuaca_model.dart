class CuacaModel {
  final String weatherDesc;
  final int temperature;
  final int humidity;
  final String imageUrl;
  final String localDatetime;

  CuacaModel({
    required this.weatherDesc,
    required this.temperature,
    required this.humidity,
    required this.imageUrl,
    required this.localDatetime,
  });

  factory CuacaModel.fromJson(Map<String, dynamic>json){
    return CuacaModel(
      weatherDesc: json['weather_desc'] ?? '-',
      temperature: json['t']??0 , 
      humidity: json['hu']??0, 
      imageUrl: json['image']??'', 
      localDatetime: json['local_datetime']??''
      );
  }
}