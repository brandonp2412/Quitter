import 'package:material_ui/material_ui.dart';
import 'package:quitter/l10n/generated/app_localizations.dart';
import 'package:quitter/quit_milestone.dart';
import 'package:quitter/quit_milestones_page.dart';

class MdmaPage extends StatelessWidget {
  final bool started;

  const MdmaPage({super.key, required this.started});

  static List<QuitMilestone> milestonesFor(AppLocalizations l10n) {
    return [
      QuitMilestone(
        day: 1,
        title: l10n.mdmaMilestone1Title,
        description: l10n.mdmaMilestone1Description,
        reference: "MDMA: Current Perspectives (PMC)",
        link: "https://pmc.ncbi.nlm.nih.gov/articles/PMC3931692/",
        referenceDate: "July 2026",
        localizedReferenceContent: l10n.mdmaReferenceDay1,
        referenceContent:
            "After MDMA: The Comedown\n\nSource: Meyer (2013), \"3,4-Methylenedioxymethamphetamine (MDMA): Current Perspectives,\" Substance Abuse and Rehabilitation\n\nWhy You Feel Low\nMDMA works by driving a large release of serotonin (with some dopamine). Afterwards the brain is temporarily depleted of serotonin. This review describes a lowering of mood — the so-called \"midweek blues\" — that researchers have measured in both novice and experienced users 2 to 5 days after use.\n\nWhat Helps\n• Hydration and nutritious food\n• Sleep\n• Patience — the dip is the depletion, not a permanent state\n\nThe comedown after a single use differs from dependence-related withdrawal, which the same review describes as involving cravings but not significant physical symptoms.",
      ),
      QuitMilestone(
        day: 3,
        title: l10n.mdmaMilestone3Title,
        description: l10n.mdmaMilestone3Description,
        reference: "MDMA: Current Perspectives (PMC)",
        link: "https://pmc.ncbi.nlm.nih.gov/articles/PMC3931692/",
        referenceDate: "July 2026",
        localizedReferenceContent: l10n.mdmaReferenceDay3,
        referenceContent:
            "A Few Days After MDMA\n\nSource: Meyer (2013), \"3,4-Methylenedioxymethamphetamine (MDMA): Current Perspectives,\" Substance Abuse and Rehabilitation\n\nThe Midweek Blues\nThis is roughly the window this review is describing when it discusses the \"midweek blues\" — a dip in mood measured 2 to 5 days after use in both novice and experienced users, tied to short-term serotonin depletion rather than long-term change.\n\nWhat Improves\n• Mood typically lifts from its lowest point around now\n• Energy returns\n• Sleep starts to normalise",
      ),
      QuitMilestone(
        day: 7,
        title: l10n.mdmaMilestone7Title,
        description: l10n.mdmaMilestone7Description,
        reference: "MDMA: Current Perspectives (PMC)",
        link: "https://pmc.ncbi.nlm.nih.gov/articles/PMC3931692/",
        referenceDate: "July 2026",
        localizedReferenceContent: l10n.mdmaReferenceDay7,
        referenceContent:
            "One Week After MDMA\n\nSource: Meyer (2013), \"3,4-Methylenedioxymethamphetamine (MDMA): Current Perspectives,\" Substance Abuse and Rehabilitation\n\nPast the Midweek Blues\nFor most people, a week is past the 2-to-5-day window this review associates with the acute comedown, so mood should be back to normal. The review notes that for people who use heavily or repeatedly, cravings can persist as part of a dependence pattern, though it does not describe this as involving significant physical withdrawal symptoms.\n\nWhen to Seek Help\nIf low mood, anxiety, or sleep problems persist a week on, that may be more than a comedown — it is worth talking to a professional.",
      ),
      QuitMilestone(
        day: 14,
        title: l10n.mdmaMilestone14Title,
        description: l10n.mdmaMilestone14Description,
        reference: "MDMA: Current Perspectives (PMC)",
        link: "https://pmc.ncbi.nlm.nih.gov/articles/PMC3931692/",
        referenceDate: "July 2026",
        localizedReferenceContent: l10n.mdmaReferenceDay14,
        referenceContent:
            "Two Weeks Off MDMA\n\nSource: Meyer (2013), \"3,4-Methylenedioxymethamphetamine (MDMA): Current Perspectives,\" Substance Abuse and Rehabilitation\n\nRecovery Timeline\nFor a single-use comedown, two weeks is well past the 2-to-5-day dip this review documents, so mood, sleep, and concentration should be steady. After heavier or repeated use, recovery continues beyond the comedown, and abstinent imaging studies show serotonin-recycling capacity rising with sustained abstinence.\n\nWhat This Means for You\nIf your use was occasional, you're likely through the worst of it. If it was frequent or heavy, be patient with yourself — full recovery of serotonin signalling is a longer process than two weeks, covered in the next milestones.",
      ),
      QuitMilestone(
        day: 30,
        title: l10n.mdmaMilestone30Title,
        description: l10n.mdmaMilestone30Description,
        reference:
            "Serotonin transporter availability in abstinent MDMA users (PubMed)",
        link: "https://pubmed.ncbi.nlm.nih.gov/34506649/",
        referenceDate: "June 2026",
        localizedReferenceContent: l10n.mdmaReferenceDay30,
        referenceContent:
            "One Month Off MDMA\n\nSource: \"Serotonin transporter availability, neurocognitive function and their correlation in abstinent MDMA users,\" on PubMed\n\nWhere One Month Sits\nThe acute comedown and withdrawal are well behind you, and mood and thinking and memory are steadier. Imaging research shows MDMA reduces the brain's capacity to process serotonin, and that this capacity recovers with sustained abstinence.\n\nRecovery Signal\nThe same research shows serotonin-recycling capacity recovering with sustained abstinence. Mood and serotonin function improve first, while memory continues on its own recovery timeline — continued abstinence supports both.",
      ),
      QuitMilestone(
        day: 90,
        title: l10n.mdmaMilestone90Title,
        description: l10n.mdmaMilestone90Description,
        reference:
            "Serotonin transporter availability in abstinent MDMA users (PubMed)",
        link: "https://pubmed.ncbi.nlm.nih.gov/34506649/",
        referenceDate: "June 2026",
        localizedReferenceContent: l10n.mdmaReferenceDay90,
        referenceContent:
            "Three Months Off MDMA\n\nSource: \"Serotonin transporter availability, neurocognitive function and their correlation in abstinent MDMA users,\" on PubMed\n\nContinued Recovery\nWith sustained abstinence the brain's serotonin system continues to recover, especially in deeper brain regions. Mood and sleep are typically stable by this point.\n\nRecovery Signal\nSustained abstinence drives continued serotonin-transporter recovery across brain regions, while mood and sleep remain stable and recovery of thinking and memory continues.",
      ),
      QuitMilestone(
        day: 365,
        title: l10n.mdmaMilestone365Title,
        description: l10n.mdmaMilestone365Description,
        reference:
            "Serotonin transporter availability in abstinent MDMA users (PubMed)",
        link: "https://pubmed.ncbi.nlm.nih.gov/34506649/",
        referenceDate: "June 2026",
        localizedReferenceContent: l10n.mdmaReferenceDay365,
        referenceContent:
            "One Year Off MDMA\n\nSource: \"Serotonin transporter availability, neurocognitive function and their correlation in abstinent MDMA users,\" on PubMed\n\nA Year On\nWith a year of abstinence, the brain's serotonin processing has recovered substantially and mood is stable.\n\nRecovery Signal\nA full year of abstinence gives the serotonin system a prolonged recovery window. Imaging research shows serotonin-recycling capacity rises with abstinence, making substantial serotonin recovery the clearest biological signal at this stage.",
      ),
      QuitMilestone(
        day: 730,
        title: l10n.mdmaMilestone730Title,
        description: l10n.mdmaMilestone730Description,
        reference: "Ung et al. (2026) - MDMA neurocognition review",
        link: "https://pubmed.ncbi.nlm.nih.gov/41255336/",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.mdmaReferenceDay730,
        referenceContent:
            "Two Years Off MDMA\n\n"
            "Source: Ung et al. (2026), systematic review and meta-analysis of long-term neurocognitive outcomes after sustained MDMA abstinence.\n\n"
            "The review included studies with at least six months of abstinence, judged the evidence low quality, and did not find that longer abstinence reliably predicted better learning and memory outcomes. It does not establish two years as a universal biological recovery point.\n\n"
            "Two years is still a substantial marker of sustained change, built through repeated choices rather than a medical finish line.",
      ),
      QuitMilestone(
        day: 1095,
        title: l10n.mdmaMilestone1095Title,
        description: l10n.mdmaMilestone1095Description,
        reference: "Ung et al. (2026) - MDMA neurocognition review",
        link: "https://pubmed.ncbi.nlm.nih.gov/41255336/",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.mdmaReferenceDay1095,
        referenceContent:
            "Three Years Off MDMA\n\n"
            "Source: Ung et al. (2026), systematic review and meta-analysis of long-term neurocognitive outcomes after sustained MDMA abstinence.\n\n"
            "Available studies do not define a three-year point when cognitive effects universally resolve. The review found no reliable relationship between longer abstinence and greater learning or memory recovery, and rated the evidence low quality.\n\n"
            "Three years therefore celebrates durable momentum and consistency without claiming an unsupported biological deadline.",
      ),
      QuitMilestone(
        day: 1460,
        title: l10n.mdmaMilestone1460Title,
        description: l10n.mdmaMilestone1460Description,
        reference: "Ung et al. (2026) - MDMA neurocognition review",
        link: "https://pubmed.ncbi.nlm.nih.gov/41255336/",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.mdmaReferenceDay1460,
        referenceContent:
            "Four Years Off MDMA\n\n"
            "Source: Ung et al. (2026), systematic review and meta-analysis of long-term neurocognitive outcomes after sustained MDMA abstinence.\n\n"
            "Research after sustained abstinence remains limited and does not establish four years as a universal recovery threshold. Some measured differences may persist, while the review cautions that the underlying evidence is low quality.\n\n"
            "Four years marks deeply established change across changing routines, stresses, and seasons. That continuity is the achievement.",
      ),
      QuitMilestone(
        day: 1825,
        title: l10n.mdmaMilestone1825Title,
        description: l10n.mdmaMilestone1825Description,
        reference: "Ung et al. (2026) - MDMA neurocognition review",
        link: "https://pubmed.ncbi.nlm.nih.gov/41255336/",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.mdmaReferenceDay1825,
        referenceContent:
            "Five Years Off MDMA\n\n"
            "Source: Ung et al. (2026), systematic review and meta-analysis of long-term neurocognitive outcomes after sustained MDMA abstinence.\n\n"
            "The current evidence does not support treating five years as a cure date or universal neurocognitive finish line. The review found limited, low-quality evidence and no dependable pattern of greater learning or memory recovery with longer abstinence.\n\n"
            "Five years remains a major long-term milestone: half a decade of maintained direction deserves recognition on its own terms.",
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return QuitMilestonesPage(
      title: l10n.mdmaPageTitle,
      storageKey: 'mdma',
      milestones: milestonesFor(l10n),
      headerStarted: l10n.mdmaHeaderStarted,
      headerNotStarted: l10n.mdmaHeaderNotStarted,
      subtitleStarted: l10n.mdmaSubtitleStarted,
      subtitleNotStarted: l10n.mdmaSubtitleNotStarted,
      infoBoxMessage: l10n.mdmaInfoBox,
      initialStarted: started,
    );
  }
}
