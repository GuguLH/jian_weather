import 'package:flutter/material.dart';
import 'package:weather_app/common/index.dart';

/// 天气请求 api
class WeatherApi {
  /// 根据经纬度获取天气数据
  static Future<WeatherData?> getWeather(WeatherReq req) async {
    var res = await WPHttpService.to.get(
      '/data/2.5/weather',
      params: req.toJson(),
    );

    if (res.statusCode == 200) {
      // 强转并解析
      final data = res.data as Map<String, dynamic>;
      return WeatherData.fromJson(data);
    }
    // 可选：打印一下状态码与返回体用于排查
    debugPrint('WeatherApi non-200: ${res.statusCode} | ${res.data}');
    return null;
  }
}
