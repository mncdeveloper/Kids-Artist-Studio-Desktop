import 'package:flutter_test/flutter_test.dart';
import 'package:kids_draw_pro/core/services/export_service.dart';

void main() {
  group('ExportService', () {
    const service = ExportService();

    test('generateFilename includes prefix', () {
      final filename = service.generateFilename(prefix: 'Test_Art');
      
      expect(filename, startsWith('Test_Art_'));
    });

    test('generateFilename is different for each call', () async {
      final f1 = service.generateFilename();
      await Future.delayed(const Duration(milliseconds: 2));
      final f2 = service.generateFilename();
      
      expect(f1, isNot(equals(f2)));
    });
  });
}
