import EuLawLean.Transport.Roadworthiness

/-!
# Directive 2014/47/EU on technical roadside inspections of commercial vehicles

OJ L 127, 29 April 2014, p. 134. <https://eur-lex.europa.eu/eli/dir/2014/47/oj/eng>.
English CELLAR consolidation 02014L0047-20220927, checked 12 December 2026:
<https://eur-lex.europa.eu/eli/dir/2014/47/2022-09-27/eng>. Delegated Directive 2021/1716
replaced the introductory category references and the tractor designations from 27 September
2022. No later amending act found. The proposed roadworthiness package, COM(2025) 180,
procedure 2025/0097(COD), is outside this version.

The assessment follows a commercial vehicle on a public road in a Member State, whether
registered in the Union or elsewhere. It distinguishes inspections from periodic tests under
Directive 2014/45/EU, reusing that model's vehicle categories and severity classification.
Inputs include the vehicle's legal classification, inspection history, item-level technical
findings, the inspector's discretionary decisions, and the legal and factual conditions of
any temporary permission. Technical testing standards and compliance with national law are
not inferred from a roadside outcome.
-/

namespace EuLaw.Transport.RoadsideInspections

open EuLaw.Time
open EuLaw.Transport.Roadworthiness (Category Deficiency Severity)

/-- Arts. 26 to 28: general application and repeal of Directive 2000/30/EC from 20 May 2018;
    this pair of directives was published and entered into force on the same days. -/
def entryIntoForce : Date := Roadworthiness.publication.addDays 20

/-- Art. 26(1), Art. 27: national application and repeal of Directive 2000/30/EC. -/
def application : Date := Roadworthiness.applicationDate

/-- Art. 26(1),(2): national adoption and publication by 20 May 2017, immediate information
    to the Commission, reference on official publication, and communication of the main measures.
    The separate application dates govern when the national measures must be applied. -/
def nationalMeasures (adopted published : Date) (immediatelyInformed reference mainTexts : Bool) : Bool :=
  adopted.Valid && published.Valid && adopted ≤ published &&
    published ≤ Roadworthiness.transpositionDeadline && immediatelyInformed && reference && mainTexts

/-- Art. 26(1): risk-rating requirements begin one year after general application. -/
def riskApplication : Date := ⟨2019, 5, 20⟩

/-- Art. 2(1)(d), Delegated Directive 2021/1716 Art. 2: terminology changes on this date. -/
def tractorChange : Date := ⟨2022, 9, 27⟩

/-- Arts. 1, 2(1), 3(6): classification evidence for the particular vehicle.
    The M/N/O designation incorporates seating and mass. For tractors, the old T5 designation
    is supplied independently of the current type. Speeds are exact kilometres per hour. -/
structure Vehicle where
  category : Category
  designSpeed : Rat
  commercial : Bool
  mainlyPublicCommercialHaulage : Bool := false
  previouslyT5 : Bool := false
  deriving Repr

/-- Arts. 2(1), 5(1), 6. Only groups (a) to (c) count towards the Union percentage and
    the mandatory risk system. National inspection powers under Art. 2(2) are additional. -/
inductive Scope where
  | outsideMinimum | roadsideOnly | roadsideAndRiskGroup
  deriving DecidableEq, Repr

/-- Arts. 1 to 3, 26: whether the EU minimum covers the vehicle on this public road.
    Includes professional and own-account use in the commercial-use finding (Art. 3(6)).
    Date and category determine the applicable tractor rule, irrespective of registration State. -/
def scope (v : Vehicle) (day : Date) : Scope :=
  if !day.Valid || day < application || !v.commercial || v.designSpeed ≤ 25 then .outsideMinimum
  else match v.category with
    | .mno .M2 | .mno .M3 | .mno .N2 | .mno .N3 | .mno .O3 | .mno .O4 =>
      .roadsideAndRiskGroup
    | .t c =>
      if v.mainlyPublicCommercialHaulage && 40 < v.designSpeed &&
          (if day < tractorChange then v.previouslyT5 else c.named)
      then .roadsideOnly else .outsideMinimum
    | _ => .outsideMinimum

/-- Art. 6, Art. 26(1): the designated risk group enters the mandatory system from May 2019. -/
def riskSystemApplies (v : Vehicle) (day : Date) : Bool :=
  scope v day == .roadsideAndRiskGroup && riskApplication ≤ day

/-- Art. 5(1): count initial inspections of groups (a) to (c) in the Union in the same
    calendar year. The denominator counts vehicles in those groups registered or put into
    service in Member States. Foreign-registered vehicles can also undergo inspections.
    Art. 5(2) is a proportionate national effort obligation, without a national 5% quota. -/
def unionTargetMet (initialInspections euFleet : Nat) : Bool :=
  decide (5 * euFleet ≤ 100 * initialInspections)

/-- Art. 5(1): exact minimum number of inspections including for fleets not divisible by 20. -/
theorem target_iff_rounded_up (i fleet : Nat) :
    unionTargetMet i fleet = true ↔ (fleet + 19) / 20 ≤ i := by
  simp only [unionTargetMet, decide_eq_true_eq]
  omega

/-- Art. 6, Annex I points 1 and 3: observed deficiencies across the roadside, periodic
    and, when admitted, voluntary checks in one annual band. Include clean checks. -/
structure Checks where
  inspections : Nat
  minor : Nat := 0
  major : Nat := 0
  dangerous : Nat := 0
  deriving Repr

/-- Art. 6, Annex I point 1: the score counts findings rather than just the
    highest severity assigned to a vehicle. -/
def Checks.points (h : Checks) : Nat := h.minor + 10 * h.major + 40 * h.dangerous

/-- Art. 6, Annex I point 3: zero checks cannot have produced a deficiency. -/
def Checks.consistent (h : Checks) : Bool := h.inspections != 0 || h.points == 0

/-- Art. 6, Annex I point 3(b): annual risk score as an exact ratio; no score if no checks. -/
def Checks.annualScore (h : Checks) : Option Rat :=
  if h.inspections == 0 then none else some ((h.points : Rat) / h.inspections)

/-- Art. 6, Annex I point 3(a): three-year weighted numerator of the overall score. -/
def weightedPoints (recent middle oldest : Checks) : Nat :=
  3 * recent.points + 2 * middle.points + oldest.points

/-- Art. 6, Annex I: with identical check totals, the same additional dangerous deficiency
    in the most recent rather than the oldest band adds 80 more points to the numerator. -/
theorem dangerous_recency_effect (a b c : Checks) :
    weightedPoints { a with dangerous := a.dangerous + 1 } b c =
      weightedPoints a b { c with dangerous := c.dangerous + 1 } + 80 := by
  simp only [weightedPoints, Checks.points]
  omega

/-- Art. 6, Annex I points 2 and 3(a): optional Annex I calculation. Supply checks in the
    last 12, preceding 12, and oldest 12 months. The diagram weights the three defect totals
    by 3, 2 and 1; the denominator is the UNWEIGHTED number of checks across the bands.
    A no-check year contributes zero; with no checks at all the ratio is undefined. -/
def overallScore (recent middle oldest : Checks) : Option Rat :=
  let checks := recent.inspections + middle.inspections + oldest.inspections
  if !recent.consistent || !middle.consistent || !oldest.consistent || checks == 0 then none
  else some ((weightedPoints recent middle oldest : Rat) / checks)

/-- Art. 6, Annex I point 3: percentiles among listed undertakings (or vehicles).
    Ranking and the resolution of ties are inputs under the chosen Annex methodology;
    30 and 80 themselves are in the middle band. These are not raw risk scores. -/
inductive RiskBand where
  | low | medium | high
  deriving DecidableEq, Repr

/-- Art. 6, Annex I point 3: the supplied percentile is exact, on the 0 to 100 scale. -/
def riskBand (percentile : Rat) : Option RiskBand :=
  if percentile < 0 || 100 < percentile then none
  else if percentile < 30 then some .low
  else if percentile ≤ 80 then some .medium else some .high

/-- Art. 9: possible bases for selecting a vehicle. High-risk vehicles may receive priority;
    authorities may also select randomly or on suspicion of a safety or environmental risk. -/
def selectionGround (highRisk randomSelection suspectedRisk : Bool) : Bool :=
  highRisk || randomSelection || suspectedRisk

/-- Arts. 7(1), 10(1)(a): latest available certificate (or copy, or an original/certified
    printout of an electronic certificate), and latest available roadside report.
    Electronic evidence may instead be accepted where nationally permitted and accessible. -/
structure InspectionEvidence where
  available : Bool
  qualifyingOnBoardCopy : Bool
  accessibleElectronicEvidence : Bool
  deriving Repr

/-- Art. 7(1): the on-board or nationally accepted electronic evidence for one record. -/
def InspectionEvidence.met (e : InspectionEvidence) (acceptsElectronic : Bool) : Bool :=
  !e.available || e.qualifyingOnBoardCopy || (acceptsElectronic && e.accessibleElectronicEvidence)

/-- Arts. 4, 9, 10(1),(2): every selected vehicle undergoes an initial visual assessment.
    Available documents must be checked and previously reported deficiencies verified.
    The outcome informs the inspector's decision whether to require a more detailed check.
    Optional cargo and other technical checks are not prerequisites for a valid initial check. -/
structure InitialInspection where
  certificateCheckedIfAvailable : Bool
  reportCheckedIfAvailable : Bool
  visualTechnicalAssessment : Bool
  earlierDeficienciesVerifiedIfAny : Bool
  detailedCheckOrdered : Bool
  deriving Repr

/-- Arts. 4, 10(1),(2): no completed initial decision when compulsory checks were omitted. -/
def InitialInspection.outcome (i : InitialInspection) : Option Bool :=
  if i.certificateCheckedIfAvailable && i.reportCheckedIfAvailable && i.visualTechnicalAssessment &&
      i.earlierDeficienciesVerifiedIfAny then some i.detailedCheckOrdered else none

/-- Art. 10(4): three calendar months backwards, clamping a missing day in the earlier month.
    Dates must already be valid in the actual comparison. -/
private def lookback (onDay : Date) : Date :=
  let monthIndex := onDay.year * 12 + onDay.month - 1 - 3
  let year := monthIndex / 12
  let month := monthIndex % 12 + 1
  ⟨year, month, min onDay.day (daysInMonth year month)⟩

/-- Art. 10(3),(4): an Annex II item considered necessary and relevant for a detailed
    inspection. A certificate or report demonstrating inspection of THIS item within the
    preceding three months precludes a repeat unless justified by an obvious deficiency.
    The exact three-month boundary is included; on the same day the previous check must have
    already occurred. A document proving a different item is not evidence for this one. -/
def detailedItem (today : Date) (necessaryRelevant obviousJustifies : Bool)
    (previouslyProved : Option Date) : Bool :=
  today.Valid && necessaryRelevant && (obviousJustifies || !previouslyProved.any (fun d =>
    d.Valid && lookback today ≤ d && d ≤ today))

/-- Art. 11(1)-(3): the three permitted places for a detailed inspection. -/
inductive Facility where
  | mobile | designated | testingCentre
  deriving DecidableEq, Repr

/-- Art. 8(1)-(4): impartial inspection and selection, including nationality and country
    of registration or entry into service. A detailed inspector must meet the Art. 13 and
    Annex IV requirements of 2014/45/EU, or an approved equivalent if national law permits
    this at a mobile unit or designated facility. -/
def inspectorEligible (site : Facility) (detailed nondiscriminatory impartial
    rewardIndependent usualQualifications nationalEquivalence approvedEquivalent : Bool) : Bool :=
  nondiscriminatory && impartial && rewardIndependent &&
    (!detailed || usualQualifications ||
      (site != .testingCentre && nationalEquivalence && approvedEquivalent))

/-- Art. 11: an indicated item that cannot be checked with the available equipment must
    be referred to an equipped centre or facility. A fixed place must be among the closest
    practicable sites and used as soon as possible. -/
def siteSuitable (site : Facility) (equipmentForItem closestPracticable asSoonAsPossible : Bool) :
    Bool :=
  equipmentForItem && (site == .mobile || (closestPracticable && asSoonAsPossible))

/-- Art. 12(1)-(3), Annex II: inspector supplies the per-item assessment under the table.
    As for periodic testing, the worst group prevails. An inspector MAY escalate by one group
    for multiple findings in one area whose combined effect is assessed as a higher safety risk. -/
def classify (findings : List Deficiency) (combinedHigherRisk electsEscalation : Bool) :
    Option Severity := Roadworthiness.classify findings (combinedHigherRisk && electsEscalation)

/-- Art. 12(3): even an elected escalation cannot skip a severity group. -/
theorem classification_bounds (ds : List Deficiency) (higher elects : Bool) (base final : Severity)
    (hb : Roadworthiness.worst ds = some base) (hf : classify ds higher elects = some final) :
    base.rank ≤ final.rank ∧ final.rank ≤ base.next.rank :=
  Roadworthiness.classify_le_next ds _ base final hb hf

/-- Arts. 13(3), 14(1),(3): all relevant inspections can lead to restrictions, including
    initial inspections. For serious cargo-securing deficiencies, applying the Art. 14
    procedure is optional under Art. 13(3). General rules on cargo remain independent. -/
inductive Source where
  | technical | cargoSecuring
  deriving DecidableEq, Repr

/-- Art. 14(3): particular danger and temporary decisions assessed by the competent
    authority. A nearest repair workshop must be capable of fixing the deficiencies.
    A conditional permission includes a reasonable, unexpired time limit and compliance
    with its conditions. A workshop permission is confined to that journey. -/
structure UseFacts where
  promptOrImmediateForDirectRoadRisk : Bool
  authorityPermitsConditionalUse : Bool
  conditionsAndTimeMet : Bool
  authorityPermitsWorkshopJourney : Bool
  fixedEnoughForWorkshop : Bool
  noImmediateRiskToPeople : Bool
  oneOfClosestCapableWorkshops : Bool
  deriving Repr

/-- Art. 14: a prohibition or restriction may coexist with transportation to a place of
    repair. The latter is not permission to drive the vehicle there under its own power. -/
inductive FurtherUse where
  | noArticle14Restriction | repairBeforeUse | conditionalUse | workshopJourneyOnly
  | restrictedOrProhibited
  deriving DecidableEq, Repr

/-- Arts. 12 to 14: result for an **unrectified** vehicle; classify technical findings first
    with classify. Apply the decision to outstanding findings; any binding restriction must
    be observed. Direct, immediate road-safety risk is a separate finding: the dangerous
    category in Art. 12(2)(c) also refers to environmental impact. -/
def furtherUse (grade : Option Severity) (source : Source) (applyCargoProcedure : Bool)
    (f : UseFacts) : FurtherUse :=
  if grade.isNone || (source == .cargoSecuring &&
      (!applyCargoProcedure || grade == some .minor)) then .noArticle14Restriction
  else if f.promptOrImmediateForDirectRoadRisk then
    if f.authorityPermitsWorkshopJourney && f.fixedEnoughForWorkshop && f.noImmediateRiskToPeople &&
        f.oneOfClosestCapableWorkshops then .workshopJourneyOnly else .restrictedOrProhibited
  else if grade == some .minor then .noArticle14Restriction
  else if f.authorityPermitsConditionalUse && f.conditionsAndTimeMet then .conditionalUse
  else .repairBeforeUse

/-- Art. 14(3): where the repair needed even for the short workshop journey is impossible,
    the directive expressly allows transport to an available place of repair. -/
def recoveryRoute (f : UseFacts) : Bool :=
  f.promptOrImmediateForDirectRoadRisk && !f.fixedEnoughForWorkshop

/-- Art. 14(3): conditional normal use cannot displace the restriction for a dangerous
    technical deficiency requiring immediate action, even when all other permissions exist. -/
theorem urgent_no_conditional_use (f : UseFacts) (h : f.promptOrImmediateForDirectRoadRisk = true) :
    furtherUse (some .dangerous) .technical false f ≠ .conditionalUse := by
  simp [furtherUse, h]; split <;> decide

/-- Arts. 14(2), 18: the available initiative differs for domestic, other Member State
    and third-country registrations. Registration includes putting into service, Art. 3(7). -/
inductive Registration where
  | domestic | otherMember | thirdCountry
  deriving DecidableEq, Repr

/-- Arts. 14(2), 18(1),(2): notification of results is compulsory in an EU
    cross-border case with major/dangerous findings OR a finding that actually resulted in a restriction or prohibition.
    A request for further testing is discretionary and distinct from this notification. -/
structure FollowUp where
  mustNotifyMemberContact : Bool
  mayOrderDomesticFullTest : Bool
  mayRequestMemberAction : Bool
  mayInformThirdCountry : Bool
  deriving DecidableEq, Repr

/-- Arts. 14(2), 18: rules for an inspection with findings. A domestic full test at a
    specified deadline is modelled in the major/dangerous case addressed by Art. 14. -/
def followUp (registration : Registration) (grade : Option Severity) (restrictedForFinding : Bool) :
    FollowUp :=
  let serious := grade == some .major || grade == some .dangerous
  { mustNotifyMemberContact := registration == .otherMember && (serious || (grade.isSome && restrictedForFinding))
    mayOrderDomesticFullTest := registration == .domestic && serious
    mayRequestMemberAction := registration == .otherMember && serious
    mayInformThirdCountry := registration == .thirdCountry && serious }

/-- Art. 18(1),(2): for vehicles from another Member State, a restriction can require
    notification even when the reported grade does not by itself enable the follow-up request. -/
theorem restricted_foreign_must_notify (grade : Severity) :
    (followUp .otherMember (some grade) true).mustNotifyMemberContact = true := by simp [followUp]

/-- Art. 15: only a more detailed inspection yielding at least one deficiency can give
    rise to a reasonable and proportionate fee under this provision. The text also says that
    the fee should be linked to the cost, separately from these express conditions. -/
def feePermitted (detailed : Bool) (grade : Option Severity) (reasonable proportionate : Bool) : Bool :=
  detailed && grade.isSome && reasonable && proportionate

/-- Arts. 12, 14 and 18: end-to-end decisions for technical findings, at the initial or
    more detailed stage. The grade is computed once for both use of the vehicle and contact
    with the registration authority. For Art. 18(1), the final input identifies a restriction or prohibition
    imposed as a result of a deficiency found, including under national law. An unrelated
    restriction, for instance on the driver's working time, does not trigger Art. 18(1). -/
def technicalOutcome (ds : List Deficiency) (higher elects : Bool) (facts : UseFacts)
    (registration : Registration) (restrictedForFinding : Bool) : FurtherUse × FollowUp :=
  let grade := classify ds higher elects
  (furtherUse grade .technical false facts, followUp registration grade restrictedForFinding)

/-- Art. 16(1)-(3): all initial inspections must be reported with country, category and
    outcome. Completion of a detailed check adds an Annex IV report, a copy for the driver,
    and timely communication to the authority. The reasonable transmission time is a finding. -/
structure Reporting where
  countryCategoryOutcomeSent : Bool
  detailedCompleted : Bool
  annexIVReport : Bool
  copyToDriver : Bool
  resultsSentInReasonableTime : Bool
  deriving Repr

/-- Art. 16(1)-(3): separate duties arising from the two stages of the inspection. -/
def Reporting.met (report : Reporting) : Bool :=
  report.countryCategoryOutcomeSent && (!report.detailedCompleted ||
    (report.annexIVReport && report.copyToDriver && report.resultsSentInReasonableTime))

/-- Art. 16(3): retention of results of a detailed inspection, minimum 36 calendar months
    from receipt by the competent authority. The anniversary is the first date when
    deletion can meet this minimum. Independent data protection requirements may still apply. -/
def minimumRetentionMet (received proposedDeletion : Date) : Bool :=
  received.Valid && proposedDeletion.Valid && received.addMonths 36 ≤ proposedDeletion

/-- Art. 29 of 32014L0047: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art29Addressees : List String := ["Member States"]

end EuLaw.Transport.RoadsideInspections
