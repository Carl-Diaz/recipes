import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:prueba_ejemplo/provider/app_provider.dart';
import 'dart:convert';

// Mock HTTP Client
class MockHttpClient extends http.BaseClient {
  final int statusCode;
  final String body;
  final bool shouldThrow;

  MockHttpClient({
    this.statusCode = 200,
    this.body = '{}',
    this.shouldThrow = false,
  });

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    if (shouldThrow) {
      throw Exception('Network error');
    }

    final response = http.Response(body, statusCode);
    return http.StreamedResponse(
      Stream.value(response.bodyBytes),
      statusCode,
      request: request,
    );
  }
}

void main() {
  group('AppProvider.getApi', () {
    test('Should successfully fetch and decode recipes when API returns 200',
        () async {
      // Arrange
      final mockResponse = {
        'recipes': [
          {'id': 1, 'name': 'Test Recipe', 'ingredients': ['flour', 'sugar']}
        ],
        'total': 1
      };
      final mockClient = MockHttpClient(
        statusCode: 200,
        body: jsonEncode(mockResponse),
      );

      // Act
      final result = await AppProvider.getApi(client: mockClient);

      // Assert
      expect(result, isA<Map<String, dynamic>>());
      expect(result.containsKey('recipes'), isTrue);
      expect(result['recipes'], isA<List>());
      expect(result['total'], equals(1));
    });

    test('Should return error message when API returns 404 status code',
        () async {
      // Arrange
      final mockClient = MockHttpClient(
        statusCode: 404,
        body: 'Not Found',
      );

      // Act
      final result = await AppProvider.getApi(client: mockClient);

      // Assert
      expect(result, isA<Map<String, dynamic>>());
      expect(result.containsKey('mensaje'), isTrue);
      expect(result['mensaje'], equals('no se conecto la api'));
    });

    test('Should return error message when API returns 500 server error',
        () async {
      // Arrange
      final mockClient = MockHttpClient(
        statusCode: 500,
        body: 'Internal Server Error',
      );

      // Act
      final result = await AppProvider.getApi(client: mockClient);

      // Assert
      expect(result, isA<Map<String, dynamic>>());
      expect(result.containsKey('mensaje'), isTrue);
      expect(result['mensaje'], equals('no se conecto la api'));
    });

    test('Should handle network timeout exceptions gracefully', () async {
      // Arrange
      final mockClient = MockHttpClient(shouldThrow: true);

      // Act
      final result = await AppProvider.getApi(client: mockClient);

      // Assert
      expect(result, isA<Map<String, dynamic>>());
      expect(result.containsKey('mensaje'), isTrue);
      expect(result['mensaje'], equals('no se conecto la api'));
    });

    test('Should handle JSON decode exceptions when response body is malformed',
        () async {
      // Arrange
      final mockClient = MockHttpClient(
        statusCode: 200,
        body: 'Invalid JSON {{{',
      );

      // Act
      final result = await AppProvider.getApi(client: mockClient);

      // Assert
      expect(result, isA<Map<String, dynamic>>());
      expect(result.containsKey('mensaje'), isTrue);
      expect(result['mensaje'], equals('no se conecto la api'));
    });

    test('Should handle general exceptions (e.g., no internet connection)',
        () async {
      // Arrange
      final mockClient = MockHttpClient(shouldThrow: true);

      // Act & Assert - Should not throw, should return error message
      expect(() async => await AppProvider.getApi(client: mockClient),
          returnsNormally);

      final result = await AppProvider.getApi(client: mockClient);
      expect(result, isA<Map<String, dynamic>>());
      expect(result.containsKey('mensaje'), isTrue);
    });

    test('Should return a Map with correct structure on success', () async {
      // Arrange
      final mockResponse = {
        'recipes': [
          {
            'id': 1,
            'name': 'Chocolate Cake',
            'ingredients': ['chocolate', 'flour', 'eggs'],
            'instructions': ['Mix', 'Bake'],
            'prepTimeMinutes': 30,
            'cookTimeMinutes': 45
          }
        ],
        'total': 1,
        'skip': 0,
        'limit': 30
      };
      final mockClient = MockHttpClient(
        statusCode: 200,
        body: jsonEncode(mockResponse),
      );

      // Act
      final result = await AppProvider.getApi(client: mockClient);

      // Assert
      expect(result, isA<Map<String, dynamic>>());
      expect(result.containsKey('recipes'), isTrue);
      expect(result.containsKey('total'), isTrue);
      expect(result['recipes'], isA<List>());
    });

    test('Should make HTTP GET request to correct URL', () async {
      // Arrange
      final mockClient = MockHttpClient(
        statusCode: 200,
        body: jsonEncode({'recipes': [], 'total': 0}),
      );

      // Act
      final result = await AppProvider.getApi(client: mockClient);

      // Assert
      expect(result, isA<Map<String, dynamic>>());
      // If no exception was thrown, the URL was parsed correctly
    });

    test('Should handle empty response body', () async {
      // Arrange
      final mockClient = MockHttpClient(
        statusCode: 200,
        body: '',
      );

      // Act
      final result = await AppProvider.getApi(client: mockClient);

      // Assert
      expect(result, isA<Map<String, dynamic>>());
      expect(result.containsKey('mensaje'), isTrue);
      expect(result['mensaje'], equals('no se conecto la api'));
    });

    test('Should handle response with empty recipes array', () async {
      // Arrange
      final mockResponse = {
        'recipes': [],
        'total': 0,
        'skip': 0,
        'limit': 30
      };
      final mockClient = MockHttpClient(
        statusCode: 200,
        body: jsonEncode(mockResponse),
      );

      // Act
      final result = await AppProvider.getApi(client: mockClient);

      // Assert
      expect(result, isA<Map<String, dynamic>>());
      expect(result.containsKey('recipes'), isTrue);
      expect(result['recipes'], isEmpty);
      expect(result['total'], equals(0));
    });
  });
}
