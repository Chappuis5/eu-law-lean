import EuLawLean.Time.Calendar

/-!
# EU fiscal rules and macroeconomic imbalances

Three acts of the EU economic governance framework, as in force on 10 December 2026:

* Regulation (EU) 2024/1263 on the effective coordination of economic policies and on
  multilateral budgetary surveillance (the new preventive arm), OJ L, 2024/1263, 30.4.2024,
  <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R1263>. Unamended (the only
  consolidated version in CELLAR is 02024R1263-20240430). In force from its publication,
  30 April 2024 (Art. 38); it repeals Regulation (EC) No 1466/97 (Art. 37).
* Council Regulation (EC) No 1467/97 on the excessive deficit procedure (the corrective arm),
  as last amended by Council Regulation (EU) 2024/1264 (in force on publication, 30 April 2024,
  Art. 2 of 2024/1264); consolidated version 01997R1467-20240430 (the latest in CELLAR),
  <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:01997R1467-20240430>.
* Regulation (EU) No 1176/2011 on the prevention and correction of macroeconomic imbalances
  (MIP), OJ L 306, 23.11.2011, p. 25, never amended; in force on the 20th day after publication,
  13 December 2011 (Art. 17). Its reference to the European Semester of Regulation 1175/2011
  (Art. 1(2)) is now read as a reference to Chapter II of Regulation 2024/1263, which lists the
  MIP as part of the Semester (Art. 3(3)(d)).

Texts retrieved from CELLAR on 10 December 2026.

## Units and rounding

Ratios to GDP are integers in basis points of GDP (hundredths of a percentage point):
3 % of GDP is `300`, 60 % is `6000`, 0.05 % is `5`. MIP scoreboard values are in tenths of a
percent (or of a percentage point): `-35 %` is `-350`. Fines in euros are natural numbers,
`gdp * 5 / 10000`, rounded down (in favour of the Member State). Deficits are positive numbers
(a deficit of 3.4 % of GDP is `340`; a surplus is negative).

## Discretion

Most decisions in these acts are Council or Commission assessments (plausibility of the debt
path, "close to balance", "effective action", whether imbalances are "excessive"). They are
inputs here; the modules compute the numerical benchmarks and the procedural time limits that
frame them.

## The national escape clause for defence (2025)

Under Art. 26 of Regulation 2024/1263, the Council adopted on 8 July 2025, on Commission
recommendations of 4 June 2025, separate recommendations for 15 Member States allowing them to
deviate from their net expenditure paths for higher defence expenditure; further Member States
followed (18 by February 2026). Following the Commission Communication of March 2025 on the
coordinated activation of the clause, the flexibility covers 2025 to 2028 and the deviation is
capped at the increase in defence expenditure (compared with 2021, an assumption taken from the
Communication) and at 1.5 % of GDP. These are Council recommendations, not the Regulation; they
are modelled as an instance of Art. 26 in `defenceDeviationAllowed`.
-/

namespace EuLaw.Economy.FiscalRules

open EuLaw.Time

/-! ## Reference values (Protocol No 12, Art. 1) -/

/-- Deficit reference value: 3 % of GDP. -/
def deficitRef : Int := 300

/-- Debt reference value: 60 % of GDP. -/
def debtRef : Int := 6000

/-! ## Regulation 2024/1263, Chapter III: the reference trajectory -/

/-- Art. 5: the Commission transmits a reference trajectory where debt exceeds 60 % of GDP or
the deficit exceeds 3 % of GDP. -/
def needsReferenceTrajectory (debt deficit : Int) : Bool :=
  decide (debt > 6000) || decide (deficit > 300)

/-- Art. 9(3) and Art. 2(4): otherwise the Commission gives technical information, at the
request of the Member State. -/
def technicalInformationOnRequest (debt deficit : Int) : Bool :=
  !needsReferenceTrajectory debt deficit

/-- Every Member State gets exactly one of the two kinds of prior guidance. -/
theorem guidance_exclusive (debt deficit : Int) :
    needsReferenceTrajectory debt deficit = !technicalInformationOnRequest debt deficit := by
  simp [technicalInformationOnRequest]

/-- A Member State with a deficit at the reference value and debt at the reference value
gets no reference trajectory: the thresholds are strict ("exceeds"). -/
theorem at_reference_values_no_trajectory : needsReferenceTrajectory 6000 300 = false := by
  decide

/-- Art. 2(6): the regular length of the legislative term, which fixes the plan length. -/
inductive LegislativeTerm where
  | fourYears
  | fiveYears
  deriving DecidableEq, Repr

/-- Art. 2(6), Art. 15(2): a national medium-term fiscal-structural plan covers four or five
years. -/
def planYears : LegislativeTerm → Nat
  | .fourYears => 4
  | .fiveYears => 5

/-- Art. 2(8), Art. 5, Art. 14(1): the adjustment period is four years, extended by up to three
years where the Council endorses a set of reform and investment commitments. A requested
extension above three years is cut to three. -/
def adjustmentYears (extension : Nat) : Nat := 4 + min extension 3

/-- The adjustment period lasts between four and seven years. -/
theorem adjustmentYears_bounds (e : Nat) : 4 ≤ adjustmentYears e ∧ adjustmentYears e ≤ 7 := by
  unfold adjustmentYears; omega

/-- Without extension the adjustment period is four years. -/
theorem adjustmentYears_zero : adjustmentYears 0 = 4 := rfl

/-! ### Art. 7: debt sustainability safeguard -/

/-- Art. 7(1): minimum annual decrease of the debt ratio, in basis points of GDP: 1 percentage
point as long as debt exceeds 90 %, 0.5 percentage point as long as it is between 60 % and 90 %,
nothing at or below 60 %. Assumption: exactly 90 % falls in the lower band ("exceeds 90 %"),
and exactly 60 % needs no decrease (the reference value is not exceeded). -/
def minDebtDecline (debt : Int) : Int :=
  if debt > 9000 then 100 else if debt > 6000 then 50 else 0

/-- The required decline never exceeds one percentage point. -/
theorem minDebtDecline_le (d : Int) : minDebtDecline d ≤ 100 ∧ 0 ≤ minDebtDecline d := by
  unfold minDebtDecline; split <;> (try split) <;> omega

/-- A higher debt ratio never lowers the required decline. -/
theorem minDebtDecline_mono {a b : Int} (h : a ≤ b) : minDebtDecline a ≤ minDebtDecline b := by
  unfold minDebtDecline; split <;> split <;> (try split) <;> (try split) <;> omega

/-- Art. 7(2): the average is computed from the later of the year before the start of the
reference trajectory and the year in which the excessive deficit procedure is projected to be
abrogated, to the end of the adjustment period. -/
def safeguardBaseYear (trajectoryStart : Nat) (edpAbrogation : Option Nat) : Nat :=
  max (trajectoryStart - 1) (edpAbrogation.getD 0)

/-- Required cumulative decline over a projected path of year-end debt ratios (first element:
the base year of Art. 7(2), last element: end of the adjustment period). "As long as" is read
year by year: each year's requirement depends on the ratio at the end of the preceding year. -/
def requiredDecline : List Int → Int
  | a :: b :: rest => minDebtDecline a + requiredDecline (b :: rest)
  | _ => 0

/-- Art. 7(1): the average annual decrease is at least the minimum, that is the total decrease
over the period is at least the sum of the yearly minima. -/
def debtSafeguardMet (path : List Int) : Bool :=
  match path.head?, path.getLast? with
  | some first, some last => decide (first - last ≥ requiredDecline path)
  | _, _ => true

/-- A path that stays at or below 60 % always meets the debt safeguard when it does not rise. -/
theorem requiredDecline_low (l : List Int) (h : ∀ x ∈ l, x ≤ 6000) : requiredDecline l = 0 := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    match t, ih with
    | [], _ => rfl
    | b :: rest, ih =>
      have ha : a ≤ 6000 := h a (by simp)
      have hb : ∀ x ∈ b :: rest, x ≤ 6000 := fun x hx => h x (by simp_all)
      simp only [requiredDecline, ih hb, minDebtDecline]
      split <;> (try split) <;> omega

/-! ### Art. 8: deficit resilience safeguard -/

/-- Art. 8(1): the common resilience margin is 1.5 % of GDP below the 3 % reference value, so
adjustment continues until the structural deficit is at most 1.5 % of GDP. -/
def resilienceTarget : Int := deficitRef - 150

theorem resilienceTarget_eq : resilienceTarget = 150 := rfl

/-- Art. 8(2): annual improvement in the structural primary balance: 0.4 percentage point, or
0.25 percentage point where the adjustment period is extended. -/
def resilienceStep (extended : Bool) : Int := if extended then 25 else 40

/-- Required improvement in a year given the structural deficit at its start. Assumption: the
step is capped at the remaining distance to the 1.5 % margin (adjustment continues only "where
needed"). -/
def resilienceImprovement (extended : Bool) (structuralDeficit : Int) : Int :=
  if structuralDeficit > resilienceTarget then
    min (resilienceStep extended) (structuralDeficit - resilienceTarget)
  else 0

/-- The improvement is never negative and never exceeds the step. -/
theorem resilienceImprovement_bounds (e : Bool) (d : Int) :
    0 ≤ resilienceImprovement e d ∧ resilienceImprovement e d ≤ resilienceStep e := by
  unfold resilienceImprovement resilienceTarget deficitRef resilienceStep
  cases e <;> simp <;> split <;> omega

/-- Once the margin is reached nothing more is required. -/
theorem resilienceImprovement_reached (e : Bool) {d : Int} (h : d ≤ 150) :
    resilienceImprovement e d = 0 := by
  unfold resilienceImprovement resilienceTarget deficitRef
  split <;> omega

/-- The extension lowers the annual effort. -/
theorem extension_lowers_step : resilienceStep true < resilienceStep false := by decide

/-! ### Chapter IV: plan cycle and time limits -/

/-- Art. 9(1): prior guidance by 15 January of the year of submission. -/
def priorGuidanceDeadline (submissionYear : Nat) : Date := ⟨submissionYear, 1, 15⟩

/-- Art. 11(1): plan submitted by 30 April of the last year of the plan in force (extendable by
agreement by a reasonable period, not modelled). -/
def planSubmissionDeadline (lastYearOfPlanInForce : Nat) : Date := ⟨lastYearOfPlanInForce, 4, 30⟩

/-- Art. 36(1)(a): for the first plans, prior guidance by 21 June 2024 and plans by
20 September 2024. -/
def firstGuidanceDeadline : Date := ⟨2024, 6, 21⟩
/-- Art. 36(1)(a). -/
def firstPlanDeadline : Date := ⟨2024, 9, 20⟩

/-- Art. 16(1): Commission assessment within six weeks of submission, extendable by agreement
as a rule by up to two weeks. -/
def assessmentDeadline (submission : Date) (agreedExtensionWeeks : Nat) : Date :=
  submission.addDays (7 * (6 + min agreedExtensionWeeks 2))

/-- Art. 17(1): Council recommendation as a rule within six weeks of the Commission
recommendation. -/
def councilEndorsementDeadline (commissionRecommendation : Date) : Date :=
  commissionRecommendation.addDays 42

/-- Art. 19(a): a revised plan is due within one month of the Art. 18 recommendation; the
Member State and the Commission may extend that by, as a rule, up to one month. -/
def revisedPlanDeadline (art18Recommendation : Date) (extended : Bool) : Date :=
  art18Recommendation.addMonths (if extended then 2 else 1)

/-- Art. 15(1): a revision for objective circumstances must be requested no later than twelve
months before the end of the current plan (`planEnd` is its last day). -/
def revisionRequestInTime (planEnd request : Date) : Bool :=
  decide (request.addMonths 12 ≤ planEnd)

/-- Art. 21(1): annual progress report by 30 April of each year. -/
def progressReportDeadline (year : Nat) : Date := ⟨year, 4, 30⟩

/-- Art. 11(2), Art. 15(3): independent fiscal institutions must issue opinions on the
macroeconomic forecast from 1 May 2032 (subject to sufficient capacity). -/
def ifiOpinionsMandatory (d : Date) : Bool := decide (Date.mk 2032 5 1 ≤ d)

/-- Art. 19: grounds on which the Council recommends that the reference trajectory become the
net expenditure path. -/
inductive NonCompliance where
  /-- (a) no revised plan within one month (plus agreed extension) of the Art. 18
  recommendation. -/
  | noRevisedPlan
  /-- (b) the revised plan still does not comply with Art. 16(2), (3) and (5). -/
  | revisedPlanNonCompliant
  /-- (c) no first plan, or no new plan in the last year of the ongoing plan. -/
  | noPlan
  deriving DecidableEq, Repr

/-- Art. 19: in each case, as a rule, the Commission reference trajectory becomes the path;
it requires that a reference trajectory exists (Art. 5). -/
def referenceTrajectoryImposed (debt deficit : Int) (_ : NonCompliance) : Bool :=
  needsReferenceTrajectory debt deficit

/-- Art. 32(1): no plan and no progress report under a macroeconomic adjustment programme
(Art. 7 of Regulation 472/2013). -/
def mustSubmitPlan (underAdjustmentProgramme : Bool) : Bool := !underAdjustmentProgramme

/-! ### Art. 22: control account -/

/-- One year of the control account: the observed net expenditure minus the path as set by the
Council (in basis points of GDP; positive: debit, negative: credit, Art. 22(3) and (4)) and
whether a recommendation under Art. 25 or 26 covers that year. -/
structure AccountYear where
  deviation : Int
  escapeClause : Bool
  deriving DecidableEq, Repr

/-- Art. 22(7): no deviation is recorded while an escape clause recommendation applies. -/
def AccountYear.recorded (y : AccountYear) : Int := if y.escapeClause then 0 else y.deviation

/-- Art. 22(5): the cumulated balance is the sum of the yearly debits and credits. The account
is reset when a new plan is endorsed (Art. 22(2)): pass only the years of the current plan. -/
def controlBalance (years : List AccountYear) : Int := (years.map AccountYear.recorded).sum

/-- Years covered by an escape clause leave the account unchanged. -/
theorem controlBalance_escape (ys : List AccountYear) (y : AccountYear) (h : y.escapeClause = true) :
    controlBalance (ys ++ [y]) = controlBalance ys := by
  simp [controlBalance, AccountYear.recorded, h]

/-- Art. 26 as activated for defence in 2025: the deviation allowed in `year` is the increase
in defence expenditure (in basis points of GDP) capped at 1.5 % of GDP, for 2025 to 2028 only. -/
def defenceDeviationAllowed (year : Nat) (defenceIncrease : Int) : Int :=
  if 2025 ≤ year ∧ year ≤ 2028 then max 0 (min defenceIncrease 150) else 0

/-- The defence flexibility never exceeds 1.5 % of GDP. -/
theorem defenceDeviation_le (y : Nat) (i : Int) : defenceDeviationAllowed y i ≤ 150 := by
  unfold defenceDeviationAllowed; split <;> omega

/-- No defence flexibility after 2028. -/
theorem defenceDeviation_after (y : Nat) (i : Int) (h : 2028 < y) :
    defenceDeviationAllowed y i = 0 := by
  unfold defenceDeviationAllowed; split <;> omega

/-! ### Arts. 25 and 26: escape clauses -/

/-- Arts. 25(1) and 26(1): the Council adopts its recommendation as a rule within four weeks of
the Commission recommendation. -/
def escapeClauseDecisionDeadline (commissionRecommendation : Date) : Date :=
  commissionRecommendation.addDays 28

/-- Arts. 25(1), 25(3) and 26(2): the general escape clause runs for one year; each extension
(general or national) is for up to one year more. `requested` is cut to one year. -/
def extensionYears (requested : Nat) : Nat := min requested 1

theorem extensionYears_le (r : Nat) : extensionYears r ≤ 1 := by unfold extensionYears; omega

/-- Art. 35(1): report on the application by 31 December 2030 and every five years thereafter
(`k = 0` is the 2030 report). Art. 36(2): preliminary findings by 31 December 2028. -/
def reviewDeadline (k : Nat) : Date := ⟨2030 + 5 * k, 12, 31⟩
/-- Art. 36(2). -/
def preliminaryFindingsDeadline : Date := ⟨2028, 12, 31⟩

/-! ## Regulation 1467/97: the excessive deficit procedure -/

/-- The criterion on which the procedure is opened. -/
inductive Criterion where
  | deficit
  | debt
  deriving DecidableEq, Repr

/-- Art. 2(1): an excess over 3 % is exceptional if it results from a severe economic downturn
established under Art. 25 of 2024/1263 or exceptional circumstances under Art. 26; temporary if
the Commission forecasts the deficit below 3 % after they end. -/
def exceptionalAndTemporary (severeDownturn exceptionalCircumstances : Bool)
    (forecastAfterEnd : Int) : Bool :=
  (severeDownturn || exceptionalCircumstances) && decide (forecastAfterEnd ≤ 300)

/-- Art. 2(2), second subparagraph: the Commission prepares an Art. 126(3) report on the debt
criterion where debt exceeds 60 %, the budget is not close to balance or in surplus, and the
control account deviation exceeds 0.3 % of GDP in the year or 0.6 % cumulatively. -/
def debtReportTrigger (debt : Int) (closeToBalance : Bool) (annualDeviation cumulative : Int) :
    Bool :=
  decide (debt > 6000) && !closeToBalance && (decide (annualDeviation > 30) || decide (cumulative > 60))

/-- No debt-based report below the debt reference value, whatever the deviations. -/
theorem debtReportTrigger_low (d : Int) (c : Bool) (a k : Int) (h : d ≤ 6000) :
    debtReportTrigger d c a k = false := by
  simp [debtReportTrigger]; omega

/-- A larger deviation never removes the trigger. -/
theorem debtReportTrigger_mono (d : Int) (c : Bool) {a a' k k' : Int} (ha : a ≤ a') (hk : k ≤ k')
    (h : debtReportTrigger d c a k = true) : debtReportTrigger d c a' k' = true := by
  simp only [debtReportTrigger, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq,
    Bool.not_eq_true'] at *
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  exact ⟨⟨h1, h2⟩, by omega⟩

/-- Art. 2(2), first subparagraph: debt above 60 % is sufficiently diminishing if the Member State
respects its net expenditure path. -/
def debtSufficientlyDiminishing (debt : Int) (respectsPath : Bool) : Bool :=
  decide (debt ≤ 6000) || respectsPath

/-- Art. 2(4), second subparagraph: on the deficit criterion with debt above 60 %, the relevant
factors count only if the deficit stays close to 3 % and the excess is temporary (the double
condition); on the debt criterion they always count (third subparagraph). -/
def relevantFactorsConsidered (c : Criterion) (debt : Int) (closeToReference temporary : Bool) :
    Bool :=
  match c with
  | .debt => true
  | .deficit => decide (debt ≤ 6000) || (closeToReference && temporary)

/-- Art. 3(1): the Economic and Financial Committee gives its opinion within two weeks of the
Commission report. -/
def efcOpinionDeadline (report : Date) : Date := report.addDays 14

/-- The reporting dates of Art. 3(2) and (3) of Regulation 479/2009: 1 April and 1 October. -/
def reportingDate (year : Nat) (spring : Bool) : Date :=
  if spring then ⟨year, 4, 1⟩ else ⟨year, 10, 1⟩

/-- Art. 3(3): Council decision on the existence of an excessive deficit as a rule within four
months of the reporting date. -/
def existenceDecisionDeadline (reporting : Date) : Date := reporting.addMonths 4

/-- Art. 3(4): the deadline for effective action is at most six months, and may be three where
the situation is serious. -/
def effectiveActionDeadlineValid (months : Nat) : Bool := decide (months ≤ 6)

/-- Art. 3(4): standard and serious-case deadlines. -/
def effectiveActionMonths (serious : Bool) : Nat := if serious then 3 else 6

theorem effectiveActionMonths_valid (s : Bool) :
    effectiveActionDeadlineValid (effectiveActionMonths s) = true := by
  cases s <;> decide

/-- Art. 3(4), third subparagraph: deficit-based procedure: in years when the deficit is expected
above 3 %, a minimum annual structural adjustment of 0.5 % of GDP as a benchmark. Recital 23 of
2024/1264 lets the Commission, for 2025 to 2027 and the first plans only, take into account the
increase in interest payments: modelled as an allowance subtracted from the benchmark in those
years only (an assumption on how the adjustment is made). -/
def minStructuralAdjustment (c : Criterion) (year : Nat) (expectedDeficit : Int)
    (interestAllowance : Int) : Int :=
  match c with
  | .debt => 0
  | .deficit =>
    if expectedDeficit > 300 then
      if 2025 ≤ year ∧ year ≤ 2027 then max 0 (50 - max 0 interestAllowance) else 50
    else 0

/-- From 2028 the benchmark is 0.5 % of GDP whenever the deficit is expected above 3 %. -/
theorem minStructuralAdjustment_2028 (y : Nat) (hy : 2028 ≤ y) (d a : Int) (hd : d > 300) :
    minStructuralAdjustment .deficit y d a = 50 := by
  simp [minStructuralAdjustment]; split <;> omega

/-- The benchmark never exceeds 0.5 % of GDP. -/
theorem minStructuralAdjustment_le (c : Criterion) (y : Nat) (d a : Int) :
    minStructuralAdjustment c y d a ≤ 50 := by
  cases c <;> simp [minStructuralAdjustment] <;> split <;> (try split) <;> omega

/-- Art. 3(4), fourth subparagraph: debt-based procedure: the corrective path (maximum net
expenditure growth by year, in basis points) is at least as demanding as the Art. 17 path, year
by year. -/
def correctivePathAsDemanding : List Int → List Int → Bool
  | c :: cs, p :: ps => decide (c ≤ p) && correctivePathAsDemanding cs ps
  | [], _ => true
  | _ :: _, [] => false

/-- Arts. 3(6) and 5(2): a revised recommendation or notice extends the correction deadline by
one year as a rule. -/
def revisedCorrectionYear (correctionYear : Nat) : Nat := correctionYear + 1

/-- Art. 5(1): notice under Art. 126(9) within two months of the Art. 126(8) decision. -/
def noticeDeadline (noEffectiveActionDecision : Date) : Date :=
  noEffectiveActionDecision.addMonths 2

/-- Art. 6(2): sanctions under Art. 126(11) no later than four months after the notice. -/
def sanctionsDeadline (notice : Date) : Date := notice.addMonths 4

/-- Art. 7 with Art. 9(2): sanctions as a rule within 16 months of the reporting date; days in
abeyance are not counted. -/
def sixteenMonthDeadline (reporting : Date) (abeyanceDays : Nat) : Date :=
  (reporting.addMonths 16).addDays abeyanceDays

/-- Art. 8(1) and (2): decisions to intensify sanctions or to abrogate, no later than two months
after the reporting dates. -/
def intensifyOrAbrogateDeadline (reporting : Date) : Date := reporting.addMonths 2

/-- Art. 8(3): abrogation only if the deficit is below 3 % and forecast to remain so in the
current and following year, and, for a debt-based procedure, the corrective path was respected.
"Below" is read as "not above" the reference value (Art. 126(2)(a) TFEU uses "exceeds"). -/
def mayAbrogate (c : Criterion) (deficit forecastCurrent forecastNext : Int)
    (respectedCorrectivePath : Bool) : Bool :=
  decide (deficit ≤ 300) && decide (forecastCurrent ≤ 300) && decide (forecastNext ≤ 300) &&
    (c == .deficit || respectedCorrectivePath)

/-- No abrogation while the deficit exceeds 3 %. -/
theorem no_abrogation_above (c : Criterion) (d f g : Int) (r : Bool) (h : d > 300) :
    mayAbrogate c d f g r = false := by
  simp [mayAbrogate]; omega

/-- Art. 9(1): abeyance while the Member State complies with the recommendation or notice. -/
def inAbeyance (compliesWithRecommendation compliesWithNotice : Bool) : Bool :=
  compliesWithRecommendation || compliesWithNotice

/-- Art. 12(1): the fine is up to 0.05 % of the latest estimate of the previous year's GDP for
each six-month period. -/
def maxFinePerHalfYear (gdpPreviousYear : Nat) : Nat := gdpPreviousYear * 5 / 10000

/-- Art. 12(1): cumulative maximum after `n` six-month periods without effective action. -/
def maxCumulativeFine (gdpPreviousYear n : Nat) : Nat := n * maxFinePerHalfYear gdpPreviousYear

/-- The six-monthly fine never exceeds 0.05 % of GDP. -/
theorem maxFine_le (g : Nat) : maxFinePerHalfYear g * 10000 ≤ g * 5 := by
  unfold maxFinePerHalfYear; exact Nat.div_mul_le_self _ _

/-- Over a full year (two periods), at most 0.1 % of GDP. -/
theorem maxFine_year (g : Nat) : maxCumulativeFine g 2 * 10000 ≤ g * 10 := by
  have h := Nat.mul_le_mul_left 2 (maxFine_le g)
  simp only [maxCumulativeFine, Nat.mul_assoc] at h ⊢
  omega

/-- Art. 15: fines paid are not reimbursed when the procedure is abrogated; Art. 16: they are
general revenue of the Union budget. -/
def reimbursedOnAbrogation (_paid : Nat) : Nat := 0

/-- Art. 17a(1): report on the application by 31 December 2030 and every five years thereafter. -/
def edpReviewDeadline (k : Nat) : Date := ⟨2030 + 5 * k, 12, 31⟩

/-- Art. 17b: Member States under a recommendation or notice on 30 April 2024 that took effective
action get a revised recommendation or notice together with their first net expenditure path. -/
def transitionalRevision (underProcedureOn30April2024 effectiveAction : Bool) : Bool :=
  underProcedureOn30April2024 && effectiveAction

/-! ## Regulation 1176/2011: macroeconomic imbalance procedure -/

/-- Art. 4: the headline scoreboard indicators. The Regulation leaves the list and the
thresholds to the Commission (Art. 4(6) and (7)); this is the current scoreboard of 13 headline
indicators published by the Commission (economy-finance.ec.europa.eu, scoreboard page,
consulted 10 December 2026). -/
inductive Indicator where
  /-- Current account balance, % of GDP, 3-year backward moving average. -/
  | currentAccount
  /-- Net international investment position, % of GDP. -/
  | niip
  /-- Real effective exchange rate, 3-year % change. -/
  | reer
  /-- Export performance against advanced economies, 3-year % change. -/
  | exportPerformance
  /-- Nominal unit labour cost per hour worked, 3-year % change. -/
  | nominalUlc
  /-- General government debt, % of GDP. -/
  | governmentDebt
  /-- Household consolidated debt, % of GDP. -/
  | householdDebt
  /-- Non-financial corporations consolidated debt, % of GDP. -/
  | nfcDebt
  /-- Household credit flow, % of previous-year debt stock. -/
  | householdCreditFlow
  /-- NFC credit flow (excluding FDI), % of previous-year debt stock. -/
  | nfcCreditFlow
  /-- Nominal house prices, 1-year % change. -/
  | housePrices
  /-- Unemployment rate (15 to 74). -/
  | unemployment
  /-- Labour force participation rate, 3-year change in percentage points. -/
  | participation
  deriving DecidableEq, Repr

/-- All headline indicators. -/
def Indicator.all : List Indicator :=
  [.currentAccount, .niip, .reer, .exportPerformance, .nominalUlc, .governmentDebt,
   .householdDebt, .nfcDebt, .householdCreditFlow, .nfcCreditFlow, .housePrices, .unemployment,
   .participation]

theorem Indicator.all_length : Indicator.all.length = 13 := rfl

/-- Art. 4(4), third subparagraph: lower and upper alert thresholds (tenths of a percent;
`none`: no threshold on that side), differentiated for the euro area where justified (REER and
unit labour costs). -/
def thresholds (euroArea : Bool) : Indicator → Option Int × Option Int
  | .currentAccount => (some (-40), some 60)
  | .niip => (some (-350), none)
  | .reer => if euroArea then (some (-30), some 30) else (some (-100), some 100)
  | .exportPerformance => (some (-30), none)
  | .nominalUlc => (none, some (if euroArea then 90 else 120))
  | .governmentDebt => (none, some 600)
  | .householdDebt => (none, some 550)
  | .nfcDebt => (none, some 850)
  | .householdCreditFlow => (none, some 140)
  | .nfcCreditFlow => (none, some 130)
  | .housePrices => (none, some 90)
  | .unemployment => (none, some 100)
  | .participation => (some (-2), none)

/-- An indicator value crosses its alert threshold (strictly beyond it). -/
def crosses (euroArea : Bool) (i : Indicator) (v : Int) : Bool :=
  let (lo, hi) := thresholds euroArea i
  (match lo with | some l => decide (v < l) | none => false) ||
  (match hi with | some h => decide (v > h) | none => false)

/-- Number of headline indicators beyond their thresholds. -/
def crossings (euroArea : Bool) (values : Indicator → Int) : Nat :=
  (Indicator.all.filter (fun i => crosses euroArea i (values i))).length

/-- Non-euro area thresholds for unit labour costs are looser: a value crossing the
non-euro threshold also crosses the euro-area one. -/
theorem ulc_euro_stricter (v : Int) (h : crosses false .nominalUlc v = true) :
    crosses true .nominalUlc v = true := by
  simp [crosses, thresholds] at *; omega

/-- Art. 3(2) and Art. 5(1): conclusions are not drawn from a mechanical reading of the
scoreboard. The selection for an in-depth review is the Commission's judgment in the alert
mechanism report, or an unexpected significant development; the crossing count is only an
input that does not force or exclude a review. -/
def inDepthReview (identifiedInAlertReport unexpectedDevelopments : Bool) : Bool :=
  identifiedInAlertReport || unexpectedDevelopments

/-- Outcome of an in-depth review (Art. 5(2)). -/
inductive Finding where
  | noImbalances
  | imbalances
  | excessiveImbalances
  deriving DecidableEq, Repr

/-- Arts. 6 and 7: the follow-up: none, preventive recommendations under Art. 121(2) TFEU, or
the opening of the excessive imbalance procedure under Art. 121(4) TFEU (Council discretion:
"may"). -/
inductive FollowUp where
  | none
  | preventiveRecommendation
  | excessiveImbalanceProcedure
  deriving DecidableEq, Repr

/-- The follow-up available for a finding. -/
def availableFollowUp : Finding → FollowUp
  | .noImbalances => .none
  | .imbalances => .preventiveRecommendation
  | .excessiveImbalances => .excessiveImbalanceProcedure

/-- Stages of the excessive imbalance procedure (Arts. 7 to 11). -/
inductive EipStage where
  /-- Art. 7(2): opened, corrective action plan awaited. -/
  | opened
  /-- Art. 8(1): plan submitted, Council assessment pending. -/
  | planSubmitted
  /-- Art. 8(2): plan endorsed, implementation monitored. -/
  | endorsed
  /-- Art. 10(5): corrective action taken, procedure in abeyance. -/
  | abeyance
  /-- Art. 10(4): non-compliance established, new deadlines. -/
  | nonCompliance
  /-- Art. 11: recommendations abrogated, procedure closed. -/
  | closed
  deriving DecidableEq, Repr

/-- Events of the procedure. -/
inductive EipEvent where
  | submitPlan
  | planSufficient
  | planInsufficient
  | actionTaken
  | actionNotTaken
  | noLongerExcessive
  deriving DecidableEq, Repr

/-- Transitions: Art. 8(1) submission; Art. 8(2) endorsement; Art. 8(3) insufficient plan, a new
plan is required; Art. 10(4) and (5) assessment; Art. 11 closing, possible from any open stage
once the imbalances are no longer excessive. `none`: event not possible in that stage. -/
def step : EipStage → EipEvent → Option EipStage
  | .opened, .submitPlan => some .planSubmitted
  | .nonCompliance, .submitPlan => some .planSubmitted
  | .planSubmitted, .planSufficient => some .endorsed
  | .planSubmitted, .planInsufficient => some .opened
  | .endorsed, .actionTaken => some .abeyance
  | .endorsed, .actionNotTaken => some .nonCompliance
  | .abeyance, .actionTaken => some .abeyance
  | .abeyance, .actionNotTaken => some .nonCompliance
  | .nonCompliance, .actionTaken => some .abeyance
  | .closed, _ => none
  | _, .noLongerExcessive => some .closed
  | _, _ => none

/-- A closed procedure stays closed. -/
theorem closed_final (e : EipEvent) : step .closed e = none := by cases e <;> rfl

/-- Only a submitted plan can be endorsed. -/
theorem endorsed_only_after_plan (s : EipStage) (e : EipEvent) (h : step s e = some .endorsed) :
    s = .planSubmitted := by
  cases s <;> cases e <;> simp [step] at h ⊢

/-- Art. 8(2): Council assessment of the corrective action plan within two months; Art. 8(3):
a new plan within two months as a rule; Art. 31(4) of 2024/1263: the same two months where the
revised fiscal-structural plan serves as corrective action plan. -/
def capAssessmentDeadline (submission : Date) : Date := submission.addMonths 2

/-- Art. 8(3). -/
def newCapDeadline (recommendation : Date) : Date := recommendation.addMonths 2

/-- Art. 10(4), second subparagraph: reverse qualified majority: the Commission recommendation
on non-compliance is deemed adopted unless the Council rejects it by qualified majority within
10 days of its adoption by the Commission (Art. 12: without the vote of the Member State
concerned). -/
def nonComplianceDeemedAdopted (commissionAdoption : Date) (rejection : Option Date) : Bool :=
  match rejection with
  | none => true
  | some r => !decide (r ≤ commissionAdoption.addDays 10)

/-- Art. 31(2) and (3) of 2024/1263: when the procedure is opened, the Member State submits a
revised fiscal-structural plan, which serves as the corrective action plan. -/
def revisedPlanIsCap (eipOpened : Bool) : Bool := eipOpened

/-- Art. 16(1): review by 14 December 2014 and every five years thereafter (`k = 0`: 2014). -/
def mipReviewDeadline (k : Nat) : Date := ⟨2014 + 5 * k, 12, 14⟩

/-- Art. 17: entry into force on 13 December 2011. -/
def mipEntryIntoForce : Date := ⟨2011, 12, 13⟩

/-! ### Art. 18 of 31997R1467: entry into force -/

/-- Art. 18 of 31997R1467: entry into force on 1 January 1999, that is 1 January 1999. -/
def art18EntryIntoForce : EuLaw.Time.Date := ⟨1999, 1, 1⟩

end EuLaw.Economy.FiscalRules
