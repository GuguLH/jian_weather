import 'package:flutter/material.dart';
import 'package:get/get.dart';
import './controller.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  Widget _buildDetail() {
    return GetBuilder<HomeController>(
      id: "home",
      init: controller,
      builder: (controller) {
        return Column(
          children: [
            // 当前地址
            Text(
              controller.weather?.name ?? "Unknown",
              // "西安",
              style: TextStyle(
                fontSize: 25,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            // 当前城市的温度
            Text(
              "${controller.weather?.temperature.current.toStringAsFixed(2)}°C",
              // "32.65°C",
              style: TextStyle(
                fontSize: 40,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            // 天气状况
            Text(
              "${controller.weather?.weather[0].main}",
              // "晴朗",
              style: TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),

            // 当前日期和时间
          ],
        );
      },
    );
  }

  // 主视图
  Widget _buildView() {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Center(child: _buildDetail())],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      id: "home",
      init: HomeController(),
      builder: (_) {
        return Scaffold(
          backgroundColor: Color(0xFF676BD0),
          body: SafeArea(child: _buildView()),
        );
      },
    );
  }
}
