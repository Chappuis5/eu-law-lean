import EuLawLean.Social.SocialSecurity

/-!
# Special schemes, calculation bases and civil servants in Regulation (EC) No 883/2004

Arts. 51, 56(1)(b) to (d) and (2), and 60: the end of the pensions chapter.

Source: Regulation (EC) No 883/2004 on the coordination of social security systems,
<https://eur-lex.europa.eu/eli/reg/2004/883/oj>, Title III, Chapter 5, in the consolidated text
`02004R0883-20261101` retrieved from CELLAR on 12 December 2026. Arts. 51(1) and (2), 56(1)(a),
(b) and (2) and 60 are unchanged since 2004; Arts. 51(3) and 56(1)(c) and (d) are in the version
of Regulation (EC) No 988/2009.

This module completes the pensions chapter. `EuLawLean/Social/SocialSecurity.lean` has
aggregation and the pro rata calculation (Arts. 6, 52, 57), and
`EuLawLean/Social/PensionCoordination.lean` has Arts. 50, 53 to 55, 56(1)(a), 58 and 59. It
reuses `MemberState`, `proRata` and `total`.

## What is modelled

1. Art. 51(1): periods completed under the legislation of other Member States count towards a
   special scheme, or towards a condition of a specific activity, only if completed under a
   corresponding scheme or, failing that, in the same occupation, or in the same activity as an
   employed or self-employed person; if the conditions of the special scheme are still not
   satisfied, the periods go to the general scheme, provided that the person had been affiliated
   to it.
2. Art. 51(2): periods of a special scheme of one Member State count for the general scheme of
   another.
3. Art. 51(3): the condition of being insured when the risk materialises is regarded as
   satisfied by insurance, or a benefit due, under the legislation of another Member State.
4. Art. 56(1)(c): the basis of calculation is determined from the periods completed under the
   legislation applied only, and the same elements are used for the periods completed elsewhere.
5. Art. 56(1)(d): for schemes based on capital, each period completed elsewhere is given the
   capital accrued divided by the corresponding units of periods.
6. Art. 56(2): the revalorisation rules of the legislation applied extend to the elements used
   for periods completed elsewhere.
7. Art. 60: the provisions that apply to special schemes for civil servants (para. 1), the
   schemes that require all periods to be completed under them, with the fallback to the general
   scheme (para. 2), and the last salaries (para. 3).

Art. 56(1)(b) only refers to the Implementing Regulation: the rules for overlapping periods are
Arts. 12 and 43 of Regulation (EC) No 987/2009.

Arithmetic: amounts are natural numbers (for example cents), periods are whole months, rates
and coefficients are in basis points. Divisions round down.

Assumptions (also stated at each definition):
* Art. 51(1), "failing that": periods in the same occupation count only where the other Member
  State has no corresponding scheme.
* Art. 51(1), second subparagraph, and (2): the general scheme stands for "the general scheme
  or, failing that, the scheme applicable to manual or clerical workers, as the case may be".
* Art. 56(1)(c) and (d): the national formula is an input. `proportionalBenefit` is an
  illustration of a benefit proportional to the periods, used to show that the pro rata
  calculation then returns the amount earned under the legislation applied.
* Art. 60(3): the salaries given are already "duly revalued".

Not modelled: the procedures of Annex XI for each Member State (Art. 56(1)(c), last words),
what counts as a corresponding scheme, as the same occupation or as a period equivalent to
civil service under each legislation (inputs), and Art. 49 (civil servants in the invalidity
chapter).
-/

namespace EuLaw.Social.PensionSpecialSchemes

open EuLaw.Social.SocialSecurity

/-! ## Special schemes and specific activities (Art. 51(1) and (2)) -/

/-- What the legislation applied requires of the periods of insurance (Art. 51(1), first
    subparagraph). -/
inductive Requirement where
  /-- Periods completed only in an occupation which is subject to a special scheme for employed
      or self-employed persons. -/
  | specialScheme
  /-- Periods completed only in a specific activity as an employed or self-employed person. -/
  | specificActivity
  deriving DecidableEq, Repr

/-- A period completed under the legislation of another Member State. -/
structure ForeignPeriod where
  months : Nat
  /-- Completed under a corresponding scheme. -/
  underCorrespondingScheme : Bool := false
  /-- The other Member State has a corresponding scheme. -/
  correspondingSchemeExists : Bool := false
  /-- Completed in the same occupation. -/
  sameOccupation : Bool := false
  /-- Completed in the same activity as an employed or self-employed person. -/
  sameActivity : Bool := false
  deriving DecidableEq, Repr

/-- Art. 51(1), first subparagraph: whether the competent institution takes a period completed
    under the legislation of another Member State into account. For a special scheme: only if
    completed under a corresponding scheme or, failing that (assumption: the other Member State
    has none), in the same occupation. For a specific activity: only if completed in the same
    activity as an employed or self-employed person. -/
def countsFor (r : Requirement) (p : ForeignPeriod) : Bool :=
  match r with
  | .specialScheme =>
    p.underCorrespondingScheme || (!p.correspondingSchemeExists && p.sameOccupation)
  | .specificActivity => p.sameActivity

/-- The periods of a person under a legislation that has a special scheme or a condition of a
    specific activity. -/
structure SpecialSchemeClaim where
  requirement : Requirement
  /-- Months completed under the special scheme, or in the specific activity, under the
      legislation applied. -/
  ownSpecial : Nat
  /-- Other months completed under the legislation applied, in its general scheme. -/
  ownGeneral : Nat
  /-- Periods completed under the legislation of other Member States. -/
  foreign : List ForeignPeriod
  /-- Art. 51(1), second subparagraph: the person had been affiliated to the general scheme (or
      to the scheme applicable to manual or clerical workers). -/
  affiliatedGeneral : Bool
  deriving DecidableEq, Repr

/-- The months of the foreign periods that count for the special scheme. -/
def qualifyingForeign (c : SpecialSchemeClaim) : Nat :=
  total ((c.foreign.filter (countsFor c.requirement)).map (·.months))

/-- All the months completed under the legislation of other Member States. -/
def allForeign (c : SpecialSchemeClaim) : Nat := total (c.foreign.map (·.months))

/-- Art. 51(1), first subparagraph: the periods taken into account for the benefits of the
    special scheme. -/
def specialPeriods (c : SpecialSchemeClaim) : Nat := c.ownSpecial + qualifyingForeign c

/-- Art. 6, Art. 51(1), second subparagraph, and Art. 51(2): the periods taken into account for
    the benefits of the general scheme: every period, including those of the special scheme of
    the Member State concerned and those of special schemes of other Member States, provided
    that the person had been affiliated to the general scheme. -/
def generalPeriods (c : SpecialSchemeClaim) : Nat :=
  if c.affiliatedGeneral then c.ownGeneral + c.ownSpecial + allForeign c else 0

/-- The scheme under which the benefit is provided. -/
inductive SchemeOutcome where
  | special
  | general
  /-- No benefit under this legislation. -/
  | noBenefit
  deriving DecidableEq, Repr

/-- Art. 51(1): the benefit of the special scheme if its minimum period is satisfied with the
    periods that count for it; otherwise the benefit of the general scheme if the person had been
    affiliated to it and its minimum period is satisfied. -/
def schemeOutcome (minSpecial minGeneral : Nat) (c : SpecialSchemeClaim) : SchemeOutcome :=
  if minSpecial ≤ specialPeriods c then .special
  else if c.affiliatedGeneral && decide (minGeneral ≤ generalPeriods c) then .general
  else .noBenefit

/-- Art. 51(1): a period completed under a corresponding scheme always counts for a special
    scheme. -/
theorem corresponding_counts (p : ForeignPeriod) (h : p.underCorrespondingScheme = true) :
    countsFor .specialScheme p = true := by
  simp [countsFor, h]

/-- Art. 51(1), "failing that": where the other Member State has a corresponding scheme, a period
    completed outside it does not count, even in the same occupation. -/
theorem outside_existing_scheme (p : ForeignPeriod) (h : p.underCorrespondingScheme = false)
    (he : p.correspondingSchemeExists = true) : countsFor .specialScheme p = false := by
  simp [countsFor, h, he]

/-- Art. 51(1): for a condition of a specific activity only the same activity counts. -/
theorem activity_only (p : ForeignPeriod) (h : p.sameActivity = false) :
    countsFor .specificActivity p = false := by
  simp [countsFor, h]

theorem total_filter_le (f : ForeignPeriod → Bool) (l : List ForeignPeriod) :
    total ((l.filter f).map (·.months)) ≤ total (l.map (·.months)) := by
  induction l with
  | nil => simp [total]
  | cons p l ih =>
    simp only [List.filter_cons, List.map_cons, total]
    split
    · simp only [List.map_cons, total]
      omega
    · omega

/-- Art. 51(1): the special scheme never sees more foreign periods than exist. -/
theorem qualifyingForeign_le (c : SpecialSchemeClaim) : qualifyingForeign c ≤ allForeign c :=
  total_filter_le _ _

/-- Art. 51(1), second subparagraph: for a person affiliated to the general scheme, every period
    that counts for the special scheme also counts for the general scheme. -/
theorem specialPeriods_le_general (c : SpecialSchemeClaim) (h : c.affiliatedGeneral = true) :
    specialPeriods c ≤ generalPeriods c := by
  have := qualifyingForeign_le c
  simp only [specialPeriods, generalPeriods, h, ↓reduceIte]
  omega

/-- Art. 51(1), second subparagraph: the periods are not lost. A person affiliated to the general
    scheme whose special periods satisfy the minimum period of the general scheme receives a
    benefit under one scheme or the other. -/
theorem fallback_to_general (minSpecial minGeneral : Nat) (c : SpecialSchemeClaim)
    (h : c.affiliatedGeneral = true) (hm : minGeneral ≤ specialPeriods c) :
    schemeOutcome minSpecial minGeneral c ≠ .noBenefit := by
  have hg := specialPeriods_le_general c h
  have hmg : minGeneral ≤ generalPeriods c := Nat.le_trans hm hg
  unfold schemeOutcome
  split
  · simp
  · simp [h, hmg]

/-- Art. 51(1), second subparagraph: without affiliation to the general scheme there is no
    fallback. -/
theorem no_fallback_without_affiliation (minSpecial minGeneral : Nat) (c : SpecialSchemeClaim)
    (h : c.affiliatedGeneral = false) (hs : specialPeriods c < minSpecial) :
    schemeOutcome minSpecial minGeneral c = .noBenefit := by
  have hn : ¬ minSpecial ≤ specialPeriods c := by omega
  simp [schemeOutcome, hn, h]

/-! ## Insured when the risk materialises (Art. 51(3)) -/

/-- The facts relevant to a condition, in the legislation or specific scheme of a Member State,
    that the person be insured at the time of the materialisation of the risk. -/
structure InsuranceAtRisk where
  /-- Insured under that legislation or scheme when the risk materialises. -/
  insuredHere : Bool
  /-- Previously insured under that legislation or scheme. -/
  previouslyInsured : Bool
  /-- At the time of the materialisation of the risk, insured under the legislation of another
      Member State for the same risk. -/
  insuredElsewhere : Bool
  /-- Failing that, a benefit is due under the legislation of another Member State for the same
      risk. -/
  benefitDueElsewhere : Bool
  /-- One of the cases referred to in Art. 57 (periods of less than one year): the latter
      condition is deemed to be fulfilled. -/
  art57Case : Bool := false
  deriving DecidableEq, Repr

/-- Art. 51(3): the condition is regarded as satisfied if the person has been previously insured
    under that legislation or scheme and is, when the risk materialises, insured under the
    legislation of another Member State for the same risk or, failing that, if a benefit is due
    under the legislation of another Member State for the same risk; the latter is deemed
    fulfilled in the cases of Art. 57. -/
def insuredConditionMet (i : InsuranceAtRisk) : Bool :=
  i.insuredHere ||
    (i.previouslyInsured && (i.insuredElsewhere || i.benefitDueElsewhere || i.art57Case))

/-- Art. 51(3): insurance elsewhere never helps a person who was never insured under the
    legislation concerned. -/
theorem never_insured_here (i : InsuranceAtRisk) (h : i.insuredHere = false)
    (hp : i.previouslyInsured = false) : insuredConditionMet i = false := by
  simp [insuredConditionMet, h, hp]

/-- Art. 51(3): a person previously insured who is insured in another Member State when the risk
    materialises satisfies the condition. -/
theorem insured_elsewhere_suffices (i : InsuranceAtRisk) (hp : i.previouslyInsured = true)
    (he : i.insuredElsewhere = true) : insuredConditionMet i = true := by
  simp [insuredConditionMet, hp, he]

/-- Art. 51(3), last sentence: in the cases of Art. 57 no benefit need be due elsewhere. -/
theorem art57_case_suffices (i : InsuranceAtRisk) (hp : i.previouslyInsured = true)
    (h57 : i.art57Case = true) : insuredConditionMet i = true := by
  simp [insuredConditionMet, hp, h57]

/-! ## Calculation bases (Art. 56(1)(c) and (2)) -/

/-- The elements on which a legislation calculates benefits (incomes, contributions, bases of
    contributions, increases, earnings, other amounts), by where the periods were completed. -/
structure CalculationElements where
  /-- The sum of the elements determined or recorded for the periods of insurance completed
      under the legislation applied. -/
  ownBasis : Nat
  /-- Those periods, in months. -/
  ownPeriods : Nat
  /-- Incomes or contributions of the periods completed under the legislation of other Member
      States; Art. 56(1)(c)(i) leaves them out. -/
  foreignBasis : Nat
  /-- The periods completed under the legislation of other Member States, in months. -/
  foreignPeriods : Nat
  deriving DecidableEq, Repr

/-- Art. 56(1)(c)(i): the basis for calculation is determined in accordance only with the periods
    of insurance completed under the legislation applied; here the average per month. -/
def basisPerPeriod (e : CalculationElements) : Nat := e.ownBasis / e.ownPeriods

/-- Art. 56(1)(c)(ii): to determine the amount for the periods completed under the legislation of
    the other Member States, the institution uses the same elements: the basis over all the
    periods. -/
def basisAllPeriods (e : CalculationElements) : Nat :=
  basisPerPeriod e * (e.ownPeriods + e.foreignPeriods)

/-- Art. 56(2): the provisions of the legislation applied on the revalorisation of the elements
    taken into account apply to the elements used for the periods completed under the legislation
    of other Member States. `coefficient` is in basis points (10000 leaves the element as it
    is). -/
def revalorised (element coefficient : Nat) : Nat := element * coefficient / 10000

/-- Art. 56(1)(c)(ii) and (2): the revalorised basis over all the periods. -/
def revalorisedBasisAllPeriods (e : CalculationElements) (coefficient : Nat) : Nat :=
  revalorised (basisPerPeriod e) coefficient * (e.ownPeriods + e.foreignPeriods)

/-- An illustration of a national formula, not a rule of the Regulation: a benefit proportional
    to the periods, `perPeriod` for each month. -/
def proportionalBenefit (perPeriod periods : Nat) : Nat := perPeriod * periods

/-- Art. 56(1)(c)(i): what the person earned or paid under other legislations does not change the
    basis. -/
theorem foreign_basis_ignored (e : CalculationElements) (x : Nat) :
    basisPerPeriod { e with foreignBasis := x } = basisPerPeriod e := rfl

/-- Art. 56(1)(c)(ii): without periods elsewhere the basis is that of the national periods, up to
    rounding of the average. -/
theorem basisAllPeriods_le (e : CalculationElements) (h : e.foreignPeriods = 0) :
    basisAllPeriods e ≤ e.ownBasis := by
  simp only [basisAllPeriods, basisPerPeriod, h, Nat.add_zero]
  exact Nat.div_mul_le_self _ _

/-- Art. 56(2): a coefficient of 1 leaves the basis unchanged. -/
theorem revalorised_one (x : Nat) : revalorised x 10000 = x := by
  simp [revalorised]

/-- Art. 56(2): the same coefficient reaches the periods completed elsewhere, since the elements
    used for them are those of the legislation applied. -/
theorem revalorisation_extends (e : CalculationElements) :
    revalorisedBasisAllPeriods e 10000 = basisAllPeriods e := by
  simp [revalorisedBasisAllPeriods, basisAllPeriods, revalorised_one]

/-- Arts. 52(1)(b) and 56(1)(c): for a benefit proportional to the periods, the theoretical
    amount extends the national elements to all the periods and the pro rata calculation brings
    it back to the amount for the periods completed under the legislation applied: nothing is
    gained and nothing is lost. -/
theorem proRata_of_proportional (perPeriod own totalPeriods : Nat) (h : 0 < totalPeriods) :
    proRata (proportionalBenefit perPeriod totalPeriods) own totalPeriods
      = proportionalBenefit perPeriod own := by
  unfold proRata proportionalBenefit
  rw [Nat.mul_right_comm]
  exact Nat.mul_div_cancel _ h

/-! ## Schemes based on capital (Art. 56(1)(d)) -/

/-- Art. 56(1)(d): where the benefit is calculated on elements that are not linked to time, the
    amount taken into account for each unit of period completed under the legislation of another
    Member State: the capital accrued (or considered as accrued) divided by the corresponding
    units of periods in the pension scheme concerned. -/
def capitalPerUnit (capital ownUnits : Nat) : Nat := capital / ownUnits

/-- Art. 56(1)(d): the capital on which the theoretical amount of Art. 52(1)(b)(i) is
    calculated. -/
def theoreticalCapital (capital ownUnits foreignUnits : Nat) : Nat :=
  capital + foreignUnits * capitalPerUnit capital ownUnits

/-- Art. 56(1)(d): the periods completed elsewhere never reduce the capital taken into
    account. -/
theorem capital_le_theoretical (c o f : Nat) : c ≤ theoreticalCapital c o f :=
  Nat.le_add_right _ _

/-- Art. 56(1)(d): without periods elsewhere the capital is the capital accrued. -/
theorem theoreticalCapital_no_foreign (c o : Nat) : theoreticalCapital c o 0 = c := by
  simp [theoreticalCapital]

/-- Arts. 52(1)(b) and 56(1)(d): when the capital is a whole number `k` per unit of period, the
    pro rata share of the theoretical capital is the capital actually accrued. -/
theorem capital_proRata_neutral (k own foreign : Nat) (ho : 0 < own) :
    proRata (theoreticalCapital (k * own) own foreign) own (own + foreign) = k * own := by
  have hk : capitalPerUnit (k * own) own = k := Nat.mul_div_cancel k ho
  have ht : theoreticalCapital (k * own) own foreign = proportionalBenefit k (own + foreign) := by
    simp only [theoreticalCapital, hk, proportionalBenefit, Nat.mul_add, Nat.mul_comm]
  rw [ht]
  exact proRata_of_proportional k own (own + foreign) (by omega)

/-! ## Special schemes for civil servants (Art. 60) -/

/-- The provisions of Title I and of Chapter 5 to which Art. 60(1) refers. -/
inductive Provision where
  /-- Art. 6: aggregation of periods. -/
  | art6
  | art50
  /-- Art. 51(1) and (2): special schemes. -/
  | art51_1_2
  /-- Art. 51(3): insured when the risk materialises. -/
  | art51_3
  /-- Arts. 52 to 59. -/
  | arts52to59
  deriving DecidableEq, Repr

/-- Art. 60(1): Arts. 6, 50, 51(3) and 52 to 59 apply mutatis mutandis to persons covered by a
    special scheme for civil servants; Art. 51(1) and (2) are not in the list. -/
def appliesToCivilServants : Provision → Bool
  | .art51_1_2 => false
  | _ => true

/-- The periods of a person under a legislation that has a special scheme for civil servants. -/
structure CivilServantClaim where
  /-- Art. 60(2): the legislation makes the acquisition, liquidation, retention or recovery of
      the right subject to the condition that all periods of insurance be completed under one or
      more special schemes for civil servants in that Member State, or be regarded by its
      legislation as equivalent to such periods. -/
  ownSchemeRequired : Bool
  /-- Months that can be recognised under the legislation applied: completed under its special
      schemes for civil servants or regarded by it as equivalent. -/
  recognised : Nat
  /-- Other months completed under the legislation applied, in its general scheme. -/
  ownGeneral : Nat
  /-- Months completed under the legislation of other Member States. -/
  foreign : Nat
  deriving DecidableEq, Repr

/-- Art. 60(1) and (2): the periods taken into account for the special scheme for civil servants.
    With aggregation (Art. 6) in general; only the periods which can be recognised under the
    legislation applied where that legislation requires all periods to be completed under its
    own special schemes. -/
def civilServantPeriods (c : CivilServantClaim) : Nat :=
  if c.ownSchemeRequired then c.recognised else c.recognised + c.foreign

/-- Art. 60(2), second subparagraph: the periods taken into account for the award of benefits
    under the general scheme (or, failing that, the scheme applicable to manual or clerical
    workers) when the conditions of the special scheme are not satisfied. -/
def civilServantGeneralPeriods (c : CivilServantClaim) : Nat :=
  c.recognised + c.ownGeneral + c.foreign

/-- Art. 60(2): the benefit of the special scheme for civil servants if its minimum period is
    satisfied; under a legislation that requires all periods to be completed under its own
    special schemes, failing that the benefit of the general scheme. Unlike Art. 51(1), this
    fallback is not conditional on a previous affiliation to the general scheme. -/
def civilServantOutcome (minSpecial minGeneral : Nat) (c : CivilServantClaim) : SchemeOutcome :=
  if minSpecial ≤ civilServantPeriods c then .special
  else if c.ownSchemeRequired && decide (minGeneral ≤ civilServantGeneralPeriods c) then .general
  else .noBenefit

/-- Art. 60(3): where benefits under a special scheme for civil servants are calculated on the
    basis of the last salary or salaries received during a reference period, only the salaries
    (duly revalued) received during the periods for which the person was subject to that
    legislation are taken into account. Each salary comes with the Member State to whose
    legislation the person was then subject. -/
def referenceSalaries (s : MemberState) (salaries : List (MemberState × Nat)) : List Nat :=
  (salaries.filter fun p => p.1 == s).map (·.2)

/-- Art. 60(3): the average of the salaries taken into account. -/
def averageReferenceSalary (s : MemberState) (salaries : List (MemberState × Nat)) : Nat :=
  total (referenceSalaries s salaries) / (referenceSalaries s salaries).length

/-- Art. 60(2): a scheme that requires all periods to be completed under it does not aggregate
    periods completed in other Member States. -/
theorem closed_scheme_ignores_foreign (c : CivilServantClaim) (h : c.ownSchemeRequired = true) :
    civilServantPeriods c = c.recognised := by
  simp [civilServantPeriods, h]

/-- Art. 60(1): the other schemes aggregate them, as Art. 6 requires. -/
theorem open_scheme_aggregates (c : CivilServantClaim) (h : c.ownSchemeRequired = false) :
    civilServantPeriods c = c.recognised + c.foreign := by
  simp [civilServantPeriods, h]

/-- Art. 60(2), second subparagraph: the general scheme takes at least the periods that the
    special scheme took. -/
theorem civilServantPeriods_le_general (c : CivilServantClaim) :
    civilServantPeriods c ≤ civilServantGeneralPeriods c := by
  unfold civilServantPeriods civilServantGeneralPeriods
  split <;> omega

/-- Art. 60(2), second subparagraph: under a closed scheme the periods of civil service are not
    lost: if they satisfy the minimum period of the general scheme, a benefit is due under one
    scheme or the other, without any condition of affiliation. -/
theorem civil_service_not_lost (minSpecial minGeneral : Nat) (c : CivilServantClaim)
    (h : c.ownSchemeRequired = true) (hm : minGeneral ≤ c.recognised) :
    civilServantOutcome minSpecial minGeneral c ≠ .noBenefit := by
  have hg : minGeneral ≤ civilServantGeneralPeriods c := by
    unfold civilServantGeneralPeriods
    omega
  unfold civilServantOutcome
  split
  · simp
  · simp [h, hg]

/-- Art. 60(3): a salary received while subject to the legislation of another Member State does
    not enter the calculation. -/
theorem foreign_salary_ignored (s t : MemberState) (x : Nat) (l : List (MemberState × Nat))
    (h : t ≠ s) : referenceSalaries s ((t, x) :: l) = referenceSalaries s l := by
  simp [referenceSalaries, h]

/-- Art. 60(1): aggregation and the pro rata calculation apply to civil servants; the rules of
    Art. 51(1) and (2) on special schemes do not. -/
theorem civil_servants_provisions :
    appliesToCivilServants .art6 = true ∧ appliesToCivilServants .arts52to59 = true ∧
      appliesToCivilServants .art51_3 = true ∧ appliesToCivilServants .art51_1_2 = false := by
  decide

end EuLaw.Social.PensionSpecialSchemes
