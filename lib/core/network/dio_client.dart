import 'package:dio/dio.dart';
import '../config/gemini_config.dart';

class DioClient {
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: GeminiConfig.baseUrl,
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );
}
