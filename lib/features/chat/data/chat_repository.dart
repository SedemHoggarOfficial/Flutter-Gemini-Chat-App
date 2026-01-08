import 'package:dio/dio.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/config/gemini_config.dart';
import '../../../core/error/app_exception.dart';

class ChatRepository {
  final Dio _dio = DioClient.dio;

  Future<String> sendMessage(String message) async {
    try {
      final response = await _dio.post(
        '${GeminiConfig.baseUrl}?key=${GeminiConfig.apiKey}',
        data: {
          "contents": [
            {
              "role": "user",
              "parts": [
                {"text": message}
              ]
            }
          ],
          "generationConfig": {
            "maxOutputTokens": 512,
            "temperature": 0.7,
          }
        },
      );

      return response.data['candidates'][0]['content']['parts'][0]['text'];
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  AppException _handleDioError(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.connectionError) {
      return NetworkException();
    }

    if (e.response != null) {
      final statusCode = e.response?.statusCode;
      final data = e.response?.data;
      String message = 'API Error';
      
      if (data is Map && data.containsKey('error')) {
        message = data['error']['message'] ?? message;
      }

      if (statusCode == 401 || statusCode == 403) {
        return AuthException('Invalid API Key or unauthorized access.');
      }
      
      if (statusCode == 429) {
        return ApiException('Rate limit exceeded. Please try again later.', statusCode: 429);
      }

      return ApiException(message, statusCode: statusCode);
    }

    return UnknownException(e.message);
  }
}

