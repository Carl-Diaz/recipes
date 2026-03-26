import "dart:convert";

import "package:http/http.dart" as http;

class AppProvider {
  static Future<Map<String, dynamic>> getApi({http.Client? client}) async {
    // Use provided client or create a new one
    final httpClient = client ?? http.Client();
    
    final url = Uri.parse("https://dummyjson.com/recipes?limit=0");
    try {
      final response = await httpClient.get(url);
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {"mensaje": "no se conecto la api"};
      }
    } catch (e) {
      return {"mensaje": "no se conecto la api"};
    }
  }
}
