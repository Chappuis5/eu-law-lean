import EuLawLean.CivilJustice.ServiceOfDocuments
import EuLawLean.Institutions.Population2026

/-!
# Regulation (EU) 2023/2844 on the digitalisation of judicial cooperation

[Official Journal, 27 December 2023](https://eur-lex.europa.eu/eli/reg/2023/2844/oj/eng)
and [corrected text, 02023R2844-20231227](https://eur-lex.europa.eu/eli/reg/2023/2844/2023-12-27/eng),
checked on CELLAR. Ireland subsequently joined by
[Decision (EU) 2024/789, Art. 1](https://eur-lex.europa.eu/eli/dec/2024/789/oj/eng).

The general duty to decide on remote participation in civil or commercial hearings
(Art. 5) is distinct from the separate phased start of electronic communications
(Arts. 3, 4 and 26). Art. 5 is not confined to the Annex I instruments. The fee rules
(Arts. 2(5) and 9) are. Whether the underlying instrument governs the proceedings,
including territorial limits on enhanced cooperation, is a finding supplied by the caller.
For a bound forum the references in Arts. 5(1) and 9(1) to another Member State are
read as geographic conditions. No obligation is imposed on a Danish authority.
For Art. 9(2), availability through the portal is assessed against the actual technical
possibilities on the payment date, including whether the portal supports the method.

Assumptions: the forum conducts the hearing, the authority is competent under Art. 2(1)
and the locations are physical presence at the relevant time. The model tests the need for
a decision, its statutory considerations and safeguards for an authorised hearing. It leaves
the weighing of those considerations, the contents of national procedural law and any
specific rules prevailing under Art. 5(1) to the competent authority. It does not cover
criminal hearings, IT specifications or the remaining amendments and institutional duties.
-/

namespace EuLaw.CivilJustice.JudicialDigitalisation

open EuLaw.Time EuLaw.Institutions

/-- Art. 26(1): twentieth day following publication in the Official Journal. -/
def inForce : Date := OfficialJournal.entryIntoForce ⟨2023, 12, 27⟩ none

/-- Art. 26(2): general application, including Arts. 5 and 9. -/
def application : Date := ⟨2025, 5, 1⟩

/-- Art. 26(3)-(4): the first of the month after two years from entry into force of
    the corresponding Art. 10(3) implementing act. The test is on initiation of proceedings.
    The same calculation appears in Art. 37(3) of Regulation 2020/1784. -/
def communicationRulesApply (implementingActInForce : Option Date) (initiated : Date) : Bool :=
  implementingActInForce.any fun d => decide (ServiceOfDocuments.accessPointApplication d ≤ initiated)

/-- Art. 26(3)-(4): the general start date alone cannot activate Arts. 3 and 4 for
    proceedings without a corresponding implementing act in force. -/
theorem no_implementing_act (initiated : Date) :
    communicationRulesApply none initiated = false := rfl

/-- Art. 26(2), recitals 59 and 60, Decision 2024/789 Art. 1: the participating forum
    States at the general application date include Ireland. Denmark is outside the scheme. -/
def appliesIn (forum : MemberState) (onDate : Date) : Bool :=
  forum != .denmark && decide (application ≤ onDate)

/-! ## Art. 5: remote participation in civil or commercial hearings -/

/-- Art. 1(1)(a) and Art. 5(1): a specific distance-hearing rule takes precedence only
    where it actually governs this question. Taking evidence under Regulation 2020/1783
    is outside this regime. -/
inductive HearingRule where
  | general
  | smallClaims
  | accountPreservation
  | takingEvidence
  deriving DecidableEq, Repr

/-- Art. 5(1): a party or representative may request a decision. A court may also
    act on its own initiative where national law so provides. -/
inductive Initiation where
  | partyRequest
  | representativeRequest
  | ownInitiative (permittedByNationalLaw : Bool)
  | none
  deriving DecidableEq, Repr

/-- Art. 5(1): locations include the parties and their representatives in Member States.
    Witnesses and unrelated bystanders do not supply the cross-border connection. -/
structure Hearing where
  forum : MemberState
  decisionDate : Date
  locations : List MemberState
  initiation : Initiation
  rule : HearingRule := .general
  deriving Repr

/-- Arts. 1(1)(a), 5(1) and 26(2): which rule governs, and whether the general
    obligation to decide has arisen. A decision can grant or refuse participation. -/
inductive HearingRoute where
  | outsideRegulation
  | specificProvision
  | noDecisionRequired
  | decisionRequired
  deriving DecidableEq, Repr

/-- Art. 5(1): a representative in another Member State suffices, even where every
    party is in the forum State. A request need not come from the person abroad. -/
def Hearing.route (h : Hearing) : HearingRoute :=
  if !appliesIn h.forum h.decisionDate || h.rule == .takingEvidence then .outsideRegulation
  else if h.rule != .general then .specificProvision
  else if !h.locations.any (· != h.forum) then .noDecisionRequired
  else match h.initiation with
    | .partyRequest | .representativeRequest | .ownInitiative true => .decisionRequired
    | .none | .ownInitiative false => .noDecisionRequired

/-- Art. 5(1): a representative's request has the same procedural effect as the
    party's own request, including in the presence of a specific provision. -/
theorem representative_can_request (h : Hearing) :
    ({ h with initiation := .representativeRequest }).route =
      ({ h with initiation := .partyRequest }).route := by
  simp [Hearing.route]

/-- Art. 5(1)(a)-(c), recitals 33, 35 and 37: whether the authority considered each
    factor, including hearing the parties' views by an appropriate national method.
    The result does not depend on unanimity. -/
structure DecisionRecord where
  consideredAvailability : Bool
  consideredPartiesViews : Bool
  consideredAppropriateness : Bool
  refusedSolelyForLackOfNationalRules : Bool := false
  deriving Repr

/-- Art. 5(1), recital 33: assess a decision where one is required. Absence of a
    specific national rule cannot by itself justify refusal. -/
def Hearing.decisionCompliant (h : Hearing) (record : Option DecisionRecord) : Option Bool :=
  if h.route != .decisionRequired then none
  else some (record.any fun r => r.consideredAvailability && r.consideredPartiesViews &&
    r.consideredAppropriateness && !r.refusedSolelyForLackOfNationalRules)

/-- Art. 2(6), recitals 32 and 34: live two-way audiovisual communication, with
    identification and interpretation where needed. A voice call alone is insufficient. -/
structure HearingTechnology where
  simultaneousTwoWayImageAndSound : Bool
  identityCanBeChecked : Bool
  confidentialityAndDataSecurityStandardsMet : Bool
  interpretationNeeded : Bool
  interpretationAvailable : Bool
  deriving Repr

/-- Art. 5(2), recital 38: access for each authorised remote participant, including
    any arrangements the person needs because of a disability. -/
structure ParticipantAccess where
  canJoin : Bool
  disabilityAdjustmentsNeeded : Bool := false
  adjustmentsProvided : Bool := false
  deriving Repr

/-- Art. 5(3): the forum's ordinary recording rules apply. A recording must be made
    and stored securely and kept out of public circulation. -/
structure Recording where
  securelyMade : Bool
  securelyStored : Bool
  publiclyDisseminated : Bool
  deriving Repr

/-- Art. 5(2)-(4): safeguards for a hearing the authority has decided to conduct
    remotely. The caller supplies the forum-law findings, including compliance with
    any duty to record. The list includes everyone authorised to participate remotely. -/
structure RemoteSession where
  technology : HearingTechnology
  participants : List ParticipantAccess
  forumProcedureFollowed : Bool
  /-- Art. 5(3), recital 36: ordinary recording rules are applied, including any
      requirement to record. Where recording is provided for, the parties know the
      rules and any right to object. -/
  forumRecordingRulesFollowed : Bool
  recording : Option Recording := none
  deriving Repr

/-- Art. 5(2)-(4) and recitals 32, 34, 36 and 38: a conducted session must support
    access for all participants and satisfy the applicable national safeguards. -/
def RemoteSession.compliant (s : RemoteSession) : Bool :=
  let t := s.technology
  t.simultaneousTwoWayImageAndSound && t.identityCanBeChecked &&
    t.confidentialityAndDataSecurityStandardsMet &&
    (!t.interpretationNeeded || t.interpretationAvailable) &&
    !s.participants.isEmpty &&
    s.participants.all (fun p => p.canJoin && (!p.disabilityAdjustmentsNeeded || p.adjustmentsProvided)) &&
    s.forumProcedureFollowed && s.forumRecordingRulesFollowed &&
    s.recording.all (fun r => r.securelyMade && r.securelyStored && !r.publiclyDisseminated)

/-- Art. 5(3): public dissemination defeats compliance even if permitted by the
    ordinary forum rules for some other form of hearing. -/
theorem publication_defeats_compliance (s : RemoteSession) (r : Recording)
    (published : r.publiclyDisseminated = true) :
    ({ s with recording := some r }).compliant = false := by
  simp [RemoteSession.compliant, published]

/-! ## Art. 9: electronic payment of fees -/

/-- Art. 2(5), Annex I points 1 to 13, in order. The relevant instrument is identified
    by its basic CELEX number, including when a consolidated version applies. -/
def annexI : List String :=
  ["32003L0008", "32004R0805", "32006R1896", "32007R0861", "32009R0004",
   "32012R0650", "32012R1215", "32013R0606", "32014R0655", "32015R0848",
   "32016R1103", "32016R1104", "32019R1111"]

/-- Art. 9(1)-(2): a means of electronic payment, the States from which it actually
    works and whether its technical features permit integration with the access point. -/
structure PaymentMethod where
  worksFrom : List MemberState
  accessibilityRulesMet : Bool
  allowsAccessPoint : Bool
  availableThroughAccessPoint : Bool
  deriving Repr

/-- Art. 9(1)-(2): the offered methods together must permit domestic and cross-border
    payment. Each must respect accessibility and be available through the European
    electronic access point where technically possible. The obligation is on the forum
    State, including for a payer located in another Member State. -/
def paymentOptionsCompliant (methods : List PaymentMethod) : Bool :=
  allStates.all (fun state => methods.any fun m => m.worksFrom.contains state) &&
    methods.all (fun m => m.accessibilityRulesMet && (!m.allowsAccessPoint || m.availableThroughAccessPoint))

/-- Arts. 2(5), 9 and 26(2): for a levy by a competent authority, test whether the
    governing instrument appears in Annex I and whether the payment options comply.
    Outside the rule there is no assessment of national fee law. -/
def assessFees (forum : MemberState) (onDate : Date) (act : String)
    (methods : List PaymentMethod) : Option Bool :=
  if appliesIn forum onDate && annexI.contains act then some (paymentOptionsCompliant methods)
  else none

/-- Art. 9(2): a method that can use the access point but is unavailable there
    defeats compliance, even if a different method works from every Member State. -/
theorem missing_access_point (m : PaymentMethod) (others : List PaymentMethod)
    (can : m.allowsAccessPoint = true) (missing : m.availableThroughAccessPoint = false) :
    paymentOptionsCompliant (m :: others) = false := by
  simp [paymentOptionsCompliant, can, missing]

/-! ### Art. 15 of 32023R2844: committee procedure -/

/-- Art. 15(1) of 32023R2844: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art15Committee : String := "a committee"

/-- Art. 15(2) of 32023R2844: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art15ExaminationProcedure : Bool := true

/-- Art. 15(2) of 32023R2844: no provision that a missing opinion bars adoption. -/
def art15NoOpinionBars : Bool := false

end EuLaw.CivilJustice.JudicialDigitalisation
