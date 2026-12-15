import 'package:flutter_test/flutter_test.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/domain/entities/business_setup_entities.dart';

void main() {
  test('accepts PDFs and images up to 5MB', () {
    const ok = EmailAttachment(path: '/a', name: 'Deed.PDF', sizeBytes: 1024);
    expect(ok.hasAllowedType, isTrue);
    expect(ok.isTooLarge, isFalse);
  });

  test('rejects other types and files over 5MB', () {
    const doc = EmailAttachment(path: '/a', name: 'notes.docx', sizeBytes: 1);
    const noExt = EmailAttachment(path: '/a', name: 'scan', sizeBytes: 1);
    const big = EmailAttachment(
      path: '/a',
      name: 'photo.png',
      sizeBytes: EmailAttachment.maxBytes + 1,
    );
    expect(doc.hasAllowedType, isFalse);
    expect(noExt.hasAllowedType, isFalse);
    expect(big.isTooLarge, isTrue);
  });
}
