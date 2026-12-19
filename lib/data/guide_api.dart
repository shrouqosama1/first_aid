import 'dart:convert';

import 'package:dio/dio.dart';

class GuideApi {
  // Paste your own address here
  static const _url = 'https://6b24498923a1e6774102325b.mockapi.io/guide';

  final _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 8),
    receiveTimeout: const Duration(seconds: 8),
  ));

  Future<String> fetchGuide() async {
    final response = await _dio.get<List<dynamic>>(_url);
    return jsonEncode(response.data!.first);
  }
}