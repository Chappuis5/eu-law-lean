import EuLawLean.Institutions.Population2026
import EuLawLean.Time.Reg1182_71

/-!
# European Solidarity Corps Programme 2021-2027, Regulation (EU) 2021/888

ELI <https://eur-lex.europa.eu/eli/reg/2021/888/oj>, OJ L 202, 8.6.2021, p. 32.
Checked on 12 December 2026 against EUR-Lex 32021R0888 (English) and consolidation
02021R0888-20210608 (Maltese, via CELLAR). The only correction, 32021R0888R(01),
concerns Art. 12(3) in Maltese. The English article cache therefore uses the original
text. No subsequent amending act was listed. Delegated Regulation (EU) 2023/2709
supplements the monitoring framework under Art. 20(2). The proposed repeal in
COM(2025) 549, 2025/0222(COD), for a successor programme is pending and excluded.

This is a partial model. It separates individual status, the conditions on an activity,
access to funding and financial limits. Passing a check implies neither selection nor
a grant. It assumes the facts supplied by the caller, including assessments of quality,
association agreements, legal residence, training and local conditions. Programme Guide
and call-specific restrictions, management, audits and monitoring are outside scope.
-/

namespace EuLaw.Programmes.SolidarityCorps

open EuLaw.Time EuLaw.Institutions

/-! ## Strands, actions and territorial scope -/

/-- Art. 1(2)(a)-(b). The second strand is the European Voluntary Humanitarian Aid Corps. -/
inductive Strand where
  | solidarity | humanitarian
  deriving DecidableEq, Repr

/-- Art. 2(1), Art. 4(1)(a)-(c), Art. 6(2)(a)-(c) and Art. 9(3)(a)-(b).
Networking is an activity in either strand. Only the first strand has projects. -/
inductive Activity where
  | volunteering | project | humanitarianVolunteering | networking (strand : Strand)
  deriving DecidableEq, Repr

/-- Art. 6(2) and Art. 9(3). A humanitarian theme alone does not determine the strand. -/
def Activity.strand : Activity → Strand
  | .volunteering | .project => .solidarity
  | .humanitarianVolunteering => .humanitarian
  | .networking s => s

/-- Art. 4(1) and Art. 5(2). Support measures are common to both strands and are
separate from the solidarity activities in Art. 2(1). -/
inductive Action where
  | activity (kind : Activity)
  | qualityAndSupport (strand : Strand)
  deriving DecidableEq, Repr

/-- Art. 13(1)(a)-(d). Each constructor assumes the applicable agreement exists.
For (b) and (c) both the general framework and the specific conditions matter.
For (d) the four factual inputs respectively represent points (i) to (iv). -/
inductive AssociationBasis where
  | eeaEfta (eeaTerms : Bool)
  | accessionOrCandidate (framework specificTerms : Bool)
  | neighbourhood (framework specificTerms : Bool)
  | otherAgreement (fairBalance contributionTerms noDecisionPower financialSafeguards : Bool)
  deriving Repr

/-- Art. 13(1) and (2). Meeting the agreement terms alone cannot authorise selective
participation. The obligations are those this Regulation imposes on Member States. -/
def associationConditions (basis : AssociationBasis) (wholeProgramme obligationsMet : Bool) :
    Bool :=
  wholeProgramme && obligationsMet &&
    match basis with
    | .eeaEfta terms => terms
    | .accessionOrCandidate general specific | .neighbourhood general specific =>
        general && specific
    | .otherAgreement balance terms noPower safeguards => balance && terms && noPower && safeguards

/-- Art. 13(2). No agreement basis permits participation in just one strand. -/
theorem no_partial_association (basis : AssociationBasis) (obligations : Bool) :
    associationConditions basis false obligations = false := by
  simp [associationConditions]

/-- Art. 2(2), (3), (13), Art. 13 and Art. 14(1). The country code identifies a
jurisdiction consistently across observations. OCTs are a separate category here. -/
inductive Country where
  | member (state : MemberState)
  | overseas (code : String)
  | third (code : String)
  deriving DecidableEq, Repr

/-- Art. 2(2)-(3) and Arts. 13-14. Actual third-country status for the relevant
activity and date is an input. An association requires an effective agreement.
The residual category requires independent evidence of participation for individuals. -/
inductive ThirdStatus where
  | associated | otherParticipating | outside
  deriving DecidableEq, Repr

/-- Art. 14(2). A possible opening for legal entities from non-associated third
countries, subject to the applicable decision. This confers no individual status. -/
def mayOpenToNonAssociatedEntities (a : Action) (dulyJustified unionInterest : Bool) : Bool :=
  dulyJustified && unionInterest &&
    match a with
    | .activity .volunteering | .activity (.networking _) | .qualityAndSupport _ => true
    | _ => false

/-- Art. 14(2). The exception reaches Art. 5 actions in the humanitarian strand
but cannot be used for Art. 10 volunteering itself. -/
theorem humanitarian_exception_limit (justified interest : Bool) :
    mayOpenToNonAssociatedEntities (.activity .humanitarianVolunteering)
      justified interest = false := by
  simp [mayOpenToNonAssociatedEntities]

/-- Art. 2(2)-(3), Art. 13 and Art. 14(1). Residence, not citizenship, is tested.
The status field is consulted only for third countries. OCTs are read as participating. -/
structure Residence where
  country : Country
  lawful : Bool
  thirdStatus : ThirdStatus := .outside
  deriving Repr

/-- Art. 2(2)-(3). Legal residence and a qualifying place are cumulative. -/
def Residence.qualifies (r : Residence) : Bool :=
  r.lawful && match r.country with
    | .member _ | .overseas _ => true
    | .third _ => r.thirdStatus != .outside

/-! ## Registration, commencement and status -/

/-- Art. 2(2)-(3) and Art. 15(1)-(2). Only Art. 10 volunteering earns the higher
ceiling. Even humanitarian networking retains the ordinary Art. 2 limits. -/
def Activity.maximumAge : Activity → Nat
  | .humanitarianVolunteering => 35
  | _ => 30

/-- Art. 15(1) and Art. 2(2). Both endpoints are included. -/
def registrationAge (a : Activity) (years : Nat) : Bool :=
  decide (17 ≤ years ∧ years ≤ a.maximumAge)

/-- Art. 2(3) and Art. 15(2). For networking this is the participant definition
in Art. 2(3) alone. Art. 15(2) expressly fixes commencement for the other three. -/
def participationAge (a : Activity) (years : Nat) : Bool :=
  decide (18 ≤ years ∧ years ≤ a.maximumAge)

/-- Art. 15(1)-(2) and Art. 2(2)-(3). At a single instant the only age that
qualifies for registration but falls short of participation is 17. -/
theorem registration_only_iff (a : Activity) (years : Nat) :
    (registrationAge a years = true ∧ participationAge a years = false) ↔ years = 17 := by
  have floor : 17 ≤ a.maximumAge := by cases a <;> simp [Activity.maximumAge]
  simp only [registrationAge, participationAge, decide_eq_true_eq, decide_eq_false_iff_not]
  omega

/-- Art. 15(2) and Art. 2(3). From 31 onwards there is exactly one possible
activity, and even that exception ends before the 36th birthday. -/
theorem over_thirty_iff (a : Activity) (years : Nat) (h : 30 < years) :
    participationAge a years = true ↔ a = .humanitarianVolunteering ∧ years ≤ 35 := by
  simp only [participationAge, decide_eq_true_eq]
  cases a <;> simp [Activity.maximumAge] <;> omega

/-- Art. 15(1)-(2). Completed years on a valid date. As a convention, a person
born on 29 February ages on 1 March in a non-leap year. -/
def ageOn (birth day : Date) : Nat := (day.key - birth.key) / 10000

/-- Art. 2(2) and Art. 15(1). Portal registration to express interest in the
activity under consideration, with the residence at that time. -/
structure Registration where
  birth : Date
  registeredOn : Date
  residence : Residence
  portalInterestRecorded : Bool
  deriving Repr

/-- Art. 2(2) and Art. 15(1). The substantive conditions to register are
separate from the fact that the person actually registered. -/
def canRegister (a : Activity) (r : Registration) : Bool :=
  decide (r.birth.Valid ∧ r.registeredOn.Valid ∧ r.birth ≤ r.registeredOn) &&
    r.residence.qualifies && registrationAge a (ageOn r.birth r.registeredOn)

/-- Art. 2(2)-(3) and Art. 15. Check the record at registration, then the
date and residence afresh at the observation. Same-day registration is allowed
if the portal entry has already been made when the activity starts. -/
def currentRecord (a : Activity) (r : Registration) (day : Date) (now : Residence) : Bool :=
  canRegister a r && r.portalInterestRecorded &&
    decide (day.Valid ∧ r.registeredOn ≤ day) && now.qualifies

/-- Art. 2(2). The current candidate must still be in the age band and must
not yet be taking part in the activity. -/
def isCandidate (a : Activity) (r : Registration) (day : Date) (now : Residence)
    (takingPart : Bool) : Bool :=
  currentRecord a r day now && registrationAge a (ageOn r.birth day) && !takingPart

/-- Art. 15(2) and Art. 2(3). Individual conditions on the first day. Turning
31 or 36 later does not retroactively invalidate this commencement check. -/
def canStart (a : Activity) (r : Registration) (day : Date) (now : Residence) : Bool :=
  currentRecord a r day now && participationAge a (ageOn r.birth day)

/-- Art. 2(3). Actual participation at commencement also requires taking part. -/
def isParticipantAtStart (a : Activity) (r : Registration) (day : Date) (now : Residence)
    (takingPart : Bool) : Bool :=
  canStart a r day now && takingPart

/-- Art. 2(2)-(3). The two statuses cannot coexist for the same observation. -/
theorem candidate_excludes_participant (a : Activity) (r : Registration) (d : Date)
    (now : Residence) (takingPart : Bool) (hc : isCandidate a r d now takingPart = true) :
    isParticipantAtStart a r d now takingPart = false := by
  cases takingPart <;> simp [isCandidate, isParticipantAtStart] at *

/-- Art. 2(2)-(3) and Art. 15. A valid start supplies evidence of lawful
residence at both events, even when the person moved between them. -/
theorem start_requires_both_residences (a : Activity) (r : Registration) (d : Date)
    (now : Residence) (h : canStart a r d now = true) :
    r.residence.lawful = true ∧ now.lawful = true := by
  simp only [canStart, currentRecord, canRegister, Residence.qualifies, Bool.and_eq_true] at h
  exact ⟨h.1.1.1.1.1.2.1, h.1.2.1⟩

/-! ## Conditions on the activity itself -/

/-- Art. 2(1), (6)-(7), Art. 4(2)-(3), Art. 7(1)(b), Art. 8 and Art. 10(1)(b).
These are the common facts for volunteering and projects. The general standards input
covers quality, inclusion, societal challenges, Programme objectives, applicable
frameworks and occupational health, safety and security. -/
structure ActivityTerms where
  start : Date
  endExclusive : Date
  unpaid : Bool
  replacesJobOrTraineeship : Bool
  clearEuropeanAddedValue : Bool
  generalStandardsMet : Bool
  deriving Repr

/-- Art. 2(6)-(7). Up to twelve calendar months per activity. Use the first day
outside the activity as the end, clamping the anniversary to month end if necessary.
This is a duration, with no business-day extension or lifetime total inferred here. -/
def withinTwelveMonths (start endExclusive : Date) : Bool :=
  decide (start.Valid ∧ endExclusive.Valid ∧ start < endExclusive ∧
    endExclusive ≤ start.addMonths 12)

/-- Art. 2(1), (6)-(7), Art. 4(2)-(3), Art. 7(1)(b), Art. 8 and Art. 10(1)(b).
A project may no more replace a job or traineeship than volunteering may. -/
def ActivityTerms.compliant (t : ActivityTerms) : Bool :=
  withinTwelveMonths t.start t.endExclusive && t.unpaid && !t.replacesJobOrTraineeship &&
    t.clearEuropeanAddedValue && t.generalStandardsMet

/-- Art. 7(1)(d) and Art. 10(1)(d), including the second subparagraph of each.
Clearance requirements refer to applicable national law. -/
structure Agreement where
  written : Bool
  rightsAndObligations : Bool
  durationAndLocation : Bool
  tasksDescribed : Bool
  insuranceTerms : Bool
  clearanceRelevant : Bool
  clearanceReferenced : Bool
  deriving Repr

/-- Art. 7(1)(d) and Art. 10(1)(d). Only the clearance reference is conditional. -/
def Agreement.complete (g : Agreement) : Bool :=
  g.written && g.rightsAndObligations && g.durationAndLocation && g.tasksDescribed &&
    g.insuranceTerms && (!g.clearanceRelevant || g.clearanceReferenced)

/-- Art. 2(6), Art. 7(1) and Art. 10(1). Features specific to both volunteering routes. -/
structure Volunteering where
  terms : ActivityTerms
  voluntary : Bool
  commonGood : Bool
  learningAndTraining : Bool
  equatedWithEmployment : Bool
  agreement : Agreement
  deriving Repr

/-- Art. 2(6), Art. 7(1)(a)-(d) and Art. 10(1)(a)-(d). The humanitarian route
has additional conditions below. -/
def Volunteering.compliant (v : Volunteering) : Bool :=
  v.terms.compliant && v.voluntary && v.commonGood && v.learningAndTraining &&
    !v.equatedWithEmployment && v.agreement.complete

/-- Art. 7(2). The participant's residence determines the classification.
Both outcomes are open, including in-country service for those with fewer opportunities. -/
def inCountry (now : Residence) (host : Country) : Bool := decide (host = now.country)

/-- Art. 7(1)-(2) and Art. 15(2). For an otherwise available Art. 7 placement
there is no additional cross-border requirement. -/
def ordinaryStart (r : Registration) (now : Residence) (v : Volunteering) : Bool :=
  canStart .volunteering r v.terms.start now && v.compliant

/-- Art. 10(2)(a)-(b). The factual inputs concern the proposed region of deployment,
rather than conditions throughout the country. -/
structure Region where
  country : Country
  aidOperations : Bool
  internationalConflict : Bool
  nonInternationalConflict : Bool
  deriving Repr

/-- Art. 2(13) and Art. 10(2). Require a third-country region with aid operations
and neither kind of ongoing armed conflict. OCT status alone does not establish
third-country status here. -/
def Region.permitted (s : Region) : Bool :=
  match s.country with
  | .third _ => s.aidOperations && !s.internationalConflict && !s.nonInternationalConflict
  | _ => false

/-- Art. 9(2)(a)-(g) and Art. 10(1)(a). The principles input covers humanity,
neutrality, impartiality, independence and doing no harm. Conditional duties are
reported as satisfied when inapplicable. The training input includes the express
reference in Art. 10(1)(a) to Art. 10(2), which in fact sets out regional conditions. -/
structure HumanitarianMission where
  region : Region
  principlesRespected : Bool
  localNeedsIdentifiedWithPartners : Bool
  riskAssessed : Bool
  highSafetyAndSecurity : Bool
  transitionWhereRelevant : Bool
  localStaffAndVolunteersInvolved : Bool
  womenConsideredAndEngagementSoughtWhereRelevant : Bool
  preparednessOrResponse : Bool
  specificTrainingWithExperiencedExperts : Bool
  capacityBuildingWhereAppropriate : Bool
  deriving Repr

/-- Art. 9(2)(a)-(g), Art. 10(1)(a) and Art. 10(2). Regional eligibility and
the quality of the proposed mission are cumulative. -/
def HumanitarianMission.compliant (m : HumanitarianMission) : Bool :=
  m.region.permitted &&
    (m.principlesRespected && m.localNeedsIdentifiedWithPartners && m.riskAssessed &&
     m.highSafetyAndSecurity && m.transitionWhereRelevant && m.localStaffAndVolunteersInvolved &&
     m.womenConsideredAndEngagementSoughtWhereRelevant && m.preparednessOrResponse &&
     m.specificTrainingWithExperiencedExperts && m.capacityBuildingWhereAppropriate)

/-- Art. 9(2), Art. 10 and Art. 15(2). Combine the individual and deployment tests. -/
def humanitarianStart (r : Registration) (now : Residence) (v : Volunteering)
    (m : HumanitarianMission) : Bool :=
  canStart .humanitarianVolunteering r v.terms.start now && v.compliant && m.compliant

/-- Art. 10(2)(b). Even a fully trained, otherwise eligible person cannot be
deployed to a region with either type of ongoing armed conflict. -/
theorem conflict_bars_deployment (r : Registration) (now : Residence) (v : Volunteering)
    (m : HumanitarianMission)
    (h : m.region.internationalConflict = true ∨ m.region.nonInternationalConflict = true) :
    humanitarianStart r now v m = false := by
  have blocked : m.region.permitted = false := by
    unfold Region.permitted
    cases m.region.country <;> rcases h with h | h <;> simp [h]
  simp [humanitarianStart, HumanitarianMission.compliant, blocked]

/-- Art. 2(3), (7) and Art. 15(2). Each actual group member has a stable, opaque
identifier and an individual registration and residence at the common start. -/
structure ProjectMember where
  participantId : Nat
  registration : Registration
  residenceAtStart : Residence
  deriving Repr

/-- Art. 2(7), Art. 8 and Art. 15(2). Check the complete roster of participants.
Repeated identifiers are rejected as malformed input. No upper group size is imposed. -/
def projectStart (t : ActivityTerms) (communityChallenges : Bool)
    (members : List ProjectMember) : Bool :=
  t.compliant && communityChallenges &&
    decide (5 ≤ members.length ∧ (members.map ProjectMember.participantId).Nodup) &&
    members.all (fun p => canStart .project p.registration t.start p.residenceAtStart)

/-- Art. 2(7) and Art. 15(2). A passing project has five or more distinct
participants, each individually eligible on the project start date. -/
theorem project_roster (t : ActivityTerms) (community : Bool) (ps : List ProjectMember)
    (h : projectStart t community ps = true) :
    5 ≤ ps.length ∧ (ps.map ProjectMember.participantId).Nodup ∧
      ∀ p ∈ ps, canStart .project p.registration t.start p.residenceAtStart = true := by
  simp only [projectStart, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true] at h
  exact ⟨h.1.2.1, h.1.2.2, h.2⟩

/-! ## Organisations and access to funding -/

/-- Art. 2(5), (8) and Art. 17(1), (3)-(4). The label is for the activity in
question and records the capacity for which portal access is given. -/
inductive QualityLabel where
  | absent | host | support | both
  deriving DecidableEq, Repr

/-- Art. 17(3). At a periodic reassessment a first failure calls for remedial
measures. Continued failure requires revocation. No duration is inferred. -/
inductive ReviewFinding where
  | compliant | failure | continuedFailure
  deriving DecidableEq, Repr

/-- Art. 17(3)-(4). Return the label remaining and whether remediation is due
for an existing holder. A reassessment cannot grant an initial label. -/
def reassess (label : QualityLabel) (finding : ReviewFinding) : QualityLabel × Bool :=
  match finding with
  | .compliant => (label, false)
  | .failure => (label, label != .absent)
  | .continuedFailure => (.absent, false)

/-- Art. 17(8). The obligation to certify learning outcomes and skills arises
after completion on the participant's request. -/
def certificateDue (completed requested : Bool) : Bool := completed && requested

/-- Art. 18, first and second paragraphs. The third-country status is relevant
only to an entity established in a third country. Profit status is immaterial. -/
inductive Applicant where
  | entity (establishment : Country) (status : ThirdStatus)
  | internationalOrganisation
  | individual (onBehalfOfInformalGroup : Bool)
  deriving Repr

/-- Art. 18. An individual may apply for a project on behalf of an informal group.
An international organisation has its own route, independent of establishment. -/
def mayApply (a : Action) : Applicant → Bool
  | .entity (.third _) status => status == .associated
  | .entity _ _ | .internationalOrganisation => true
  | .individual representsGroup => representsGroup && decide (a = .activity .project)

/-- Art. 17(1), (5) and Art. 18, first paragraph. Check only the additional
condition for receipt of volunteering funding by an organisation. A label neither
guarantees funding nor replaces the requirements for application or participation. -/
def volunteeringLabelCondition (a : Action) (label : QualityLabel) : Bool :=
  match a with
  | .activity .volunteering | .activity .humanitarianVolunteering => label != .absent
  | _ => true

/-- Art. 17(3) and Art. 18. Continued failure prevents the organisation meeting
the receipt condition for either type of volunteering. -/
theorem revocation_blocks_volunteering (label : QualityLabel) :
    let remaining := (reassess label .continuedFailure).1
    volunteeringLabelCondition (.activity .volunteering) remaining = false ∧
    volunteeringLabelCondition (.activity .humanitarianVolunteering) remaining = false := by
  exact ⟨rfl, rfl⟩

/-- Art. 18, second paragraph. The default destination of a grant application
is the national agency where the applicant is based. Recital 32 allows exceptions,
so the caller must identify centrally managed calls. -/
def defaultAgency (base : Country) (centrallyManaged : Bool) : Option Country :=
  if centrallyManaged then none else some base

/-! ## Financial limits. Amounts are cents, rates are basis points. -/

/-- Art. 11(1). Financial envelope at current prices for 2021-2027. -/
def envelope : Nat := 1009000000 * 100

/-- Art. 11(2)(a)-(b). The two indicative shares, 94% and 6%, are exact on this
envelope. The first includes solidarity projects and Art. 7 volunteering together. -/
def indicative (s : Strand) : Nat :=
  envelope * (match s with | .solidarity => 9400 | .humanitarian => 600) / 10000

/-- Art. 11(2). Neither allocation loses a cent to rounding. These are indicative
figures, with no inference that an actual award must follow this distribution. -/
theorem indicative_split :
    indicative .solidarity = 94846000000 ∧ indicative .humanitarian = 6054000000 ∧
    indicative .solidarity + indicative .humanitarian = envelope := by
  decide

/-- Art. 11(2), opening words. Read the maximum for in-country volunteering
against the paragraph 1 envelope. Compare by multiplication to avoid rounding.
The base is explicit to permit testing the narrower reading in the next theorem. -/
def withinInCountryLimit (base inCountryCents : Nat) : Bool :=
  decide (inCountryCents * 10000 ≤ base * 2000)

/-- Art. 11(2). On the envelope reading the ceiling is EUR 201 800 000 inclusive.
An alternative base restricted to the indicative 94% gives EUR 189 692 000. -/
theorem in_country_ceilings (cents : Nat) :
    (withinInCountryLimit envelope cents = true ↔ cents ≤ 20180000000) ∧
    (withinInCountryLimit (indicative .solidarity) cents = true ↔ cents ≤ 18969200000) := by
  have limit (base : Nat) :
      withinInCountryLimit base cents = true ↔ cents ≤ base * 2000 / 10000 := by
    unfold withinInCountryLimit
    rw [decide_eq_true_eq, Nat.le_div_iff_mul_le (by decide : 0 < 10000)]
  exact ⟨limit envelope, limit (indicative .solidarity)⟩

/-- Art. 29(4). The caller establishes the absence of duplicate cost coverage
and compliance with each programme's own rules, including any documented pro rata
allocation. The second amount aggregates the other Union contributions. -/
def cumulativeFunding (eligible corps other : Nat) (distinctCosts rulesMet : Bool) : Bool :=
  distinctCosts && rulesMet && decide (corps + other ≤ eligible)

/-- Art. 29(4). Removing part of the other contribution preserves compliance
if costs remain distinct and the applicable rules remain fulfilled. -/
theorem less_other_funding (eligible corps other reduced : Nat) (distinctCosts rulesMet : Bool)
    (ok : cumulativeFunding eligible corps other distinctCosts rulesMet = true)
    (le : reduced ≤ other) :
    cumulativeFunding eligible corps reduced distinctCosts rulesMet = true := by
  simp only [cumulativeFunding, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨ok.1, by omega⟩

/-- Art. 29(5)(a)-(c). Programme-side conditions for possible ERDF or ESF+ support.
An actual Seal and all three findings are required. Separate CPR rules still apply. -/
def sealRoute (sealAwarded assessed qualityMet budgetPreventedFunding : Bool) : Bool :=
  sealAwarded && assessed && qualityMet && budgetPreventedFunding

/-! ## Programme dates, transition and scrutiny -/

/-- Art. 34, first paragraph. Publication and entry into force coincide. -/
def entryIntoForce : Date := ⟨2021, 6, 8⟩

/-- Art. 34, second paragraph, and Art. 32. Application and repeals are retroactive. -/
def applicationStart : Date := ⟨2021, 1, 1⟩

/-- Art. 1(1), recital 17 and Art. 33(4). Last day of the 2021-2027 MFF. -/
def programmeEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 1(1) and Art. 34. This is the programme period, not an absolute cut-off
for completion of an action or management expenditure under Art. 33(4). -/
def inProgrammePeriod (day : Date) : Bool :=
  decide (day.Valid ∧ applicationStart ≤ day ∧ day ≤ programmeEnd)

/-- Art. 32 and Art. 33(1). Legal basis of an existing action. -/
inductive Predecessor where
  | solidarityCorps2018_1475 | aidVolunteers375_2014
  deriving DecidableEq, Repr

/-- Art. 32. Both predecessors are repealed with effect from 1 January 2021. -/
def repealedOn (_act : Predecessor) (day : Date) : Bool :=
  decide (day.Valid ∧ applicationStart ≤ day)

/-- Art. 33(1). Continuation or modification of an existing action remains
governed by its original legal basis until closure, despite repeal. -/
def continuingBasis (basis : Predecessor) (closed : Bool) : Option Predecessor :=
  if closed then none else some basis

/-- Arts. 32-34. During the retroactive interval, repeal and continued application
to an unclosed legacy action are compatible. -/
theorem repeal_and_continuity (basis : Predecessor) :
    applicationStart < entryIntoForce ∧ repealedOn basis applicationStart = true ∧
    continuingBasis basis false = some basis := by
  exact ⟨by decide, by unfold repealedOn; decide, rfl⟩

/-- Art. 33(3). The special permission for pre-application activities and costs
requires a duly justified case specified in the financing decision. Test a single
otherwise supported item at its implementation or incurrence date. -/
def retroactiveItem (day : Date) (justified specified : Bool) : Bool :=
  justified && specified && decide (day.Valid ∧ day.year = 2021)

/-- Art. 21(5). The final evaluation window is open at the 2027 end and closed
at the 2031 end. -/
def finalEvaluationWindow (day : Date) : Bool :=
  decide (day.Valid ∧ programmeEnd < day ∧ day ≤ (⟨2031, 12, 31⟩ : Date))

/-- Art. 30(5)-(6). From simultaneous notification, either institution can extend
the two months once by two months. Compute the single resulting period under
Regulation 1182/71, Art. 3, with the supplied holidays. -/
def objectionDeadline (holidays : List Date) (notification : Date)
    (parliamentExtends councilExtends : Bool) : Date :=
  Reg1182_71.periodEndDate holidays notification
    (.months (if parliamentExtends || councilExtends then 4 else 2))

/-- Art. 30(6). Check the scrutiny condition after notification. The objection
flags concern timely objections. Early release requires both institutions to
have signalled non-objection before expiry. Expiry is at the end of the last day. -/
def scrutinyCleared (deadline today : Date) (parliamentObjects councilObjects
    parliamentWaives councilWaives : Bool) : Bool :=
  !parliamentObjects && !councilObjects &&
    (decide (deadline < today) || (parliamentWaives && councilWaives))

/-- Art. 30(6). Two extension requests have exactly the same effect as one. -/
theorem noncumulative_extension (holidays : List Date) (notification : Date) :
    objectionDeadline holidays notification true true =
      objectionDeadline holidays notification false true := by
  rfl

/-! ### Art. 31 of 32021R0888: committee procedure -/

/-- Art. 31(1) of 32021R0888: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art31Committee : String := "a committee"

/-- Art. 31(2) of 32021R0888: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art31ExaminationProcedure : Bool := true

/-- Art. 31(2) of 32021R0888: no provision that a missing opinion bars adoption. -/
def art31NoOpinionBars : Bool := false

end EuLaw.Programmes.SolidarityCorps
