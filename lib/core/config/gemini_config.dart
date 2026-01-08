class GeminiConfig {
  static const String apiKey = 'AIzaSyAmnQGvozCU8DxUZcn8HyGujqSMcFvrRLQ';
  // static const String baseUrl1 ='https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent';

  static const String baseUrl ='https://generativelanguage.googleapis.com/v1beta/models/$model:generateContent';

  static const String model = 'gemini-2.5-flash';
}