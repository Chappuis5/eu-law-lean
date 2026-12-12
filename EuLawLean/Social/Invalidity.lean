import EuLawLean.Social.PensionCoordination
import EuLawLean.Social.PensionSpecialSchemes

/-!
# Invalidity benefits: Title III, Chapter 4 of Regulation (EC) No 883/2004

Source: Regulation (EC) No 883/2004 on the coordination of social security systems,
<https://eur-lex.europa.eu/eli/reg/2004/883/oj>, Arts. 44 to 49 and Annexes VI and VII, in the
consolidated text `02004R0883-20261101` retrieved from CELLAR on 12 December 2026. Arts. 44 to
49 are unchanged since 2004; Annex VI is in the version resulting from Regulations (EC)
No 988/2009, (EU) No 1224/2012, (EU) No 517/2013, (EU) 2017/492 and (EU) 2026/2359.

The chapter chooses between two regimes. Under type A legislations the amount of invalidity
benefits does not depend on the duration of the periods: one institution pays, under its own
legislation (Art. 44). In every other case Chapter 5 on old-age and survivors' pensions applies
mutatis mutandis: each institution pays the higher of its independent and pro rata benefit
(Art. 46(1)). This module therefore reuses `EuLawLean/Social/SocialSecurity.lean` (`awards`),
`EuLawLean/Social/PensionCoordination.lean` (Art. 53(3)) and
`EuLawLean/Social/PensionSpecialSchemes.lean` (Arts. 51(1) and 60).

## What is modelled

1. Art. 44(1) and Annex VI: type A and type B legislations, with the Member States that have an
   entry in Annex VI.
2. Arts. 44(2), 46(1) and (2): which regime applies to a career, and Art. 44(2) and (3): which
   institution pays under the single-benefit regime.
3. Art. 44(4): the limits of Art. 53(3) on what a national rule to prevent overlapping may take
   into account.
4. Art. 45: aggregation with the rule of Art. 51(1) for special schemes.
5. Art. 46(3) and Annex VII: when a decision on the degree of invalidity binds the institution
   of another Member State.
6. Art. 47: the regime after an aggravation, the supplement that keeps the previous amount, and
   the institution that provides the benefits when no other institution does.
7. Art. 48: conversion into old-age benefits, continued invalidity benefits from the other
   institutions, invalidity benefits from the date of conversion of an Art. 44 benefit, and
   recalculation of Art. 44 benefits.
8. Art. 49: the provisions that apply to special schemes for civil servants.

Arithmetic: amounts are natural numbers (for example cents), periods are whole months.

Assumptions (also stated at each definition):
* Annex VI lists particular legislations, not Member States. `annexVIStates` holds the States
  with an entry in the consolidated text; whether a given legislation is the one listed is an
  input. The adaptations of the EEA Agreement and of the agreement with Switzerland are not
  included, and the entry of the United Kingdom is left out since it is not a `MemberState`.
* Annex VII gives the concordance scheme by scheme between Belgium, France and Italy. Only the
  three States are encoded; the cell of the table for the two schemes concerned is an input.
* Art. 44(2): entitlement under the legislation applicable when the incapacity occurred, and
  under another legislation for Art. 44(3), are inputs (they depend on national conditions,
  after Art. 45).

Not modelled: the scheme-by-scheme cells of Annex VII, the national conditions of entitlement
and of conversion, Art. 55(3) for rules that prevent the acquisition of a right (referred to by
Art. 44(4)), and the procedure of Regulation (EC) No 987/2009 (Arts. 45 to 49).
-/

namespace EuLaw.Social.Invalidity

open EuLaw.Social.SocialSecurity

/-! ## Type A and type B legislations (Art. 44(1), Annex VI) -/

/-- Art. 44(1): the two types of legislation on invalidity benefits. -/
inductive LegislationType where
  /-- The amount of invalidity benefits is independent of the duration of the periods of
      insurance or residence, and the legislation is expressly included in Annex VI. -/
  | typeA
  /-- Any other legislation. -/
  | typeB
  deriving DecidableEq, Repr

/-- Annex VI: the Member States with an entry, each for particular legislations: Czechia,
    Estonia, Ireland, Greece, Croatia, Latvia, Hungary, Slovakia and Sweden. -/
def annexVIStates : List MemberState := [.CZ, .EE, .IE, .EL, .HR, .LV, .HU, .SK, .SE]

/-- Art. 44(1): the type of a legislation. Type A requires both that the amount is independent
    of the duration of the periods and that the legislation is expressly included in Annex VI
    (`listed`), which is only possible for a Member State with an entry there. -/
def legislationType (s : MemberState) (amountIndependentOfPeriods listed : Bool) :
    LegislationType :=
  if amountIndependentOfPeriods && listed && annexVIStates.contains s then .typeA else .typeB

/-- Art. 44(1): a legislation of a Member State without an entry in Annex VI is of type B,
    whatever its method of calculation. -/
theorem typeB_outside_annexVI (s : MemberState) (a l : Bool)
    (h : annexVIStates.contains s = false) : legislationType s a l = .typeB := by
  unfold legislationType
  rw [h]
  simp

/-- Art. 44(1): a legislation whose amount depends on the duration of the periods is of type B,
    even in a Member State listed in Annex VI. -/
theorem typeB_if_duration_matters (s : MemberState) (l : Bool) :
    legislationType s false l = .typeB := by
  simp [legislationType]

/-- Art. 44(1): inclusion in Annex VI is a condition of its own. -/
theorem typeB_if_not_listed (s : MemberState) (a : Bool) : legislationType s a false = .typeB := by
  simp [legislationType]

/-- Annex VI: for example, the French and German legislations are of type B. -/
theorem france_germany_typeB (a l : Bool) :
    legislationType .FR a l = .typeB ∧ legislationType .DE a l = .typeB := by
  constructor <;> exact typeB_outside_annexVI _ a l (by decide)

/-! ## The two regimes (Arts. 44(2), 46(1) and 46(2)) -/

/-- A legislation to which the person has been subject. -/
structure Spell where
  state : MemberState
  type : LegislationType
  deriving DecidableEq, Repr

/-- How the invalidity benefits are determined. -/
inductive Regime where
  /-- Art. 44(2) and (3): benefits from one institution only, in accordance with its
      legislation. -/
  | singleBenefit
  /-- Art. 46(1): Chapter 5 applies mutatis mutandis: an independent and a pro rata benefit from
      each institution. -/
  | chapter5
  deriving DecidableEq, Repr

/-- The career of a person who has been successively or alternately subject to the legislation of
    two or more Member States, at the time of the incapacity for work followed by invalidity. -/
structure InvalidityCase where
  /-- The legislations to which the person has been subject. -/
  spells : List Spell
  /-- The type of the legislation applicable when the incapacity occurred. -/
  typeAtIncapacity : LegislationType
  /-- Art. 46(2), first indent: the person satisfies the conditions of that legislation
      exclusively, or of others of the same type, taking Art. 45 into account where appropriate,
      without having recourse to periods completed under a type B legislation. -/
  satisfiesTypeAAlone : Bool := false
  /-- Art. 46(2), second indent: the person asserts a claim to old-age benefits (taking
      Art. 50(1) into account). -/
  claimsOldAge : Bool := false
  deriving DecidableEq, Repr

/-- Art. 44(2): periods completed exclusively under type A legislations. -/
def onlyTypeA (c : InvalidityCase) : Bool := c.spells.all fun s => s.type == .typeA

/-- Art. 46(2): a person previously subject to a type B legislation who suffers incapacity while
    subject to a type A legislation receives benefits in accordance with Art. 44, provided that
    the conditions of the type A legislations are satisfied without type B periods and that no
    claim to old-age benefits is asserted. -/
def art46_2 (c : InvalidityCase) : Bool :=
  !onlyTypeA c && c.typeAtIncapacity == .typeA && c.satisfiesTypeAAlone && !c.claimsOldAge

/-- Arts. 44(2), 46(1) and 46(2): the regime applicable to the career. -/
def regime (c : InvalidityCase) : Regime :=
  if onlyTypeA c || art46_2 c then .singleBenefit else .chapter5

/-- Art. 44(2) and (3): the Member State whose institution pays under the single-benefit regime:
    the one whose legislation was applicable when the incapacity for work followed by invalidity
    occurred, if the person is entitled under it; otherwise another Member State under whose
    legislation the person is still entitled, if any. -/
def payingState (atIncapacity : MemberState) (entitledThere : Bool)
    (stillEntitledElsewhere : Option MemberState) : Option MemberState :=
  if entitledThere then some atIncapacity else stillEntitledElsewhere

/-- Arts. 44(2), 44(3) and 46(1): the amounts due. Under the single-benefit regime, the benefit
    of the paying institution in accordance with its legislation (`nationalAmount`). Otherwise
    the amounts of Chapter 5, computed by `awards` from the claims against each Member State. -/
def invalidityAwards (r : Regime) (payer : Option MemberState) (nationalAmount : Nat)
    (claims : List PensionClaim) : List (MemberState × Nat) :=
  match r, payer with
  | .chapter5, _ => awards claims
  | .singleBenefit, some s => [(s, nationalAmount)]
  | .singleBenefit, none => []

/-- Art. 44(2): a career completed exclusively under type A legislations is under the
    single-benefit regime. -/
theorem onlyTypeA_single (c : InvalidityCase) (h : onlyTypeA c = true) :
    regime c = .singleBenefit := by
  simp [regime, h]

/-- Art. 46(1): where the incapacity occurs under a type B legislation and at least one
    legislation is not of type A, Chapter 5 applies. -/
theorem typeB_at_incapacity_chapter5 (c : InvalidityCase) (h : onlyTypeA c = false)
    (hb : c.typeAtIncapacity = .typeB) : regime c = .chapter5 := by
  simp [regime, art46_2, h, hb]

/-- Art. 46(2), second indent: asserting a claim to old-age benefits brings a mixed career back
    to Chapter 5. -/
theorem oldAge_claim_chapter5 (c : InvalidityCase) (h : onlyTypeA c = false)
    (ho : c.claimsOldAge = true) : regime c = .chapter5 := by
  simp [regime, art46_2, h, ho]

/-- Art. 46(2), first indent: so does the need for type B periods. -/
theorem needs_typeB_chapter5 (c : InvalidityCase) (h : onlyTypeA c = false)
    (hs : c.satisfiesTypeAAlone = false) : regime c = .chapter5 := by
  simp [regime, art46_2, h, hs]

/-- Art. 44(2): under the single-benefit regime at most one institution pays. -/
theorem single_benefit_one_payer (payer : Option MemberState) (n : Nat)
    (claims : List PensionClaim) :
    (invalidityAwards .singleBenefit payer n claims).length ≤ 1 := by
  cases payer <;> simp [invalidityAwards]

/-- Art. 44(2): the institution of the Member State of the incapacity comes first. -/
theorem incapacity_state_first (s : MemberState) (e : Option MemberState) :
    payingState s true e = some s := rfl

/-- Art. 44(3): a person not entitled there keeps what another legislation still gives. -/
theorem fallback_elsewhere (s : MemberState) (e : Option MemberState) :
    payingState s false e = e := rfl

/-! ## Overlapping and aggregation (Arts. 44(4) and 45) -/

/-- Art. 44(4): if the legislation under which the single benefit is paid has rules for
    reduction, suspension or withdrawal in the case of overlapping with other income or with
    benefits of a different kind, Art. 53(3) applies mutatis mutandis: the amount of a foreign
    benefit or income that may be taken into account is that of `PensionCoordination.taken`. -/
def takenForInvalidity (r : PensionCoordination.OverlapRule)
    (i : PensionCoordination.ForeignItem) : Nat :=
  PensionCoordination.taken r i

/-- Art. 45: where the right to benefits is conditional upon the completion of periods of
    insurance or residence, the competent institution applies Art. 51(1) mutatis mutandis: a
    period completed elsewhere counts for a special scheme as `PensionSpecialSchemes.countsFor`
    says. -/
def countsForInvalidity (r : PensionSpecialSchemes.Requirement)
    (p : PensionSpecialSchemes.ForeignPeriod) : Bool :=
  PensionSpecialSchemes.countsFor r p

/-- Arts. 44(4) and 53(3)(c): a benefit from voluntary or continued optional insurance is not
    taken into account against an invalidity benefit either. -/
theorem voluntary_not_taken (r : PensionCoordination.OverlapRule)
    (i : PensionCoordination.ForeignItem) (h : i.voluntary = true) :
    takenForInvalidity r i = 0 :=
  PensionCoordination.taken_voluntary r i h

/-! ## Degree of invalidity (Art. 46(3), Annex VII) -/

/-- Annex VII: the Member States between whose legislations a concordance on the conditions
    relating to the degree of invalidity is acknowledged for some schemes: Belgium, France and
    Italy. -/
def annexVIIStates : List MemberState := [.BE, .FR, .IT]

/-- Art. 46(3): a decision taken by the institution of `deciding` on the degree of invalidity of
    the claimant is binding on the institution of `other`, provided that the concordance between
    the two legislations is acknowledged in Annex VII. `cellConcordance` is the entry of the
    Annex for the two schemes concerned ("Concordance" or "No concordance"). -/
def degreeBinding (deciding other : MemberState) (cellConcordance : Bool) : Bool :=
  annexVIIStates.contains deciding && annexVIIStates.contains other && deciding != other &&
    cellConcordance

/-- Art. 46(3): outside Belgium, France and Italy no decision on the degree of invalidity binds
    another institution: each institution assesses it under its own legislation. -/
theorem not_binding_outside_annexVII (d o : MemberState) (c : Bool)
    (h : annexVIIStates.contains d = false) : degreeBinding d o c = false := by
  unfold degreeBinding
  rw [h]
  simp

/-- Art. 46(3): the same holds when the institution to be bound is outside the Annex. -/
theorem not_binding_on_outsider (d o : MemberState) (c : Bool)
    (h : annexVIIStates.contains o = false) : degreeBinding d o c = false := by
  unfold degreeBinding
  rw [h]
  simp

/-- Art. 46(3): a French decision does not bind a German institution, whatever the scheme. -/
theorem france_does_not_bind_germany (c : Bool) : degreeBinding .FR .DE c = false :=
  not_binding_on_outsider .FR .DE c (by decide)

/-- Annex VII: without concordance for the two schemes concerned there is no binding effect. -/
theorem no_concordance_not_binding (d o : MemberState) : degreeBinding d o false = false := by
  simp [degreeBinding]

/-! ## Aggravation of invalidity (Art. 47) -/

/-- Art. 47(1): the regime under which benefits are provided after an aggravation of an
    invalidity for which the person receives benefits. Chapter 5 mutatis mutandis (point (a)),
    except that the benefit is provided in accordance with Art. 44(2) where the person has been
    subject to two or more type A legislations and, since receiving benefit, has not been subject
    to the legislation of another Member State (point (b)). -/
def regimeAfterAggravation (subjectToTypeAOnly subjectElsewhereSince : Bool) : Regime :=
  if subjectToTypeAOnly && !subjectElsewhereSince then .singleBenefit else .chapter5

/-- Art. 47(2): if the total of the benefits payable after the aggravation is lower than the
    benefit the person was receiving at the expense of the institution previously competent, that
    institution pays a supplement equal to the difference. -/
def aggravationSupplement (previousAmount newTotal : Nat) : Nat := previousAmount - newTotal

/-- Art. 47(3): if the person is not entitled to benefits at the expense of an institution of
    another Member State, the institution of the Member State previously competent provides the
    benefits under its legislation, taking the aggravation into account. -/
def providerAfterAggravation (previous : MemberState) (entitledElsewhere : Option MemberState) :
    MemberState :=
  entitledElsewhere.getD previous

/-- Art. 47(2): an aggravation never leaves the person with less than before. -/
theorem aggravation_no_loss (previous newTotal : Nat) :
    previous ≤ newTotal + aggravationSupplement previous newTotal := by
  unfold aggravationSupplement
  omega

/-- Art. 47(2): no supplement when the new benefits reach the previous amount. -/
theorem no_supplement_if_higher (previous newTotal : Nat) (h : previous ≤ newTotal) :
    aggravationSupplement previous newTotal = 0 := by
  unfold aggravationSupplement
  omega

/-- Art. 47(2): the supplement brings the total exactly to the previous amount, not above. -/
theorem supplement_exact (previous newTotal : Nat) (h : newTotal ≤ previous) :
    newTotal + aggravationSupplement previous newTotal = previous := by
  unfold aggravationSupplement
  omega

/-- Art. 47(1)(b): the single-benefit regime survives an aggravation only for a person who has
    stayed under type A legislations. -/
theorem aggravation_single_iff (a e : Bool) :
    regimeAfterAggravation a e = .singleBenefit ↔ a = true ∧ e = false := by
  cases a <;> cases e <;> simp [regimeAfterAggravation]

/-- Art. 47(3): someone always provides the benefits after an aggravation. -/
theorem previous_institution_remains (s : MemberState) :
    providerAfterAggravation s none = s := rfl

/-! ## Conversion into old-age benefits (Art. 48) -/

/-- What an institution provides to a person who was receiving invalidity benefits from it. -/
inductive Provided where
  | invalidity
  | oldAge
  | nothing
  deriving DecidableEq, Repr

/-- The position of one institution that provides invalidity benefits. -/
structure InstitutionPosition where
  state : MemberState
  /-- Art. 48(1): the legislation it applies provides for conversion and its conditions are
      satisfied. -/
  conversionApplies : Bool
  /-- Art. 48(2): the person still satisfies the conditions for its invalidity benefits. -/
  invalidityConditionsMet : Bool
  deriving DecidableEq, Repr

/-- Art. 48(1) and (2): invalidity benefits are converted into old-age benefits under the
    conditions of the legislation under which they are provided. Where the person can establish
    a claim to old-age benefits under the legislation of other Member States, an institution
    continues to provide its invalidity benefits until the conversion becomes applicable in
    respect of it, or otherwise for as long as their conditions are satisfied. -/
def providedBy (i : InstitutionPosition) : Provided :=
  if i.conversionApplies then .oldAge
  else if i.invalidityConditionsMet then .invalidity
  else .nothing

/-- Art. 48(3): where invalidity benefits provided in accordance with Art. 44 are converted into
    old-age benefits and the person does not yet satisfy the conditions of the legislation of
    another Member State for receiving old-age benefits, that Member State provides invalidity
    benefits from the date of the conversion, in accordance with Chapter 5 as if it had been
    applicable when the incapacity occurred, until those conditions are satisfied. -/
def bridgingInvalidityDue (art44BenefitConverted oldAgeConditionsMetThere : Bool) : Bool :=
  art44BenefitConverted && !oldAgeConditionsMetThere

/-- Art. 48(4): invalidity benefits provided under Art. 44 are recalculated in accordance with
    Chapter 5 as soon as the beneficiary satisfies the qualifying conditions for invalidity
    benefits of a type B legislation, or receives old-age benefits under the legislation of
    another Member State. -/
def art44Recalculated (satisfiesTypeBConditions receivesOldAgeElsewhere : Bool) : Bool :=
  satisfiesTypeBConditions || receivesOldAgeElsewhere

/-- Art. 48(2): an old-age pension elsewhere does not end invalidity benefits whose conditions
    are still satisfied. -/
theorem invalidity_continues (i : InstitutionPosition) (h : i.conversionApplies = false)
    (hc : i.invalidityConditionsMet = true) : providedBy i = .invalidity := by
  simp [providedBy, h, hc]

/-- Art. 48(1) and (2): an institution whose conditions are satisfied never stops paying at the
    conversion: it provides either invalidity or old-age benefits. -/
theorem no_gap_at_conversion (i : InstitutionPosition) (hc : i.invalidityConditionsMet = true) :
    providedBy i ≠ .nothing := by
  cases h : i.conversionApplies <;> simp [providedBy, h, hc]

/-- Art. 48(3): the invalidity benefits from the date of conversion end when the old-age
    conditions of that Member State are satisfied. -/
theorem bridging_ends (c : Bool) : bridgingInvalidityDue c true = false := by
  simp [bridgingInvalidityDue]

/-- Art. 48(3): they are due only after the conversion of an Art. 44 benefit. -/
theorem bridging_requires_conversion (o : Bool) : bridgingInvalidityDue false o = false := by
  simp [bridgingInvalidityDue]

/-- Art. 48(4): either event is enough to leave the single-benefit regime. -/
theorem recalculated_of_oldAge (b : Bool) : art44Recalculated b true = true := by
  simp [art44Recalculated]

/-! ## Special schemes for civil servants (Art. 49) -/

/-- The provisions to which Art. 49 refers, and Art. 45 which it leaves out. -/
inductive Provision where
  | art6
  | art44
  | art45
  | art46
  | art47
  | art48
  /-- Art. 60(2) and (3): schemes that require all periods to be completed under them, and last
      salaries (`PensionSpecialSchemes.civilServantOutcome`, `referenceSalaries`). -/
  | art60_2_3
  deriving DecidableEq, Repr

/-- Art. 49: Arts. 6, 44, 46, 47 and 48 and Art. 60(2) and (3) apply mutatis mutandis to persons
    covered by a special scheme for civil servants. Art. 45, and with it Art. 51(1), is not in
    the list: Art. 60(2) takes its place. -/
def appliesToCivilServants : Provision → Bool
  | .art45 => false
  | _ => true

/-- Arts. 49 and 60(2): the periods taken into account for an invalidity benefit under a special
    scheme for civil servants. -/
def civilServantInvalidityPeriods (c : PensionSpecialSchemes.CivilServantClaim) : Nat :=
  PensionSpecialSchemes.civilServantPeriods c

/-- Arts. 49 and 60(2): a scheme that requires all periods to be completed under it does not
    aggregate foreign periods for invalidity benefits either. -/
theorem closed_scheme_invalidity (c : PensionSpecialSchemes.CivilServantClaim)
    (h : c.ownSchemeRequired = true) : civilServantInvalidityPeriods c = c.recognised :=
  PensionSpecialSchemes.closed_scheme_ignores_foreign c h

/-- Art. 49: the list of provisions. -/
theorem civil_servants_provisions :
    appliesToCivilServants .art6 = true ∧ appliesToCivilServants .art44 = true ∧
      appliesToCivilServants .art46 = true ∧ appliesToCivilServants .art47 = true ∧
      appliesToCivilServants .art48 = true ∧ appliesToCivilServants .art60_2_3 = true ∧
      appliesToCivilServants .art45 = false := by
  decide

end EuLaw.Social.Invalidity
