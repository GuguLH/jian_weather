/// 天气请求Req对象
class WeatherReq {
  String lat; // 纬度
  String lon; // 经度
  String apiKey; // API Key

  WeatherReq({required this.lat, required this.lon, required this.apiKey});

  factory WeatherReq.fromJson(Map<String, dynamic> json) {
    return WeatherReq(
      lat: json['lat'] as String,
      lon: json['lon'] as String,
      apiKey: json['api-key'] as String,
    );
  }

  Map<String, dynamic> toJson() => {'lat': lat, 'lon': lon, 'appid': apiKey};
}
