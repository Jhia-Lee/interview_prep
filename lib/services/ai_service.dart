import 'package:dio/dio.dart';

class AIService {
  static const String apiUrl =
      'https://tokenhub.tencentmaas.com/v1/chat/completions';
  static const String apiKey = '你的API_Key'; // ⚠️ 替换成你自己的

  static Future<String> askAI(String userQuestion) async {
    try {
      final dio = Dio();
      dio.options.connectTimeout = const Duration(seconds: 30);

      final response = await dio.post(
        apiUrl,
        options: Options(
          headers: {
            'Authorization': 'Bearer $apiKey',
            'Content-Type': 'application/json',
          },
        ),
        data: {
          'model': 'deepseek-v4-pro-202606',
          'messages': [
            {
              'role': 'system',
              'content': '你是一位Flutter面试官，请用中文简短回答。'
            },
            {'role': 'user', 'content': userQuestion},
          ],
          'stream': false,
        },
      );

      final answer = response.data['choices'][0]['message']
              ['reasoning_content'] ??
          response.data['choices'][0]['message']['content'] ??
          '没有获取到回答';

      return answer;
    } on DioException catch (e) {
      return '网络错误：${e.message}';
    } catch (e) {
      return '请求失败：$e';
    }
  }
}