import 'package:dio/dio.dart';
import 'package:edwres_app/core/error/error.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppErrorMessage.from', () {
    test('maps connection failures to an actionable message', () {
      final error = DioException(
        requestOptions: RequestOptions(path: '/test'),
        type: DioExceptionType.connectionError,
      );

      expect(
        AppErrorMessage.from(error),
        'Tidak dapat terhubung ke server. Periksa koneksi internet Anda.',
      );
    });

    test('maps server errors without exposing status details', () {
      final error = DioException(
        requestOptions: RequestOptions(path: '/test'),
        response: Response(
          requestOptions: RequestOptions(path: '/test'),
          statusCode: 503,
        ),
        type: DioExceptionType.badResponse,
      );

      expect(
        AppErrorMessage.from(error),
        'Server sedang mengalami gangguan. Silakan coba lagi nanti.',
      );
    });

    test('preserves readable messages and removes exception prefixes', () {
      expect(
        AppErrorMessage.from(Exception('Kata sandi tidak sesuai.')),
        'Kata sandi tidak sesuai.',
      );
    });

    test('replaces low-level errors with the supplied fallback', () {
      expect(
        AppErrorMessage.from(
          StateError('Bad state: response parsing failed'),
          fallback: 'Data gagal diproses.',
        ),
        'Data gagal diproses.',
      );
    });
  });
}
