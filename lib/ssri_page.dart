import 'package:material_ui/material_ui.dart';
import 'package:quitter/l10n/generated/app_localizations.dart';
import 'package:quitter/quit_milestone.dart';
import 'package:quitter/quit_milestones_page.dart';

/// SSRI discontinuation recovery timeline.
///
/// Always taper under medical supervision. The milestones reflect a successful,
/// medically supervised taper of an SSRI (e.g. sertraline, paroxetine,
/// citalopram, escitalopram, fluoxetine).
class SsriPage extends StatelessWidget {
  final bool started;
  const SsriPage({super.key, required this.started});

  static List<QuitMilestone> milestonesFor(AppLocalizations l10n) {
    return [
      QuitMilestone(
        day: 3,
        title: l10n.ssriMilestone3Title,
        description: l10n.ssriMilestone3Description,
        reference: "Harvard Health - Going off antidepressants",
        link:
            "https://www.health.harvard.edu/diseases-and-conditions/going-off-antidepressants",
        referenceDate: "May 2026",
        localizedReferenceContent: l10n.ssriReferenceDay3,
        referenceContent:
            "SSRI Discontinuation: The First Days\n\n"
            "Source: Harvard Health Publishing\n\n"
            "Important Safety Note\n"
            "SSRIs should only be stopped under medical supervision following a gradual taper. Abrupt cessation — especially after long-term use — significantly increases the severity of discontinuation symptoms.\n\n"
            "What Is SSRI Discontinuation Syndrome?\n"
            "SSRI discontinuation syndrome is a well-documented medical phenomenon that occurs when SSRIs are stopped or substantially reduced. Clinicians use the acronym FINISH to describe the common symptoms:\n"
            "• Flu-like symptoms (fatigue, sweating, muscle aches)\n"
            "• Insomnia and disturbed sleep\n"
            "• Nausea\n"
            "• Imbalance and dizziness\n"
            "• Sensory disturbances — particularly 'brain zaps'\n"
            "• Hyperarousal, irritability, and anxiety\n\n"
            "Half-Life Matters\n"
            "Fluoxetine (Prozac) has a very long half-life of 4–6 days, so it effectively self-tapers and produces milder discontinuation effects. Paroxetine (Paxil) has the shortest half-life of the common SSRIs and produces the most intense discontinuation symptoms. Sertraline, citalopram, and escitalopram fall in between.",
      ),
      QuitMilestone(
        day: 7,
        title: l10n.ssriMilestone7Title,
        description: l10n.ssriMilestone7Description,
        reference: "NHS - Stopping or coming off antidepressants",
        link: "https://www.nhs.uk/medicines/antidepressants/",
        referenceDate: "May 2026",
        localizedReferenceContent: l10n.ssriReferenceDay7,
        referenceContent:
            "One Week After SSRIs: The Acute Phase\n\n"
            "Source: NHS — Stopping or coming off antidepressants\n\n"
            "The Acute Discontinuation Phase\n"
            "The NHS documents that most antidepressant discontinuation symptoms begin within five days of stopping and last for up to six weeks in the majority of cases. By one week, the acute physical symptoms are typically at their most pronounced and beginning to trend downward for those who tapered gradually.\n\n"
            "What to Expect at One Week\n"
            "• Physical symptoms (nausea, dizziness, flu-like feelings) are at their most intense but should be beginning to ease\n"
            "• Sleep disturbances including vivid dreams or insomnia are common\n"
            "• Emotional lability — rapid mood changes — is frequent at this stage\n"
            "• Brain zaps may still be present but typically begin to reduce in frequency\n\n"
            "The Role of Tapering\n"
            "The NHS strongly recommends a slow taper — sometimes over months for long-term users — to minimise discontinuation effects. The Royal College of Psychiatrists has developed tapering guidelines that suggest very gradual dose reductions, often using liquid formulations, for those who have taken SSRIs for extended periods.",
      ),
      QuitMilestone(
        day: 14,
        title: l10n.ssriMilestone14Title,
        description: l10n.ssriMilestone14Description,
        reference:
            "Davies & Read — Antidepressant Withdrawal Systematic Review (PubMed)",
        link: "https://pubmed.ncbi.nlm.nih.gov/30292574/",
        referenceDate: "May 2026",
        localizedReferenceContent: l10n.ssriReferenceDay14,
        referenceContent:
            "Two Weeks After SSRIs: Physical Symptoms Resolving\n\n"
            "Source: Davies & Read (2019), Addictive Behaviors — 'A systematic review into the incidence, severity and duration of antidepressant withdrawal effects'\n\n"
            "What the Research Found\n"
            "This landmark systematic review found that approximately 56% of people who discontinue antidepressants experience withdrawal effects, and 46% of those describe them as severe. For most people following a proper taper, the acute phase is largely resolved by two weeks:\n"
            "• Brain zaps significantly reduced or absent\n"
            "• Nausea and flu-like symptoms resolved\n"
            "• Dizziness and balance issues improving\n"
            "• Sleep beginning to normalise\n\n"
            "Distinguishing Discontinuation from Relapse\n"
            "Symptoms that appear within days of stopping and match the FINISH profile are most likely discontinuation syndrome. Symptoms that emerge after 2–4 weeks and resemble the original condition being treated are more likely relapse. Monitoring this distinction with your prescriber is important.",
      ),
      QuitMilestone(
        day: 30,
        title: l10n.ssriMilestone30Title,
        description: l10n.ssriMilestone30Description,
        reference:
            "Haddad (2001) - Antidepressant Discontinuation Syndromes (PubMed)",
        link: "https://pubmed.ncbi.nlm.nih.gov/11347722/",
        referenceDate: "May 2026",
        localizedReferenceContent: l10n.ssriReferenceDay30,
        referenceContent:
            "One Month After SSRIs: Stabilisation\n\n"
            "Source: Haddad PM (2001), Drug Safety — 'Antidepressant Discontinuation Syndromes'\n\n"
            "The Stabilisation Phase\n"
            "This review describes discontinuation onset as rapid, typically within days of stopping or reducing an antidepressant, and notes that most reactions are mild and short-lived, resolving without specific treatment. One month represents the transition from that acute window to stabilisation; for most people who completed a gradual taper, the acute discontinuation symptoms are now largely resolved.\n\n"
            "Emotional Landscape at One Month\n"
            "Emotional changes at one month are variable and important to monitor:\n"
            "• Some people feel emotionally 'flatter' initially as the brain adjusts — this typically improves\n"
            "• Others experience emotional vividness they had not felt in years\n"
            "• Anxiety levels vary significantly by individual and underlying condition\n\n"
            "The Value of Non-Medication Support\n"
            "Research consistently shows that talking therapy such as CBT (CBT) and other evidence-based psychological therapies are highly effective for the conditions SSRIs treat. The one-month mark is an excellent time to ensure these supports are in place.",
      ),
      QuitMilestone(
        day: 90,
        title: l10n.ssriMilestone90Title,
        description: l10n.ssriMilestone90Description,
        reference:
            "Antidepressant medication to prevent depression relapse in primary care: the ANTLER RCT",
        link: "https://pubmed.ncbi.nlm.nih.gov/34842135/",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.ssriReferenceDay90,
        referenceContent:
            "Three Months: The Withdrawal Curve Turns\n\n"
            "Source: Duffy et al., \"Antidepressant medication to prevent depression relapse in primary care: the ANTLER RCT,\" Health Technology Assessment (2021)\n\n"
            "Measured at 12 Weeks\n"
            "ANTLER randomized 478 primary-care patients who had taken antidepressants for at least 9 months and felt well enough to consider stopping. Participants were taking citalopram, sertraline, fluoxetine, or mirtazapine. The difference in withdrawal symptoms between the discontinuation and maintenance groups was largest at 12 weeks and smaller at later follow-ups.\n\n"
            "Why This Fits an SSRI Milestone\n"
            "Three of the four study drugs — citalopram, sertraline, and fluoxetine — are SSRIs. The study's plain-language summary says the extra withdrawal symptoms after stopping were concentrated mostly in the first 3–4 months.\n\n"
            "Three Months Strong\n"
            "Day 90 lands right at that measured turning point. The withdrawal gap narrows after this checkpoint, making three months a concrete recovery milestone. If depression or anxiety is returning strongly, contact your prescriber early.",
      ),
      QuitMilestone(
        day: 180,
        title: l10n.ssriMilestone180Title,
        description: l10n.ssriMilestone180Description,
        reference:
            "Volkmann et al. (2026) — Antidepressant cessation follow-up (PubMed)",
        link: "https://pubmed.ncbi.nlm.nih.gov/40266343/",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.ssriReferenceDay180,
        referenceContent:
            "Six Months After Antidepressant Cessation: 65% Remained Well\n\n"
            "Source: Volkmann et al. (2026), European Archives of Psychiatry and Clinical Neuroscience\n\n"
            "A Concrete Six-Month Outcome\n"
            "The study followed people whose major depression was in remission as they discontinued antidepressants. Of 83 participants with six-month outcome data, 54 — 65% — remained well, while 29 relapsed.\n\n"
            "Why This Milestone Matters\n"
            "That measured six-month result makes this a real long-term stability checkpoint. The study also assessed withdrawal symptoms separately from relapse, helping distinguish the two.\n\n"
            "If depression is returning strongly, contact your prescriber early.",
      ),
      QuitMilestone(
        day: 365,
        title: l10n.ssriMilestone365Title,
        description: l10n.ssriMilestone365Description,
        reference:
            "Duffy et al. (2021) — ANTLER RCT, Health Technology Assessment (PubMed)",
        link: "https://pubmed.ncbi.nlm.nih.gov/34842135/",
        referenceDate: "May 2026",
        localizedReferenceContent: l10n.ssriReferenceDay365,
        referenceContent:
            "One Year After Long-Term Antidepressants: What ANTLER Measured\n\n"
            "Source: Duffy et al. (2021), Health Technology Assessment — the ANTLER trial\n\n"
            "What This Trial Actually Found\n"
            "ANTLER randomized 478 adults in UK primary care who were well enough to consider stopping long-term antidepressants. By 52 weeks, 56% of the discontinuation group had relapsed, versus 39% of the maintenance group. The time-to-relapse hazard was about doubled (HR 2.06); the observed one-year relapse proportions themselves were 56% vs 39%, not twice as high.\n\n"
            "The Fuller Picture\n"
            "Discontinuation wasn't a dead end: 44% did not relapse during the 52-week trial. But average outcomes favored maintenance: the discontinuation group had more withdrawal symptoms and fewer quality-adjusted life-years over 12 months. 39% of those assigned to discontinue returned to their original antidepressant.\n\n"
            "Your One-Year Milestone\n"
            "If you've reached a year off and you're doing well, that's a huge achievement. ANTLER does not say everyone should stay on medication or everyone should stop; it shows why relapse risk and treatment decisions deserve individual follow-up. Restarting medication if you need it is a clinical choice, not a failure.",
      ),
      QuitMilestone(
        day: 730,
        title: l10n.ssriMilestone730Title,
        description: l10n.ssriMilestone730Description,
        reference: "Royal College of Psychiatrists - Stopping antidepressants",
        link:
            "https://www.rcpsych.ac.uk/mental-health/treatments-and-wellbeing/stopping-antidepressants",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.ssriReferenceDay730,
        referenceContent:
            "Two Years After SSRIs: Steady Progress\n\n"
            "Source: Royal College of Psychiatrists — Stopping antidepressants\n\n"
            "The Royal College says antidepressants should not usually be stopped suddenly and that tapering should be adapted to the individual. Withdrawal experiences vary, and some people need slower reductions over months or longer.\n\n"
            "The guidance does not define a two-year biological recovery threshold after stopping an SSRI. Day 730 celebrates two years of sustained progress, not a fixed neurological timetable.",
      ),
      QuitMilestone(
        day: 1095,
        title: l10n.ssriMilestone1095Title,
        description: l10n.ssriMilestone1095Description,
        reference: "Royal College of Psychiatrists - Stopping antidepressants",
        link:
            "https://www.rcpsych.ac.uk/mental-health/treatments-and-wellbeing/stopping-antidepressants",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.ssriReferenceDay1095,
        referenceContent:
            "Three Years After SSRIs: Progress Sustained\n\n"
            "Source: Royal College of Psychiatrists — Stopping antidepressants\n\n"
            "The guidance describes withdrawal as individual: tapering pace depends on factors such as how long the medicine was taken and whether previous dose reductions caused symptoms.\n\n"
            "It does not establish three years as a universal SSRI recovery deadline. Day 1095 recognises progress maintained over three years without inventing a clinical threshold.",
      ),
      QuitMilestone(
        day: 1460,
        title: l10n.ssriMilestone1460Title,
        description: l10n.ssriMilestone1460Description,
        reference: "Royal College of Psychiatrists - Stopping antidepressants",
        link:
            "https://www.rcpsych.ac.uk/mental-health/treatments-and-wellbeing/stopping-antidepressants",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.ssriReferenceDay1460,
        referenceContent:
            "Four Years After SSRIs: Stronger Ground\n\n"
            "Source: Royal College of Psychiatrists — Stopping antidepressants\n\n"
            "The Royal College recommends gradual, individualised tapering because withdrawal severity and duration differ between people. Some people need reductions spread across months or longer.\n\n"
            "That evidence does not create a four-year neurological endpoint. Day 1460 celebrates four years of sustained change and the stability built along the way.",
      ),
      QuitMilestone(
        day: 1825,
        title: l10n.ssriMilestone1825Title,
        description: l10n.ssriMilestone1825Description,
        reference: "Royal College of Psychiatrists - Stopping antidepressants",
        link:
            "https://www.rcpsych.ac.uk/mental-health/treatments-and-wellbeing/stopping-antidepressants",
        referenceDate: "October 2026",
        localizedReferenceContent: l10n.ssriReferenceDay1825,
        referenceContent:
            "Five Years After SSRIs: Major Milestone\n\n"
            "Source: Royal College of Psychiatrists — Stopping antidepressants\n\n"
            "The guidance focuses on safe, individualised tapering and responding to symptoms rather than assigning one fixed recovery schedule to everyone.\n\n"
            "There is no evidence-based five-year SSRI recovery threshold in that guidance. Day 1825 is still a major personal anniversary: half a decade of sustained progress.",
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return QuitMilestonesPage(
      title: l10n.ssriPageTitle,
      storageKey: 'ssri',
      milestones: milestonesFor(l10n),
      headerStarted: l10n.ssriHeaderStarted,
      headerNotStarted: l10n.ssriHeaderNotStarted,
      subtitleStarted: l10n.ssriSubtitleStarted,
      subtitleNotStarted: l10n.ssriSubtitleNotStarted,
      initialStarted: started,
    );
  }
}
