import 'package:edwres_app/models/kepakaran/kepakaran_response_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('KepakaranResponseModel.fromJson', () {
    test('parses kepakaran records and pagination metadata', () {
      final response = KepakaranResponseModel.fromJson({
        'success': true,
        'message': 'Data struktur kepakaran berhasil diambil.',
        'data': [
          {
            'id': 12,
            'nama': 'Nama Peneliti',
            'institusi': 'Universitas',
            'email': 'peneliti@example.com',
            'foto': 'https://example.com/foto.jpg',
            'urutan': 1,
          },
        ],
        'pagination': {
          'current_page': 2,
          'per_page': 9,
          'total': 10,
          'last_page': 2,
        },
      });

      expect(response.data, hasLength(1));
      expect(response.data.single.nama, 'Nama Peneliti');
      expect(response.data.single.foto, 'https://example.com/foto.jpg');
      expect(response.pagination?.currentPage, 2);
      expect(response.pagination?.lastPage, 2);
      expect(response.pagination?.total, 10);
    });

    test('rejects invalid data payloads', () {
      expect(
        () => KepakaranResponseModel.fromJson({'data': null}),
        throwsFormatException,
      );
    });
  });
}
