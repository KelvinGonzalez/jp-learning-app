import 'package:http/http.dart' as http;
import 'dart:convert';

enum ApiVersion {
  twoDotZero("gemini-2.0-flash"),
  twoDotFive("gemini-2.5-flash"),
  pro("gemini-2.5-pro"),
  twoDotFiveLite("gemini-2.5-flash-lite");

  final String modelId;

  const ApiVersion(this.modelId);
}

Future<String> fetchGeminiResponse(String prompt, String apiKey,
    {Map<String, dynamic>? parameters,
    ApiVersion version = ApiVersion.twoDotFive}) async {
  String modifiedPrompt = prompt;
  parameters?.forEach((k, v) {
    modifiedPrompt =
        modifiedPrompt.replaceAll(RegExp(r"\$\{" + k + r"\}"), v.toString());
  });

  final url = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/${version.modelId}:generateContent?key=$apiKey');
  final headers = {'Content-Type': 'application/json'};
  final payload = jsonEncode({
    "contents": [
      {
        "parts": [
          {"text": modifiedPrompt}
        ]
      }
    ],
    if ([ApiVersion.twoDotFive, ApiVersion.twoDotFiveLite].contains(version))
      "generationConfig": {
        "thinkingConfig": {"thinkingBudget": 0},
      },
  });

  final response = await http.post(url, headers: headers, body: payload);
  final data = jsonDecode(response.body);
  if (response.statusCode != 200) {
    print(data);
    throw Exception("Service not available; code ${response.statusCode}");
  }
  return data['candidates'][0]['content']['parts'][0]['text'];
}

Map<String, dynamic>? extractJsonResponse(String response) {
  try {
    final data = Map<String, dynamic>.from(
        jsonDecode(response.replaceAll(RegExp(r"```(json)?"), "").trim()));
    return data;
  } catch (_) {
    print("Gemini response was not a json object");
    return null;
  }
}
