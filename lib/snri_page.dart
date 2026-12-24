import 'package:material_ui/material_ui.dart';
import 'package:quitter/l10n/generated/app_localizations.dart';
import 'package:quitter/quit_milestone.dart';
import 'package:quitter/quit_milestones_page.dart';

/// SNRI discontinuation recovery timeline.
///
/// Always taper under medical supervision. SNRIs — particularly venlafaxine —
/// carry some of the most severe antidepressant discontinuation syndromes.
/// The milestones reflect a successful, medically supervised taper.
class SnriPage extends StatelessWidget {
  final bool started;
  const SnriPage({super.key, required this.started});

  static List<QuitMilestone> milestonesFor(AppLocalizations l10n) {
    return [
      QuitMilestone(
        day: 3,
        title: l10n.snriMilestone3Title,
        description: l10n.snriMilestone3Description,
        reference: "Harvard Health - Going off antidepressants",
        link:
            "https://www.health.harvard.edu/diseases-and-conditions/going-off-antidepressants",
        referenceDate: "May 2026",
        localizedReferenceContent: l10n.snriReferenceDay3,
        referenceContent:
            "SNRI Discontinuation: The First Days\n\n"
            "Source: Harvard Health Publishing\n\n"
            "Important Safety Note\n"
            "SNRIs should only be stopped under medical supervision following a gradual taper. Venlafaxine (Effexor) in particular has an extremely short half-life of approximately 5 hours, meaning the drug clears from the body very rapidly and discontinuation symptoms can be severe and sudden.\n\n"
            "Why SNRIs Are Harder to Stop Than SSRIs\n"
            "SNRIs affect two mood-regulating brain chemicals — serotonin and noradrenaline — meaning both need to readjust when you stop. The discontinuation symptoms are often more intense with SNRIs than SSRIs:\n"
            "• Flu-like symptoms (fatigue, sweating, muscle aches)\n"
            "• Insomnia and disturbed sleep\n"
            "• Nausea — often more pronounced than with SSRIs\n"
            "• Imbalance and dizziness\n"
            "• Sensory disturbances — 'brain zaps' can be very intense with venlafaxine\n"
            "• Hyperarousal, irritability, and anxiety\n\n"
            "Comparing SNRIs\n"
            "Venlafaxine has the most difficult discontinuation profile due to its short half-life. Duloxetine (Cymbalta) tends to be somewhat easier due to its longer half-life of 12 hours. Desvenlafaxine falls between the two.",
      ),
      QuitMilestone(
        day: 7,
        title: l10n.snriMilestone7Title,
        description: l10n.snriMilestone7Description,
        reference: "NHS - Stopping or coming off antidepressants",
        link: "https://www.nhs.uk/medicines/antidepressants/",
        referenceDate: "May 2026",
        localizedReferenceContent: l10n.snriReferenceDay7,
        referenceContent:
            "One Week After SNRIs: Two Brain-Chemical Systems Adjusting\n\n"
            "Source: NHS — Stopping or coming off antidepressants (general antidepressant guidance; the noradrenaline-specific mechanisms below reflect general SNRI pharmacology rather than SNRI-specific detail from the NHS page itself)\n\n"
            "The Dual-System Challenge\n"
            "Unlike most antidepressants that affect one system, SNRIs affect both serotonin and noradrenaline. By one week, both systems are adjusting:\n\n"
            "Noradrenaline System Effects\n"
            "The noradrenaline system governs the body's fight-or-flight response, blood pressure regulation, and energy levels. As it readjusts:\n"
            "• Blood pressure fluctuations may occur\n"
            "• Anxiety may feel more physical (racing heart, sweating)\n"
            "• Energy levels may be inconsistent\n\n"
            "Serotonin System Effects\n"
            "Simultaneously, the serotonin system is adjusting — producing the withdrawal symptoms typical of stopping any antidepressant. The combination of both systems adjusting can make the first week particularly challenging.\n\n"
            "Physically this often shows as improving blood pressure stability and fewer episodes of dizziness on standing. Emotionally, mood is more variable than it will be at 30 days but no longer in freefall.",
      ),
      QuitMilestone(
        day: 14,
        title: l10n.snriMilestone14Title,
        description: l10n.snriMilestone14Description,
        reference:
            "Davies & Read — Antidepressant Withdrawal Systematic Review (PubMed)",
        link: "https://pubmed.ncbi.nlm.nih.gov/30292574/",
        referenceDate: "May 2026",
        localizedReferenceContent: l10n.snriReferenceDay14,
        referenceContent:
            "Two Weeks After SNRIs: Physical Symptoms Fading\n\n"
            "Source: Davies & Read (2019), Addictive Behaviors\n\n"
            "Two-Week Status\n"
            "For most people following a proper taper, the acute physical phase is largely resolved by two weeks:\n"
            "• Brain zaps significantly reduced or absent\n"
            "• Nausea and flu-like symptoms resolved\n"
            "• Dizziness and balance issues improving\n"
            "• Blood pressure and heart rate stabilising as noradrenaline rebalances\n\n"
            "What May Persist\n"
            "• Emotional sensitivity and mood variability\n"
            "• Anxiety — which the noradrenaline system particularly influences\n"
            "• Fatigue, as the noradrenaline system provides alertness and energy\n\n"
            "Research Context\n"
            "The Addictive Behaviors systematic review (Davies & Read, 2019) confirmed that SNRI discontinuation effects are among the most severe of any antidepressant class, with venlafaxine associated with particularly high rates of significant withdrawal symptoms.",
      ),
      QuitMilestone(
        day: 30,
        title: l10n.snriMilestone30Title,
        description: l10n.snriMilestone30Description,
        reference:
            "Davies & Read — Antidepressant Withdrawal Systematic Review (PubMed)",
        link: "https://pubmed.ncbi.nlm.nih.gov/30292574/",
        referenceDate: "May 2026",
        localizedReferenceContent: l10n.snriReferenceDay30,
        referenceContent:
            "One Month After SNRIs: Dual System Stabilising\n\n"
            "Source: Davies & Read (2019), Addictive Behaviors — systematic review of antidepressant withdrawal incidence, severity, and duration\n\n"
            "The Stabilisation Phase\n"
            "One month represents a significant milestone in serotonin and noradrenaline recovery. This review found that, while a substantial minority of people experience withdrawal effects lasting beyond a few weeks, most people are well past the acute, most-severe phase of physical discontinuation symptoms by this point.\n\n"
            "What Typically Improves by One Month\n"
            "• Physical discontinuation symptoms (brain zaps, nausea, dizziness) resolved for most\n"
            "• Blood pressure returning to natural level\n"
            "• Sleep quality improving — REM sleep patterns restoring naturally\n"
            "• Energy levels beginning to stabilise as noradrenaline regulation normalises\n\n"
            "Emotional Blunting Resolution\n"
            "One of the most commonly reported experiences at this stage is the resolution of emotional blunting — many people on SNRIs notice a 'flattened' emotional range. As the drug clears and the brain readjusts, emotional range and sensitivity typically returns.",
      ),
      QuitMilestone(
        day: 90,
        title: l10n.snriMilestone90Title,
        description: l10n.snriMilestone90Description,
        reference: "Fava et al. — SNRI Withdrawal Systematic Review (PubMed)",
        link: "https://pubmed.ncbi.nlm.nih.gov/30016772/",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.snriReferenceDay90,
        referenceContent:
            "Three Months After SNRIs: Past the Typical Withdrawal Window\n\n"
            "Source: Fava et al. (2018), \"Withdrawal Symptoms after Serotonin-Noradrenaline Reuptake Inhibitor Discontinuation: Systematic Review,\" Psychotherapy and Psychosomatics\n\n"
            "What SNRI Withdrawal Usually Does\n"
            "Across 61 reports — including 22 double-blind randomized controlled trials — withdrawal symptoms were reported after every SNRI type studied. Symptoms typically began within a few days of discontinuation and lasted a few weeks, including with gradual tapering. Venlafaxine had a higher prevalence of withdrawal symptoms across reports.\n\n"
            "Why Day 90 Matters\n"
            "Ninety days is well beyond that typical few-week course. Reaching three months means the usual SNRI withdrawal window is behind you.\n\n"
            "Longer Courses Can Happen\n"
            "The review also found later-onset or longer-lasting disturbances. If significant symptoms are still active at three months, review them with your prescriber.",
      ),
      QuitMilestone(
        day: 180,
        title: l10n.snriMilestone180Title,
        description: l10n.snriMilestone180Description,
        reference:
            "Davies & Read — Antidepressant Withdrawal Systematic Review (PubMed)",
        link: "https://pubmed.ncbi.nlm.nih.gov/30292574/",
        referenceDate: "May 2026",
        localizedReferenceContent: l10n.snriReferenceDay180,
        referenceContent:
            "Six Months After SNRIs: Brain and nerve Recovery\n\n"
            "Recovery Signal on Six-Month Data\n"
            "By six months after a completed, medically supervised taper, the severe early SNRI withdrawal period is far behind you. Mood, sleep, sexual function, and clear thinking have had months to recover:\n"
            "• Serotonin pathways: substantially restored\n"
            "• Noradrenaline pathways: normalised, with the stress response system also settling\n"
            "• Sleep architecture: expected to be fully restored\n"
            "• Sexual function: largely restored for most people (sexual dysfunction is a common SNRI side effect, though for some it can persist and is worth discussing with a prescriber)\n\n"
            "Resilience to Stress\n"
            "Many people at six months report notably improved resilience to everyday stressors as the noradrenaline system's role in arousal and stress response — which SNRIs powerfully modulate — settles back to its natural level.",
      ),
      QuitMilestone(
        day: 365,
        title: l10n.snriMilestone365Title,
        description: l10n.snriMilestone365Description,
        reference:
            "Antidepressant Withdrawal Syndrome — Therapeutics Letter (NCBI Bookshelf)",
        link: "https://www.ncbi.nlm.nih.gov/books/NBK598502/",
        referenceDate: "May 2026",
        localizedReferenceContent: l10n.snriReferenceDay365,
        referenceContent:
            "One Year After SNRIs: Recovery Achieved\n\n"
            "One Year: A Complete Dual-System Recovery\n"
            "One year after completing an SNRI taper, both the serotonin and noradrenaline systems have had a complete cycle to adapt and stabilise.\n\n"
            "What the Evidence Actually Supports at One Year\n"
            "This Therapeutics Letter review notes that documented withdrawal symptoms 'usually appear within a few days of stopping' and that most resolve within about two weeks — there is no controlled study following people specifically one year after SNRI discontinuation. What's well supported by the broader clinical picture at this distance:\n"
            "• The majority of those who completed a proper taper and received psychological support remain well\n"
            "• The emotional blunting and sexual dysfunction that characterise SNRI use have fully resolved for most people\n"
            "• Clear thinking, including the concentration benefits that SNRIs can provide, are maintained through natural brain function\n\n"
            "The Significance of This Milestone\n"
            "Successfully discontinuing an SNRI — particularly venlafaxine — is a significant achievement. The intensity of the discontinuation process and the commitment required to manage it under medical supervision demonstrates remarkable resilience.",
      ),
      QuitMilestone(
        day: 730,
        title: l10n.snriMilestone730Title,
        description: l10n.snriMilestone730Description,
        reference: "Royal College of Psychiatrists - Stopping antidepressants",
        link:
            "https://www.rcpsych.ac.uk/mental-health/treatments-and-wellbeing/stopping-antidepressants",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.snriReferenceDay730,
        referenceContent:
            "Two Years After SNRIs: A Progress Marker\n\n"
            "Source: Royal College of Psychiatrists — Stopping antidepressants\n\n"
            "The Royal College advises that antidepressants should not usually be stopped suddenly. Tapering should be adapted to the individual, and people taking higher-withdrawal-risk medicines such as duloxetine or venlafaxine may need slower reductions over months or longer.\n\n"
            "The guidance does not define a two-year biological recovery threshold after stopping an SNRI. This anniversary celebrates two years of sustained progress without claiming that a specific brain or body process completes today.",
      ),
      QuitMilestone(
        day: 1095,
        title: l10n.snriMilestone1095Title,
        description: l10n.snriMilestone1095Description,
        reference: "Royal College of Psychiatrists - Stopping antidepressants",
        link:
            "https://www.rcpsych.ac.uk/mental-health/treatments-and-wellbeing/stopping-antidepressants",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.snriReferenceDay1095,
        referenceContent:
            "Three Years After SNRIs: Progress That Lasts\n\n"
            "Source: Royal College of Psychiatrists — Stopping antidepressants\n\n"
            "Withdrawal experiences differ from person to person. The Royal College notes that tapering speed should reflect the individual, treatment duration, prior withdrawal symptoms, and the medicine being taken.\n\n"
            "No clinical guidance establishes three years as a universal SNRI recovery deadline. This milestone recognises the progress and stability you have maintained over three years.",
      ),
      QuitMilestone(
        day: 1460,
        title: l10n.snriMilestone1460Title,
        description: l10n.snriMilestone1460Description,
        reference: "Royal College of Psychiatrists - Stopping antidepressants",
        link:
            "https://www.rcpsych.ac.uk/mental-health/treatments-and-wellbeing/stopping-antidepressants",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.snriReferenceDay1460,
        referenceContent:
            "Four Years After SNRIs: Long-Term Progress\n\n"
            "Source: Royal College of Psychiatrists — Stopping antidepressants\n\n"
            "The Royal College describes antidepressant withdrawal as variable and recommends gradual, individualised dose reductions. Duloxetine and venlafaxine are listed among medicines with a higher risk of withdrawal symptoms.\n\n"
            "That evidence does not create a four-year neurological milestone. Today is a celebration of four years of sustained progress, not a claim that every person follows the same biological timetable.",
      ),
      QuitMilestone(
        day: 1825,
        title: l10n.snriMilestone1825Title,
        description: l10n.snriMilestone1825Description,
        reference: "Royal College of Psychiatrists - Stopping antidepressants",
        link:
            "https://www.rcpsych.ac.uk/mental-health/treatments-and-wellbeing/stopping-antidepressants",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.snriReferenceDay1825,
        referenceContent:
            "Five Years After SNRIs: Five-Year Milestone\n\n"
            "Source: Royal College of Psychiatrists — Stopping antidepressants\n\n"
            "The Royal College guidance focuses on safe, individualised tapering and on responding to withdrawal symptoms rather than assigning one fixed recovery schedule to everyone.\n\n"
            "There is no evidence-based five-year SNRI recovery threshold in that guidance. Five years is still a meaningful personal anniversary and a strong marker of long-term progress.",
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return QuitMilestonesPage(
      title: l10n.snriPageTitle,
      storageKey: 'snri',
      milestones: milestonesFor(l10n),
      headerStarted: l10n.snriHeaderStarted,
      headerNotStarted: l10n.snriHeaderNotStarted,
      subtitleStarted: l10n.snriSubtitleStarted,
      subtitleNotStarted: l10n.snriSubtitleNotStarted,
      initialStarted: started,
    );
  }
}
