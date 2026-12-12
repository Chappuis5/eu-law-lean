import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive (EU) 2022/2041: adequate minimum wages in the European Union

Source: Directive (EU) 2022/2041 of the European Parliament and of the Council of 19 October 2022
on adequate minimum wages in the European Union, OJ L 275, 25.10.2022, p. 33,
ELI <http://data.europa.eu/eli/dir/2022/2041/oj>, CELEX 32022L2041.
Version used: the original text 32022L2041, retrieved from CELLAR on 11 December 2026. CELLAR
records no amending act and no corrigendum. The text is read as it stands after the judgment of
the Court of Justice (Grand Chamber) of 11 November 2025, C-19/23 Denmark v Parliament and
Council (CELEX 62023CJ0019), whose operative part was read on CELLAR in this run. Point 1 of the
operative part annuls:
* the words "including the elements referred to in paragraph 2" in the fifth sentence of
  Art. 5(1);
* Art. 5(2) in its entirety (the four elements: purchasing power taking into account the cost of
  living, general level and distribution of wages, growth rate of wages, long-term national
  productivity);
* the words "provided that the application of that mechanism does not lead to a decrease of the
  statutory minimum wage" in Art. 5(3).
Point 2 dismisses the action as to the remainder, including the alternative claim against
Art. 4(1)(d) and Art. 4(2).

Pending proposals were not checked against their text; none is modelled.

Checked figures and rules:
* Art. 1(3), 1(4)(a): Member States choose statutory minimum wages, collective agreements, or
  both; none is obliged to introduce a statutory minimum wage where wage formation is ensured
  exclusively via collective agreements. Art. 1(5): acts implementing the minimum wages of
  seafarers set by the ILO Joint Maritime Commission are not subject to Chapter II.
* Art. 2: workers with an employment contract or relationship as defined in each Member State,
  with consideration to the case-law of the Court of Justice.
* Art. 3(2): a statutory minimum wage is set by law or other binding legal provisions, excluding
  minimum wages in collective agreements declared universally applicable without any discretion
  of the declaring authority as to their content (also recital 23). Art. 3(5): collective
  bargaining coverage is the ratio of workers covered by collective agreements to workers whose
  working conditions may be regulated by collective agreements.
* Art. 4(2): where coverage is below 80 %, a framework of enabling conditions (by law after
  consulting the social partners or by agreement with them) and an action plan (after consulting
  the social partners, by agreement with them, or, following their joint request, as agreed
  between them) with a clear timeline and concrete measures; reviewed at least every five years;
  made public and notified to the Commission. C-19/23, paragraph 360 (read): not reaching 80 % is
  not in itself a breach; the duty is one of means.
* Art. 5(1) as it stands: procedures for setting and updating, guided by criteria defined clearly
  in national law, decisions of competent bodies or tripartite agreements; Member States decide
  their relative weight. Art. 5(2): annulled. Art. 5(3) as it stands: an automatic indexation
  mechanism based on any appropriate criteria may be used, with no Union non-decrease condition.
  Art. 5(4): indicative reference values must be used; 60 % of the gross median wage and 50 % of
  the gross average wage are examples commonly used at international level. Art. 5(5): updates at
  least every two years, or every four years where automatic indexation is used. Art. 5(6):
  consultative bodies.
* Art. 6(1): variations and deductions respect non-discrimination and proportionality, the latter
  including the pursuit of a legitimate aim; Art. 6(2): none need be introduced.
* Art. 7(a) to (e): the five matters on which the social partners are involved.
* Arts. 8, 9, 11, 12, 14: enforcement, public procurement, information, redress and
  dissemination duties. Art. 13: penalties effective, proportionate and dissuasive; without a
  statutory minimum wage they may be limited to a reference to compensation or contractual
  penalties in the rules on enforcement of collective agreements.
* Art. 10(2): reports every second year before 1 October of the reporting year; the first report
  covers 2021, 2022 and 2023 and is due by 1 October 2025; information not available before
  15 November 2024 may be omitted. Items (a), (b)(i), (b)(ii), (c)(i), (c)(ii).
* Art. 15: evaluation by 15 November 2029. Art. 16(2): more favourable provisions and increases of
  statutory minimum wages are not prevented. Art. 17(1): transposition by 15 November 2024;
  Art. 17(3): implementation may be entrusted to the social partners at their joint request.
* Art. 18: entry into force on the twentieth day following publication (25 October 2022), that
  is 14 November 2022.

## Assumptions

* The annulment operates from the start (Art. 264 TFEU, first paragraph); the operative part of
  C-19/23 does not maintain the effects of the annulled words. The text "as adopted" is kept only
  for comparison theorems (`Art5Text.asAdopted`); the law is `Art5Text.afterC19_23`.
* Art. 7(a) still refers to Art. 5(2); after the annulment the reference has no object and the
  matter is read as the criteria of Art. 5(1) and the indexation formula of Art. 5(3).
* Art. 3(2): a collective agreement declared universally applicable with discretion of the
  declaring authority as to its content is treated as an "other binding legal provision", hence
  as a statutory minimum wage; one declared without such discretion, or not declared, is not.
* Art. 3(5) and 4(2): coverage is compared exactly (`covered * 100 < 80 * coverable`); with no
  coverable worker the rate is taken as not below the threshold.
* Art. 4(2): "at least every five years" is read as a review no later than 60 calendar months
  after the last one (`Date.addMonths`).
* Art. 5(5): an update is timely if it takes place no later than 24 (or 48) calendar months
  after the previous one; the list of updates starts with the setting or update in force when
  the assessment period begins.
* Art. 10(2): "before 1 October" is read as by 30 September; the first report "by 1 October 2025"
  is due on 1 October 2025 itself. Point (c) is read as applying to Member States without a
  statutory minimum wage.
* Qualitative duties (criteria defined clearly, consultation, proportionality, enforcement,
  information, redress) are Boolean inputs.

## Model

A Member State is described by its wage system, its collective bargaining coverage and, where it
has a statutory minimum wage, its procedure: criteria, use of indexation, use of reference
values, dates of updates and consultative body. Amounts are in cents per month.
-/

namespace EuLaw.Social.MinimumWages

open EuLaw.Time

/-! ## Dates (Arts. 10, 15, 17, 18) -/

/-- Art. 19 and signature: the Directive was adopted at Strasbourg on 19 October 2022. -/
def adopted : Date := ⟨2022, 10, 19⟩

/-- Art. 18: publication in OJ L 275 of 25 October 2022. -/
def published : Date := ⟨2022, 10, 25⟩

/-- Art. 18: entry into force on the twentieth day following publication. -/
def inForce : Date := ⟨2022, 11, 14⟩

/-- Art. 17(1): Member States adopt the measures necessary to comply by 15 November 2024. -/
def transpositionDeadline : Date := ⟨2024, 11, 15⟩

/-- Art. 10(2), fourth subparagraph: statistics and information not available before
15 November 2024 may be omitted from the first report. -/
def dataCutoff : Date := ⟨2024, 11, 15⟩

/-- Art. 10(2), fourth subparagraph: the first report is delivered by 1 October 2025. -/
def firstReportDeadline : Date := ⟨2025, 10, 1⟩

/-- Art. 10(2), fourth subparagraph: the first report covers 2021, 2022 and 2023. -/
def firstReportYears : List Nat := [2021, 2022, 2023]

/-- Date of the judgment in C-19/23 annulling parts of Art. 5 (11 November 2025). -/
def judgmentC19_23 : Date := ⟨2025, 11, 11⟩

/-- Art. 15: the Commission evaluates the Directive by 15 November 2029. -/
def evaluationDeadline : Date := ⟨2029, 11, 15⟩

/-- Art. 18: the default OJ rule gives 14 November 2022. -/
theorem inForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = inForce := by
  decide

/-- Arts. 10(2), 15, 17(1) and 18: the dates follow each other. -/
theorem dates_in_order : adopted < published ∧ published < inForce ∧
    inForce < transpositionDeadline ∧ transpositionDeadline < firstReportDeadline ∧
    firstReportDeadline < judgmentC19_23 ∧ judgmentC19_23 < evaluationDeadline := by
  decide

/-- Art. 10(2), first subparagraph: reports are due every second year, starting with the first
report in 2025. -/
def isReportingYear (y : Nat) : Bool := decide (2025 ≤ y) && (y - 2025) % 2 == 0

/-- Art. 10(2): the report of reporting year `y` is due by 1 October 2025 for the first report
and by 30 September (before 1 October) afterwards; `none` outside reporting years. -/
def reportDeadline (y : Nat) : Option Date :=
  if isReportingYear y then
    if y = 2025 then some firstReportDeadline else some ⟨y, 9, 30⟩
  else none

/-- Art. 10(2): a report for year `y` submitted on `submitted` is on time. -/
def reportOnTime (y : Nat) (submitted : Date) : Bool :=
  match reportDeadline y with
  | some d => decide (submitted ≤ d)
  | none => false

/-- Art. 10(2): the reporting cycle is two years. -/
theorem reportingYear_add_two (y : Nat) (h : isReportingYear y = true) :
    isReportingYear (y + 2) = true := by
  simp only [isReportingYear, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h ⊢
  omega

/-- Art. 10(2): two consecutive years are never both reporting years. -/
theorem not_consecutive_reportingYears (y : Nat) (h : isReportingYear y = true) :
    isReportingYear (y + 1) = false := by
  simp only [isReportingYear, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  simp only [isReportingYear, Bool.and_eq_false_iff, decide_eq_false_iff_not,
    beq_eq_false_iff_ne, ne_eq]
  omega

/-! ## Scope and definitions (Arts. 1 to 3) -/

/-- Art. 1(3): the Member State's choice of wage-setting system. `statutory` covers a Member
State with a statutory minimum wage, whether or not it also promotes protection by collective
agreements; `collectiveOnly` one where wage formation is ensured exclusively via collective
agreements (Art. 1(4)(a)). -/
inductive WageSystem where
  | statutory
  | collectiveOnly
  deriving DecidableEq, Repr

/-- Art. 5(1): Chapter II binds the Member States with statutory minimum wages. -/
def WageSystem.hasStatutory : WageSystem → Bool
  | .statutory => true
  | .collectiveOnly => false

/-- Arts. 1(4)(a) and 1(5): Chapter II applies to a national act if the Member State has a
statutory minimum wage and the act does not implement seafarers' minimum wages set by the ILO
Joint Maritime Commission or another authorised body. -/
def chapterIIApplies (sys : WageSystem) (seafarerJMCAct : Bool) : Bool :=
  sys.hasStatutory && !seafarerJMCAct

/-- Art. 1(4)(a): no obligation under Chapter II where wages are set only by collective
agreements. -/
theorem collectiveOnly_no_chapterII (s : Bool) : chapterIIApplies .collectiveOnly s = false := rfl

/-- Art. 1(5): acts implementing seafarers' Joint Maritime Commission minimum wages are outside
Chapter II. -/
theorem seafarers_outside_chapterII (sys : WageSystem) : chapterIIApplies sys true = false := by
  cases sys <;> rfl

/-- Art. 2: a worker is in scope if he or she has an employment contract or employment
relationship as defined by national law, collective agreements or practice (with consideration
to the case-law of the Court of Justice); the qualification is an input. -/
def inScope (employmentRelationship : Bool) : Bool := employmentRelationship

/-- Art. 3(1) and 3(2): the instrument that sets a minimum wage. -/
inductive WageSource where
  /-- Set by law. -/
  | law
  /-- Set by another binding legal provision. -/
  | otherBindingProvision
  /-- Set by a collective agreement, possibly declared universally applicable, with or without
  discretion of the declaring authority as to the content. -/
  | collectiveAgreement (declaredUniversal : Bool) (authorityDiscretion : Bool)
  deriving DecidableEq, Repr

/-- Art. 3(2): whether a minimum wage is a statutory minimum wage (see Assumptions). -/
def WageSource.isStatutory : WageSource → Bool
  | .law => true
  | .otherBindingProvision => true
  | .collectiveAgreement u d => u && d

/-- Art. 3(2): an agreement declared universally applicable without discretion as to content
does not give a statutory minimum wage. -/
theorem extension_without_discretion_not_statutory :
    (WageSource.collectiveAgreement true false).isStatutory = false := rfl

/-- Art. 3(5): collective bargaining coverage, as numbers of workers at national level. -/
structure Coverage where
  /-- Workers to whom a collective agreement applies. -/
  covered : Nat
  /-- Workers whose working conditions may be regulated by collective agreements. -/
  coverable : Nat
  deriving DecidableEq, Repr

/-- Art. 4(2): the coverage threshold of 80 %, in basis points. -/
def thresholdBp : Nat := 8000

/-- Art. 3(5): the coverage rate in basis points, rounded down (0 when nobody is coverable). -/
def Coverage.rateBp (c : Coverage) : Nat :=
  if c.coverable = 0 then 0 else c.covered * 10000 / c.coverable

/-- Art. 4(2): the coverage rate is less than 80 % (exact comparison). -/
def Coverage.belowThreshold (c : Coverage) : Bool := decide (c.covered * 100 < 80 * c.coverable)

/-- Arts. 3(5) and 4(2): the exact comparison agrees with the rounded rate in basis points. -/
theorem belowThreshold_iff_rateBp (c : Coverage) (h : 0 < c.coverable) :
    c.belowThreshold = true ↔ c.rateBp < thresholdBp := by
  unfold Coverage.belowThreshold Coverage.rateBp thresholdBp
  split
  · omega
  · rw [decide_eq_true_eq, Nat.div_lt_iff_lt_mul h]
    omega

/-- Art. 4(2): more covered workers never trigger the action plan where fewer did not. -/
theorem belowThreshold_anti {c c' : Coverage} (hb : c.coverable = c'.coverable)
    (hc : c.covered ≤ c'.covered) (h : c'.belowThreshold = true) : c.belowThreshold = true := by
  simp only [Coverage.belowThreshold, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 4(2): exactly 80 % does not trigger the action plan. -/
theorem eighty_percent_not_below : (Coverage.mk 80 100).belowThreshold = false := rfl

/-! ## Promotion of collective bargaining (Art. 4(2)) -/

/-- Art. 4(2), first sentence: how the framework of enabling conditions is provided for. -/
inductive FrameworkRoute where
  /-- By law after consulting the social partners. -/
  | lawAfterConsultation
  /-- By agreement with the social partners. -/
  | agreement
  /-- By law without consulting the social partners (not allowed). -/
  | lawWithoutConsultation
  deriving DecidableEq, Repr

/-- Art. 4(2), first sentence: the admissible routes for the framework. -/
def FrameworkRoute.ok : FrameworkRoute → Bool
  | .lawAfterConsultation => true
  | .agreement => true
  | .lawWithoutConsultation => false

/-- Art. 4(2), third and sixth sentences: how the action plan, or its update, is established. -/
inductive PlanRoute where
  /-- After consulting the social partners. -/
  | afterConsultation
  /-- By agreement with the social partners. -/
  | byAgreement
  /-- As agreed between the social partners (only following their joint request). -/
  | agreedBetweenSocialPartners
  /-- Unilaterally, without the social partners (not allowed). -/
  | unilateral
  deriving DecidableEq, Repr

/-- Art. 4(2), third sentence: the route is admissible; the third route needs a joint request
by the social partners. -/
def PlanRoute.ok (r : PlanRoute) (jointRequest : Bool) : Bool :=
  match r with
  | .afterConsultation => true
  | .byAgreement => true
  | .agreedBetweenSocialPartners => jointRequest
  | .unilateral => false

/-- Art. 4(2): an action plan to promote collective bargaining. -/
structure ActionPlan where
  /-- How the plan (or its last update) was established. -/
  route : PlanRoute
  /-- Whether the social partners jointly requested to agree it between themselves. -/
  jointRequest : Bool
  /-- A clear timeline (fourth sentence). -/
  clearTimeline : Bool
  /-- Concrete measures to progressively increase coverage (fourth sentence). -/
  concreteMeasures : Bool
  /-- Made public (last sentence). -/
  madePublic : Bool
  /-- Notified to the Commission (last sentence). -/
  notifiedToCommission : Bool
  /-- Date of the plan or of its last review. -/
  lastReview : Date
  deriving DecidableEq, Repr

/-- Art. 4(2), seventh sentence: the plan is reviewed at least every five years. -/
def ActionPlan.reviewDeadline (p : ActionPlan) : Date := p.lastReview.addMonths 60

/-- Art. 4(2): the action plan meets the requirements on `asOf`. -/
def ActionPlan.compliant (p : ActionPlan) (asOf : Date) : Bool :=
  p.route.ok p.jointRequest && p.clearTimeline && p.concreteMeasures && p.madePublic &&
    p.notifiedToCommission && decide (asOf ≤ p.reviewDeadline)

/-- Art. 4(2): the situation of collective bargaining in a Member State. -/
structure Bargaining where
  /-- Coverage (Art. 3(5)). -/
  coverage : Coverage
  /-- The framework of enabling conditions, if any. -/
  framework : Option FrameworkRoute
  /-- The action plan, if any. -/
  plan : Option ActionPlan
  deriving DecidableEq, Repr

/-- Art. 4(2): below 80 % coverage, a framework and a compliant action plan are required. -/
def art4_2Compliant (b : Bargaining) (asOf : Date) : Bool :=
  if b.coverage.belowThreshold then
    (match b.framework with
      | some r => r.ok
      | none => false) &&
    (match b.plan with
      | some p => p.compliant asOf
      | none => false)
  else true

/-- Art. 4(2): at or above 80 % coverage there is no framework or action plan obligation. -/
theorem art4_2_not_triggered (b : Bargaining) (asOf : Date)
    (h : b.coverage.belowThreshold = false) : art4_2Compliant b asOf = true := by
  simp [art4_2Compliant, h]

/-- Art. 4(2): below 80 % coverage, the lack of an action plan is a breach. -/
theorem art4_2_needs_plan (b : Bargaining) (asOf : Date)
    (h : b.coverage.belowThreshold = true) (hp : b.plan = none) :
    art4_2Compliant b asOf = false := by
  simp [art4_2Compliant, h, hp]

/-- Art. 4(2): a plan agreed between the social partners without their joint request is not
admissible. -/
theorem agreedBetween_needs_jointRequest :
    PlanRoute.ok .agreedBetweenSocialPartners false = false := rfl

/-- Art. 4(2), read with C-19/23, paragraph 360: compliance does not require reaching 80 %; a
Member State at 50 % with a framework and a compliant plan complies (non-vacuity witness). -/
theorem art4_2_means_not_result :
    let b : Bargaining := ⟨⟨50, 100⟩, some .agreement,
      some ⟨.afterConsultation, false, true, true, true, true, ⟨2024, 11, 15⟩⟩⟩
    b.coverage.belowThreshold = true ∧ art4_2Compliant b ⟨2026, 1, 1⟩ = true := by
  decide

/-! ## Statutory minimum wages (Art. 5) -/

/-- Art. 5 and C-19/23: the text as adopted, kept for comparison, and the text as it stands after
the partial annulment, which is the law. -/
inductive Art5Text where
  /-- Text as adopted in 2022 (annulled in part with effect from the start). -/
  | asAdopted
  /-- Text after the judgment of 11 November 2025 in C-19/23. -/
  | afterC19_23
  deriving DecidableEq, Repr

/-- Annulled Art. 5(2)(a) to (d): the four elements the national criteria had to include. -/
inductive Element where
  /-- Art. 5(2)(a) (annulled): purchasing power, taking into account the cost of living. -/
  | purchasingPower
  /-- Art. 5(2)(b) (annulled): general level of wages and their distribution. -/
  | wageLevelAndDistribution
  /-- Art. 5(2)(c) (annulled): growth rate of wages. -/
  | wageGrowth
  /-- Art. 5(2)(d) (annulled): long-term national productivity levels and developments. -/
  | productivity
  deriving DecidableEq, Repr

/-- Art. 5(1) and 5(2): the elements the national criteria must include. After C-19/23 there are
none. -/
def mandatoryElements : Art5Text → List Element
  | .asAdopted => [.purchasingPower, .wageLevelAndDistribution, .wageGrowth, .productivity]
  | .afterC19_23 => []

/-- Art. 5(1): the national criteria guiding the setting and updating. -/
structure Criteria where
  /-- Elements of Art. 5(2) included in the national criteria. -/
  elements : List Element
  /-- Defined in national law, decisions of competent bodies or tripartite agreements. -/
  nationalInstrument : Bool
  /-- Defined in a clear way. -/
  definedClearly : Bool
  /-- Set to contribute to adequacy, with the aims listed in the second sentence. -/
  adequacyAims : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1) (and, as adopted, 5(2)): the criteria meet the requirements of the text. -/
def Criteria.compliant (t : Art5Text) (c : Criteria) : Bool :=
  c.nationalInstrument && c.definedClearly && c.adequacyAims &&
    (mandatoryElements t).all (fun e => c.elements.contains e)

/-- Art. 5(1) after C-19/23: only the procedural requirements remain; the content of the
criteria is a national matter. -/
theorem criteria_after_annulment (c : Criteria) :
    c.compliant .afterC19_23 = (c.nationalInstrument && c.definedClearly && c.adequacyAims) := by
  simp [Criteria.compliant, mandatoryElements]

/-- Art. 5(1) and C-19/23: whatever complied with the text as adopted complies after the
annulment. -/
theorem annulment_widens_criteria (c : Criteria) (h : c.compliant .asAdopted = true) :
    c.compliant .afterC19_23 = true := by
  rw [criteria_after_annulment]
  simp only [Criteria.compliant, Bool.and_eq_true] at h
  simp only [Bool.and_eq_true]
  exact h.1

/-- Art. 5(1) and C-19/23 (counterexample): criteria leaving out productivity were not
compliant as adopted and are compliant now. -/
theorem productivity_no_longer_required :
    let c : Criteria := ⟨[.purchasingPower, .wageLevelAndDistribution, .wageGrowth], true, true, true⟩
    c.compliant .asAdopted = false ∧ c.compliant .afterC19_23 = true := by
  decide

/-- Art. 5(3): whether the Directive allows an automatic indexation adjustment from `old` to
`new` (cents). As adopted it could not lead to a decrease; after C-19/23 any appropriate
national criteria may be used. -/
def indexationPermitted : Art5Text → Nat → Nat → Bool
  | .asAdopted, old, new => decide (old ≤ new)
  | .afterC19_23, _, _ => true

/-- Art. 5(3) after C-19/23: the Directive no longer excludes an indexation that lowers the
statutory minimum wage (Art. 16(1) only bars relying on the Directive itself to lower it). -/
theorem indexation_free_after_annulment (old new : Nat) :
    indexationPermitted .afterC19_23 old new = true := rfl

/-- Art. 5(3) (counterexample): a decrease from 100 000 to 98 000 cents was barred as adopted. -/
theorem indexation_decrease_barred_as_adopted :
    indexationPermitted .asAdopted 100000 98000 = false := rfl

/-- Art. 5(4): the wage on which an indicative reference value is based. -/
inductive ReferenceBase where
  /-- Gross median wage. -/
  | grossMedian
  /-- Gross average wage. -/
  | grossAverage
  deriving DecidableEq, Repr

/-- Art. 5(4): an indicative reference value, as a share (basis points) of a gross wage. -/
structure ReferenceValue where
  /-- The base wage. -/
  base : ReferenceBase
  /-- The share, in basis points. -/
  shareBp : Nat
  deriving DecidableEq, Repr

/-- Art. 5(4): 60 % of the gross median wage, commonly used at international level. -/
def median60 : ReferenceValue := ⟨.grossMedian, 6000⟩

/-- Art. 5(4): 50 % of the gross average wage, commonly used at international level. -/
def average50 : ReferenceValue := ⟨.grossAverage, 5000⟩

/-- Art. 5(4): the wage data of a Member State, in cents per month. -/
structure WageData where
  /-- The statutory minimum wage. -/
  smw : Nat
  /-- The gross median wage. -/
  grossMedian : Nat
  /-- The gross average wage. -/
  grossAverage : Nat
  deriving DecidableEq, Repr

/-- Art. 5(4): the statutory minimum wage reaches the indicative reference value. -/
def ReferenceValue.met (r : ReferenceValue) (w : WageData) : Bool :=
  let baseWage := match r.base with
    | .grossMedian => w.grossMedian
    | .grossAverage => w.grossAverage
  decide (baseWage * r.shareBp ≤ w.smw * 10000)

/-- Arts. 5(4) and 16(2): raising the statutory minimum wage never makes a reference value
fail. -/
theorem met_mono (r : ReferenceValue) {s s' : Nat} (m a : Nat) (hs : s ≤ s')
    (h : r.met ⟨s, m, a⟩ = true) : r.met ⟨s', m, a⟩ = true := by
  cases r with
  | mk b sh =>
    cases b <;>
    · simp only [ReferenceValue.met, decide_eq_true_eq] at h ⊢
      exact Nat.le_trans h (Nat.mul_le_mul_right _ hs)

/-- Art. 5(5): the longest interval between updates, in months: two years, or four years where an
automatic indexation mechanism is used. -/
def maxUpdateMonths (indexation : Bool) : Nat := if indexation then 48 else 24

/-- Art. 5(5): the updates in `ds` (in order) follow each other within `k` months, and the next
update is not overdue on `asOf`. -/
def updatesTimelyIn (k : Nat) : List Date → Date → Bool
  | [], _ => false
  | [d], asOf => decide (asOf ≤ d.addMonths k)
  | d :: e :: rest, asOf => decide (e ≤ d.addMonths k) && updatesTimelyIn k (e :: rest) asOf

/-- Art. 5(5): regular and timely updates at least every two (or four) years. -/
def updatesTimely (indexation : Bool) (ds : List Date) (asOf : Date) : Bool :=
  updatesTimelyIn (maxUpdateMonths indexation) ds asOf

/-- Helper for Art. 5(5): adding more months gives a later key. -/
theorem addMonths_key_le_of_le (d : Date) {n m : Nat} (h : n ≤ m) :
    (d.addMonths n).key ≤ (d.addMonths m).key := by
  rcases Nat.eq_or_lt_of_le h with rfl | hlt
  · exact Nat.le_refl _
  · have hd := daysInMonth_le ((d.year * 12 + (d.month - 1) + n) / 12)
      ((d.year * 12 + (d.month - 1) + n) % 12 + 1)
    have hmin := Nat.min_le_right d.day (daysInMonth ((d.year * 12 + (d.month - 1) + n) / 12)
      ((d.year * 12 + (d.month - 1) + n) % 12 + 1))
    simp only [Date.addMonths, Date.key]
    omega

/-- Helper for Art. 5(5): adding more months gives a later date. -/
theorem addMonths_le_of_le {d : Date} (hd : d.Valid) {n m : Nat} (h : n ≤ m) :
    d.addMonths n ≤ d.addMonths m :=
  Date.toDays_le_of_key_le (Date.addMonths_valid hd n) (Date.addMonths_valid hd m)
    (addMonths_key_le_of_le d h)

/-- Art. 5(5): a longer allowed interval never makes timely updates untimely. -/
theorem updatesTimelyIn_mono {k k' : Nat} (hk : k ≤ k') :
    ∀ (ds : List Date) (asOf : Date), (∀ d ∈ ds, d.Valid) →
      updatesTimelyIn k ds asOf = true → updatesTimelyIn k' ds asOf = true
  | [], _, _, h => h
  | [d], asOf, hv, h => by
    simp only [updatesTimelyIn, decide_eq_true_eq] at h ⊢
    exact Nat.le_trans h (addMonths_le_of_le (hv d (by simp)) hk)
  | d :: e :: rest, asOf, hv, h => by
    simp only [updatesTimelyIn, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
    exact ⟨Nat.le_trans h.1 (addMonths_le_of_le (hv d (by simp)) hk),
      updatesTimelyIn_mono hk (e :: rest) asOf (fun x hx => hv x (List.mem_cons_of_mem d hx)) h.2⟩

/-- Art. 5(5): updates timely every two years are timely for a Member State using automatic
indexation (four years). -/
theorem timely_with_indexation (ds : List Date) (asOf : Date) (hv : ∀ d ∈ ds, d.Valid)
    (h : updatesTimely false ds asOf = true) : updatesTimely true ds asOf = true :=
  updatesTimelyIn_mono (by decide) ds asOf hv h

/-- Art. 5(5) (counterexample): a three-year gap is too long without indexation, but within the
four years allowed with indexation. -/
theorem three_year_gap :
    updatesTimely false [⟨2023, 1, 1⟩, ⟨2026, 1, 1⟩] ⟨2026, 6, 1⟩ = false ∧
    updatesTimely true [⟨2023, 1, 1⟩, ⟨2026, 1, 1⟩] ⟨2026, 6, 1⟩ = true := by
  decide

/-- Art. 5: the procedure of a Member State with a statutory minimum wage. -/
structure StatutoryRegime where
  /-- National criteria (Art. 5(1)). -/
  criteria : Criteria
  /-- Whether an automatic indexation mechanism is used (Art. 5(3)). -/
  indexation : Bool
  /-- Whether indicative reference values guide the assessment of adequacy (Art. 5(4)). -/
  usesReferenceValues : Bool
  /-- Dates of the setting and updates, in order (Art. 5(5)). -/
  updates : List Date
  /-- Whether a consultative body is designated and operational (Art. 5(6)). -/
  consultativeBody : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1), (4), (5) and (6): the procedure complies with the text `t` on `asOf`. The level of
the statutory minimum wage is not an input: reference values only guide the assessment. -/
def StatutoryRegime.compliant (t : Art5Text) (r : StatutoryRegime) (asOf : Date) : Bool :=
  r.criteria.compliant t && r.usesReferenceValues && updatesTimely r.indexation r.updates asOf &&
    r.consultativeBody

/-- Arts. 1(4)(a) and 5: Chapter II compliance of a Member State; without a statutory minimum
wage there is nothing to comply with. -/
def chapterIICompliant (sys : WageSystem) (r : Option StatutoryRegime) (asOf : Date) : Bool :=
  if sys.hasStatutory then
    match r with
    | some reg => reg.compliant .afterC19_23 asOf
    | none => false
  else true

/-- Art. 1(4)(a): a Member State relying only on collective agreements need not introduce a
statutory minimum wage. -/
theorem collectiveOnly_chapterII (asOf : Date) : chapterIICompliant .collectiveOnly none asOf = true :=
  rfl

/-- Art. 5(4): the reference values are indicative; a compliant procedure may give a minimum wage
below 60 % of the gross median wage (non-vacuity witness). -/
theorem reference_values_indicative :
    let reg : StatutoryRegime :=
      ⟨⟨[], true, true, true⟩, false, true, [⟨2024, 1, 1⟩, ⟨2025, 1, 1⟩], true⟩
    chapterIICompliant .statutory (some reg) ⟨2026, 6, 1⟩ = true ∧
      median60.met ⟨150000, 300000, 350000⟩ = false := by
  decide

/-! ## Variations and deductions (Art. 6) and involvement of the social partners (Art. 7) -/

/-- Art. 6(1): a different rate for a specific group of workers, or a deduction reducing pay below
the statutory minimum wage. -/
structure Variation where
  /-- Non-discriminatory. -/
  nonDiscriminatory : Bool
  /-- Pursues a legitimate aim. -/
  legitimateAim : Bool
  /-- Otherwise proportionate. -/
  proportionate : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1): the variation or deduction respects non-discrimination and proportionality, the
latter including a legitimate aim. -/
def Variation.permitted (v : Variation) : Bool :=
  v.nonDiscriminatory && v.legitimateAim && v.proportionate

/-- Art. 6: every variation and deduction is permitted; Art. 6(2): having none is allowed. -/
def art6Compliant (vs : List Variation) : Bool := vs.all Variation.permitted

/-- Art. 6(2): no Member State must introduce variations or deductions. -/
theorem art6_none : art6Compliant [] = true := rfl

/-- Art. 6(1): without a legitimate aim, a variation is never proportionate in the sense of the
Directive. -/
theorem no_legitimate_aim (v : Variation) (h : v.legitimateAim = false) : v.permitted = false := by
  simp [Variation.permitted, h]

/-- Art. 7(a) to (e): the matters on which the social partners are involved. -/
inductive Matter where
  /-- Art. 7(a): criteria and the automatic indexation formula (Art. 5(1) and (3)). -/
  | criteriaAndIndexation
  /-- Art. 7(b): indicative reference values (Art. 5(4)). -/
  | referenceValues
  /-- Art. 7(c): updates (Art. 5(5)). -/
  | updates
  /-- Art. 7(d): variations and deductions (Art. 6). -/
  | variationsAndDeductions
  /-- Art. 7(e): data collection, studies and analyses. -/
  | dataAndStudies
  deriving DecidableEq, Repr

/-- Art. 7: the list of all matters. -/
def allMatters : List Matter :=
  [.criteriaAndIndexation, .referenceValues, .updates, .variationsAndDeductions, .dataAndStudies]

/-- Art. 7: the social partners are involved, timely and effectively, in every matter. -/
def art7Compliant (involved : Matter → Bool) : Bool := allMatters.all involved

/-- Art. 7: `allMatters` lists every matter. -/
theorem allMatters_complete (m : Matter) : m ∈ allMatters := by
  cases m <;> simp [allMatters]

/-- Art. 7: missing the involvement on any single matter is a breach. -/
theorem art7_each (involved : Matter → Bool) (m : Matter) (h : involved m = false) :
    art7Compliant involved = false := by
  unfold art7Compliant
  cases hc : allMatters.all involved
  · rfl
  · rw [List.all_eq_true] at hc
    have := hc m (allMatters_complete m)
    rw [h] at this
    exact absurd this (by decide)

/-! ## Horizontal provisions (Arts. 8 to 14) -/

/-- Art. 10(2), first subparagraph: the items to report. -/
inductive ReportItem where
  /-- Point (a): rate and development of collective bargaining coverage. -/
  | coverageRate
  /-- Point (b)(i): level of the statutory minimum wage and share of workers covered. -/
  | smwLevelAndShare
  /-- Point (b)(ii): variations and deductions, reasons and share of workers covered. -/
  | variationsAndDeductions
  /-- Point (c)(i): lowest pay rates in collective agreements covering low-wage earners. -/
  | lowestCollectiveRates
  /-- Point (c)(ii): wages of workers not covered compared with those covered. -/
  | uncoveredWages
  deriving DecidableEq, Repr

/-- Art. 10(2): the items a Member State reports, by wage system (see Assumptions). -/
def requiredItems : WageSystem → List ReportItem
  | .statutory => [.coverageRate, .smwLevelAndShare, .variationsAndDeductions]
  | .collectiveOnly => [.coverageRate, .lowestCollectiveRates, .uncoveredWages]

/-- Art. 10(2)(a): every Member State reports its coverage rate. -/
theorem coverage_always_reported (sys : WageSystem) : ReportItem.coverageRate ∈ requiredItems sys := by
  cases sys <;> simp [requiredItems]

/-- Art. 10(2): a report contains every required item and is on time. -/
def reportCompliant (sys : WageSystem) (y : Nat) (items : List ReportItem) (submitted : Date) :
    Bool :=
  (requiredItems sys).all (fun i => items.contains i) && reportOnTime y submitted

/-- Art. 13: the national penalty rules. -/
structure Penalties where
  /-- Rules on penalties are laid down. -/
  laidDown : Bool
  /-- They are effective, proportionate and dissuasive. -/
  effectiveProportionateDissuasive : Bool
  /-- They are limited to a reference to compensation or contractual penalties in the rules on
  enforcement of collective agreements. -/
  limitedToCollectiveEnforcement : Bool
  deriving DecidableEq, Repr

/-- Art. 13: the penalties comply; the limitation to collective enforcement rules is open only to
Member States without statutory minimum wages. -/
def Penalties.compliant (sys : WageSystem) (p : Penalties) : Bool :=
  p.laidDown && p.effectiveProportionateDissuasive &&
    (!p.limitedToCollectiveEnforcement || !sys.hasStatutory)

/-- Art. 13 (counterexample): a Member State with a statutory minimum wage cannot limit its
penalties to collective enforcement rules. -/
theorem statutory_needs_own_penalties : (Penalties.mk true true true).compliant .statutory = false
    ∧ (Penalties.mk true true true).compliant .collectiveOnly = true := by
  decide

/-- Arts. 8, 9, 11, 12 and 14: qualitative duties, as Boolean inputs. -/
structure HorizontalMeasures where
  /-- Art. 8(a): effective, proportionate and non-discriminatory controls and field inspections. -/
  controlsAndInspections : Bool
  /-- Art. 8(b): capability of enforcement authorities to target non-compliant employers. -/
  enforcementCapability : Bool
  /-- Art. 9: public procurement and concession contracts respect wage and bargaining duties. -/
  procurementMeasures : Bool
  /-- Art. 11: information on minimum wage protection publicly available and accessible. -/
  informationAvailable : Bool
  /-- Art. 12(1): effective, timely and impartial dispute resolution and right to redress. -/
  redress : Bool
  /-- Art. 12(2): protection against adverse treatment or consequences. -/
  protectionAgainstAdverseTreatment : Bool
  /-- Art. 14: transposing measures brought to the attention of workers and employers. -/
  dissemination : Bool
  deriving DecidableEq, Repr

/-- Arts. 8, 9, 11, 12 and 14: the measures comply; Art. 8 binds only Member States with a
statutory minimum wage. -/
def HorizontalMeasures.compliant (sys : WageSystem) (h : HorizontalMeasures) : Bool :=
  (!sys.hasStatutory || (h.controlsAndInspections && h.enforcementCapability)) &&
    h.procurementMeasures && h.informationAvailable && h.redress &&
    h.protectionAgainstAdverseTreatment && h.dissemination

/-! ## Transposition (Art. 17) -/

/-- Art. 17(1): national measures adopted on `d` are in time. -/
def transposedInTime (d : Date) : Bool := decide (d ≤ transpositionDeadline)

/-- Art. 17(3): implementation, including the Art. 4(2) action plan, may be entrusted to the
social partners only where they jointly request it; the Member State stays responsible. -/
def mayEntrustSocialPartners (jointRequest : Bool) : Bool := jointRequest

/-- Arts. 17(1) and 10(2): the first report falls after the transposition deadline. -/
theorem transposition_before_first_report : transposedInTime transpositionDeadline = true ∧
    transpositionDeadline < firstReportDeadline := by
  decide

/-- Art. 19 of 32022L2041: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art19Addressees : List String := ["Member States"]

end EuLaw.Social.MinimumWages
