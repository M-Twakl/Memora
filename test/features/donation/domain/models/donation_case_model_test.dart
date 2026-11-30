import 'package:flutter_test/flutter_test.dart';
import 'package:memora/features/donation/domain/models/donation_case_model.dart';

void main() {
  group('DonationCaseModel', () {
    test('mockCases contains 2 cases from Figma', () {
      expect(DonationCaseModel.mockCases.length, 2);
      final youssef = DonationCaseModel.mockCases[0];
      final ali = DonationCaseModel.mockCases[1];

      expect(youssef.id, 'case_youssef');
      expect(youssef.title, contains('Youssef'));
      expect(youssef.isBookmarked, isFalse);

      expect(ali.id, 'case_ali');
      expect(ali.title, contains('Ali'));
      expect(ali.isBookmarked, isFalse);
    });

    test('copyWith updates properties correctly', () {
      final caseItem = DonationCaseModel.mockCases.first;
      final updated = caseItem.copyWith(isBookmarked: true);

      expect(updated.isBookmarked, isTrue);
      expect(updated.id, caseItem.id);
      expect(updated.title, caseItem.title);
    });

    test('equality and hashCode work as expected', () {
      final case1 = DonationCaseModel.mockCases.first;
      final case2 = case1.copyWith();

      expect(case1, equals(case2));
      expect(case1.hashCode, equals(case2.hashCode));
    });
  });
}
