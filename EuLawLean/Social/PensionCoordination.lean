import EuLawLean.Social.SocialSecurity

/-!
# Old-age and survivors' pensions: Title III, Chapter 5 of Regulation (EC) No 883/2004

Rules to prevent overlapping, maximum period, minimum supplement and recalculation.

Source: Regulation (EC) No 883/2004 on the coordination of social security systems,
<https://eur-lex.europa.eu/eli/reg/2004/883/oj>, Title III, Chapter 5 (Arts. 50 to 60), in the
consolidated text `02004R0883-20261101` retrieved from CELLAR on 12 December 2026. Arts. 53 to 59
are unchanged since Regulation (EC) No 988/2009. Art. 50(2) was reworded by Regulation (EU)
2026/2359 with application from 1 November 2026 (Art. 91): the calculation it refers to is now
that of Art. 52(1), point (b) only, where the previous text (`02004R0883-20190731`) read
"Article 52(1)(a) or (b)". The model follows the text in application.

This module extends `EuLawLean/Social/SocialSecurity.lean`, which has aggregation (Art. 6), the
independent and pro rata benefits (Art. 52(1) and (3)) and periods of less than one year
(Art. 57(1) to (3)), and reuses its `MemberState`, `PensionClaim`, `proRata`, `award` and
`relieved`.

## What is modelled

1. Art. 50: deferment (para. 1), the pro rata calculation when the conditions of another
   legislation are not satisfied or its benefit is deferred (paras 2 and 3), and whether a new
   calculation follows (para. 4).
2. Art. 56(1)(a): the maximum period required for a full benefit replaces the total length of the
   periods, without ever exceeding the full benefit.
3. Art. 53: benefits of the same kind and of a different kind (paras 1 and 2), and what an
   institution may take into account of a benefit or income acquired in another Member State
   (para. 3(a) to (d)).
4. Art. 54: national rules to prevent overlapping never apply to a pro rata benefit, and apply to
   an independent benefit only in the Annex IX cases; with Art. 52(2) and (3), the amount due
   after those rules.
5. Art. 55: benefits of a different kind or other income: division by the number of benefits
   subject to the rules (para. 1(a)), proportion of the periods (para. 1(b)), mixed case
   (para. 1(c)), legislations that already take a proportional part (para. 2).
6. Art. 58: the supplement up to the minimum benefit of the Member State of residence.
7. Art. 59: recalculation against direct revaluation.
8. Art. 52(4) and (5) and Art. 57(4): waiver and non-application of the pro rata calculation
   for the schemes listed in Annex VIII.

Arithmetic: amounts are natural numbers (for example cents), periods are whole months,
percentages are in basis points. Divisions round down; the Regulation sets no rounding rule and
national rounding rules are not modelled.

Assumptions (also stated at each definition):
* Art. 55(1)(c) applies point (a) "mutatis mutandis" to the independent benefits of a mixed case.
  The text does not say whether "the number of benefits subject to the said rules" then counts
  every benefit subject to the rules or only the independent ones. The default reading here
  counts every benefit, so that point (c) has an effect when there is a single independent
  benefit; the other reading is available as `DivisorReading.independentOnly`, and
  `allSubject_le_independentOnly` and `readings_agree` compare the two.
* Art. 54(2), last sentence: a benefit counts as one "the amount of which does not depend on the
  duration of periods" or as a credited-period benefit only if it is listed in Annex IX; the
  listing is an input (`BenefitType`), and so are the Annex VIII lists (`Scheme`).
* Art. 58: the minimum benefit is an input. Under the predecessor provision, Art. 50 of
  Regulation (EEC) No 1408/71, the Court held that the supplement is due only where the
  legislation of the Member State of residence provides for a minimum pension (Case 64/77
  Torri), that is a specific guarantee of a minimum income in excess of what the periods and
  contributions alone give (Case 22/81 Browning); `none` stands for a legislation without one.
* Art. 59(2): only upward adjustments by a percentage or a fixed amount are modelled.

Not modelled: Art. 51 (special schemes and the insurance condition), Art. 53(3)(b) procedures
and the proviso of Art. 55(1)(a) on the status of pensioner (both left to the Implementing
Regulation), Art. 55(3) beyond the amounts taken into account (the effect of the national rule
is an input), Art. 56(1)(b) to (d) and (2) (overlapping periods, calculation bases, capital
schemes, revalorisation of elements), Art. 60 (civil servants), the content of Annexes VIII, IX
and XI, and Art. 10 of Regulation (EC) No 987/2009 (benefits mutually reduced).
-/

namespace EuLaw.Social.PensionCoordination

open EuLaw.Social.SocialSecurity

/-! ## Deferment and conditions not satisfied under every legislation (Art. 50) -/

/-- The position of the person under one of the legislations to which he or she has been subject,
    when a request for award is submitted. -/
structure Legislation where
  state : MemberState
  /-- The conditions laid down by this legislation are satisfied, where necessary with
      aggregation (Art. 6). -/
  conditionsSatisfied : Bool
  /-- Art. 50(1): the person expressly requests deferment of the award of old-age benefits under
      this legislation. -/
  deferred : Bool := false
  deriving DecidableEq, Repr

/-- Art. 50(1): the institution determines entitlement when a request for award has been
    submitted, unless deferment was expressly requested under its legislation. -/
def determinesEntitlement (l : Legislation) : Bool := !l.deferred

/-- Art. 50(1) to (3): a benefit is awarded now under this legislation. -/
def awardedNow (l : Legislation) : Bool := l.conditionsSatisfied && !l.deferred

/-- Art. 50(2) and (3): the legislations whose periods may be left out of the calculation of the
    others, because their conditions are not satisfied or their benefit is deferred. -/
def leftOut (ls : List Legislation) : List MemberState :=
  (ls.filter fun l => !awardedNow l).map (·.state)

/-- One calculation under Art. 52(1)(b): the theoretical amount, the periods completed under the
    legislation applied and the total periods on which the calculation rests. -/
structure ProRataBasis where
  theoretical : Nat
  own : Nat
  totalPeriods : Nat
  deriving DecidableEq, Repr

/-- Art. 52(1)(b)(ii): the pro rata benefit of one calculation. -/
def ProRataBasis.amount (b : ProRataBasis) : Nat := proRata b.theoretical b.own b.totalPeriods

/-- Art. 50(2) and (3): the pro rata benefit of an institution whose conditions are satisfied
    when those of another legislation are not, or when the benefit of another legislation is
    deferred. `withAll` takes into account the periods completed under every legislation,
    `withoutOthers` leaves out the periods of the legislations in `leftOut`; these periods are
    not taken into account where taking them into account gives a lower amount. -/
def proRataArt50 (withAll withoutOthers : ProRataBasis) : Nat :=
  max withAll.amount withoutOthers.amount

/-- Art. 50(2): the periods of the other legislations were taken into account (they did not give
    a lower amount). -/
def othersCounted (withAll withoutOthers : ProRataBasis) : Bool :=
  decide (withoutOthers.amount ≤ withAll.amount)

/-- Art. 50(4): a new calculation is performed automatically when the conditions of the other
    legislations become satisfied, or when the deferred benefit is requested, unless their
    periods have already been taken into account under paragraph 2 or 3. -/
def newCalculation (withAll withoutOthers : ProRataBasis) : Bool :=
  !othersCounted withAll withoutOthers

/-- Art. 50(2): the person never receives less than the calculation on all periods. -/
theorem proRataArt50_ge_all (a b : ProRataBasis) : a.amount ≤ proRataArt50 a b :=
  Nat.le_max_left _ _

/-- Art. 50(2): nor less than the calculation without the periods of the other legislations. -/
theorem proRataArt50_ge_without (a b : ProRataBasis) : b.amount ≤ proRataArt50 a b :=
  Nat.le_max_right _ _

/-- Art. 50(2): when the periods of the other legislations were taken into account, the benefit
    is the calculation on all periods. -/
theorem proRataArt50_eq_all (a b : ProRataBasis) (h : othersCounted a b = true) :
    proRataArt50 a b = a.amount := by
  have h' : b.amount ≤ a.amount := by simpa [othersCounted] using h
  exact Nat.max_eq_left h'

/-- Art. 50(4): a new calculation follows exactly when leaving the periods out gave strictly
    more. -/
theorem newCalculation_iff (a b : ProRataBasis) :
    newCalculation a b = true ↔ a.amount < b.amount := by
  simp [newCalculation, othersCounted]

/-- Art. 50(1): an institution always determines entitlement when no deferment was requested. -/
theorem determines_of_not_deferred (l : Legislation) (h : l.deferred = false) :
    determinesEntitlement l = true := by
  simp [determinesEntitlement, h]

/-- Art. 50(1) and (3): a deferred benefit is not awarded, whatever the conditions. -/
theorem deferred_not_awarded (l : Legislation) (h : l.deferred = true) :
    awardedNow l = false := by
  simp [awardedNow, h]

/-! ## Maximum period required for a full benefit (Art. 56(1)(a)) -/

/-- Art. 56(1)(a): the pro rata benefit when the legislation applied requires a maximum period
    for receipt of a full benefit (`some m`, in months). Where the total length of the periods is
    longer than that maximum, the institution takes the maximum instead of the total; this may
    not cost it more than the full benefit, here the theoretical amount. `none`: no maximum
    period, or a benefit the amount of which does not depend on the length of insurance (last
    sentence of point (a)). -/
def proRataMax (theoretical own totalPeriods : Nat) (maxPeriod : Option Nat) : Nat :=
  match maxPeriod with
  | none => proRata theoretical own totalPeriods
  | some m => min theoretical (proRata theoretical own (min totalPeriods m))

/-- Art. 56(1)(a), second sentence: never more than the full benefit. -/
theorem proRataMax_le_theoretical (t own tot m : Nat) : proRataMax t own tot (some m) ≤ t := by
  simp only [proRataMax]
  exact Nat.min_le_left _ _

/-- Art. 56(1)(a): the maximum period never lowers the pro rata benefit. -/
theorem proRata_le_proRataMax (t own tot m : Nat) (h : own ≤ tot) (hm : 0 < m) :
    proRata t own tot ≤ proRataMax t own tot (some m) := by
  simp only [proRataMax]
  rcases Nat.eq_zero_or_pos tot with h0 | hpos
  · subst h0
    simp [proRata]
  · apply Nat.le_min.mpr
    constructor
    · exact proRata_le_theoretical t own tot h
    · unfold proRata
      exact Nat.div_le_div_left (Nat.min_le_left tot m) (Nat.lt_min.mpr ⟨hpos, hm⟩)

/-- Art. 56(1)(a): where the total length of the periods does not exceed the maximum period, the
    calculation is that of Art. 52(1)(b). -/
theorem proRataMax_eq_proRata (t own tot m : Nat) (h : own ≤ tot) (hm : tot ≤ m) :
    proRataMax t own tot (some m) = proRata t own tot := by
  simp only [proRataMax, Nat.min_eq_left hm]
  exact Nat.min_eq_right (proRata_le_theoretical t own tot h)

/-- Art. 56(1)(a): a person who completed the maximum period under the legislation applied
    receives the full benefit from that institution, whatever the periods completed elsewhere. -/
theorem proRataMax_full (t own tot m : Nat) (hm : 0 < m) (hown : m ≤ own) (htot : m ≤ tot) :
    proRataMax t own tot (some m) = t := by
  simp only [proRataMax, Nat.min_eq_right htot]
  apply Nat.min_eq_left
  unfold proRata
  exact (Nat.le_div_iff_mul_le hm).mpr (Nat.mul_le_mul_left t hown)

/-! ## Benefits of the same kind and of a different kind (Art. 53(1) and (2)) -/

/-- The branch of a benefit. -/
inductive Branch where
  | invalidity
  | oldAge
  | survivors
  /-- Any other benefit (for example unemployment or an accident at work). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 53(1): invalidity, old-age and survivors' benefits. -/
def Branch.isPension : Branch → Bool
  | .other => false
  | _ => true

/-- A benefit, for the purposes of the rules to prevent overlapping. -/
structure Benefit where
  state : MemberState
  branch : Branch
  /-- The person on whose periods of insurance or residence the benefit is calculated or
      provided (an identifier); for a survivor's pension, the deceased person. -/
  insured : Nat
  deriving DecidableEq, Repr

/-- Art. 53(1): overlapping of invalidity, old-age and survivors' benefits calculated or provided
    on the basis of periods completed by the same person is overlapping of benefits of the same
    kind. -/
def sameKind (a b : Benefit) : Bool :=
  a.branch.isPension && b.branch.isPension && a.insured == b.insured

/-- Art. 53(2): any other overlapping is overlapping of benefits of a different kind. -/
def differentKind (a b : Benefit) : Bool := !sameKind a b

/-- Art. 53(1): the relation does not depend on the order of the two benefits. -/
theorem sameKind_comm (a b : Benefit) : sameKind a b = sameKind b a := by
  have h : (a.insured == b.insured) = (b.insured == a.insured) := BEq.comm
  unfold sameKind
  rw [h]
  cases a.branch.isPension <;> cases b.branch.isPension <;> rfl

/-- Art. 53(1) and (2): an overlap is of the same kind or of a different kind, never both. -/
theorem kind_exclusive (a b : Benefit) : sameKind a b ≠ differentKind a b := by
  unfold differentKind
  cases sameKind a b <;> decide

/-- Art. 53(2): a pension and a benefit of another branch are of a different kind. -/
theorem other_branch_differentKind (a b : Benefit) (h : a.branch = .other) :
    differentKind a b = true := by
  simp [differentKind, sameKind, h, Branch.isPension]

/-- Art. 53(1) and (2): a pension in one's own right and a pension derived from the periods of
    another person (a survivor's pension) are of a different kind. -/
theorem derived_right_differentKind (a b : Benefit) (h : a.insured ≠ b.insured) :
    differentKind a b = true := by
  simp [differentKind, sameKind, h]

/-- Art. 53(1): two pensions resting on the periods of the same person are of the same kind,
    whatever their branches (for example invalidity and old age). -/
theorem sameKind_of_same_insured (a b : Benefit) (ha : a.branch.isPension = true)
    (hb : b.branch.isPension = true) (h : a.insured = b.insured) : sameKind a b = true := by
  simp [sameKind, ha, hb, h]

/-! ## What an institution may take into account (Art. 53(3)) -/

/-- A benefit or an income acquired in another Member State, as seen by the institution that
    applies a rule to prevent overlapping. -/
structure ForeignItem where
  /-- Art. 53(3)(b): the amount before deduction of tax, social security contributions and other
      individual levies or deductions. -/
  gross : Nat
  /-- The amount after those deductions. -/
  net : Nat
  /-- Art. 53(3)(c): a benefit acquired on the basis of voluntary insurance or continued optional
      insurance. -/
  voluntary : Bool := false
  deriving DecidableEq, Repr

/-- The features of a national rule to prevent overlapping to which Art. 53(3) refers. -/
structure OverlapRule where
  /-- Art. 53(3)(a): the legislation provides for benefits or income acquired abroad to be taken
      into account. -/
  countsForeign : Bool
  /-- Art. 53(3)(b): the legislation provides for the application of its rules after the
      deductions. -/
  afterDeductions : Bool := false
  deriving DecidableEq, Repr

/-- Art. 53(3)(a) to (c): the amount of a foreign benefit or income that the institution takes
    into account: nothing where its legislation does not provide for foreign benefits or income
    to be taken into account or where the benefit rests on voluntary or continued optional
    insurance; otherwise the gross amount, unless the legislation applies its rules after
    deductions. -/
def taken (r : OverlapRule) (i : ForeignItem) : Nat :=
  if !r.countsForeign || i.voluntary then 0
  else if r.afterDeductions then i.net else i.gross

/-- Art. 53(3)(b): the amount taken into account never exceeds the gross amount. -/
theorem taken_le_gross (r : OverlapRule) (i : ForeignItem) (h : i.net ≤ i.gross) :
    taken r i ≤ i.gross := by
  unfold taken
  split
  · exact Nat.zero_le _
  · split
    · exact h
    · exact Nat.le_refl _

/-- Art. 53(3)(c): benefits from voluntary or continued optional insurance are never taken into
    account. -/
theorem taken_voluntary (r : OverlapRule) (i : ForeignItem) (h : i.voluntary = true) :
    taken r i = 0 := by
  simp [taken, h]

/-- Art. 53(3)(a): a rule that does not provide for foreign benefits or income takes none into
    account. -/
theorem taken_not_counted (r : OverlapRule) (i : ForeignItem) (h : r.countsForeign = false) :
    taken r i = 0 := by
  simp [taken, h]

/-- Art. 53(3)(d): if a single Member State applies rules to prevent overlapping, the benefit due
    may be reduced solely by the amount of the benefits or income taken into account, whatever
    reduction its legislation would otherwise give. -/
def reductionSingleState (nationalReduction takenAmount : Nat) : Nat :=
  min nationalReduction takenAmount

/-- Art. 53(3)(d): the reduction never exceeds the amount taken into account. -/
theorem reductionSingleState_le_taken (n t : Nat) : reductionSingleState n t ≤ t :=
  Nat.min_le_right _ _

/-- Art. 53(3)(d): nor the reduction provided for by the national rule. -/
theorem reductionSingleState_le_national (n t : Nat) : reductionSingleState n t ≤ n :=
  Nat.min_le_left _ _

/-- An illustration of a national rule, not a rule of the Regulation: the benefit and the amounts
    taken into account may not together exceed a ceiling, and the benefit is reduced by the
    excess. Used in the tests to show the effect of Arts. 53(3)(d) and 55. -/
def ceilingReduction (benefit ceiling takenAmount : Nat) : Nat :=
  min benefit (benefit + takenAmount - ceiling)

/-- A ceiling rule stays within Art. 53(3)(d) by itself when the benefit alone is under the
    ceiling; `PensionCoordinationTests` has a case where it does not. -/
theorem ceilingReduction_le_taken (b c t : Nat) (h : b ≤ c) : ceilingReduction b c t ≤ t := by
  unfold ceilingReduction
  have h' : b + t - c ≤ t := by omega
  exact Nat.le_trans (Nat.min_le_right _ _) h'

/-! ## Overlapping of benefits of the same kind (Art. 54) -/

/-- How the amount of a benefit was calculated under Art. 52(1). -/
inductive Calculation where
  /-- Art. 52(1)(a). -/
  | independent
  /-- Art. 52(1)(b). -/
  | proRata
  deriving DecidableEq, Repr

/-- The type of a benefit for Art. 54(2), as listed in Annex IX (last sentence of Art. 54(2)); a
    benefit that is not listed there is `ordinary`. -/
inductive BenefitType where
  /-- Art. 54(2)(a): the amount does not depend on the duration of the periods of insurance or
      residence (Annex IX, Part I). -/
  | durationIndependent
  /-- Art. 54(2)(b): the amount is determined on the basis of a credited period deemed to have
      been completed between the date on which the risk materialised and a later date (Annex IX,
      Part II). -/
  | creditedPeriod
  | ordinary
  deriving DecidableEq, Repr

/-- A benefit overlapping with a benefit of the same kind due under the legislation of another
    Member State. -/
structure SameKindOverlap where
  calculation : Calculation
  benefitType : BenefitType
  /-- The type of the benefit of the other Member State. -/
  otherBenefitType : BenefitType
  /-- Art. 54(2)(b)(i): an agreement between the Member States concerned avoids the same credited
      period being taken into account more than once (Annex IX, Part III). -/
  agreement : Bool := false
  deriving DecidableEq, Repr

/-- Art. 54: whether the rules to prevent overlapping laid down by the legislation applied may be
    applied to the benefit. Never to a pro rata benefit (para. 1). To an independent benefit only
    if its amount does not depend on the duration of the periods (para. 2(a)), or if it rests on
    a credited period and overlaps with a benefit of the same type, unless an agreement exists
    (para. 2(b)(i)), or with a benefit referred to in point (a) (para. 2(b)(ii)). -/
def sameKindRuleApplies (o : SameKindOverlap) : Bool :=
  match o.calculation, o.benefitType, o.otherBenefitType with
  | .proRata, _, _ => false
  | .independent, .durationIndependent, _ => true
  | .independent, .creditedPeriod, .creditedPeriod => !o.agreement
  | .independent, .creditedPeriod, .durationIndependent => true
  | .independent, _, _ => false

/-- Art. 54(1): a pro rata benefit is never subject to national rules against overlapping with a
    benefit of the same kind. -/
theorem proRata_immune (o : SameKindOverlap) (h : o.calculation = .proRata) :
    sameKindRuleApplies o = false := by
  simp [sameKindRuleApplies, h]

/-- Art. 54(2): nor is an independent benefit that is not listed in Annex IX. -/
theorem ordinary_immune (o : SameKindOverlap) (h : o.benefitType = .ordinary) :
    sameKindRuleApplies o = false := by
  cases hc : o.calculation <;> simp [sameKindRuleApplies, h, hc]

/-- Art. 54(2)(b)(i): an agreement between the Member States concerned removes the overlap of
    two credited-period benefits from the national rules. -/
theorem agreement_protects (o : SameKindOverlap) (h1 : o.benefitType = .creditedPeriod)
    (h2 : o.otherBenefitType = .creditedPeriod) (h3 : o.agreement = true) :
    sameKindRuleApplies o = false := by
  cases hc : o.calculation <;> simp [sameKindRuleApplies, h1, h2, h3, hc]

/-- Art. 54(2)(a): an independent benefit the amount of which does not depend on the duration of
    the periods is always open to the national rules. -/
theorem durationIndependent_open (o : SameKindOverlap) (hc : o.calculation = .independent)
    (h : o.benefitType = .durationIndependent) : sameKindRuleApplies o = true := by
  simp [sameKindRuleApplies, hc, h]

/-- Art. 52(2) and (3): the amount due from an institution once its rules relating to reduction,
    suspension or withdrawal have been applied, within the limits of Arts. 53 to 55, to the
    independent benefit and to the pro rata benefit: the higher of the two reduced amounts. -/
def awardAfterOverlap (independent : Option Nat) (proRataAmount : Nat)
    (reductionIndependent reductionProRata : Nat) : Nat :=
  max (independent.getD 0 - reductionIndependent) (proRataAmount - reductionProRata)

/-- Arts. 52(3) and 54(1): when the overlap is with benefits of the same kind, the person
    receives at least the pro rata benefit, whatever the national rules take from the independent
    benefit. -/
theorem awardAfterOverlap_ge_proRata (ind : Option Nat) (p r : Nat) :
    p ≤ awardAfterOverlap ind p r 0 := by
  simp only [awardAfterOverlap, Nat.sub_zero]
  exact Nat.le_max_right _ _

/-- Art. 52(2): the rules to prevent overlapping never increase the amount due. -/
theorem awardAfterOverlap_le (ind : Option Nat) (p r1 r2 : Nat) :
    awardAfterOverlap ind p r1 r2 ≤ max (ind.getD 0) p := by
  unfold awardAfterOverlap
  exact Nat.max_le.mpr
    ⟨Nat.le_trans (Nat.sub_le _ _) (Nat.le_max_left _ _),
     Nat.le_trans (Nat.sub_le _ _) (Nat.le_max_right _ _)⟩

/-- Art. 52(3): without any reduction, the amount due is the higher of the independent and the
    pro rata benefit. -/
theorem awardAfterOverlap_no_reduction (ind : Option Nat) (p : Nat) :
    awardAfterOverlap ind p 0 0 = max (ind.getD 0) p := by
  simp [awardAfterOverlap]

/-! ## Overlapping of benefits of a different kind (Art. 55) -/

/-- A benefit subject to the rules to prevent overlapping of the legislation under which it is
    due, because the person receives a benefit of a different kind or other income. -/
structure SubjectBenefit where
  state : MemberState
  calculation : Calculation
  /-- The periods completed under the legislation applied (Art. 52(1)(b)(ii)). -/
  own : Nat
  /-- The total periods completed under the legislations of all the Member States concerned
      (Art. 52(1)(b)(ii)). -/
  totalPeriods : Nat
  /-- Art. 55(2): the legislation applied itself provides for account to be taken of benefits of
      a different kind and other income in proportion to the periods referred to in
      Art. 52(1)(b)(ii). -/
  proportional : Bool := false
  deriving DecidableEq, Repr

/-- The two readings of "the number of benefits subject to the said rules" (Art. 55(1)(a)) when
    point (a) is applied to the independent benefits of a mixed case (Art. 55(1)(c)). -/
inductive DivisorReading where
  /-- Every benefit subject to the rules, independent or pro rata (the default reading). -/
  | allSubject
  /-- Only the independent benefits subject to the rules. -/
  | independentOnly
  deriving DecidableEq, Repr

/-- The number of independent benefits among the benefits subject to the rules. -/
def independentCount : List SubjectBenefit → Nat
  | [] => 0
  | b :: bs => (if b.calculation = .independent then 1 else 0) + independentCount bs

/-- Art. 55(1)(a) and (c): the number by which the amounts taken into account are divided. -/
def divisor (r : DivisorReading) (bs : List SubjectBenefit) : Nat :=
  match r with
  | .allSubject => bs.length
  | .independentOnly => independentCount bs

/-- Art. 55(1) and (2): the part of a benefit of a different kind or of other income, of amount
    `x` as taken into account under Art. 53(3), that the institution of benefit `b` uses when it
    applies its rules, `bs` being all the benefits subject to such rules. Pro rata benefit: `x`
    in proportion to the periods (para. 1(b) and (c)). Independent benefit: `x` divided by the
    number of benefits subject to the rules (para. 1(a) and (c)), unless the legislation already
    takes a proportional part, in which case no division is made (para. 2). -/
def takenDifferentKind (r : DivisorReading) (bs : List SubjectBenefit) (b : SubjectBenefit)
    (x : Nat) : Nat :=
  match b.calculation with
  | .proRata => proRata x b.own b.totalPeriods
  | .independent =>
    if b.proportional then proRata x b.own b.totalPeriods else x / divisor r bs

/-- Art. 55(1)(b): "all the elements stipulated for applying the rules" (a ceiling, a threshold)
    are also taken in proportion to the periods for a pro rata benefit. -/
def scaledElement (element own totalPeriods : Nat) : Nat := proRata element own totalPeriods

theorem independentCount_le_length (bs : List SubjectBenefit) :
    independentCount bs ≤ bs.length := by
  induction bs with
  | nil => simp [independentCount]
  | cons b bs ih =>
    simp only [independentCount, List.length_cons]
    split <;> omega

theorem independentCount_eq_length (bs : List SubjectBenefit)
    (h : ∀ b ∈ bs, b.calculation = .independent) : independentCount bs = bs.length := by
  induction bs with
  | nil => simp [independentCount]
  | cons b bs ih =>
    have hb : b.calculation = .independent := h b (by simp)
    have ht : ∀ c ∈ bs, c.calculation = .independent :=
      fun c hc => h c (List.mem_cons_of_mem _ hc)
    simp only [independentCount, hb, ↓reduceIte, ih ht, List.length_cons]
    omega

/-- Art. 55(1)(a): when every benefit subject to the rules is an independent benefit, the two
    readings of the divisor give the same amount. -/
theorem readings_agree (bs : List SubjectBenefit) (b : SubjectBenefit) (x : Nat)
    (h : ∀ c ∈ bs, c.calculation = .independent) :
    takenDifferentKind .independentOnly bs b x = takenDifferentKind .allSubject bs b x := by
  simp [takenDifferentKind, divisor, independentCount_eq_length bs h]

/-- Art. 55(1)(c): in a mixed case the default reading never takes more into account than the
    reading that counts the independent benefits only. -/
theorem allSubject_le_independentOnly (bs : List SubjectBenefit) (b : SubjectBenefit) (x : Nat)
    (h : 0 < independentCount bs) :
    takenDifferentKind .allSubject bs b x ≤ takenDifferentKind .independentOnly bs b x := by
  unfold takenDifferentKind
  cases b.calculation with
  | proRata => exact Nat.le_refl _
  | independent =>
    simp only [divisor]
    split
    · exact Nat.le_refl _
    · exact Nat.div_le_div_left (independentCount_le_length bs) h

/-- Art. 55(1)(a): `n` independent benefits that each take `x / n` into account never take more
    than `x` in total, so the same benefit or income is not counted several times. -/
theorem divided_total_le (x n : Nat) : n * (x / n) ≤ x := Nat.mul_div_le x n

/-- Art. 55(1)(b): pro rata benefits calculated over the same total periods never take more than
    `x` into account in total. -/
theorem proRata_total_le (x : Nat) (ps : List Nat) (hT : 0 < total ps) :
    total (ps.map (proRata x · (total ps))) ≤ x :=
  sum_shares_le x ps hT

/-- Art. 55(1)(b): a pro rata benefit never takes more than `x` into account. -/
theorem takenDifferentKind_proRata_le (r : DivisorReading) (bs : List SubjectBenefit)
    (b : SubjectBenefit) (x : Nat) (hc : b.calculation = .proRata)
    (h : b.own ≤ b.totalPeriods) : takenDifferentKind r bs b x ≤ x := by
  simp only [takenDifferentKind, hc]
  exact proRata_le_theoretical x b.own b.totalPeriods h

/-- Art. 55(1)(a): an independent benefit never takes more than `x` into account. -/
theorem takenDifferentKind_independent_le (r : DivisorReading) (bs : List SubjectBenefit)
    (b : SubjectBenefit) (x : Nat) (hc : b.calculation = .independent)
    (h : b.own ≤ b.totalPeriods) : takenDifferentKind r bs b x ≤ x := by
  simp only [takenDifferentKind, hc]
  split
  · exact proRata_le_theoretical x b.own b.totalPeriods h
  · exact Nat.div_le_self _ _

/-! ## Supplement up to the minimum benefit of the Member State of residence (Art. 58) -/

/-- The total of the benefits due under the chapter (Art. 58(2)), from a list of amounts by
    Member State such as the result of `awards`. -/
def totalDue (aw : List (MemberState × Nat)) : Nat := total (aw.map (·.2))

/-- Art. 58(1): a benefit is payable to the person under the legislation of that Member State,
    here an amount due above zero. -/
def payableIn (s : MemberState) (aw : List (MemberState × Nat)) : Bool :=
  aw.any fun p => p.1 == s && decide (0 < p.2)

/-- Art. 58: the supplement paid by the competent institution of the Member State of residence,
    throughout the period of residence in its territory. It is due only if a benefit is payable
    under the legislation of that State, and equals the difference between the minimum benefit
    fixed by that legislation for a period equal to all the periods taken into account
    (`minimum`; `none` if that legislation has no minimum benefit, Cases 64/77 and 22/81) and the
    total of the benefits due under the chapter. -/
def supplement (residence : MemberState) (minimum : Option Nat)
    (aw : List (MemberState × Nat)) : Nat :=
  if payableIn residence aw then minimum.getD 0 - totalDue aw else 0

/-- Art. 58(1): with the supplement, the person receives at least the minimum benefit. -/
theorem supplement_reaches_minimum (s : MemberState) (m : Nat) (aw : List (MemberState × Nat))
    (h : payableIn s aw = true) : m ≤ totalDue aw + supplement s (some m) aw := by
  simp only [supplement, h, ↓reduceIte]
  show m ≤ totalDue aw + (m - totalDue aw)
  omega

/-- Art. 58(2): the supplement is a difference: the person receives exactly the minimum when the
    benefits due are below it. -/
theorem supplement_exact (s : MemberState) (m : Nat) (aw : List (MemberState × Nat))
    (h : payableIn s aw = true) (hm : totalDue aw ≤ m) :
    totalDue aw + supplement s (some m) aw = m := by
  simp only [supplement, h, ↓reduceIte]
  show totalDue aw + (m - totalDue aw) = m
  omega

/-- Art. 58(1): no supplement when the benefits due already reach the minimum. -/
theorem supplement_zero_of_ge (s : MemberState) (m : Nat) (aw : List (MemberState × Nat))
    (h : m ≤ totalDue aw) : supplement s (some m) aw = 0 := by
  unfold supplement
  split
  · show m - totalDue aw = 0
    omega
  · rfl

/-- Art. 58(1), Case 64/77: no supplement where the legislation of the Member State of residence
    has no minimum benefit. -/
theorem supplement_no_minimum (s : MemberState) (aw : List (MemberState × Nat)) :
    supplement s none aw = 0 := by
  unfold supplement
  split
  · show 0 - totalDue aw = 0
    omega
  · rfl

/-- Art. 58(1): no supplement from a Member State of residence under whose legislation no benefit
    is payable. -/
theorem supplement_not_payable (s : MemberState) (m : Option Nat)
    (aw : List (MemberState × Nat)) (h : payableIn s aw = false) : supplement s m aw = 0 := by
  simp [supplement, h]

/-! ## Recalculation and revaluation (Art. 59) -/

/-- A change affecting a benefit already determined. -/
inductive Adjustment where
  /-- Art. 59(1): the method for determining benefits or the rules for calculating them are
      altered under the legislation of a Member State. -/
  | methodAltered
  /-- Art. 59(1): a relevant change in the personal situation which, under that legislation,
      would lead to an adjustment of the amount. -/
  | personalChange
  /-- Art. 59(2): the benefits are altered by a percentage (in basis points) by reason of an
      increase in the cost of living, changes in the level of income or other grounds. -/
  | percentage (basisPoints : Nat)
  /-- Art. 59(2): the benefits are altered by a fixed amount. -/
  | fixedAmount (amount : Nat)
  deriving DecidableEq, Repr

/-- Art. 59(1): a recalculation is carried out in accordance with Art. 52. -/
def requiresRecalculation : Adjustment → Bool
  | .methodAltered | .personalChange => true
  | .percentage _ | .fixedAmount _ => false

/-- Art. 59(2): the percentage or fixed amount is applied directly to the benefit determined in
    accordance with Art. 52, without a recalculation; `none` where Art. 59(1) requires one. -/
def revalued (benefit : Nat) : Adjustment → Option Nat
  | .percentage bp => some (benefit + benefit * bp / 10000)
  | .fixedAmount a => some (benefit + a)
  | .methodAltered | .personalChange => none

/-- Art. 59: every change leads either to a recalculation or to a direct revaluation. -/
theorem revalued_isSome (b : Nat) (a : Adjustment) :
    (revalued b a).isSome = !requiresRecalculation a := by
  cases a <;> rfl

/-- Art. 59(2): an upward adjustment never lowers the benefit. -/
theorem revalued_ge (b n : Nat) (a : Adjustment) (h : revalued b a = some n) : b ≤ n := by
  cases a with
  | methodAltered => simp [revalued] at h
  | personalChange => simp [revalued] at h
  | percentage bp =>
    simp [revalued] at h
    rw [← h]
    exact Nat.le_add_right _ _
  | fixedAmount x =>
    simp [revalued] at h
    rw [← h]
    exact Nat.le_add_right _ _

/-! ## Schemes listed in Annex VIII (Art. 52(4) and (5), Art. 57(4)) -/

/-- The scheme under which the benefit is claimed, as listed in Annex VIII. -/
inductive Scheme where
  | ordinary
  /-- Annex VIII, Part 1: the independent benefit is invariably equal to or higher than the pro
      rata benefit (Art. 52(4)). -/
  | annexVIIIPart1
  /-- Annex VIII, Part 2: periods of time are of no relevance to the calculation
      (Art. 52(5)). -/
  | annexVIIIPart2
  deriving DecidableEq, Repr

/-- The circumstances of the case that Art. 52(4)(ii) and (iii) require to be checked. -/
structure WaiverConditions where
  /-- Art. 52(4)(ii): a legislation containing rules against overlapping, as referred to in
      Arts. 54 and 55, is applicable. -/
  overlapRulesApplicable : Bool
  /-- Art. 52(4)(ii): the conditions laid down in Art. 55(2) are fulfilled. -/
  art55_2Fulfilled : Bool := false
  /-- Art. 52(4)(iii): Art. 57 is applicable in relation to periods completed under the
      legislation of another Member State. -/
  art57Applicable : Bool
  deriving DecidableEq, Repr

/-- Art. 52(4)(iii): Art. 57 is applicable to the periods completed under the legislation of a
    Member State other than `s`. -/
def art57AppliesElsewhere (s : MemberState) (cs : List PensionClaim) : Bool :=
  cs.any fun c => c.state != s && relieved c

/-- Art. 52(4): the competent institution waives the pro rata calculation. -/
def proRataWaived (s : Scheme) (w : WaiverConditions) : Bool :=
  match s with
  | .annexVIIIPart1 => (!w.overlapRulesApplicable || w.art55_2Fulfilled) && !w.art57Applicable
  | _ => false

/-- Arts. 52(3) to (5) and 57(4): the amount due from one institution, by scheme. Annex VIII,
    Part 2: the benefit calculated in accordance with the legislation of the Member State
    concerned (`nationalAmount`), with no pro rata calculation and no relief for periods of less
    than one year. Annex VIII, Part 1 with the pro rata calculation waived: the independent
    benefit. Otherwise the amount of `award`. -/
def awardScheme (s : Scheme) (w : WaiverConditions) (c : PensionClaim)
    (totalPeriods nationalAmount : Nat) : Nat :=
  match s with
  | .annexVIIIPart2 => nationalAmount
  | _ => if proRataWaived s w then c.independent.getD 0 else award c totalPeriods

/-- Art. 52(4)(i): only a situation set out in Part 1 of Annex VIII can be waived. -/
theorem waived_requires_part1 (s : Scheme) (w : WaiverConditions)
    (h : proRataWaived s w = true) : s = .annexVIIIPart1 := by
  cases s <;> simp [proRataWaived] at h ⊢

/-- Art. 52(4)(iii): no waiver when Art. 57 is applicable to periods completed elsewhere. -/
theorem no_waiver_with_art57 (s : Scheme) (w : WaiverConditions)
    (h : w.art57Applicable = true) : proRataWaived s w = false := by
  cases s <;> simp [proRataWaived, h]

/-- Art. 52(4)(ii): no waiver when rules against overlapping are applicable, unless the
    conditions of Art. 55(2) are fulfilled. -/
theorem no_waiver_with_overlap_rules (s : Scheme) (w : WaiverConditions)
    (h : w.overlapRulesApplicable = true) (h2 : w.art55_2Fulfilled = false) :
    proRataWaived s w = false := by
  cases s <;> simp [proRataWaived, h, h2]

/-- Art. 52(4): under its premise (the independent benefit is at least the pro rata benefit), the
    waiver changes nothing to the amount due: it only spares the calculation. -/
theorem waiver_harmless (w : WaiverConditions) (c : PensionClaim) (t n a : Nat)
    (hw : proRataWaived .annexVIIIPart1 w = true) (h : c.independent = some a)
    (hge : proRata c.theoretical c.periods t ≤ a) :
    awardScheme .annexVIIIPart1 w c t n = award c t := by
  simp [awardScheme, hw, h, award_independent c t a h hge]

/-- Art. 57(4): under a scheme listed in Part 2 of Annex VIII, periods of less than one year are
    not left without benefit: the national amount is due. -/
theorem part2_short_periods (w : WaiverConditions) (c : PensionClaim) (t n : Nat) :
    awardScheme .annexVIIIPart2 w c t n = n := rfl

/-- An ordinary scheme follows Arts. 52(1) to (3) and 57(1). -/
theorem awardScheme_ordinary (w : WaiverConditions) (c : PensionClaim) (t n : Nat) :
    awardScheme .ordinary w c t n = award c t := by
  simp [awardScheme, proRataWaived]

end EuLaw.Social.PensionCoordination
