import 'package:flutter/material.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/domain/entities/e_visa_entities.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/document_file_row.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/section_card.dart';

/// Uploaded files, each with a preview button.
class ApplicationDocuments extends StatelessWidget {
  const ApplicationDocuments({
    required this.documents,
    required this.onPreview,
    super.key,
  });

  final List<ApplicationDocumentEntity> documents;
  final ValueChanged<ApplicationDocumentEntity> onPreview;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      title: context.l10n.applicationDocumentsTitle,
      children: <Widget>[
        for (final document in documents)
          DocumentFileRow(
            name: document.name,
            sizeKb: document.sizeKb,
            onPreview: () => onPreview(document),
          ),
      ],
    );
  }
}
