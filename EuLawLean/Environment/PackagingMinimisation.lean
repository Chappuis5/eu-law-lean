import EuLawLean.Time.Calendar

/-!
# Directive 94/62/EC: packaging minimisation during the transition

[Directive 94/62/EC](https://eur-lex.europa.eu/eli/dir/1994/62/oj/eng);
[consolidation of 4 July 2018](https://eur-lex.europa.eu/eli/dir/1994/62/2018-07-04/eng),
Art. 9 and Annex II, point 1, first indent. The two corrigenda to the Directive concern Danish.
[Regulation (EU) 2025/40](https://eur-lex.europa.eu/eli/reg/2025/40/oj/eng),
Art. 70(1)(b) and Art. 71, preserves this particular part of the old market-placement rule
from 12 August 2026 through 31 December 2029. Its corrigenda identified in CELLAR as of
12 December 2026 do not affect the English text of this saving. Art. 10 of the new Regulation
has its own requirements from 1 January 2030. The comparison below does not apply its design
criteria, exemptions or empty-space rules to the old Directive.
The [Commission's 2026 guidance, section 10](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:52026XC03084)
explains the transition, including the different treatment of consumer acceptance after 2029.
[OJ 2005/C 44/13](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:52005XC0219(02))
published the reference to EN 13428:2004 on prevention by source reduction.

The other savings in Art. 70(1) concern markings, recycling and reporting. Art. 70(2)-(5)
addresses Commission decisions, national measures for particular formats and uses, and the
construction of references to the repealed Directive. None changes the dates in point (b).
Historical marketing before the repeal, national enforcement and authorisation under other
applicable rules are outside scope. Dates supplied are valid civil dates of placing on the market.

The Directive sets no universal weight, volume or empty-space limit. The necessary levels
of safety, hygiene and acceptance for the packed product and consumer, feasible alternatives
and the actual scope of standards require evidence. The comparisons below identify one
sufficient way to show avoidable packaging. A trade-off or an incomplete set of alternatives
does not by itself establish minimisation.
-/

namespace EuLaw.Environment.PackagingMinimisation

open EuLaw.Time

/-- Art. 9(1)-(2) as saved by Regulation 2025/40 Art. 70(1)(b).
The old minimisation requirement still applies to placements on either endpoint. -/
def withinSaving (placed : Date) : Bool :=
  decide (Date.mk 2026 8 12 ≤ placed ∧ placed ≤ Date.mk 2029 12 31)

/-- Annex II, point 1, first indent: case findings about one feasible design for the same
product and consumer. Choose common exact units of volume and of weight for the case.
The Directive supplies no rounding tolerance.
The three performance findings refer to the necessary level, not to an ideal maximum. -/
structure Design where
  volumeUnits : Nat
  weightUnits : Nat
  sufficientSafety : Bool
  sufficientHygiene : Bool
  sufficientAcceptance : Bool
  deriving Repr

/-- Annex II, point 1, first indent: reducing material cannot dispense with any of the
three necessary performance conditions for the packed product and consumer. -/
def Design.adequate (d : Design) : Bool :=
  d.sufficientSafety && d.sufficientHygiene && d.sufficientAcceptance

/-- Art. 9(1) and Annex II, point 1, first indent: a genuinely feasible and adequate
alternative evidences excess if it reduces volume or weight without increasing the other.
This is a sufficient comparison, not a complete engineering test for competing designs. -/
def Design.showsExcessIn (alternative proposed : Design) : Bool :=
  alternative.adequate && decide (
    alternative.volumeUnits ≤ proposed.volumeUnits ∧ alternative.weightUnits ≤ proposed.weightUnits ∧
    (alternative.volumeUnits < proposed.volumeUnits ∨ alternative.weightUnits < proposed.weightUnits))

/-- Annex II, point 1, first indent: an alternative unable to protect the product or consumer
at the required level cannot furnish this comparison, however small or light it is. -/
theorem inadequate_alternative_cannot_show_excess (alternative proposed : Design)
    (h : alternative.adequate = false) : alternative.showsExcessIn proposed = false := by
  simp [Design.showsExcessIn, h]

/-- Annex II, point 1, first indent: preserving the volume does not excuse excess weight
where a lighter, adequate, feasible comparator is established. -/
theorem lighter_at_same_volume_shows_excess (alternative proposed : Design)
    (ha : alternative.adequate = true) (hv : alternative.volumeUnits = proposed.volumeUnits)
    (hw : alternative.weightUnits < proposed.weightUnits) :
    alternative.showsExcessIn proposed = true := by
  simp [Design.showsExcessIn, ha, hv, hw, Nat.le_of_lt hw]

/-- Art. 9(1) and Annex II, point 1, first indent: technical assessment of a particular pack.
`minimumConfirmed` is an affirmative finding that the volume and weight are limited to
the minimum adequate amount in this case. It does not follow from a failure to find a
smaller candidate in the list. Comparators must be genuinely available and suitable for
comparison for the same packed product, consumer and conditions of use and distribution. -/
structure Examination where
  proposed : Design
  feasibleAlternatives : List Design := []
  minimumConfirmed : Bool := false
  deriving Repr

/-- Art. 9(1): findings on the minimisation requirement, independently of any standard. -/
inductive TechnicalFinding where
  | demonstrated | contrary | unresolved
  deriving DecidableEq, Repr

/-- Art. 9(1) and Annex II, point 1, first indent: the actual design must meet the necessary
performance levels and limit both quantities. An identified adequate reduction establishes
contrary evidence. In other cases the positive finding must have been established. -/
def Examination.finding (e : Examination) : TechnicalFinding :=
  if !e.proposed.adequate || e.feasibleAlternatives.any (·.showsExcessIn e.proposed) then .contrary
  else if e.minimumConfirmed then .demonstrated else .unresolved

/-- Annex II, point 1, first indent: an empty comparison set cannot establish conformity of
an adequate design when the minimum adequate amount has not otherwise been confirmed. -/
theorem no_comparators_do_not_establish_minimisation (d : Design) (h : d.adequate = true) :
    (Examination.mk d [] false).finding = .unresolved := by
  simp [Examination.finding, h]

/-- Art. 9(2)(a)-(b): status in *this technical area*. A harmonised standard may exist
without a current OJ reference covering it. The national route is available only in the
absence of a relevant harmonised standard, not merely in the absence of an OJ reference. -/
inductive HarmonisedStatus where
  | absent
  | existsWithoutApplicableOJReference
  | referenced (conforms : Bool)
  deriving DecidableEq, Repr

/-- Art. 9(2): findings for an area relevant to the saved requirement.
`conformsToEligibleNationalStandards` concerns the relevant national standards referred to
in Art. 9(3), with current eligibility established for the area. A private specification or
an unrecognised national standard cannot supply it. Art. 9(3) provided for communication
to the Commission and publication of references. Its procedure is not independently saved. -/
structure StandardArea where
  harmonised : HarmonisedStatus
  conformsToEligibleNationalStandards : Bool
  deriving Repr

/-- Art. 9(2)(a)-(b): the harmonised route requires current OJ coverage and conformity.
Member States separately publish references of national standards transposing harmonised
standards. An omission in that national publication does not cancel the Union OJ reference. -/
def StandardArea.presumption (a : StandardArea) : Bool :=
  match a.harmonised with
  | .absent => a.conformsToEligibleNationalStandards
  | .existsWithoutApplicableOJReference => false
  | .referenced conforms => conforms

/-- Art. 9(2)(b): the existence of a relevant harmonised standard precludes substitution of
a national standard even when the harmonised reference has not been published in the OJ. -/
theorem unpublished_harmonised_precludes_national (national : Bool) :
    (StandardArea.mk .existsWithoutApplicableOJReference national).presumption = false := rfl

/-- Art. 9(2): all areas needed for the particular saved requirement. The first is mandatory;
an absence of any standards evidence is represented by an area without qualifying conformity.
Unrelated standards (for example one dealing only with recycling) supply no coverage here. -/
structure StandardsEvidence where
  first : StandardArea
  otherAreas : List StandardArea := []
  deriving Repr

/-- Art. 9(2): Member States must presume conformity with the saved requirement when relevant
standards cover it. Different fields may have different available routes. -/
def StandardsEvidence.presumption (s : StandardsEvidence) : Bool :=
  s.first.presumption && s.otherAreas.all StandardArea.presumption

/-- Art. 9(1)-(2): outcome for the saved requirement alone. `contraryEvidenceToPresumption`
retains both the qualifying presumption and the contrary evidence; resolution of a dispute
or adoption of a market-surveillance measure requires its own applicable procedure. -/
inductive Outcome where
  | outsideSaving
  | demonstrated
  | presumed
  | requirementFailed
  | contraryEvidenceToPresumption
  | unresolved
  deriving DecidableEq, Repr

/-- Art. 9(1)-(2), Annex II, point 1, first indent, and Regulation 2025/40 Art. 70(1)(b).
Use no examination when there is no direct technical assessment. The date is that of placing
the packaging on the market. Neither a missing standard nor an incomplete comparison proves
a failure. A positive conclusion concerns only the saved weight and volume requirement. -/
def assessPlacement (placed : Date) (technical : Option Examination) (standards : StandardsEvidence) :
    Outcome :=
  if !withinSaving placed then .outsideSaving else
    match technical.map Examination.finding |>.getD .unresolved with
    | .demonstrated => .demonstrated
    | .unresolved => if standards.presumption then .presumed else .unresolved
    | .contrary => if standards.presumption then .contraryEvidenceToPresumption else .requirementFailed

/-- Art. 9(2): the presumption operates even without a separate direct examination. -/
theorem qualifying_standards_suffice_for_presumption (placed : Date) (s : StandardsEvidence)
    (hd : withinSaving placed = true) (hs : s.presumption = true) :
    assessPlacement placed none s = .presumed := by
  simp [assessPlacement, hd, hs]

/-- Regulation 2025/40 Art. 70(1)(b): evidence and conformity to standards cannot prolong
the saving beyond its dates or turn it into the pre-repeal assessment. -/
theorem outside_dates_ends_assessment (placed : Date) (e : Option Examination)
    (s : StandardsEvidence) (hd : withinSaving placed = false) :
    assessPlacement placed e s = .outsideSaving := by
  simp [assessPlacement, hd]

/-! ### Art. 24 of 31994L0062: entry into force -/

/-- Art. 24 of 31994L0062: publication in the Official Journal on 31 December 1994. -/
def art24Publication : EuLaw.Time.Date := ⟨1994, 12, 31⟩

/-- Art. 24 of 31994L0062: entry into force on the day of its publication, that is 31 December 1994. -/
def art24EntryIntoForce : EuLaw.Time.Date := ⟨1994, 12, 31⟩

/-- Art. 25 of 31994L0062: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art25Addressees : List String := ["Member States"]

end EuLaw.Environment.PackagingMinimisation
