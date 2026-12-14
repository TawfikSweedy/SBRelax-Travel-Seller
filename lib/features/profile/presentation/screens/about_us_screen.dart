import 'package:flutter/material.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/widgets/info_page.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final sections = <(String, String)>[
      (l10n.aboutIntroTitle, l10n.aboutIntroBody),
      (l10n.aboutMissionTitle, l10n.aboutMissionBody),
      (l10n.aboutVisionTitle, l10n.aboutVisionBody),
      (l10n.aboutWhyTitle, l10n.aboutWhyBody),
      (l10n.aboutTrustTitle, l10n.aboutTrustBody),
      (l10n.aboutExperienceTitle, l10n.aboutExperienceBody),
      (l10n.aboutExcellenceTitle, l10n.aboutExcellenceBody),
      (l10n.aboutNetworkTitle, l10n.aboutNetworkBody),
    ];

    return InfoPage(
      title: l10n.aboutUsTitle,
      children: <Widget>[
        for (final (title, body) in sections)
          InfoParagraph(title: title, body: body),
      ],
    );
  }
}
