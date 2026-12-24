import 'package:material_ui/material_ui.dart';
import 'package:quitter/l10n/generated/app_localizations.dart';
import 'package:quitter/quit_milestone.dart';
import 'package:quitter/quit_milestones_page.dart';

/// Tricyclic antidepressant (TCA) discontinuation recovery timeline.
///
/// Always taper under medical supervision. TCAs (e.g. amitriptyline,
/// nortriptyline, imipramine, clomipramine) produce cholinergic rebound
/// on cessation, distinct from SSRI/SNRI discontinuation syndrome.
class TcaPage extends StatelessWidget {
  final bool started;
  const TcaPage({super.key, required this.started});

  static List<QuitMilestone> milestonesFor(AppLocalizations l10n) {
    return [
      QuitMilestone(
        day: 3,
        title: l10n.tcaMilestone3Title,
        description: l10n.tcaMilestone3Description,
        reference: "PubMed - Cholinergic rebound and tricyclic antidepressants",
        link: "https://pubmed.ncbi.nlm.nih.gov/6849449/",
        referenceDate: "May 2026",
        localizedReferenceContent: l10n.tcaReferenceDay3,
        referenceContent:
            "TCA Discontinuation: The First Days — Cholinergic Rebound\n\n"
            "Source: Dilsaver, Feinberg & Greden (1983), American Journal of Psychiatry — 'Antidepressant withdrawal symptoms treated with anticholinergic agents' (case report, 3 patients)\n\n"
            "Why TCAs Can Feel Different\n"
            "Many TCAs have anticholinergic effects alongside their serotonin and noradrenaline activity. In three published cases, withdrawal symptoms after abrupt discontinuation or rapid taper responded to anticholinergic treatment, leading the authors to implicate central cholinergic overdrive.\n\n"
            "Symptoms Reported with TCA Withdrawal\n"
            "• Nausea, vomiting, diarrhoea, abdominal pain, and loss of appetite\n"
            "• Insomnia or other sleep disturbance\n"
            "• Anxiety, agitation, and irritability\n"
            "• Headaches and other physical symptoms\n\n"
            "Timing Varies\n"
            "Withdrawal can hit early, especially after abrupt stopping or a fast taper. This three-patient case report supports cholinergic rebound as a mechanism. It was not designed to establish a fixed day-by-day timeline or compare individual TCAs by rebound severity.",
      ),
      QuitMilestone(
        day: 7,
        title: l10n.tcaMilestone7Title,
        description: l10n.tcaMilestone7Description,
        reference: "NHS - Stopping or coming off antidepressants",
        link: "https://www.nhs.uk/medicines/antidepressants/",
        referenceDate: "May 2026",
        localizedReferenceContent: l10n.tcaReferenceDay7,
        referenceContent:
            "One Week After TCAs: Through the First Stretch\n\n"
            "What One Week Means\n"
            "NHS guidance says antidepressant withdrawal usually begins within a few days and lasts a few weeks. Some people have severe withdrawal or symptoms that last months or longer.\n\n"
            "Symptoms That Can Still Be in Play\n"
            "• Headache and aching muscles\n"
            "• Nausea and sweating\n"
            "• A racing, fluttering, pounding, or skipping heartbeat\n"
            "• Dizziness or unsteadiness\n"
            "• Sleep problems, strange dreams, and tiredness\n"
            "• Restlessness, irritability, anxiety, low mood, or difficulty thinking\n\n"
            "Seven Days Is Progress\n"
            "A full week off a TCA is worth celebrating. NHS guidance describes withdrawal over days to weeks, sometimes longer, so symptoms involving heart rate, digestion, sleep, and other autonomic functions can settle on different timelines.",
      ),
      QuitMilestone(
        day: 14,
        title: l10n.tcaMilestone14Title,
        description: l10n.tcaMilestone14Description,
        reference:
            "PubMed - Warner et al. (2006), American Family Physician — 'Antidepressant discontinuation syndrome'",
        link: "https://pubmed.ncbi.nlm.nih.gov/16913164/",
        referenceDate: "Oct 2026",
        localizedReferenceContent: l10n.tcaReferenceDay14,
        referenceContent:
            "Two Weeks After TCAs: Acute Withdrawal Is Usually Easing\n\n"
            "The Usual Acute Window\n"
            "A clinical review of antidepressant discontinuation syndrome reports that typical symptoms — including flu-like symptoms, insomnia, nausea, imbalance, sensory disturbances, and hyperarousal — usually last one to two weeks.\n\n"
            "What Day 14 Means\n"
            "At two weeks, many people are reaching the far end of the classic acute discontinuation window. The first-wave symptoms are often easing substantially by this point.\n\n"
            "Fourteen Days TCA-Free\n"
            "That makes day 14 a real recovery marker: the acute withdrawal wave is often breaking, and you are moving beyond the roughest early stretch.",
      ),
      QuitMilestone(
        day: 30,
        title: l10n.tcaMilestone30Title,
        description: l10n.tcaMilestone30Description,
        reference:
            "PubMed - Warner et al. (2006), American Family Physician — 'Antidepressant discontinuation syndrome'",
        link: "https://pubmed.ncbi.nlm.nih.gov/16913164/",
        referenceDate: "Oct 2026",
        localizedReferenceContent: l10n.tcaReferenceDay30,
        referenceContent:
            "One Month After TCAs: Acute Withdrawal Usually Settled\n\n"
            "The Usual Acute Window\n"
            "Warner et al. report that antidepressant discontinuation symptoms are usually mild and last one to two weeks. TCAs are explicitly included; balance and movement problems can be especially characteristic after stopping a TCA.\n\n"
            "What Day 30 Means\n"
            "At one month, most people are well beyond that usual acute phase. Flu-like symptoms, nausea, imbalance, insomnia, sensory disturbances, and hyperarousal have usually eased or resolved.\n\n"
            "Thirty Days Strong\n"
            "One month TCA-free is a concrete recovery marker: the classic acute discontinuation window is usually behind you.",
      ),
      QuitMilestone(
        day: 90,
        title: l10n.tcaMilestone90Title,
        description: l10n.tcaMilestone90Description,
        reference:
            "American Family Physician - Warner et al. (2006) — 'Antidepressant Discontinuation Syndrome'",
        link: "https://www.aafp.org/pubs/afp/issues/2006/0801/p449.html",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.tcaReferenceDay90,
        referenceContent:
            "Three Months After TCAs: Acute Withdrawal Well Behind\n\n"
            "The Usual Acute Window\n"
            "Warner et al. report that antidepressant discontinuation symptoms are usually mild and last one to two weeks. TCAs are explicitly included; balance and movement problems can be especially characteristic after stopping a TCA.\n\n"
            "What Day 90 Means\n"
            "At 90 days, you are more than ten weeks beyond the upper end of that usual acute window. For people who had classic first-wave symptoms—flu-like symptoms, nausea, imbalance, insomnia, sensory disturbances, and hyperarousal—those symptoms have usually long since eased or resolved.\n\n"
            "Ninety Days Strong\n"
            "Three months TCA-free is a concrete recovery milestone: acute withdrawal is usually well behind you. If significant depressive symptoms are returning, contact your clinician early.",
      ),
      QuitMilestone(
        day: 180,
        title: l10n.tcaMilestone180Title,
        description: l10n.tcaMilestone180Description,
        reference:
            "PubMed - Hu et al. (2024), Psychiatry Research — 'Association between duration of antidepressant treatment for major depressive disorder and relapse rate after discontinuation: A meta-analysis'",
        link: "https://pubmed.ncbi.nlm.nih.gov/38733930/",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.tcaReferenceDay180,
        referenceContent:
            "Six Months After Antidepressant Discontinuation: Most Stayed Relapse-Free\n\n"
            "Six-Month Relapse Checkpoint\n"
            "A 2024 meta-analysis pooled 35 randomized antidepressant discontinuation trials in people treated for major depressive disorder. The pooled relapse rate after discontinuation was 34.81% at six months—equivalent to about 65% remaining relapse-free at that checkpoint.\n\n"
            "A Real Long-Term Outcome\n"
            "The same analysis found a 45.12% relapse rate at 12 months. Six months is a meaningful stability checkpoint: most participants in the pooled trials had not relapsed by then.\n\n"
            "Protect the Progress\n"
            "If depressive symptoms start returning, contact your clinician early. Reaching six months is a huge stretch of stability worth protecting.",
      ),
      QuitMilestone(
        day: 365,
        title: l10n.tcaMilestone365Title,
        description: l10n.tcaMilestone365Description,
        reference:
            "PubMed - Hu et al. (2024), Psychiatry Research — 'Association between duration of antidepressant treatment for major depressive disorder and relapse rate after discontinuation: A meta-analysis'",
        link: "https://pubmed.ncbi.nlm.nih.gov/38733930/",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.tcaReferenceDay365,
        referenceContent:
            "One Year After Antidepressant Discontinuation: Most Stayed Relapse-Free\n\n"
            "Twelve-Month Relapse Checkpoint\n"
            "A 2024 meta-analysis pooled 35 randomized antidepressant discontinuation trials in people treated for major depressive disorder. The pooled relapse rate after discontinuation was 45.12% at 12 months—equivalent to about 55% remaining relapse-free at the one-year checkpoint.\n\n"
            "A Full Year of Stability\n"
            "The same analysis found a 34.81% relapse rate at six months. By 12 months, most participants in the pooled trials still had not relapsed. One full year without relapse is a major long-term stability milestone.\n\n"
            "Protect the Progress\n"
            "If depressive symptoms start returning, contact your clinician early. Reaching a full year is a substantial achievement worth protecting.",
      ),
      QuitMilestone(
        day: 730,
        title: l10n.tcaMilestone730Title,
        description: l10n.tcaMilestone730Description,
        reference: "NICE - Depression in adults: treatment and management",
        link: "https://www.nice.org.uk/guidance/ng222/chapter/Recommendations",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.tcaReferenceDay730,
        referenceContent:
            "Two Years After TCAs: Sustained Progress\n\n"
            "Source: NICE guideline NG222 — Depression in adults: treatment and management\n\n"
            "NICE states that withdrawal symptoms can occur with tricyclic antidepressants (TCAs), that experiences vary between people, and that dose reduction should be gradual and individually paced. Difficult withdrawal can last longer than the usual early window.\n\n"
            "NICE does not define a two-year biological recovery threshold after stopping a TCA. This anniversary celebrates two years of sustained progress without assigning a universal finish line to recovery.",
      ),
      QuitMilestone(
        day: 1095,
        title: l10n.tcaMilestone1095Title,
        description: l10n.tcaMilestone1095Description,
        reference: "NICE - Depression in adults: treatment and management",
        link: "https://www.nice.org.uk/guidance/ng222/chapter/Recommendations",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.tcaReferenceDay1095,
        referenceContent:
            "Three Years After TCAs: Progress That Holds\n\n"
            "Source: NICE guideline NG222 — Depression in adults: treatment and management\n\n"
            "NICE recommends that antidepressant withdrawal be tailored to the person, taking account of the medicine, treatment duration, symptoms, and response to each dose reduction. TCAs are explicitly among the antidepressants that can cause withdrawal symptoms.\n\n"
            "The guideline does not identify three years as a universal TCA recovery deadline. This milestone recognises the stability, routines, and progress maintained across three years.",
      ),
      QuitMilestone(
        day: 1460,
        title: l10n.tcaMilestone1460Title,
        description: l10n.tcaMilestone1460Description,
        reference: "NICE - Depression in adults: treatment and management",
        link: "https://www.nice.org.uk/guidance/ng222/chapter/Recommendations",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.tcaReferenceDay1460,
        referenceContent:
            "Four Years After TCAs: Long-Term Progress\n\n"
            "Source: NICE guideline NG222 — Depression in adults: treatment and management\n\n"
            "NICE describes antidepressant withdrawal as variable rather than governed by one fixed timetable. It recommends gradual dose reductions and adjusting the pace to the individual's symptoms and circumstances.\n\n"
            "There is no evidence-based four-year biological threshold in the guideline. Four years is still a meaningful marker of long-term progress and of the ground you have held over time.",
      ),
      QuitMilestone(
        day: 1825,
        title: l10n.tcaMilestone1825Title,
        description: l10n.tcaMilestone1825Description,
        reference: "NICE - Depression in adults: treatment and management",
        link: "https://www.nice.org.uk/guidance/ng222/chapter/Recommendations",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.tcaReferenceDay1825,
        referenceContent:
            "Five Years After TCAs: A Major Anniversary\n\n"
            "Source: NICE guideline NG222 — Depression in adults: treatment and management\n\n"
            "NICE guidance focuses on safe, individualised withdrawal and monitoring rather than assigning one recovery schedule to everyone who stops an antidepressant. TCAs are among the medicines covered by that guidance.\n\n"
            "The evidence does not create a five-year TCA recovery threshold. Five years remains a major personal anniversary and a strong marker of sustained change.",
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return QuitMilestonesPage(
      title: l10n.tcaPageTitle,
      storageKey: 'tca',
      milestones: milestonesFor(l10n),
      headerStarted: l10n.tcaHeaderStarted,
      headerNotStarted: l10n.tcaHeaderNotStarted,
      subtitleStarted: l10n.tcaSubtitleStarted,
      subtitleNotStarted: l10n.tcaSubtitleNotStarted,
      initialStarted: started,
    );
  }
}
