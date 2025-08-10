import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:weather_app/common/index.dart';

class HomeController extends GetxController {
  // weather data
  WeatherData? weather;

  HomeController();

  _initData() async {
    final config = await loadConfig();
    debugPrint(config["api-key"]);
    weather = await WeatherApi.getWeather(
      WeatherReq.fromJson({
        "lat": "34.29296",
        "lon": "108.94683",
        "api-key": config["api-key"],
      }),
    );
    debugPrint(weather.toString());
    update(["home"]);
  }

  void onTap() {}

  @override
  void onReady() async {
    super.onReady();
    await _initData();
  }
}
