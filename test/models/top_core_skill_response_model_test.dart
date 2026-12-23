import 'package:edwres_app/models/top_core_skill/top_core_skill_response_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parses Top Core Skills response records', () {
    final response = TopCoreSkillResponseModel.fromJson({
      'success': true,
      'message': 'Data Top 10 Core Skills berhasil diambil.',
      'data': [
        {
          'id': 1,
          'nama_variabel': 'Critical Thinking',
          'penjelasan': 'Penjelasan skill.',
          'tambahan': 'Informasi tambahan.',
          'link': 'https://example.com/skill',
          'foto': 'https://example.com/skill.jpg',
          'urutan': 1,
        },
      ],
    });

    expect(response.data, hasLength(1));
    expect(response.data.single.namaVariabel, 'Critical Thinking');
    expect(response.data.single.penjelasan, 'Penjelasan skill.');
    expect(response.data.single.tambahan, 'Informasi tambahan.');
    expect(response.data.single.link, 'https://example.com/skill');
    expect(response.data.single.foto, 'https://example.com/skill.jpg');
    expect(response.data.single.urutan, 1);
  });

  test('rejects invalid data payloads', () {
    expect(
      () => TopCoreSkillResponseModel.fromJson({'data': null}),
      throwsFormatException,
    );
  });
}
