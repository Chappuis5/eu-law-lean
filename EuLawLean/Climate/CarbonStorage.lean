import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Climate.Compliance
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2009/31/EC: geological storage of carbon dioxide (CCS Directive)

Directive 2009/31/EC of the European Parliament and of the Council of 23 April 2009 on the
geological storage of carbon dioxide and amending Council Directive 85/337/EEC, European Parliament
and Council Directives 2000/60/EC, 2001/80/EC, 2004/35/EC, 2006/12/EC, 2008/1/EC and Regulation
(EC) No 1013/2006 (OJ L 140, 5.6.2009, p. 114), ELI http://data.europa.eu/eli/dir/2009/31/oj.

Version used: consolidated text 02009L0031-20181224, which incorporates the three amending acts
recorded by CELLAR: Directive 2011/92/EU (M1; Art. 31, which amended Directive 85/337/EEC, is shown
deleted), Decision (EU) 2018/853 (M2; Arts. 27(1), 29, 29a and 30, and the deletion of Art. 38(1))
and Regulation (EU) 2018/1999 (M3). CELLAR records no amending act after the consolidated version.
No judgment of the Court of Justice is linked to the Directive by CELLAR; none is cited.
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 2(1): the Directive applies to geological storage in the territory of the Member States,
  their exclusive economic zones and continental shelves. Art. 2(2): it does not apply to storage
  "with a total intended storage below 100 kilotonnes, undertaken for research, development or
  testing of new products and processes". Art. 2(3): a storage complex extending beyond that area
  is not permitted. Art. 2(4): storage in the water column is not permitted.
* Art. 3(20), (21): closure is the definitive cessation of injection; post-closure includes the
  period after the transfer of responsibility.
* Art. 4(4): a formation is selected only if there is no significant risk of leakage and no
  significant environmental or health risk.
* Art. 5(1), (3), (4): no exploration without a permit; extension only where the stipulated
  duration is insufficient and the exploration was performed in accordance with the permit; the
  holder has the sole right to explore.
* Art. 6(1): one operator per storage site. Art. 6(3): priority for the exploration permit holder
  if exploration is completed, the permit conditions were complied with and the application is
  made during the validity of the exploration permit.
* Art. 7: ten items of the application. Art. 9: nine items of the permit.
* Art. 8(1), (2): conditions for issuing the permit, including consideration of any Commission
  opinion. Art. 10(1): applications made available to the Commission within one month of receipt;
  non-binding opinion within four months after receipt of the draft permit; notice of no opinion
  within one month of submission of the draft.
* Art. 11(3)(a) to (e): review on notification of leakage, non-compliance, other failure, new
  science, and in any event five years after issuing the permit and every 10 years thereafter.
  Art. 11(4): after withdrawal the competent authority takes over the obligations and recovers the
  costs from the former operator.
* Art. 12(1), (3)(a): a CO2 stream "shall consist overwhelmingly of carbon dioxide"; no waste or
  other matter added for disposal; incidental and trace substances below the levels in (a) to (c);
  acceptance only after composition analysis and risk assessment.
* Art. 13(2): monitoring plan updated in any case every five years. Art. 14: operator reports at
  least once a year.
* Art. 15(3): routine inspections at least once a year until three years after closure and every
  five years until transfer. Art. 15(5): inspection report public within two months.
* Art. 16(1), (4), (5): immediate notification; the authority acts if the operator fails, and
  recovers the costs, including from the financial security.
* Art. 17(1): three closure grounds; Art. 17(2), (4): the operator stays responsible after
  closure under (a) or (b), the authority after closure under (c); Art. 17(3): the definitive
  post-closure plan is approved before closure under (a) or (b).
* Art. 18(1): transfer of responsibility if (a) all available evidence indicates that the stored
  CO2 will be completely and permanently contained, (b) a minimum period determined by the
  authority has elapsed, "no shorter than 20 years, unless the competent authority is convinced"
  that (a) is met earlier, (c) the Art. 20 financial obligations are fulfilled, (d) the site is
  sealed and the injection facilities removed. Art. 18(3) to (5): draft decision when (a) and (b)
  are met; Commission opinion within four months; final decision when (a) to (d) are met.
  Art. 18(6): routine inspections cease after transfer. Art. 18(7): costs recovered after
  transfer only in case of fault. Art. 18(8): after closure under Art. 17(1)(c), transfer is
  deemed to occur when containment is shown and the site is sealed and the facilities removed.
* Art. 19: financial security valid before injection and until transfer (closure (a), (b)), until
  a new permit after withdrawal, or until the Art. 18(8) transfer.
* Art. 20(1): the contribution covers "at least the anticipated cost of monitoring for a period of
  30 years".
* Art. 21(3), (4): refusal of access for lack of capacity, with reasons; enhancement where
  economic or paid for by the customer, unless it would harm environmental security.
* Art. 27(1): Member State reports every four years, the first by 30 June 2011; questionnaire sent
  at least six months before the deadline. Art. 28: penalties notified by 25 June 2011.
* Art. 29a(2), (6): delegation for five years from 4 July 2018, report nine months before the
  end, tacit extension unless opposed three months before; objection period two months,
  extendable by two.
* Art. 38(2): review report by 31 March 2015.
* Art. 39(1): transposition by 25 June 2011. Art. 39(3): existing sites comply by 25 June 2012;
  Arts. 4, 5, 7(3), 8(2) and 10 do not apply to them.
* Art. 40: in force on the 20th day following publication (5 June 2009): 25 June 2009.

## Link with the ETS (Directive 2003/87/EC)

Arts. 11(4), 16(1), 17(2), (4) and 18(1) allocate "the surrender of allowances in the event of
leakages pursuant to Directive 2003/87/EC". Leaked CO2 is surrendered in full through
`EuLaw.Climate.Compliance.Report` (no deduction), while the capturing installation deducted the
CO2 sent for storage (Art. 12(3a) of the ETS Directive): `leaked_back_in_ets` shows that if all the
stored CO2 leaks, the two obligations together equal the verified emissions.

## Assumptions

* Art. 2(2): "below 100 kilotonnes" is strict: 100 000 tonnes of research storage is in scope.
  Art. 2(3) applies only to storage within the Directive (not to excluded research storage);
  Art. 2(4) applies to all storage in the water column, which is not geological storage.
* "Overwhelmingly" (Art. 12(1)) has no figure in the text: it is a Boolean input, as are the
  qualitative conditions of Arts. 4(4), 8(1), 12(1)(a) to (c) and 18(1)(a), (d).
* Art. 8(2): the authority may issue the permit only once any Commission opinion can no longer
  arrive: an opinion was given, the Commission gave notice that it will not issue one, or the
  four-month period has ended.
* Periods of months running from an event (Arts. 10(1), 15(5), 18(4)) end under Art. 3 of
  Regulation 1182/71 (`Reg1182_71.periodEnd`), with a list of public holidays as input.
* Art. 18(1)(b): the minimum period of `n` years ends on the day bearing the same date `n` years
  after closure (Art. 3(2)(c) of Regulation 1182/71, without the working-day extension, which
  concerns time limits for acting, not waiting periods); it "has elapsed" from the following day.
* Art. 15(3): the inspection interval is measured in whole years since closure.
* Art. 20(1): the anticipated monitoring cost is the sum of the anticipated annual costs of the
  first 30 years after transfer, in cents.
* Art. 21: refusal is allowed for lack of capacity (Art. 21(3)), lack of connection (presupposed
  by Art. 21(4)) and incompatible technical specifications (Art. 21(2)(c)).

Not modelled: Annexes I and II (characterisation and monitoring criteria), Art. 4(1) to (3)
beyond Boolean inputs, Arts. 22 to 26, 29, 30, the amending provisions of Arts. 32 to 37 and the
review content of Art. 38(2), (3).
-/

namespace EuLaw.Climate.CarbonStorage

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Scope (Art. 2) -/

/-- Art. 2(1): where the storage site lies. -/
inductive Area where
  /-- The territory of a Member State. -/
  | territory
  /-- Its exclusive economic zone. -/
  | exclusiveEconomicZone
  /-- Its continental shelf within the meaning of Unclos. -/
  | continentalShelf
  /-- Anywhere else. -/
  | outside
  deriving DecidableEq, Repr

/-- Art. 2(1): the areas to which the Directive applies. -/
def Area.covered : Area → Bool
  | .outside => false
  | _ => true

/-- Art. 2: a CO2 storage project. -/
structure Project where
  /-- Art. 2(1): location. -/
  area : Area
  /-- Art. 2(2): total intended storage, in tonnes of CO2. -/
  intendedTonnes : Nat
  /-- Art. 2(2): undertaken for research, development or testing of new products and
      processes. -/
  research : Bool
  /-- Art. 2(3): the storage complex extends beyond the area of Art. 2(1). -/
  complexBeyondArea : Bool := false
  /-- Art. 2(4): storage in the water column (not geological storage). -/
  waterColumn : Bool := false
  deriving Repr

/-- Art. 2(2): 100 kilotonnes, in tonnes. -/
def researchThreshold : Nat := 100000

/-- Art. 2(2): research storage below 100 kilotonnes is excluded. -/
def Project.researchExcluded (p : Project) : Bool :=
  p.research && decide (p.intendedTonnes < researchThreshold)

/-- Art. 2(1), (2): the Directive applies to the project. -/
def Project.inScope (p : Project) : Bool :=
  !p.waterColumn && p.area.covered && !p.researchExcluded

/-- Art. 2(3), (4): the storage is prohibited. -/
def Project.prohibited (p : Project) : Bool :=
  p.waterColumn || (p.inScope && p.complexBeyondArea)

/-- Art. 2(4): storage in the water column is never permitted, research or not. -/
theorem waterColumn_prohibited (p : Project) (h : p.waterColumn = true) :
    p.prohibited = true := by
  simp [Project.prohibited, h]

/-- Art. 2(2): research storage below 100 kt is outside the Directive. -/
theorem research_below_threshold_excluded (p : Project) (hr : p.research = true)
    (ht : p.intendedTonnes < 100000) : p.inScope = false := by
  simp [Project.inScope, Project.researchExcluded, researchThreshold, hr, ht]

/-- Art. 2(2): the exclusion needs both conditions: commercial storage of any size in a covered
    area is in scope. -/
theorem commercial_in_scope (p : Project) (hr : p.research = false) (hw : p.waterColumn = false)
    (ha : p.area.covered = true) : p.inScope = true := by
  simp [Project.inScope, Project.researchExcluded, hr, hw, ha]

/-- Art. 2(2): research storage of 100 kt or more is in scope ("below" is strict). -/
theorem research_at_threshold_in_scope (p : Project) (hw : p.waterColumn = false)
    (ha : p.area.covered = true) (ht : 100000 ≤ p.intendedTonnes) : p.inScope = true := by
  have : ¬ p.intendedTonnes < 100000 := by omega
  simp [Project.inScope, Project.researchExcluded, researchThreshold, hw, ha, this]

/-! ## Site selection (Art. 4) -/

/-- Art. 4: the assessment of a geological formation. -/
structure SiteAssessment where
  /-- Art. 4(1): the Member State allows storage in the area. -/
  areaAllowed : Bool
  /-- Art. 4(3): characterised and assessed under Annex I. -/
  characterised : Bool
  /-- Art. 4(4): significant risk of leakage under the proposed conditions of use. -/
  significantLeakageRisk : Bool
  /-- Art. 4(4): significant environmental or health risk. -/
  significantEnvHealthRisk : Bool
  deriving Repr

/-- Art. 4(1), (3), (4): the formation may be selected as a storage site. -/
def SiteAssessment.selectable (a : SiteAssessment) : Bool :=
  a.areaAllowed && a.characterised && !a.significantLeakageRisk && !a.significantEnvHealthRisk

/-! ## Exploration permits (Art. 5) -/

/-- Art. 5: an exploration permit for a limited volume area. -/
structure ExplorationPermit where
  /-- The holder (an identifier). -/
  holder : Nat
  /-- First day of validity. -/
  validFrom : Date
  /-- Last day of validity (Art. 5(3)). -/
  validUntil : Date
  deriving Repr

/-- Art. 5(3), (4): the permit is valid on `d`. -/
def ExplorationPermit.validOn (p : ExplorationPermit) (d : Date) : Bool :=
  decide (p.validFrom ≤ d) && decide (d ≤ p.validUntil)

/-- Art. 5(1), (4): `who` may explore on `d`: only the holder, during validity. -/
def ExplorationPermit.mayExplore (p : ExplorationPermit) (who : Nat) (d : Date) : Bool :=
  who == p.holder && p.validOn d

/-- Art. 5(3): the validity may be extended where the stipulated duration is insufficient and the
    exploration has been performed in accordance with the permit. -/
def mayExtend (durationInsufficient performedInAccordance : Bool) : Bool :=
  durationInsufficient && performedInAccordance

/-- Art. 5(3): the permit after a request to extend it to `newEnd`. -/
def ExplorationPermit.extend (p : ExplorationPermit) (newEnd : Date)
    (durationInsufficient performedInAccordance : Bool) : ExplorationPermit :=
  if mayExtend durationInsufficient performedInAccordance && decide (p.validUntil ≤ newEnd) then
    { p with validUntil := newEnd }
  else p

/-- Art. 5(4): sole right of the holder. -/
theorem mayExplore_holder (p : ExplorationPermit) (who : Nat) (d : Date)
    (h : p.mayExplore who d = true) : who = p.holder := by
  simp only [ExplorationPermit.mayExplore, Bool.and_eq_true, beq_iff_eq] at h
  exact h.1

/-- Art. 5(3): no extension for exploration not performed in accordance with the permit. -/
theorem extend_requires_compliance (p : ExplorationPermit) (e : Date) (i : Bool) :
    p.extend e i false = p := by
  simp [ExplorationPermit.extend, mayExtend]

/-! ## Storage permits (Arts. 6 to 11) -/

/-- Art. 6(1): one operator for each storage site. -/
def singleOperator (operators : List Nat) : Bool := operators.length == 1

/-- Art. 6(3): priority of the exploration permit holder for a storage permit applied for on
    `applied`. -/
def hasPriority (p : ExplorationPermit) (applicant : Nat) (explorationCompleted
    conditionsComplied : Bool) (applied : Date) : Bool :=
  applicant == p.holder && explorationCompleted && conditionsComplied && p.validOn applied

/-- Art. 6(3): an application made after the exploration permit expired has no priority. -/
theorem no_priority_after_expiry (p : ExplorationPermit) (a : Nat) (c k : Bool) (d : Date)
    (h : p.validUntil < d) : hasPriority p a c k d = false := by
  have h' : ¬ d ≤ p.validUntil := fun h2 => absurd (Nat.lt_of_lt_of_le h h2) (Nat.lt_irrefl _)
  simp [hasPriority, ExplorationPermit.validOn, h']

/-- Art. 7: the information an application must contain. -/
inductive ApplicationItem where
  /-- Art. 7(1). -/
  | nameAndAddress
  /-- Art. 7(2). -/
  | technicalCompetence
  /-- Art. 7(3): characterisation and security assessment under Art. 4(3), (4). -/
  | characterisation
  /-- Art. 7(4): quantity, sources, transport, composition, rates, pressures, location. -/
  | quantitiesAndStreams
  /-- Art. 7(5). -/
  | irregularityPrevention
  /-- Art. 7(6). -/
  | monitoringPlan
  /-- Art. 7(7). -/
  | correctiveMeasuresPlan
  /-- Art. 7(8). -/
  | provisionalPostClosurePlan
  /-- Art. 7(9): environmental impact assessment information. -/
  | eiaInformation
  /-- Art. 7(10): proof of the financial security of Art. 19. -/
  | financialSecurityProof
  deriving DecidableEq, Repr

/-- Art. 7, as limited by Art. 39(3) for existing sites (Art. 7(3) does not apply). -/
def requiredItems (existingSite : Bool) : List ApplicationItem :=
  let all := [.nameAndAddress, .technicalCompetence, .characterisation, .quantitiesAndStreams,
    .irregularityPrevention, .monitoringPlan, .correctiveMeasuresPlan,
    .provisionalPostClosurePlan, .eiaInformation, .financialSecurityProof]
  if existingSite then all.erase .characterisation else all

/-- Art. 7: the application contains every required item. -/
def applicationComplete (existingSite : Bool) (items : List ApplicationItem) : Bool :=
  (requiredItems existingSite).all (fun i => items.contains i)

/-- Art. 7: ten items. -/
theorem requiredItems_length : (requiredItems false).length = 10 := by decide

/-- Art. 9: the minimum content of a storage permit. -/
inductive PermitItem where
  /-- Art. 9(1). -/
  | nameAndAddress
  /-- Art. 9(2). -/
  | locationAndDelimitation
  /-- Art. 9(3): total quantity, pressure limits, injection rates and pressures. -/
  | operationRequirements
  /-- Art. 9(4): stream composition and acceptance procedure under Art. 12. -/
  | streamRequirements
  /-- Art. 9(5). -/
  | monitoringPlan
  /-- Art. 9(6). -/
  | leakageNotificationAndCorrectiveMeasures
  /-- Art. 9(7). -/
  | closureConditionsAndPostClosurePlan
  /-- Art. 9(8). -/
  | changeReviewWithdrawal
  /-- Art. 9(9). -/
  | financialSecurity
  deriving DecidableEq, Repr

/-- Art. 9: all nine items. -/
def permitItems : List PermitItem :=
  [.nameAndAddress, .locationAndDelimitation, .operationRequirements, .streamRequirements,
   .monitoringPlan, .leakageNotificationAndCorrectiveMeasures,
   .closureConditionsAndPostClosurePlan, .changeReviewWithdrawal, .financialSecurity]

/-- Art. 9: the permit contains at least every item. -/
def permitComplete (items : List PermitItem) : Bool := permitItems.all (fun i => items.contains i)

/-- Arts. 10 and 18(4): Commission review of a draft (storage permit or transfer decision). -/
structure CommissionReview where
  /-- Receipt of the application (Art. 10(1)) or of the operator's report (Art. 18(4)). -/
  received : Date
  /-- Submission of the draft to the Commission. -/
  draftSubmitted : Date
  /-- Date of a non-binding opinion, if any. -/
  opinion : Option Date := none
  /-- Date of the Commission's notice that it will not issue an opinion, if any. -/
  noOpinionNotice : Option Date := none
  deriving Repr

/-- Arts. 10(1), 18(4): day by which the file is made available to the Commission (one month
    after receipt). -/
def CommissionReview.fileDeadline (hol : List Date) (r : CommissionReview) : Nat :=
  periodEnd hol r.received (.months 1)

/-- Arts. 10(1), 18(4): end of the four months for an opinion. -/
def CommissionReview.opinionDeadline (hol : List Date) (r : CommissionReview) : Nat :=
  periodEnd hol r.draftSubmitted (.months 4)

/-- Arts. 10(1), 18(4): end of the month for notice that no opinion will be issued. -/
def CommissionReview.noticeDeadline (hol : List Date) (r : CommissionReview) : Nat :=
  periodEnd hol r.draftSubmitted (.months 1)

/-- Art. 8(2) (assumption): on `d`, no Commission opinion can still arrive. -/
def CommissionReview.windowClosed (hol : List Date) (r : CommissionReview) (d : Date) : Bool :=
  (match r.opinion with | some o => decide (o ≤ d) | none => false) ||
  (match r.noOpinionNotice with | some n => decide (n ≤ d) | none => false) ||
  decide (r.opinionDeadline hol < d.toDays)

/-- Arts. 8(2), 10(1): after the four-month period the authority need not wait any longer. -/
theorem windowClosed_after_deadline (hol : List Date) (r : CommissionReview) (d : Date)
    (h : r.opinionDeadline hol < d.toDays) : r.windowClosed hol d = true := by
  simp [CommissionReview.windowClosed, h]

/-- Art. 8(1): the competent authority is satisfied of (a) to (c). -/
structure PermitConditions where
  /-- Art. 8(1)(a): all requirements of the Directive and other Union law are met. -/
  requirementsMet : Bool
  /-- Art. 8(1)(b): the operator is financially sound, technically competent and reliable. -/
  operatorSound : Bool
  /-- Art. 8(1)(c): pressure interactions with other sites in the same hydraulic unit allow
      both to comply (true if there is no other site). -/
  pressureCompatible : Bool
  deriving Repr

/-- Arts. 8 and 10, and 39(3) (Arts. 8(2) and 10 do not apply to existing sites): the storage
    permit may be issued on `d`. -/
def mayIssuePermit (hol : List Date) (c : PermitConditions) (r : CommissionReview)
    (existingSite : Bool) (d : Date) : Bool :=
  c.requirementsMet && c.operatorSound && c.pressureCompatible &&
    (existingSite || r.windowClosed hol d)

/-- Art. 8(1)(b): never for an operator that is not sound. -/
theorem mayIssue_requires_sound (hol : List Date) (c : PermitConditions) (r : CommissionReview)
    (e : Bool) (d : Date) (h : c.operatorSound = false) : mayIssuePermit hol c r e d = false := by
  simp [mayIssuePermit, h]

/-- Art. 11(3)(e): the periodic review is due `n` whole years after the permit was issued: five
    years after issue and every 10 years thereafter. -/
def periodicReviewDue (n : Nat) : Bool := decide (5 ≤ n) && (n - 5) % 10 == 0

/-- Art. 11(3)(e): date of the `k`-th periodic review (k = 0 is the first). -/
def periodicReviewDate (issued : Date) (k : Nat) : Date := issued.addMonths (12 * (5 + 10 * k))

/-- Art. 11(3): grounds for review. -/
structure ReviewTriggers where
  /-- Art. 11(3)(a): notified or aware of leakages or significant irregularities. -/
  leakage : Bool := false
  /-- Art. 11(3)(b): reports or inspections show non-compliance or risks. -/
  nonCompliance : Bool := false
  /-- Art. 11(3)(c): any other failure to meet the permit conditions. -/
  otherFailure : Bool := false
  /-- Art. 11(3)(d): latest scientific findings and technological progress. -/
  science : Bool := false
  deriving Repr

/-- Art. 11(3): the authority must review the permit, `n` years after issue. -/
def reviewRequired (t : ReviewTriggers) (n : Nat) : Bool :=
  t.leakage || t.nonCompliance || t.otherFailure || t.science || periodicReviewDue n

/-- Art. 11(3)(e): the first periodic review is at five years, not earlier. -/
theorem periodicReview_not_before_five (n : Nat) (h : n < 5) : periodicReviewDue n = false := by
  have : ¬ 5 ≤ n := by omega
  simp [periodicReviewDue, this]

/-- Art. 11(3)(e): five, fifteen, twenty-five years. -/
theorem periodicReview_cycle (k : Nat) : periodicReviewDue (5 + 10 * k) = true := by
  have h1 : 5 ≤ 5 + 10 * k := by omega
  have h2 : (5 + 10 * k - 5) % 10 = 0 := by omega
  simp [periodicReviewDue, h1]

/-! ## CO2 stream acceptance (Art. 12) -/

/-- Art. 12(1): a CO2 stream as delivered. -/
structure CO2Stream where
  /-- "consist overwhelmingly of carbon dioxide" (no figure in the text). -/
  overwhelminglyCO2 : Bool
  /-- Waste or other matter added for the purpose of disposing of it. -/
  addedForDisposal : Bool
  /-- Other substances are only incidental (source, capture, injection) or monitoring traces. -/
  onlyIncidentalOrTrace : Bool
  /-- Art. 12(1)(a): concentrations adversely affect site or transport integrity. -/
  harmsIntegrity : Bool := false
  /-- Art. 12(1)(b): significant risk to the environment or human health. -/
  significantRisk : Bool := false
  /-- Art. 12(1)(c): breach of applicable Union law. -/
  breachesUnionLaw : Bool := false
  deriving Repr

/-- Art. 12(1): the stream meets the acceptance criteria. -/
def CO2Stream.meetsCriteria (s : CO2Stream) : Bool :=
  s.overwhelminglyCO2 && !s.addedForDisposal && s.onlyIncidentalOrTrace &&
    !(s.harmsIntegrity || s.significantRisk || s.breachesUnionLaw)

/-- Art. 12(3)(a): the operator may accept and inject the stream. -/
def mayAccept (s : CO2Stream) (compositionAnalysed riskAssessed : Bool) : Bool :=
  compositionAnalysed && riskAssessed && s.meetsCriteria

/-- Art. 12(1), second sentence: adding waste for disposal always disqualifies the stream. -/
theorem waste_never_accepted (s : CO2Stream) (a r : Bool) (h : s.addedForDisposal = true) :
    mayAccept s a r = false := by
  simp [mayAccept, CO2Stream.meetsCriteria, h]

/-! ## Monitoring, reporting, inspections (Arts. 13 to 15) -/

/-- Art. 13(2): the monitoring plan is updated "in any case every five years". -/
def monitoringPlanUpdateDue (lastApproved : Date) : Date := lastApproved.addMonths 60

/-- Art. 14: the reporting frequency set by the authority, in months, is lawful. -/
def reportingFrequencyLawful (months : Nat) : Bool := decide (0 < months ∧ months ≤ 12)

/-- Art. 14: the content of the operator's report. -/
inductive ReportItem where
  /-- Art. 14(1): monitoring results and technology. -/
  | monitoringResults
  /-- Art. 14(2): quantities and properties of the streams (Art. 12(3)(b) register). -/
  | streamQuantities
  /-- Art. 14(3): proof of the financial security (Arts. 19, 9(9)). -/
  | financialSecurityProof
  /-- Art. 14(4): other information the authority considers relevant. -/
  | otherInformation
  deriving DecidableEq, Repr

/-- Arts. 15(3), 18(6): maximum interval between routine inspections, in months, given the whole
    years since closure (`none` while operating) and whether responsibility was transferred;
    `none` once routine inspections cease. -/
def routineInspectionInterval (yearsSinceClosure : Option Nat) (transferred : Bool) :
    Option Nat :=
  if transferred then none
  else match yearsSinceClosure with
    | none => some 12
    | some y => if y < 3 then some 12 else some 60

/-- Art. 15(5): the inspection report is public within two months of the inspection. -/
def inspectionReportDeadline (hol : List Date) (inspection : Date) : Nat :=
  periodEnd hol inspection (.months 2)

/-- Art. 18(6): routine inspections cease after the transfer. -/
theorem no_routine_after_transfer (y : Option Nat) :
    routineInspectionInterval y true = none := rfl

/-- Art. 15(3): inspections become less frequent over time, never more: the interval three or more
    years after closure is at least the one before. -/
theorem inspection_interval_mono {a b : Nat} (h : a ≤ b) :
    ∃ i j, routineInspectionInterval (some a) false = some i ∧
      routineInspectionInterval (some b) false = some j ∧ i ≤ j := by
  simp only [routineInspectionInterval]
  by_cases ha : a < 3 <;> by_cases hb : b < 3 <;> simp [ha, hb] <;> omega

/-! ## Phases, responsibility and financial security (Arts. 11(4), 16 to 19) -/

/-- Art. 17(1): grounds of closure. -/
inductive ClosureGround where
  /-- Art. 17(1)(a): the conditions stated in the permit have been met. -/
  | permitConditionsMet
  /-- Art. 17(1)(b): substantiated request of the operator, authorised by the authority. -/
  | operatorRequest
  /-- Art. 17(1)(c): decision of the authority after withdrawal of the permit (Art. 11(3)). -/
  | afterWithdrawal
  deriving DecidableEq, Repr

/-- Arts. 11(4), 17 and 18: the life cycle of a storage site. -/
inductive Phase where
  /-- Operation under a storage permit. -/
  | operating
  /-- Art. 11(4): permit withdrawn, no new permit yet, site not closed. -/
  | withdrawn
  /-- Art. 17(2): closed under Art. 17(1)(a) or (b), before transfer. -/
  | closedByOperator
  /-- Art. 17(4): closed under Art. 17(1)(c), before the Art. 18(8) transfer. -/
  | closedAfterWithdrawal
  /-- Arts. 18(1) to (5) or 18(8): responsibility transferred. -/
  | transferred
  deriving DecidableEq, Repr

/-- Arts. 17 and 18: the bearer of an obligation. -/
inductive Party where
  /-- The operator (Art. 3(10)). -/
  | operator
  /-- The competent authority (Art. 23). -/
  | competentAuthority
  deriving DecidableEq, Repr

/-- Arts. 11(4), 17(2), 17(4), 18(1): who bears monitoring, corrective measures and the surrender
    of allowances for leakage under Directive 2003/87/EC. -/
def responsible : Phase → Party
  | .operating | .closedByOperator => .operator
  | .withdrawn | .closedAfterWithdrawal | .transferred => .competentAuthority

/-- Arts. 11(4), 16(5), 17(5), 18(7): the authority recovers its costs from the (former)
    operator; after transfer only in case of fault. -/
def costsRecoverable (p : Phase) (fault : Bool) : Bool :=
  match p with
  | .transferred => fault
  | _ => true

/-- Art. 19(1), (3): the financial security must be valid and effective. -/
def securityRequired : Phase → Bool
  | .transferred => false
  | _ => true

/-- Art. 19(1): injection may start only once the financial security is valid and effective. -/
def mayStartInjection (permitIssued securityValid : Bool) : Bool := permitIssued && securityValid

/-- Art. 16(1), (4): who takes the corrective measures. -/
def correctiveMeasuresBy (operatorActs : Bool) : Party :=
  if operatorActs then .operator else .competentAuthority

/-- Art. 17(2): the operator stays responsible after closure under (a) or (b) until transfer. -/
theorem operator_responsible_after_own_closure : responsible .closedByOperator = .operator := rfl

/-- Arts. 17(4), 18(1): the authority is responsible after closure under (c) and after
    transfer. -/
theorem authority_responsible :
    responsible .closedAfterWithdrawal = .competentAuthority ∧
      responsible .transferred = .competentAuthority := ⟨rfl, rfl⟩

/-- Art. 19 against Arts. 11(4), 16(5), 17(5): whenever the authority can recover costs without
    fault, a financial security is still there to draw on. -/
theorem security_backs_recovery (p : Phase) (h : costsRecoverable p false = true) :
    securityRequired p = true := by
  cases p <;> simp_all [costsRecoverable, securityRequired]

/-- Art. 18(7): no recovery after transfer without fault. -/
theorem no_recovery_after_transfer : costsRecoverable .transferred false = false := rfl

/-! ## Leakage and the ETS (Art. 16, Directive 2003/87/EC) -/

/-- Arts. 16(1), 17(2), 18(1): the ETS report for leaked CO2: all of it is surrendered. -/
def leakageReport (leakedTonnes : Nat) : Compliance.Report := { verified := leakedTonnes }

/-- Arts. 16(1), 17(2), (4), 18(1): who surrenders allowances for a leakage, and how many. -/
def leakageSurrender (p : Phase) (leakedTonnes : Nat) : Party × Nat :=
  (responsible p, (leakageReport leakedTonnes).obligation)

/-- Art. 17(2): leaked CO2 counts in full under Directive 2003/87/EC. -/
theorem leakage_obligation (t : Nat) : (leakageReport t).obligation = t := by
  simp [leakageReport, Compliance.Report.obligation]

/-- The capturing installation deducts stored CO2 (Art. 12(3a) of Directive 2003/87/EC); if all of
    it leaks, the leakage surrender restores the full verified emissions. -/
theorem leaked_back_in_ets (v s : Nat) (h : s ≤ v) :
    ({ verified := v, stored := s } : Compliance.Report).obligation +
      (leakageReport s).obligation = v := by
  simp [leakageReport, Compliance.Report.obligation]
  omega

/-! ## Closure (Art. 17) -/

/-- Art. 17(1), (3): a closure decision. -/
structure Closure where
  /-- The ground. -/
  ground : ClosureGround
  /-- Art. 17(1)(a): the permit conditions are met. -/
  permitConditionsMet : Bool := false
  /-- Art. 17(1)(b): the authority authorised the operator's request. -/
  authorised : Bool := false
  /-- Art. 17(1)(c): the permit was withdrawn under Art. 11(3). -/
  permitWithdrawn : Bool := false
  /-- Art. 17(3)(c): the definitive post-closure plan was approved. -/
  definitivePlanApproved : Bool := false
  deriving Repr

/-- Art. 17(1), (3): the closure is lawful. -/
def Closure.lawful (c : Closure) : Bool :=
  match c.ground with
  | .permitConditionsMet => c.permitConditionsMet && c.definitivePlanApproved
  | .operatorRequest => c.authorised && c.definitivePlanApproved
  | .afterWithdrawal => c.permitWithdrawn

/-- Arts. 17(2), (4): the phase right after closure. -/
def ClosureGround.phase : ClosureGround → Phase
  | .permitConditionsMet | .operatorRequest => .closedByOperator
  | .afterWithdrawal => .closedAfterWithdrawal

/-! ## Transfer of responsibility (Arts. 18 and 20) -/

/-- Art. 20(1): the anticipated cost of monitoring over 30 years, from the anticipated annual
    costs (cents) of years 0 to 29 after transfer. -/
def anticipatedMonitoringCost (annual : Nat → Nat) : Nat :=
  ((List.range 30).map annual).sum

/-- Art. 20(1): the contribution covers at least 30 years of anticipated monitoring. -/
def contributionSufficient (contribution : Nat) (annual : Nat → Nat) : Bool :=
  decide (anticipatedMonitoringCost annual ≤ contribution)

/-- Helper for Art. 20(1): sum of a constant over a range. -/
theorem sum_range_const (c : Nat) : ∀ n, ((List.range n).map (fun _ => c)).sum = n * c
  | 0 => by simp
  | n + 1 => by
    rw [List.range_succ, List.map_append, List.sum_append, sum_range_const c n]
    simp [Nat.add_mul]

/-- Art. 20(1): with a constant annual cost, the floor is 30 times that cost. -/
theorem constant_cost_floor (c : Nat) : anticipatedMonitoringCost (fun _ => c) = 30 * c :=
  sum_range_const c 30

/-- Art. 18: the facts relevant to the transfer of responsibility. -/
structure TransferCase where
  /-- Art. 17(1): ground of closure. -/
  ground : ClosureGround
  /-- Art. 3(20): date of closure. -/
  closure : Date
  /-- Art. 18(1)(b): the minimum period determined by the authority, in years. -/
  minimumYears : Nat
  /-- Art. 18(1)(a): all available evidence indicates complete and permanent containment. -/
  containment : Bool
  /-- Art. 18(1)(b): the authority is convinced that (a) is met before 20 years. -/
  convincedEarly : Bool := false
  /-- Art. 20(1): the contribution made available, in cents. -/
  contribution : Nat
  /-- Art. 20(1): the anticipated 30-year monitoring cost, in cents. -/
  monitoringCost30 : Nat
  /-- Art. 18(1)(d): the site is sealed and the injection facilities removed. -/
  sealedAndRemoved : Bool
  deriving Repr

/-- Art. 18(1)(b): the minimum period chosen by the authority is lawful: at least 20 years,
    unless the authority is convinced earlier. -/
def TransferCase.minimumPeriodLawful (c : TransferCase) : Bool :=
  decide (20 ≤ c.minimumYears) || c.convincedEarly

/-- Art. 18(1)(b): the minimum period has elapsed on `d` (it ends on the day bearing the same
    date, Art. 3(2)(c) of Regulation 1182/71). -/
def TransferCase.periodElapsed (c : TransferCase) (d : Date) : Bool :=
  decide ((Period.years c.minimumYears).lastDay c.closure < d.toDays)

/-- Arts. 18(1)(c), 20(1): the financial obligations are fulfilled. -/
def TransferCase.art20Met (c : TransferCase) : Bool := decide (c.monitoringCost30 ≤ c.contribution)

/-- Art. 18(1)(a) and (b): the condition for a draft decision of approval (Art. 18(3)). -/
def TransferCase.draftConditionsMet (c : TransferCase) (d : Date) : Bool :=
  c.containment && c.minimumPeriodLawful && c.periodElapsed d

/-- Art. 18(1), (5): all conditions (a) to (d) for a transfer after closure under Art. 17(1)(a)
    or (b). -/
def TransferCase.conditionsMet (c : TransferCase) (d : Date) : Bool :=
  c.draftConditionsMet d && c.art20Met && c.sealedAndRemoved

/-- Arts. 18(1) and 18(8): responsibility is (or is deemed) transferred on `d`. -/
def TransferCase.transferred (c : TransferCase) (d : Date) : Bool :=
  match c.ground with
  | .afterWithdrawal => c.containment && c.sealedAndRemoved
  | _ => c.conditionsMet d

/-- Helper for Art. 18(1)(b): adding more months never gives an earlier date key. -/
theorem addMonths_key_le_of_le {d : Date} (hd : d.Valid) {a b : Nat} (h : a ≤ b) :
    (d.addMonths a).key ≤ (d.addMonths b).key := by
  obtain ⟨_, _, _, _, _⟩ := hd
  have la := daysInMonth_le ((d.year * 12 + (d.month - 1) + a) / 12)
    ((d.year * 12 + (d.month - 1) + a) % 12 + 1)
  have lm := Nat.min_le_right d.day (daysInMonth ((d.year * 12 + (d.month - 1) + a) / 12)
    ((d.year * 12 + (d.month - 1) + a) % 12 + 1))
  simp only [Date.addMonths, Date.key]
  rcases Nat.eq_or_lt_of_le h with he | hl
  · subst he; exact Nat.le_refl _
  · omega

/-- Helper for Art. 18(1)(b): adding more months never gives an earlier date. -/
theorem addMonths_toDays_le_of_le {d : Date} (hd : d.Valid) {a b : Nat} (h : a ≤ b) :
    (d.addMonths a).toDays ≤ (d.addMonths b).toDays :=
  Date.toDays_le_of_key_le (Date.addMonths_valid hd a) (Date.addMonths_valid hd b)
    (addMonths_key_le_of_le hd h)

/-- Art. 18(1)(b): unless the authority is convinced earlier, a transfer after closure under
    Art. 17(1)(a) or (b) never takes place before 20 years after closure have elapsed. -/
theorem transfer_not_before_twenty_years (c : TransferCase) (d : Date) (hv : c.closure.Valid)
    (h : c.conditionsMet d = true) (he : c.convincedEarly = false) :
    (c.closure.addMonths 240).toDays < d.toDays := by
  simp only [TransferCase.conditionsMet, TransferCase.draftConditionsMet, Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨_, h2⟩, h3⟩, _⟩, _⟩ := h
  simp [TransferCase.minimumPeriodLawful, he] at h2
  simp only [TransferCase.periodElapsed, Period.lastDay] at h3
  have := addMonths_toDays_le_of_le hv (show 240 ≤ 12 * c.minimumYears by omega)
  exact Nat.lt_of_le_of_lt this (of_decide_eq_true h3)

/-- The same for the overall transfer, for closures other than Art. 17(1)(c). -/
theorem transferred_not_before_twenty_years (c : TransferCase) (d : Date) (hv : c.closure.Valid)
    (hg : c.ground ≠ .afterWithdrawal) (h : c.transferred d = true)
    (he : c.convincedEarly = false) : (c.closure.addMonths 240).toDays < d.toDays := by
  unfold TransferCase.transferred at h
  cases hc : c.ground with
  | afterWithdrawal => exact absurd hc hg
  | permitConditionsMet => rw [hc] at h; exact transfer_not_before_twenty_years c d hv h he
  | operatorRequest => rw [hc] at h; exact transfer_not_before_twenty_years c d hv h he

/-- Art. 18(1)(c), 20(1): no transfer under Art. 18(1) without the 30-year contribution. -/
theorem transfer_requires_contribution (c : TransferCase) (d : Date)
    (h : c.conditionsMet d = true) : c.monitoringCost30 ≤ c.contribution := by
  simp only [TransferCase.conditionsMet, Bool.and_eq_true] at h
  simpa [TransferCase.art20Met] using h.1.2

/-- Arts. 18(1)(a), (d) and 18(8): every transfer requires containment, sealing and removal. -/
theorem transferred_requires_containment (c : TransferCase) (d : Date)
    (h : c.transferred d = true) : c.containment = true ∧ c.sealedAndRemoved = true := by
  unfold TransferCase.transferred at h
  split at h
  · simpa [Bool.and_eq_true] using h
  · simp only [TransferCase.conditionsMet, TransferCase.draftConditionsMet,
      Bool.and_eq_true] at h
    exact ⟨h.1.1.1.1, h.2⟩

/-- Art. 18(1): once the conditions are met, they stay met on later days. -/
theorem conditionsMet_mono (c : TransferCase) {d d' : Date} (hd : d ≤ d')
    (h : c.conditionsMet d = true) : c.conditionsMet d' = true := by
  have hd' : d.toDays ≤ d'.toDays := hd
  simp only [TransferCase.conditionsMet, TransferCase.draftConditionsMet,
    TransferCase.periodElapsed, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := h
  exact ⟨⟨⟨⟨h1, h2⟩, by omega⟩, h4⟩, h5⟩

/-! ## Third-party access (Art. 21) -/

/-- Art. 21: grounds for refusing access. -/
inductive RefusalGround where
  /-- Art. 21(3): lack of capacity. -/
  | lackOfCapacity
  /-- Art. 21(4): lack of connection. -/
  | lackOfConnection
  /-- Art. 21(2)(c): incompatible technical specifications that cannot reasonably be overcome. -/
  | incompatibleSpecifications
  /-- Any other ground. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 21(2)(c), (3): the refusal is lawful (duly substantiated reasons are given). -/
def refusalLawful (g : RefusalGround) (reasonsGiven : Bool) : Bool :=
  reasonsGiven && (g != .other)

/-- Art. 21(4): the operator refusing access must make the enhancements. -/
def mustEnhance (g : RefusalGround) (economic customerPays harmsEnvSecurity : Bool) : Bool :=
  (g == .lackOfCapacity || g == .lackOfConnection) && (economic || customerPays) &&
    !harmsEnvSecurity

/-! ## Dates (Arts. 27 to 29a, 38 to 40) -/

/-- Art. 27(1): deadline of the `k`-th Member State report (k = 0 is the first, 30 June 2011). -/
def msReportDeadline (k : Nat) : Date := ⟨2011 + 4 * k, 6, 30⟩

/-- Art. 27(1): the questionnaire is sent at least six months before the deadline. -/
def questionnaireInTime (sent : Date) (k : Nat) : Bool :=
  decide (sent.addMonths 6 ≤ msReportDeadline k)

/-- Art. 28: penalties notified by 25 June 2011; Art. 39(1): transposition by the same date. -/
def transpositionDeadline : Date := ⟨2011, 6, 25⟩

/-- Art. 29a(2): end of the `k`-th five-year delegation period from 4 July 2018. -/
def delegationEnd (k : Nat) : Date := ⟨2023 + 5 * k, 7, 4⟩

/-- Art. 29a(2): the Commission report is due nine months before the end of the period. -/
def delegationReportInTime (sent : Date) (k : Nat) : Bool :=
  decide (sent.addMonths 9 ≤ delegationEnd k)

/-- Art. 29a(2): an opposition to the tacit extension is in time three months before the end. -/
def oppositionInTime (opposed : Date) (k : Nat) : Bool :=
  decide (opposed.addMonths 3 ≤ delegationEnd k)

/-- Art. 29a(6): objection period, in months. -/
def objectionPeriodMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- Art. 38(2): the Commission review report. -/
def reviewReportDue : Date := ⟨2015, 3, 31⟩

/-- Art. 39(3): existing storage sites must comply by this date. -/
def existingSitesDeadline : Date := ⟨2012, 6, 25⟩

/-- Art. 39(3)(a), (b): an existing storage site. -/
def isExistingSite (usedOn25June2009 : Bool) (authorised firstUse : Option Date) : Bool :=
  usedOn25June2009 ||
    (match authorised, firstUse with
     | some a, some u => decide (a ≤ (⟨2009, 6, 25⟩ : Date)) && decide (u ≤ (⟨2010, 6, 25⟩ : Date))
     | _, _ => false)

/-- Art. 39(3), last subparagraph: provisions that do not apply to existing sites. -/
def notApplicableToExisting : List String := ["4", "5", "7(3)", "8(2)", "10"]

/-- Art. 40: publication in the Official Journal (OJ L 140, 5.6.2009). -/
def published : Date := ⟨2009, 6, 5⟩

/-- Art. 40: the Directive entered into force on 25 June 2009. -/
theorem inForce :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = ⟨2009, 6, 25⟩ := by
  decide

/-! ## Non-vacuity -/

/-- Art. 18(1): a closure on 1 January 2030 with a 20-year minimum period. -/
def exampleCase : TransferCase :=
  { ground := .permitConditionsMet, closure := ⟨2030, 1, 1⟩, minimumYears := 20,
    containment := true, contribution := 3000000000, monitoringCost30 := 3000000000,
    sealedAndRemoved := true }

/-- Art. 18(1): the conditions are satisfiable. -/
theorem exampleCase_transferred : exampleCase.transferred ⟨2050, 1, 2⟩ = true := by decide

/-- Art. 18(1)(b): counterexample to "never before 20 years": an authority convinced earlier may
    set a ten-year period. -/
theorem early_transfer_possible :
    ({ exampleCase with minimumYears := 10, convincedEarly := true } : TransferCase).transferred
      ⟨2040, 1, 2⟩ = true := by decide

/-- Art. 18(8): after closure under Art. 17(1)(c) no minimum period applies. -/
theorem deemed_transfer_no_minimum :
    ({ exampleCase with ground := .afterWithdrawal } : TransferCase).transferred
      ⟨2030, 1, 2⟩ = true := by decide

/-- Art. 41 of 32009L0031: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art41Addressees : List String := ["Member States"]

/-! ### Art. 30 of 32009L0031: committee procedure -/

/-- Art. 30(1) of 32009L0031: the Commission is assisted by the Climate Change Committee established by Article 26 of Regulation (EU) No 525/2013 of the European Parliament and of the Council ( 2 ), a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art30Committee : String := "the Climate Change Committee established by Article 26 of Regulation (EU) No 525/2013 of the European Parliament and of the Council ( 2 )"

/-- Art. 30(2) of 32009L0031: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art30ExaminationProcedure : Bool := true

/-- Art. 30(2) of 32009L0031: no provision that a missing opinion bars adoption. -/
def art30NoOpinionBars : Bool := false

end EuLaw.Climate.CarbonStorage
