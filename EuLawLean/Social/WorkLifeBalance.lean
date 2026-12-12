import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Work-life balance for parents and carers: Directive (EU) 2019/1158

## Legal status at 11 December 2026

Directive (EU) 2019/1158 of the European Parliament and of the Council of 20 June 2019 on
work-life balance for parents and carers and repealing Council Directive 2010/18/EU, OJ L 188,
12.7.2019, p. 79, ELI <http://data.europa.eu/eli/dir/2019/1158/oj>, CELEX 32019L1158. Text
retrieved from CELLAR on 11 December 2026. CELLAR lists one consolidated version,
02019L1158-20190712, dated the day of publication, but serves no text for it (HTTP 404, twice);
the model therefore uses the Official Journal text 32019L1158. No separate search for amending
acts was run; the only consolidated version listed is dated the day of publication.

The Directive repealed Directive 2010/18/EU (parental leave framework agreement) with effect
from 2 August 2022 (Art. 19(1)).

## Content modelled

* Art. 2 (scope: workers with an employment contract or relationship) and Art. 3(1)(c) to (e)
  (carer, relative) and Art. 3(2) (working days on the full-time pattern, pro rata entitlement
  for part-time workers).
* Art. 4: paternity leave of 10 working days on the occasion of the birth; no work or service
  qualification (Art. 4(2)); no marital or family status condition (Art. 4(3)).
* Art. 5: parental leave of four months before a specified age of the child (Art. 5(1)), two
  months not transferable (Art. 5(2)), reasonable notice with the intended start and end
  (Art. 5(3)), qualifying period of at most one year counting successive fixed-term contracts
  with the same employer (Art. 5(4)), postponement with written reasons (Art. 5(5)), flexible
  ways, with written reasons for a refusal and the duty to offer them before postponing
  (Art. 5(6) and (7)).
* Art. 6: carers' leave of five working days per year, or per another reference period, per
  person or per case (Art. 6(2)).
* Art. 7: time off on grounds of force majeure, possibly limited per year or per case.
* Art. 8: payment for the paternity leave at least at the sick-pay level, subject to a ceiling,
  with at most six months of previous employment (Art. 8(2)); payment for the two
  non-transferable months of parental leave (Art. 8(1) and (3)).
* Art. 9: right to request flexible working arrangements for parents of children up to a
  specified age of at least eight and for carers, qualifying period of at most six months,
  answer with reasons, return to the original pattern.
* Arts. 10 to 12: maintenance of rights, return to the job, non-discrimination, ban on
  dismissal, written reasons, shift of the burden of proof and its exceptions. Each provision
  covers a different set of rights; the sets are encoded and the gaps proved.
* Art. 16(1): more favourable provisions allowed (improving a compliant regime keeps it
  compliant); Art. 16(2): the reference date 1 August 2019.
* Art. 18(1) report data due 2 August 2027; Art. 19 repeal and deduction of leave taken under
  Directive 2010/18/EU; Art. 20(1) and (2) transposition by 2 August 2022, and by 2 August 2024
  for the pay of the last two weeks of parental leave; Art. 20(7) the alternative system of at
  least 65 % of the net wage for at least six months of parental leave per parent; Art. 21
  entry into force.

Not modelled: Art. 5(8) and Art. 18(2) (assessments and studies), Art. 13 (penalties), Art. 14
(adverse treatment after a complaint), Art. 15 (equality bodies), Art. 17 (dissemination),
Art. 20(3) to (5) and (8) (reference, communication, social partners), Art. 22 (addressees).

## Assumptions

* Durations are in the units of the text: working days for Arts. 4 and 6, months for Art. 5,
  qualifying periods in months. A calendar month spans at least four weeks, so a payment that
  stops `w` weeks before the end of the paid months loses at most `⌈w / 4⌉` whole paid months
  (`PaidLeave.fullMonths`).
* "Comply by" a date in Art. 20 is read as: the national rules must apply on that date.
* Art. 5(1): "a specified age, up to the age of eight". Given Art. 16(1), a Member State may set
  a higher age; a lower age is allowed if it lets each parent use the leave effectively, which
  is an evaluation (`Evaluations.ageEffective`). So, unlike Art. 9(1), no numerical floor is
  imposed (theorem `parentalAge_no_floor`).
* A child is "up to" or "before reaching" an age when its age in completed years is below it.
* Art. 6(2): when carers' leave is allocated per other reference period, per person or per
  case, the five working days are read as the minimum per allocation unit.
* Art. 7: a limit on time off for force majeure must leave a positive amount.
* Art. 8(2): payment levels are replacement rates in basis points of the earnings that sick pay
  replaces; the national ceiling is allowed and not constrained. The Art. 20(7) system is a
  replacement rate of at least 6 500 basis points of the net wage for at least six months of
  parental leave per parent. Art. 20(7) lets such a system apply "rather than" the payment of
  Art. 8(2); this is read as displacing the whole of Art. 8(2), so both the sick-pay level and
  the six-month cap on previous employment.
* Art. 8(3) sets no minimum level for parental pay; "set in such a way as to facilitate the
  take-up" is an evaluation (`Evaluations.parentalPayFacilitates`).
* Reasonableness (notice, postponement, limitation of flexible arrangements, answers within a
  reasonable period) and Art. 16(2) non-regression are evaluations entered as Booleans.
* Arts. 5(4) and 9(4): the contracts given for a worker are the successive contracts; those
  with the same employer are summed.
* Art. 3(2) pro rata: entitlement in days, rounded down. A Member State may round up (Art. 16(1)).
* Art. 12: in proceedings where the burden does not shift, whether the dismissal was on the
  prohibited ground is a finding entered as a Boolean. The ban on preparations for dismissal
  (Art. 12(1)) is covered by the same findings; no case law is modelled.
* Art. 20(6) (counting national family-related leave above the minimum) is reflected only in
  the reading that the regime parameters describe all leave available nationally.
-/

namespace EuLaw.Social.WorkLifeBalance

open EuLaw.Time

/-! ## Dates (Arts. 16(2), 18 to 21) -/

/-- Publication in the Official Journal (OJ L 188, 12.7.2019). -/
def published : Date := ⟨2019, 7, 12⟩

/-- Art. 21: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 21: the Directive entered into force on 1 August 2019. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2019, 8, 1⟩ := by decide

/-- Art. 16(2): the reference date for the non-regression clause. -/
def nonRegressionDate : Date := ⟨2019, 8, 1⟩

/-- Art. 16(2) refers to the rules in force on the day the Directive entered into force. -/
theorem nonRegressionDate_eq_entryIntoForce : nonRegressionDate = entryIntoForce := by decide

/-- Art. 20(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2022, 8, 2⟩

/-- Art. 20(2): deadline for the payment of the last two weeks of parental leave (Art. 8(3)). -/
def lastTwoWeeksPayDeadline : Date := ⟨2024, 8, 2⟩

/-- Art. 19(1): Directive 2010/18/EU is repealed with effect from 2 August 2022. -/
def repealOf2010_18 : Date := ⟨2022, 8, 2⟩

/-- Art. 18(1): Member States communicate implementation data by 2 August 2027. -/
def reportDataDeadline : Date := ⟨2027, 8, 2⟩

/-- The repeal of Directive 2010/18/EU coincides with the transposition deadline (Arts. 19(1)
    and 20(1)), so there is no gap between the two regimes. -/
theorem repeal_eq_transposition : repealOf2010_18 = transpositionDeadline := rfl

/-- Dates in order: entry into force, transposition, pay of the last two weeks, report. -/
theorem dates_ordered :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < lastTwoWeeksPayDeadline ∧
      lastTwoWeeksPayDeadline < reportDataDeadline := by decide

/-- Which Directive governs parental leave at a date: 2010/18/EU before 2 August 2022, this
    Directive from then on (Arts. 19(1) and 20(1)). -/
inductive Governing where
  | dir2010_18
  | dir2019_1158
  deriving DecidableEq, Repr

/-- Arts. 19(1) and 20(1). -/
def governing (d : Date) : Governing :=
  if transpositionDeadline ≤ d then .dir2019_1158 else .dir2010_18

/-! ## Scope and definitions (Arts. 2 and 3) -/

/-- Art. 2: the Directive applies to workers with an employment contract or employment
    relationship as defined by national law, collective agreements or practice. -/
def inScope (hasEmploymentRelationship : Bool) : Bool := hasEmploymentRelationship

/-- Art. 3(1)(e): relatives. A civil partner counts only where national law recognises such
    partnerships. -/
inductive Relation where
  | son
  | daughter
  | mother
  | father
  | spouse
  | civilPartner
  | other
  deriving DecidableEq, Repr

/-- Art. 3(1)(e). -/
def Relation.isRelative (civilPartnershipRecognised : Bool) : Relation → Bool
  | .civilPartner => civilPartnershipRecognised
  | .other => false
  | _ => true

/-- The person cared for, for Art. 3(1)(c) and (d). -/
structure CaredPerson where
  relation : Relation
  sameHousehold : Bool
  /-- In need of significant care or support for a serious medical reason, as defined by the
      Member State. -/
  significantNeed : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1)(d): a carer provides personal care or support to a relative, or to a person
    living in the same household, who needs significant care or support for a serious medical
    reason. -/
def isCarer (civilPartnershipRecognised : Bool) (p : CaredPerson) : Bool :=
  (p.relation.isRelative civilPartnershipRecognised || p.sameHousehold) && p.significantNeed

/-- Art. 3(2): pro rata entitlement in working days for a part-time worker (rounded down). -/
def proRataDays (fullDays fullHours hours : Nat) : Nat :=
  if fullHours = 0 then fullDays else fullDays * min hours fullHours / fullHours

/-- A full-time worker keeps the full entitlement (Art. 3(2)). -/
theorem proRataDays_fullTime (d h : Nat) : proRataDays d h h = d := by
  unfold proRataDays
  by_cases hh : h = 0
  · simp [hh]
  · simp only [hh, ite_false, Nat.min_self]
    exact Nat.mul_div_cancel d (Nat.pos_of_ne_zero hh)

/-! ## National regime -/

/-- Assessments that the text leaves to evaluation (all `true` in a compliant regime). -/
structure Evaluations where
  /-- Art. 5(1): the specified age lets each parent use parental leave effectively. -/
  ageEffective : Bool := true
  /-- Art. 5(3): the period of notice is reasonable, and the request states start and end. -/
  noticeReasonable : Bool := true
  /-- Art. 5(5): postponement only for a reasonable period, after consultation, on grounds of
      serious disruption, with written reasons. -/
  postponementReasonable : Bool := true
  /-- Art. 5(6) and (7): right to request flexible ways, written reasons for a refusal,
      flexible ways offered before any postponement of full-time leave. -/
  flexibleParentalLeave : Bool := true
  /-- Art. 8(3): the parental pay facilitates take-up by both parents. -/
  parentalPayFacilitates : Bool := true
  /-- Art. 9(1) to (3): reasonable limitation of the duration, answers with reasons within a
      reasonable period, right to return to the original working pattern. -/
  flexibleArrangementsHandled : Bool := true
  /-- Art. 16(2): no reduction of the general level of protection. -/
  noRegression : Bool := true
  deriving DecidableEq, Repr

/-- All evaluations are positive. -/
def Evaluations.allOk (e : Evaluations) : Prop :=
  e.ageEffective = true ∧ e.noticeReasonable = true ∧ e.postponementReasonable = true ∧
    e.flexibleParentalLeave = true ∧ e.parentalPayFacilitates = true ∧
    e.flexibleArrangementsHandled = true ∧ e.noRegression = true

instance (e : Evaluations) : Decidable e.allOk := by unfold Evaluations.allOk; infer_instance

/-- Art. 6(2): basis of allocation of carers' leave. -/
inductive CarersBasis where
  | perYear
  | otherPeriod
  | perPerson
  | perCase
  deriving DecidableEq, Repr

/-- Payment of the non-transferable parental leave (Art. 8(1) and (3)): the number of months
    that carry a payment, and how many weeks before the end of those months the payment stops. -/
structure PaidLeave where
  months : Nat
  shortWeeks : Nat := 0
  deriving DecidableEq, Repr

/-- Whole months paid throughout: each started block of four unpaid weeks may cost one month
    (a calendar month has at least four weeks). -/
def PaidLeave.fullMonths (p : PaidLeave) : Nat := p.months - (p.shortWeeks + 3) / 4

/-- The parameters of a national transposition. -/
structure Regime where
  /-- Art. 4(1): paternity leave in working days. -/
  paternityDays : Nat
  /-- Art. 4(2): work or service qualification for the right to paternity leave, in months. -/
  paternityServiceMonths : Nat := 0
  /-- Art. 4(3): whether the right depends on marital or family status. -/
  paternityMaritalCondition : Bool := false
  /-- Art. 8(2): paternity pay replacement rate in basis points. -/
  paternityPayBp : Nat
  /-- Art. 8(2): national sick pay replacement rate in basis points. -/
  sickPayBp : Nat
  /-- Art. 8(2): national ceiling on the paternity pay, in cents per day (allowed). -/
  paternityPayCeiling : Option Nat := none
  /-- Art. 8(2): months of previous employment required for the paternity pay. -/
  paternityPayPriorMonths : Nat := 0
  /-- Art. 5(1): parental leave in months per worker. -/
  parentalMonths : Nat
  /-- Art. 5(1): age (years) before which parental leave is to be taken. -/
  parentalAgeLimit : Nat
  /-- Art. 5(2): months that cannot be transferred. -/
  nonTransferableMonths : Nat
  /-- Art. 5(4): qualifying period for parental leave, in months. -/
  parentalServiceMonths : Nat := 0
  /-- Art. 8(1) and (3): paid non-transferable leave. -/
  paid : PaidLeave
  /-- Art. 20(7): parental pay replacement rate in basis points of the net wage. -/
  parentalPayBp : Nat := 0
  /-- Art. 20(7): months of parental leave per parent paid at `parentalPayBp`. -/
  parentalPaidMonthsPerParent : Nat := 0
  /-- Art. 6: carers' leave in working days per allocation unit. -/
  carersDays : Nat
  carersBasis : CarersBasis := .perYear
  /-- Art. 7: time off for force majeure exists. -/
  forceMajeure : Bool := true
  /-- Art. 7: limit in days per year or per case (`none`: unlimited). -/
  forceMajeureLimit : Option Nat := none
  /-- Art. 9(1): age (years) of the child up to which parents may request flexible working. -/
  flexibleChildAge : Nat
  /-- Art. 9(1): carers may request flexible working. -/
  flexibleForCarers : Bool := true
  /-- Art. 9(4): qualifying period for flexible working, in months. -/
  flexibleServiceMonths : Nat := 0
  /-- Art. 19(2): leave taken under Directive 2010/18/EU is deducted. -/
  deductsOldLeave : Bool := false
  evals : Evaluations := {}
  deriving DecidableEq, Repr

namespace Regime

/-- Art. 20(7): payment of at least 65 % of the net wage for at least six months of parental
    leave for each parent. -/
def Art20_7System (r : Regime) : Prop :=
  6500 ≤ r.parentalPayBp ∧ 6 ≤ r.parentalPaidMonthsPerParent

instance (r : Regime) : Decidable r.Art20_7System := by
  unfold Art20_7System; infer_instance

/-- Art. 4: paternity leave. -/
def PaternityOk (r : Regime) : Prop :=
  10 ≤ r.paternityDays ∧ r.paternityServiceMonths = 0 ∧ r.paternityMaritalCondition = false

/-- Art. 8(2), with the Art. 20(7) alternative: pay at least at the sick-pay level, with at
    most six months of previous employment, unless the Member State keeps an Art. 20(7)
    system. -/
def PaternityPayOk (r : Regime) : Prop :=
  r.Art20_7System ∨ (r.sickPayBp ≤ r.paternityPayBp ∧ r.paternityPayPriorMonths ≤ 6)

/-- Art. 5(1), (2) and (4): duration, non-transferable part, qualifying period. -/
def ParentalOk (r : Regime) : Prop :=
  4 ≤ r.parentalMonths ∧ 2 ≤ r.nonTransferableMonths ∧ r.nonTransferableMonths ≤ r.parentalMonths ∧
    r.parentalServiceMonths ≤ 12

/-- Art. 8(1) and (3) with Art. 20(2): the two non-transferable months are paid; until
    1 August 2024 the payment of their last two weeks may still be missing. -/
def ParentalPayOk (d : Date) (r : Regime) : Prop :=
  r.paid.months ≤ r.nonTransferableMonths ∧
    if lastTwoWeeksPayDeadline ≤ d then 2 ≤ r.paid.fullMonths
    else 2 ≤ r.paid.months ∧ (2 ≤ r.paid.fullMonths ∨ r.paid.shortWeeks ≤ 2)

/-- Art. 6 (five working days per year or per allocation unit) and Art. 7 (time off for force
    majeure, any limit positive). -/
def CarersOk (r : Regime) : Prop :=
  5 ≤ r.carersDays ∧ r.forceMajeure = true ∧
    match r.forceMajeureLimit with
    | none => True
    | some k => 0 < k

/-- Art. 9(1) and (4). -/
def FlexibleOk (r : Regime) : Prop :=
  8 ≤ r.flexibleChildAge ∧ r.flexibleForCarers = true ∧ r.flexibleServiceMonths ≤ 6

/-- A regime meets the Directive at date `d` (relevant from 2 August 2022, Art. 20(1)). -/
def Compliant (d : Date) (r : Regime) : Prop :=
  r.PaternityOk ∧ r.PaternityPayOk ∧ r.ParentalOk ∧ r.ParentalPayOk d ∧ r.CarersOk ∧
    r.FlexibleOk ∧ r.evals.allOk

instance (d : Date) (r : Regime) : Decidable (r.Compliant d) := by
  unfold Compliant PaternityOk PaternityPayOk ParentalOk ParentalPayOk CarersOk FlexibleOk
  cases r.forceMajeureLimit <;> infer_instance

end Regime

/-- A minimal regime: exactly the minimum of every provision, paid parental leave of two months
    at a rate set nationally, paternity pay equal to sick pay. -/
def minimal : Regime :=
  { paternityDays := 10, paternityPayBp := 7000, sickPayBp := 7000,
    paternityPayPriorMonths := 6,
    parentalMonths := 4, parentalAgeLimit := 8, nonTransferableMonths := 2,
    parentalServiceMonths := 12, paid := ⟨2, 0⟩,
    carersDays := 5, forceMajeureLimit := some 1, flexibleChildAge := 8,
    flexibleServiceMonths := 6 }

/-- The minimal regime is compliant today, so the theorems below are not vacuous. -/
theorem minimal_compliant : minimal.Compliant ⟨2026, 12, 11⟩ := by decide

/-! ## Legal properties of compliant regimes -/

/-- Arts. 5(2), 8(1) and 20(2): from 2 August 2024, every compliant regime grants at least two
    non-transferable months paid throughout. -/
theorem compliant_two_paid_months {d : Date} {r : Regime} (h : r.Compliant d)
    (hd : lastTwoWeeksPayDeadline ≤ d) :
    2 ≤ r.paid.fullMonths ∧ r.paid.fullMonths ≤ r.nonTransferableMonths := by
  obtain ⟨_, _, _, ⟨hle, hp⟩, _⟩ := h
  rw [ite_eq_left hd] at hp
  refine ⟨hp, ?_⟩
  unfold PaidLeave.fullMonths at *
  omega

/-- Arts. 8(1) and 20(1): from 2 August 2022 a compliant regime already pays at least part of
    two non-transferable months. -/
theorem compliant_paid_months_from_2022 {d : Date} {r : Regime} (h : r.Compliant d) :
    2 ≤ r.paid.months ∧ 2 ≤ r.nonTransferableMonths := by
  obtain ⟨_, _, ⟨_, hnt, _⟩, ⟨hle, hp⟩, _⟩ := h
  by_cases hd : lastTwoWeeksPayDeadline ≤ d
  · rw [ite_eq_left hd] at hp; unfold PaidLeave.fullMonths at hp; omega
  · rw [ite_eq_right hd] at hp; omega

/-- A regime that leaves the last two weeks of the paid months unpaid. -/
def tailUnpaid : Regime := { minimal with paid := ⟨2, 2⟩ }

/-- Counterexample (Art. 20(2)): "a compliant regime pays two full months" fails before
    2 August 2024. The same regime is compliant in 2023 and not from 2 August 2024. -/
theorem tailUnpaid_transitional :
    tailUnpaid.Compliant ⟨2023, 6, 1⟩ ∧ ¬ tailUnpaid.Compliant lastTwoWeeksPayDeadline := by
  decide

/-- Art. 5(4): a qualifying period above one year is never compliant. -/
theorem service_above_year_not_compliant {d : Date} {r : Regime}
    (hs : 12 < r.parentalServiceMonths) : ¬ r.Compliant d := by
  intro h
  obtain ⟨_, _, ⟨_, _, _, h12⟩, _⟩ := h
  omega

/-- Art. 9(4): a qualifying period above six months for flexible working is never compliant. -/
theorem flexibleService_above_six_not_compliant {d : Date} {r : Regime}
    (hs : 6 < r.flexibleServiceMonths) : ¬ r.Compliant d := by
  intro h
  obtain ⟨_, _, _, _, _, ⟨_, _, h6⟩, _⟩ := h
  omega

/-- Art. 4(2): a paternity leave subject to any service condition is never compliant. -/
theorem paternityService_not_compliant {d : Date} {r : Regime}
    (hs : 0 < r.paternityServiceMonths) : ¬ r.Compliant d := by
  intro h
  obtain ⟨⟨_, h0, _⟩, _⟩ := h
  omega

/-- Art. 6(1): every compliant regime grants at least five days of carers' leave. -/
theorem compliant_carers_five {d : Date} {r : Regime} (h : r.Compliant d) : 5 ≤ r.carersDays :=
  h.2.2.2.2.1.1

/-- Art. 9(1): every compliant regime lets parents of children up to at least eight request
    flexible working. -/
theorem compliant_flexible_eight {d : Date} {r : Regime} (h : r.Compliant d) :
    8 ≤ r.flexibleChildAge :=
  h.2.2.2.2.2.1.1

/-- A regime with a parental age limit of six. -/
def ageSix : Regime := { minimal with parentalAgeLimit := 6 }

/-- A regime with a parental age limit of twelve. -/
def ageTwelve : Regime := { minimal with parentalAgeLimit := 12 }

/-- Counterexample (Art. 5(1) read with Art. 16(1)): unlike Art. 9(1), Art. 5(1) imposes no
    numerical floor or ceiling on the age; ages below and above eight can both be compliant,
    subject to the effectiveness evaluation. -/
theorem parentalAge_no_floor :
    ageSix.Compliant ⟨2026, 12, 11⟩ ∧ ageTwelve.Compliant ⟨2026, 12, 11⟩ := by decide

/-- A Member State keeping an Art. 20(7) system (80 % of the net wage for seven months of
    parental leave per parent) with paternity pay below sick pay and a nine-month service
    condition for that pay. -/
def nordic : Regime :=
  { minimal with paternityPayBp := 5000, sickPayBp := 8000, paternityPayPriorMonths := 9,
                 parentalPayBp := 8000, parentalPaidMonthsPerParent := 7 }

/-- Counterexample (Art. 20(7)): "a compliant regime pays paternity leave at least at the
    sick-pay level" fails. -/
theorem paternityPay_below_sickPay_possible :
    nordic.Compliant ⟨2026, 12, 11⟩ ∧ nordic.paternityPayBp < nordic.sickPayBp := by decide

/-- Without an Art. 20(7) system, paternity pay below sick pay is never compliant
    (Art. 8(2)). -/
theorem paternityPay_below_sickPay {d : Date} {r : Regime} (h : r.Compliant d)
    (hno : ¬ r.Art20_7System) : r.sickPayBp ≤ r.paternityPayBp := by
  rcases h.2.1 with h7 | ⟨hs, _⟩
  · exact absurd h7 hno
  · exact hs

/-! ### Art. 16(1): more favourable provisions -/

/-- `s` is at least as favourable as `r` on every parameter. -/
def AtLeastAsFavourable (r s : Regime) : Prop :=
  r.paternityDays ≤ s.paternityDays ∧ s.paternityServiceMonths ≤ r.paternityServiceMonths ∧
  (s.paternityMaritalCondition = true → r.paternityMaritalCondition = true) ∧
  r.paternityPayBp ≤ s.paternityPayBp ∧ s.sickPayBp = r.sickPayBp ∧
  s.paternityPayPriorMonths ≤ r.paternityPayPriorMonths ∧
  r.parentalMonths ≤ s.parentalMonths ∧ r.nonTransferableMonths ≤ s.nonTransferableMonths ∧
  s.nonTransferableMonths ≤ s.parentalMonths ∧
  s.parentalServiceMonths ≤ r.parentalServiceMonths ∧
  r.paid.months ≤ s.paid.months ∧ s.paid.shortWeeks ≤ r.paid.shortWeeks ∧
  s.paid.months ≤ s.nonTransferableMonths ∧
  r.parentalPayBp ≤ s.parentalPayBp ∧ r.parentalPaidMonthsPerParent ≤ s.parentalPaidMonthsPerParent ∧
  r.carersDays ≤ s.carersDays ∧ (r.forceMajeure = true → s.forceMajeure = true) ∧
  (∀ k, s.forceMajeureLimit = some k → ∃ j, r.forceMajeureLimit = some j ∧ j ≤ k) ∧
  r.flexibleChildAge ≤ s.flexibleChildAge ∧ (r.flexibleForCarers = true → s.flexibleForCarers = true) ∧
  s.flexibleServiceMonths ≤ r.flexibleServiceMonths ∧ (r.evals.allOk → s.evals.allOk)

/-- Art. 16(1): improving a compliant regime keeps it compliant. -/
theorem compliant_of_moreFavourable {d : Date} {r s : Regime} (h : r.Compliant d)
    (hf : AtLeastAsFavourable r s) : s.Compliant d := by
  obtain ⟨⟨p1, p2, p3⟩, pp, ⟨q1, q2, q3, q4⟩, ⟨w1, w2⟩, ⟨c1, c2, c3⟩, ⟨f1, f2, f3⟩, ev⟩ := h
  obtain ⟨a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19,
    a20, a21, a22⟩ := hf
  refine ⟨⟨by omega, by omega, ?_⟩, ?_, ⟨by omega, by omega, a9, by omega⟩, ⟨a13, ?_⟩,
    ⟨by omega, a17 c2, ?_⟩, ⟨by omega, a20 f2, by omega⟩, a22 ev⟩
  · cases hm : s.paternityMaritalCondition
    · rfl
    · exact absurd (a3 hm) (by simp [p3])
  · rcases pp with h7 | ⟨hs, hp⟩
    · exact Or.inl ⟨by have := h7.1; omega, by have := h7.2; omega⟩
    · exact Or.inr ⟨by omega, by omega⟩
  · unfold PaidLeave.fullMonths at *
    by_cases hd : lastTwoWeeksPayDeadline ≤ d
    · rw [ite_eq_left hd] at w2 ⊢
      have : (s.paid.shortWeeks + 3) / 4 ≤ (r.paid.shortWeeks + 3) / 4 := Nat.div_le_div_right (by omega)
      omega
    · rw [ite_eq_right hd] at w2 ⊢
      have : (s.paid.shortWeeks + 3) / 4 ≤ (r.paid.shortWeeks + 3) / 4 := Nat.div_le_div_right (by omega)
      omega
  · cases hk : s.forceMajeureLimit with
    | none => trivial
    | some k =>
      obtain ⟨j, hj, hjk⟩ := a18 k hk
      rw [hj] at c3
      show 0 < k
      exact Nat.lt_of_lt_of_le c3 hjk

/-! ## Workers' entitlements -/

/-- A contract of the worker, for the qualifying periods of Arts. 5(4) and 9(4). -/
structure Contract where
  employer : Nat
  months : Nat
  fixedTerm : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 5(4) and 9(4): the qualifying period with an employer sums the successive contracts
    with that employer. -/
def serviceWith (employer : Nat) : List Contract → Nat
  | [] => 0
  | c :: cs => (if c.employer = employer then c.months else 0) + serviceWith employer cs

/-- A worker, as relevant for the leave rights. -/
structure Worker where
  /-- Father, or equivalent second parent where national law recognises one (Art. 4(1)). -/
  fatherOrSecondParent : Bool
  married : Bool
  /-- Qualifying service with the employer, in months (`serviceWith`). -/
  serviceMonths : Nat
  /-- Months of employment immediately before the expected date of birth (Art. 8(2)). -/
  priorEmploymentMonths : Nat
  deriving DecidableEq, Repr

/-- Art. 4: eligibility for paternity leave under a national regime. -/
def paternityEligible (r : Regime) (w : Worker) : Bool :=
  w.fatherOrSecondParent && decide (r.paternityServiceMonths ≤ w.serviceMonths) &&
    (!r.paternityMaritalCondition || w.married)

/-- Art. 8(2): eligibility for the paternity pay under a regime. -/
def paternityPayEligible (r : Regime) (w : Worker) : Bool :=
  paternityEligible r w && decide (r.paternityPayPriorMonths ≤ w.priorEmploymentMonths)

/-- Art. 4(2) and (3): under a compliant regime, paternity leave does not depend on length of
    service or on marital status. -/
theorem paternityEligible_independent {d : Date} {r : Regime} (h : r.Compliant d)
    (w : Worker) (s : Nat) (m : Bool) :
    paternityEligible r { w with serviceMonths := s, married := m } = w.fatherOrSecondParent := by
  obtain ⟨⟨_, h0, hm⟩, _⟩ := h
  simp [paternityEligible, h0, hm]

/-- A father who started his job one month before the birth. -/
def newFather : Worker :=
  { fatherOrSecondParent := true, married := false, serviceMonths := 1,
    priorEmploymentMonths := 1 }

/-- Counterexample (Art. 8(2), second sentence): the right to leave is unconditional, but the
    pay may depend on previous employment. Under the compliant minimal regime the new father
    has the leave and no pay. -/
theorem paternityPay_may_depend_on_service :
    minimal.Compliant ⟨2026, 12, 11⟩ ∧ paternityEligible minimal newFather = true ∧
      paternityPayEligible minimal newFather = false := by decide

/-- Art. 8(2): the daily paternity allowance at a regime's rate, capped by the national
    ceiling. -/
def paternityAllowance (r : Regime) (dailyEarnings : Nat) : Nat :=
  let a := dailyEarnings * r.paternityPayBp / 10000
  match r.paternityPayCeiling with
  | none => a
  | some c => min a c

/-- Art. 8(2): without an Art. 20(7) system and below the ceiling, the paternity allowance is
    at least the sick-pay amount. -/
theorem paternityAllowance_ge_sickPay {d : Date} {r : Regime} (h : r.Compliant d)
    (hno : ¬ r.Art20_7System) (e : Nat) (hc : r.paternityPayCeiling = none) :
    e * r.sickPayBp / 10000 ≤ paternityAllowance r e := by
  have hs := paternityPay_below_sickPay h hno
  simp only [paternityAllowance, hc]
  exact Nat.div_le_div_right (Nat.mul_le_mul_left e hs)

/-- Art. 5(1) and (4): eligibility for parental leave for a child of a given age (completed
    years). -/
def parentalEligible (r : Regime) (serviceMonths childAge : Nat) : Bool :=
  decide (r.parentalServiceMonths ≤ serviceMonths) && decide (childAge < r.parentalAgeLimit)

/-- Art. 5(4): a worker with a year of service is never refused for lack of service under a
    compliant regime. -/
theorem parentalEligible_of_year {d : Date} {r : Regime} (h : r.Compliant d) {s a : Nat}
    (hs : 12 ≤ s) (ha : a < r.parentalAgeLimit) : parentalEligible r s a = true := by
  have h12 := h.2.2.1.2.2.2
  simp [parentalEligible]
  omega

/-- More service never removes eligibility for parental leave. -/
theorem parentalEligible_mono_service (r : Regime) {s t a : Nat} (hst : s ≤ t)
    (h : parentalEligible r s a = true) : parentalEligible r t a = true := by
  simp [parentalEligible] at *
  omega

/-- Art. 19(2): remaining parental leave after deducting leave taken under Directive
    2010/18/EU before 2 August 2022, where the Member State deducts it. -/
def remainingParentalMonths (r : Regime) (takenUnderOld : Nat) : Nat :=
  if r.deductsOldLeave then r.parentalMonths - takenUnderOld else r.parentalMonths

/-- Art. 9(1) and (4): whether a worker may request flexible working arrangements. -/
def mayRequestFlexible (r : Regime) (youngestChildAge : Option Nat) (carer : Bool)
    (serviceMonths : Nat) : Bool :=
  ((match youngestChildAge with
    | some a => decide (a < r.flexibleChildAge)
    | none => false) || (carer && r.flexibleForCarers)) &&
    decide (r.flexibleServiceMonths ≤ serviceMonths)

/-- Art. 9(1) and (4): under a compliant regime a parent of a child aged seven with six months
    of service may always request flexible working. -/
theorem mayRequestFlexible_child_seven {d : Date} {r : Regime} (h : r.Compliant d) {s : Nat}
    (hs : 6 ≤ s) : mayRequestFlexible r (some 7) false s = true := by
  obtain ⟨_, _, _, _, _, ⟨h8, _, h6⟩, _⟩ := h
  simp [mayRequestFlexible]
  omega

/-- Art. 9(1): the same for carers. -/
theorem mayRequestFlexible_carer {d : Date} {r : Regime} (h : r.Compliant d) {s : Nat}
    (hs : 6 ≤ s) : mayRequestFlexible r none true s = true := by
  obtain ⟨_, _, _, _, _, ⟨_, hc, h6⟩, _⟩ := h
  simp [mayRequestFlexible, hc]
  omega

/-! ## Employment rights, discrimination, dismissal (Arts. 10 to 12) -/

/-- The rights of the Directive. -/
inductive Right where
  /-- Art. 4. -/
  | paternity
  /-- Art. 5. -/
  | parental
  /-- Art. 6. -/
  | carers
  /-- Art. 7. -/
  | forceMajeure
  /-- Art. 9. -/
  | flexible
  deriving DecidableEq, Repr

/-- Leave under Arts. 4, 5 and 6. -/
def Right.isLeave : Right → Bool
  | .paternity | .parental | .carers => true
  | _ => false

/-- Art. 10(1) and (3): acquired rights maintained and the employment relationship kept,
    for leave under Arts. 4 to 6 and time off under Art. 7. -/
def Right.rightsMaintained (x : Right) : Bool := x.isLeave || x == .forceMajeure

/-- Art. 10(2): return to the same or an equivalent job, for leave under Arts. 4 to 6 only. -/
def Right.returnToJob (x : Right) : Bool := x.isLeave

/-- Art. 11: less favourable treatment prohibited for Arts. 4 to 7 and Art. 9. -/
def Right.nonDiscrimination (_ : Right) : Bool := true

/-- Art. 12(1): dismissal and its preparation prohibited for leave under Arts. 4 to 6 and
    requests under Art. 9, not for Art. 7. -/
def Right.dismissalBan (x : Right) : Bool := x.isLeave || x == .flexible

/-- Art. 12(2): the worker may ask for duly substantiated reasons (Arts. 4 to 6 and 9); for
    leave under Arts. 4 to 6 the employer gives them in writing. -/
def Right.mayAskReasons (x : Right) : Bool := x.dismissalBan
def Right.writtenReasons (x : Right) : Bool := x.isLeave

/-- Art. 12(3): shift of the burden of proof, for leave under Arts. 4 to 6 only. -/
def Right.burdenShift (x : Right) : Bool := x.isLeave

/-- Gaps between the provisions: time off for force majeure is protected by Arts. 10(1), 10(3)
    and 11, not by the dismissal ban of Art. 12(1); flexible working requests are protected by
    Arts. 11 and 12(1), but neither by Art. 10 nor by the burden shift of Art. 12(3). -/
theorem protection_gaps :
    Right.forceMajeure.rightsMaintained = true ∧ Right.forceMajeure.dismissalBan = false ∧
    Right.forceMajeure.returnToJob = false ∧
    Right.flexible.dismissalBan = true ∧ Right.flexible.burdenShift = false ∧
    Right.flexible.writtenReasons = false ∧ Right.flexible.rightsMaintained = false := by decide

/-- Every right protected against dismissal is protected against discrimination (Arts. 11 and
    12(1)). -/
theorem dismissalBan_sub_nonDiscrimination (x : Right) (_ : x.dismissalBan = true) :
    x.nonDiscrimination = true := rfl

/-- Every right with a burden shift is protected against dismissal (Art. 12(1) and (3)). -/
theorem burdenShift_sub_dismissalBan (x : Right) (h : x.burdenShift = true) :
    x.dismissalBan = true := by
  cases x <;> simp_all [Right.burdenShift, Right.dismissalBan, Right.isLeave]

/-- Kind of proceedings (Art. 12(5) and (6)). -/
inductive Proceedings where
  | adversarial
  /-- Proceedings in which the court or competent body investigates the facts. -/
  | inquisitorial
  | criminal
  deriving DecidableEq, Repr

/-- National choices on the burden of proof. -/
structure EvidenceRules where
  /-- Art. 12(5): the Member State applies the shift in inquisitorial proceedings anyway. -/
  shiftInInquisitorial : Bool := false
  /-- Art. 12(6): the Member State provides for the shift in criminal proceedings. -/
  shiftInCriminal : Bool := false
  deriving DecidableEq, Repr

/-- A dispute about a dismissal. -/
structure DismissalCase where
  right : Right
  proceedings : Proceedings := .adversarial
  /-- Art. 12(3): the worker establishes facts giving rise to a presumption that the dismissal
      was on the prohibited ground. -/
  presumption : Bool
  /-- The employer proves the dismissal was based on other grounds. -/
  employerProvesOtherGrounds : Bool
  /-- Where the burden does not shift: the dismissal is found to be on the prohibited ground. -/
  groundFound : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12(3), (5) and (6): whether the burden shifts to the employer. -/
def DismissalCase.shifts (rules : EvidenceRules) (c : DismissalCase) : Bool :=
  c.right.burdenShift && c.presumption &&
    match c.proceedings with
    | .adversarial => true
    | .inquisitorial => rules.shiftInInquisitorial
    | .criminal => rules.shiftInCriminal

/-- Art. 12(1) and (3): the dismissal is barred by Art. 12 as being on a prohibited ground. A
    dismissal outside Art. 12(1) may still be less favourable treatment under Art. 11. -/
def DismissalCase.barredByArt12 (rules : EvidenceRules) (c : DismissalCase) : Bool :=
  c.right.dismissalBan &&
    if c.shifts rules then !c.employerProvesOtherGrounds else c.groundFound

/-- Art. 12(3): after taking leave under Arts. 4 to 6, a worker who establishes a presumption in
    adversarial proceedings wins unless the employer proves other grounds. -/
theorem burdenShift_barred (rules : EvidenceRules) (c : DismissalCase)
    (hl : c.right.isLeave = true) (hp : c.presumption = true)
    (hpr : c.proceedings = .adversarial) (he : c.employerProvesOtherGrounds = false) :
    c.barredByArt12 rules = true := by
  have hb : c.right.dismissalBan = true := by simp [Right.dismissalBan, hl]
  have hs : c.shifts rules = true := by
    simp [DismissalCase.shifts, Right.burdenShift, hl, hp, hpr]
  simp [DismissalCase.barredByArt12, hb, hs, he]

/-- Art. 12(1): dismissal for taking time off for force majeure is outside the ban of
    Art. 12(1) (it remains less favourable treatment under Art. 11). -/
theorem forceMajeure_outside_dismissalBan (rules : EvidenceRules) (c : DismissalCase)
    (h : c.right = .forceMajeure) : c.barredByArt12 rules = false := by
  simp [DismissalCase.barredByArt12, h, Right.dismissalBan, Right.isLeave]

/-- Art. 12(6): in criminal proceedings the burden does not shift unless the Member State so
    provides. -/
theorem criminal_no_shift (c : DismissalCase) (h : c.proceedings = .criminal) :
    c.shifts {} = false := by
  simp [DismissalCase.shifts, h]

/-- Art. 22 of 32019L1158: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art22Addressees : List String := ["Member States"]

end EuLaw.Social.WorkLifeBalance
