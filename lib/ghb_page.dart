import 'package:material_ui/material_ui.dart';
import 'package:quitter/l10n/generated/app_localizations.dart';
import 'package:quitter/quit_milestone.dart';
import 'package:quitter/quit_milestones_page.dart';

class GhbPage extends StatelessWidget {
  final bool started;
  final String storageKey;
  final String? pageTitle;
  final String? headerStarted;
  final String? headerNotStarted;
  final String? subtitleStarted;
  final String? subtitleNotStarted;
  final String? infoBoxMessage;

  const GhbPage({
    super.key,
    required this.started,
    this.storageKey = 'ghb',
    this.pageTitle,
    this.headerStarted,
    this.headerNotStarted,
    this.subtitleStarted,
    this.subtitleNotStarted,
    this.infoBoxMessage,
  });

  static List<QuitMilestone> milestonesFor(AppLocalizations l10n) {
    return [
      QuitMilestone(
        day: 1,
        title: l10n.ghbMilestone1Title,
        description: l10n.ghbMilestone1Description,
        reference: "Characterization of the GHB Withdrawal Syndrome (PMC)",
        link: "https://pmc.ncbi.nlm.nih.gov/articles/PMC8199158/",
        referenceDate: "June 2026",
        localizedReferenceContent: l10n.ghbReferenceDay1,
        referenceContent:
            "GHB Withdrawal: The First Hours\n\nSource: \"Characterization of the GHB Withdrawal Syndrome,\" on PubMed Central\n\n⚠ This Is a Medical Emergency\nGHB withdrawal ranks among the most dangerous substance withdrawals, rivalling severe alcohol and benzodiazepine withdrawal. Untreated, it can progress to delirium in over half of cases, with dangerous swings in heart rate and blood pressure and seizures. Anyone dependent on GHB, GBL, or 1,4-butanediol should seek supervised inpatient detox rather than stopping alone.\n\nWhy It Starts So Fast\nGHB's half-life is only 30–60 minutes, and dependent users typically need to redose every 2–3 hours just to avoid withdrawal — far faster than alcohol or benzodiazepines. That rapid pharmacokinetics is why symptoms can appear much sooner than with other sedative-hypnotic withdrawal.\n\nEarly Symptoms\nAnxiety, insomnia, tremor, sweating, fast heart rate, and rising blood pressure.",
      ),
      QuitMilestone(
        day: 3,
        title: l10n.ghbMilestone3Title,
        description: l10n.ghbMilestone3Description,
        reference: "Characterization of the GHB Withdrawal Syndrome (PMC)",
        link: "https://pmc.ncbi.nlm.nih.gov/articles/PMC8199158/",
        referenceDate: "June 2026",
        localizedReferenceContent: l10n.ghbReferenceDay3,
        referenceContent:
            "GHB Withdrawal: The Hardest Days\n\nSource: \"Characterization of the GHB Withdrawal Syndrome,\" on PubMed Central\n\nThe Roughest Stretch\nThis study found several core withdrawal symptoms — muscle aches, muscle twitches, a tensed and stressed feeling, a fast heart rate, and abdominal cramps — were at their worst in the first three days, with more than a 70% drop in severity for many symptoms by day four. This early window is generally the highest-risk period, when untreated withdrawal is most likely to escalate toward delirium, seizures, or dangerous swings in heart rate and blood pressure.\n\nSevere Features\n• Severe agitation and anxiety\n• Auditory and visual hallucinations, paranoia\n• Tremor, sweating, racing heart, and high blood pressure\n• Risk of seizures\n\nManagement\nThe study describes benzodiazepine tapering and pharmaceutical GHB tapering as the two commonly used detoxification methods, noting some evidence that a GHB taper may control symptoms more effectively than benzodiazepines alone. Either approach requires close monitoring — this is not safe to manage at home.",
      ),
      QuitMilestone(
        day: 7,
        title: l10n.ghbMilestone7Title,
        description: l10n.ghbMilestone7Description,
        reference: "Characterization of the GHB Withdrawal Syndrome (PMC)",
        link: "https://pmc.ncbi.nlm.nih.gov/articles/PMC8199158/",
        referenceDate: "June 2026",
        localizedReferenceContent: l10n.ghbReferenceDay7,
        referenceContent:
            "One Week Off GHB\n\nSource: \"Characterization of the GHB Withdrawal Syndrome,\" on PubMed Central\n\nMost Symptoms Are Fading\nSeveral core withdrawal symptoms dropped by more than 70% in severity or prevalence within the first four days. Under supervised tapering, the tapering phase itself lasted 11 days on average, followed by a recovery phase of about six days — so by one week many people are well into that improvement, even if the process isn't fully finished.\n\nWhat Can Linger\n• Sweating, tremor, and shaky hands\n• Sleeping a lot, or conversely insomnia and restlessness\n• Cravings\n\nThe study found these particular symptoms changed comparatively little even out to 11 days, so persistence this week isn't unusual. Continued medical oversight remains important until the syndrome has clearly settled.",
      ),
      QuitMilestone(
        day: 14,
        title: l10n.ghbMilestone14Title,
        description: l10n.ghbMilestone14Description,
        reference: "Characterization of the GHB Withdrawal Syndrome (PMC)",
        link: "https://pmc.ncbi.nlm.nih.gov/articles/PMC8199158/",
        referenceDate: "June 2026",
        localizedReferenceContent: l10n.ghbReferenceDay14,
        referenceContent:
            "Two Weeks Off GHB\n\nSource: \"Characterization of the GHB Withdrawal Syndrome,\" on PubMed Central\n\nPast the Acute Syndrome\nBy two weeks, the acute physical syndrome described in this study — whose tapering and recovery phases together average around 17 days under supervised treatment — has generally resolved or is very close to it. Heart rate, blood pressure, and most physical symptoms should be stabilising.\n\nWhat Lingers\nThe study specifically flags craving and insomnia as still present at discharge for some patients, noting these may contribute to relapse risk. Support and structure matter now, even as the dangerous early phase is behind you.",
      ),
      QuitMilestone(
        day: 30,
        title: l10n.ghbMilestone30Title,
        description: l10n.ghbMilestone30Description,
        reference: "Characterization of the GHB Withdrawal Syndrome (PMC)",
        link: "https://pmc.ncbi.nlm.nih.gov/articles/PMC8199158/",
        referenceDate: "June 2026",
        localizedReferenceContent: l10n.ghbReferenceDay30,
        referenceContent:
            "One Month Off GHB\n\nSource: \"Characterization of the GHB Withdrawal Syndrome,\" on PubMed Central\n\nWhere One Month Sits\nThe acute, dangerous phase described in this study is long past by one month. By one month, the acute dangerous phase — concentrated in the first days and followed by a supervised taper-and-recovery period averaging roughly two and a half weeks — is long past. Craving and insomnia are the key residual relapse risks identified at discharge.\n\nWhy Support Still Helps\nIf cravings, low mood, or sleep problems are still present at one month, that lines up with what the study's authors flagged as relapse risk factors — which is exactly why continued support and structure matter.",
      ),
      QuitMilestone(
        day: 90,
        title: l10n.ghbMilestone90Title,
        description: l10n.ghbMilestone90Description,
        reference: "Characterization of the GHB Withdrawal Syndrome (PMC)",
        link: "https://pmc.ncbi.nlm.nih.gov/articles/PMC8199158/",
        referenceDate: "June 2026",
        localizedReferenceContent: l10n.ghbReferenceDay90,
        referenceContent:
            "Three Months Off GHB\n\nSource: \"Characterization of the GHB Withdrawal Syndrome,\" on PubMed Central\n\nThree Months of Recovery\nBy three months, the acute GHB withdrawal syndrome is long resolved. The residual risks identified at discharge are craving and insomnia, so three months of abstinence gives sleep, autonomic stability, and relapse-prevention routines substantial time to consolidate.\n\nWhat People Commonly Report\n• Calmer usual mood\n• More reliable sleep\n• Clearer thinking and fewer cravings\n\nIf anxiety, insomnia, or low mood are still prominent at three months, that's worth discussing with a clinician rather than assuming it will resolve on its own.",
      ),
      QuitMilestone(
        day: 180,
        title: l10n.ghbMilestone180Title,
        description: l10n.ghbMilestone180Description,
        reference: "Characterization of the GHB Withdrawal Syndrome (PMC)",
        link: "https://pmc.ncbi.nlm.nih.gov/articles/PMC8199158/",
        referenceDate: "June 2026",
        localizedReferenceContent: l10n.ghbReferenceDay180,
        referenceContent:
            "Six Months Off GHB\n\nSource: \"Characterization of the GHB Withdrawal Syndrome,\" on PubMed Central\n\nHalf a Year On\nBy six months, the acute GHB withdrawal syndrome is long resolved and recovery has shifted completely from detoxification to stable sleep, craving control, and relapse prevention. The dangerous autonomic and delirium-prone phase belongs to the first days and weeks, not this stage.\n\nThe Bigger Picture\nGetting through GHB withdrawal safely and staying off for half a year is a major achievement given how dangerous the early phase is, and how real the relapse risk — driven partly by lingering craving and insomnia — can be. The routines and support that got you here are worth keeping.",
      ),
      QuitMilestone(
        day: 730,
        title: l10n.ghbMilestone730Title,
        description: l10n.ghbMilestone730Description,
        reference: "Recovery and Recovery Support (SAMHSA)",
        link: "https://www.samhsa.gov/substance-use/recovery",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.ghbReferenceDay730,
        referenceContent:
            "Two Years Without GHB: Durable Progress\n\n"
            "Source: SAMHSA, Recovery and Recovery Support\n\n"
            "SAMHSA describes recovery as a process of change through which people improve health and wellness, live self-directed lives, and strive to reach their full potential. It does not set a GHB-specific biological endpoint at two years.\n\n"
            "Two years is 730 days of maintaining a different direction. Celebrate the durability and keep the people, routines, and support that make it sustainable.",
      ),
      QuitMilestone(
        day: 1095,
        title: l10n.ghbMilestone1095Title,
        description: l10n.ghbMilestone1095Description,
        reference: "Recovery and Recovery Support (SAMHSA)",
        link: "https://www.samhsa.gov/substance-use/recovery",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.ghbReferenceDay1095,
        referenceContent:
            "Three Years Without GHB: Stronger Ground\n\n"
            "Source: SAMHSA, Recovery and Recovery Support\n\n"
            "SAMHSA frames recovery as an ongoing, individual process rather than a fixed biological timetable. Its guidance supports continued recovery and connection without claiming a special GHB-specific event at year three.\n\n"
            "Three years is 1,095 days of maintained change. That is a substantial record of choosing the life you are building and protecting what helps it continue.",
      ),
      QuitMilestone(
        day: 1460,
        title: l10n.ghbMilestone1460Title,
        description: l10n.ghbMilestone1460Description,
        reference: "Recovery and Recovery Support (SAMHSA)",
        link: "https://www.samhsa.gov/substance-use/recovery",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.ghbReferenceDay1460,
        referenceContent:
            "Four Years Without GHB: Lasting Change\n\n"
            "Source: SAMHSA, Recovery and Recovery Support\n\n"
            "Recovery does not need an invented four-year medical finish line to be meaningful. SAMHSA describes recovery as a process that supports health, wellness, self-direction, and a fulfilling life, with paths and supports that differ from person to person.\n\n"
            "Four years is 1,460 days of carrying change through ordinary life. The durability itself is worth celebrating, along with the support and habits that helped you build it.",
      ),
      QuitMilestone(
        day: 1825,
        title: l10n.ghbMilestone1825Title,
        description: l10n.ghbMilestone1825Description,
        reference: "Recovery and Recovery Support (SAMHSA)",
        link: "https://www.samhsa.gov/substance-use/recovery",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.ghbReferenceDay1825,
        referenceContent:
            "Five Years Without GHB: Half a Decade\n\n"
            "Source: SAMHSA, Recovery and Recovery Support\n\n"
            "SAMHSA treats recovery as an ongoing process of change and does not define a universal GHB-specific biological endpoint at five years. The milestone can stand on its own without a medical promise the evidence does not support.\n\n"
            "Five years is 1,825 days of maintained change: half a decade of repeatedly choosing a different direction. Celebrate the scale of that achievement and keep protecting what makes it sustainable.",
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return QuitMilestonesPage(
      title: pageTitle ?? l10n.ghbPageTitle,
      storageKey: storageKey,
      milestones: milestonesFor(l10n),
      headerStarted: headerStarted ?? l10n.ghbHeaderStarted,
      headerNotStarted: headerNotStarted ?? l10n.ghbHeaderNotStarted,
      subtitleStarted: subtitleStarted ?? l10n.ghbSubtitleStarted,
      subtitleNotStarted: subtitleNotStarted ?? l10n.ghbSubtitleNotStarted,
      infoBoxMessage: infoBoxMessage ?? l10n.ghbInfoBox,
      initialStarted: started,
    );
  }
}
