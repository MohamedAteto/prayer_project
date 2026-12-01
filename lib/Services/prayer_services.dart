import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
import 'package:prayer_project/models/prayer_model.dart';

class PrayerServices {
  static Dio dio = Dio();

  static Future<PrayerModel> getPrayers() async {
    try {
      Response response = await dio.get(
        "https://api.aladhan.com/v1/timingsByCity/15-11-2026?city=Giza&country=Egypt&method=2",
      );

      return PrayerModel.fromJson(response.data);
    } on DioException catch (DioError) {
      throw Exception("Data faild with fetching");
    } catch (AnotherError) {
      throw Exception("other Error: ${AnotherError.toString()}");
    }
  }
}
