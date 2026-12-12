import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Transport.PortStateControl

/-!
# Directive 2009/21/EC: compliance with flag State requirements

Source: Directive 2009/21/EC of the European Parliament and of the Council of 23 April 2009 on
compliance with flag State requirements, OJ L 131, 28.5.2009, p. 132,
ELI <http://data.europa.eu/eli/dir/2009/21/oj>, CELEX 32009L0021.

Version used: the consolidated text 02009L0021-20250105, retrieved from CELLAR, which includes
Directive (EU) 2024/3100 of 27 November 2024 (OJ L, 2024/3100, 16.12.2024). CELLAR records no
other amending act, and in particular no amending Directive of 2025: Directive 2024/3100 is the
flag State act of the 2023 maritime safety package. Its OJ text was read on CELLAR for its own
final provisions: Art. 2 sets transposition by 6 July 2027; Art. 3: entry into force on the
twentieth day following publication, 5 January 2025. It replaced Arts. 4, 5, 6, 7, 8 and 9 and
inserted Arts. 4a to 4c, 6a, 9a, 9b and 10a. The original OJ text of 2009 was also read on
CELLAR to date the former rules kept here as history (Art. 7 of 2009).

## Checked figures and rules

* Art. 2: the Directive applies to the administration of the flag Member State for ships
  subject to certification and engaged in any type of international voyage. Art. 3(a): a ship
  is a ship or craft to which one or more Conventions apply, flying the flag of a Member State,
  for which a certificate is required.
* Art. 3(g): the III Code is Part 2 of Resolution A.1070(28) minus 14 paragraphs (16, 18, 19,
  20.3, 21, 29, 30, 31, 32, 34, 38, 39, 40, 41). Art. 3(h): a flag State surveyor is a public
  sector employee working exclusively for the competent authority, independent under Art. 8(1).
  Art. 3(i): a flag State inspector is such an employee or a non-exclusively employed person
  authorised ad hoc or by contract, meeting the qualification and independence requirements.
  Art. 3(j): other personnel who assist in surveys, authorised by the administration or a
  recognised organisation, meeting communication, qualification and independence requirements.
* Art. 4(1): before a newly flagged ship operates, compliance with international rules
  (safety, social, environmental) is ensured, possibly by a duly authorised recognised
  organisation; safety records are verified from the own database or, for Member States that
  opted for it, the ship information database of Art. 6a; the losing flag State is consulted
  "if necessary". The text says nothing of the Paris MOU lists in Art. 4. Art. 4(2): details of
  outstanding deficiencies are provided promptly to a requesting flag State.
* Art. 4a(2): flag State inspections; the risk-based approach uses six criteria (i) to (vi);
  under it, ships without sufficient data for a risk rating are inspected at least once every
  5 years; without it, every ship is inspected at least once every 5 years. Art. 4a(3):
  deficiencies rectified within a timeframe set by the flag State. Art. 4a(4): report.
* Arts. 4b and 4c(1): resources, oversight, design review capability, training (Booleans).
  Art. 4c(2): the capacity-building scheme is optional.
* Art. 5(1): on a port State detention, the administration oversees the ship being brought
  into compliance; Art. 5(2): a control and monitoring programme for a timely response.
* Art. 6(1): certificates and the ships that left the flag in the previous 12 months available
  electronically by 6 January 2031. Art. 6(2): Commission portal by 6 January 2028.
  Art. 6a(1): ship information database by 6 January 2030, optional for Member States;
  Art. 6a(2)(b): issue, sign, endorse, extend and withdraw electronic certificates.
* Art. 7(1): IMO audit "in accordance with the cycle adopted by the IMO", outcome published.
  The text in force sets no number of years. The 2009 text required an audit at least once
  every seven years, subject to a positive reply of the IMO, and expired at the latest on
  17 June 2017.
* Art. 8(1): quality management system certified under international quality standards such
  as ISO 9001, covering the listed aspects by 6 January 2028. The text sets no periodic
  assessment interval. Art. 8(2): a Member State on the low performance list, or on the
  medium performance list for two consecutive years, of the Paris MOU reports to the
  Commission within four months of the publication of the Paris MOU report (the 2009 text said
  black and grey lists).
* Art. 9: Commission report every five years, first by 6 January 2028.
* Art. 9b: yearly information on flag State inspections (IMO number, date, place).
* Art. 11(1): transposition by 17 June 2011. Art. 11(3): derogations for Member States without
  ships in scope (Art. 6) or without such ships and with a closed register (whole Directive),
  notified by 6 July 2027; no such ship may then be flagged until full transposition.
* Art. 12: entry into force on the twentieth day after publication, 17 June 2009.

Not modelled: purpose (Art. 1), exchange of best practices (Art. 9a), committee procedure
(Art. 10), exclusion of Convention amendments (Art. 10a), addressees (Art. 13), the content of
the Conventions and of the III Code. Pending proposals were not checked against their text; none
is modelled. No judgment of the Court of Justice is linked to the act on CELLAR.

## Assumptions

1. Art. 4(1): outstanding deficiencies that the losing flag State identified and that remain
   unresolved mean the ship does not yet comply, so it may not operate.
2. "At least once every 5 years" (Art. 4a(2)) is a maximum interval of 60 calendar months
   between consecutive inspections, and from the last one to the reference date, computed
   with `Date.addMonths`. The first inspection is measured from a reference date (registration
   or the previous inspection).
3. Art. 7(1): the IMO cycle is a parameter in months, read as a maximum interval. The 2009
   seven years are 84 months, from entry into force on 17 June 2009 to the latest expiry date
   of 17 June 2017; whether the Commission set an earlier expiry date was not checked.
4. Art. 8(2): "two consecutive years" on the medium list means the latest and the previous
   annual Paris MOU reports. A State on no list never reports.
5. Art. 6(1)(b): a ship ceased to fly the flag "during the previous 12 months" if the change
   took place on or before the reference date and less than 12 calendar months earlier.
6. Art. 11(3): a Member State without ships in scope and with a closed register may use the
   wider derogation (b); with an open register only (a).
-/

namespace EuLaw.Transport.FlagState

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce)
open EuLaw.Transport.PortStateControl (FlagList addMonths_lt_addMonths addMonths_le_addMonths)

/-! ## Dates -/

/-- Art. 12: publication of Directive 2009/21/EC, OJ L 131, 28.5.2009. -/
def published2009 : Date := ⟨2009, 5, 28⟩

/-- Art. 12: entry into force on the twentieth day following publication. -/
def inForce2009 : Date := entryIntoForce published2009 none

/-- Art. 12: the Directive entered into force on 17 June 2009. -/
theorem inForce2009_eq : inForce2009 = ⟨2009, 6, 17⟩ := by decide

/-- Art. 11(1): transposition by 17 June 2011. -/
def transposition2009 : Date := ⟨2011, 6, 17⟩

/-- Art. 7 of the 2009 text: the audit clause expired at the latest on 17 June 2017. -/
def art7Expiry2009 : Date := ⟨2017, 6, 17⟩

/-- Directive 2024/3100, publication on 16 December 2024 (amending Arts. 3 to 11). -/
def published2024 : Date := ⟨2024, 12, 16⟩

/-- Directive 2024/3100, Art. 3: entry into force on the twentieth day after publication. -/
def inForce2024 : Date := entryIntoForce published2024 none

/-- Directive 2024/3100 entered into force on 5 January 2025, the date of the consolidated
    version used (amending Arts. 4 to 9). -/
theorem inForce2024_eq : inForce2024 = ⟨2025, 1, 5⟩ := by decide

/-- Directive 2024/3100, Art. 2: transposition by 6 July 2027 (amended Arts. 4 to 9b). -/
def transposition2024 : Date := ⟨2027, 7, 6⟩

/-- Art. 11(3), second subparagraph: notification of a derogation by 6 July 2027. -/
def derogationNotificationBy : Date := ⟨2027, 7, 6⟩

/-- Art. 6(2), fifth subparagraph: the Commission portal is established by 6 January 2028. -/
def portalBy : Date := ⟨2028, 1, 6⟩

/-- Art. 8(1), fifth subparagraph: the quality management system covers the Art. 8(1) aspects
    by 6 January 2028. -/
def qmsAspectsBy : Date := ⟨2028, 1, 6⟩

/-- Art. 9: first Commission report by 6 January 2028. -/
def firstReport : Date := ⟨2028, 1, 6⟩

/-- Art. 6a(1): the ship information database is established by 6 January 2030. -/
def databaseBy : Date := ⟨2030, 1, 6⟩

/-- Art. 6(1): the information is available electronically by 6 January 2031. -/
def electronicInfoBy : Date := ⟨2031, 1, 6⟩

/-- Arts. 6, 6a, 11 and 12: the dates follow each other in the order of the text. -/
theorem deadlines_in_order :
    inForce2009 < transposition2009 ∧ transposition2009 < art7Expiry2009 ∧
    art7Expiry2009 < inForce2024 ∧ inForce2024 < transposition2024 ∧
    transposition2024 < portalBy ∧ portalBy < databaseBy ∧ databaseBy < electronicInfoBy := by
  decide

/-! ## Arts. 2 and 3: scope and definitions -/

/-- Arts. 2 and 3(a): the facts about a ship that decide whether the Directive applies. -/
structure Ship where
  /-- Art. 3(a): one or more Conventions apply to it. -/
  conventionsApply : Bool := true
  /-- Art. 3(a): it flies the flag of a Member State. -/
  flagOfMemberState : Bool := true
  /-- Art. 3(a) and Art. 2: a certificate is required (subject to certification). -/
  certificateRequired : Bool := true
  /-- Art. 2: engaged in any type of international voyage. -/
  internationalVoyages : Bool := true
  deriving Repr

/-- Art. 3(a): definition of a ship. -/
def Ship.isShip (s : Ship) : Bool :=
  s.conventionsApply && s.flagOfMemberState && s.certificateRequired

/-- Art. 2: scope of the Directive. -/
def Ship.inScope (s : Ship) : Bool := s.isShip && s.internationalVoyages

/-- Art. 2: a ship in scope is a ship within Art. 3(a). -/
theorem Ship.isShip_of_inScope (s : Ship) (h : s.inScope = true) : s.isShip = true := by
  simp only [Ship.inScope, Bool.and_eq_true] at h; exact h.1

/-- Art. 2: a ship on domestic voyages only is outside the scope. -/
theorem Ship.domestic_out (s : Ship) (h : s.internationalVoyages = false) :
    s.inScope = false := by
  simp [Ship.inScope, h]

/-- Art. 3(g): the paragraphs of Part 2 of the III Code excluded from the definition. -/
def iiiCodeExcluded : List String :=
  ["16", "18", "19", "20.3", "21", "29", "30", "31", "32", "34", "38", "39", "40", "41"]

/-- Art. 3(g): fourteen paragraphs are excluded. -/
theorem iiiCodeExcluded_length : iiiCodeExcluded.length = 14 := by decide

/-- Art. 3(h) to (j): the employment relationship of a person. -/
inductive Employment where
  /-- Art. 3(h) and (i)(i): public sector employee working exclusively for the authority. -/
  | publicExclusive
  /-- Art. 3(i)(ii): non-exclusively employed, ad hoc or under a contract. -/
  | nonExclusive
  /-- Art. 3(j): employed by a recognised organisation. -/
  | recognisedOrganisation
  /-- Any other relationship. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(h) to (j): a person who may take part in flag State work. -/
structure Person where
  /-- Art. 3(h) to (j): employment relationship. -/
  employment : Employment
  /-- Art. 3(h) and (i): duly authorised by the competent authority. -/
  authorisedByAuthority : Bool := true
  /-- Art. 3(j): duly authorised by the administration or by a recognised organisation. -/
  authorisedForAssistance : Bool := true
  /-- Art. 8(1): qualification requirements. -/
  qualified : Bool := true
  /-- Art. 8(1): independence requirement. -/
  independent : Bool := true
  /-- Art. 8(1): communication requirements. -/
  communicates : Bool := true
  deriving Repr

/-- Art. 3(h): flag State surveyor. -/
def Person.canBeSurveyor (p : Person) : Bool :=
  p.employment == .publicExclusive && p.authorisedByAuthority && p.independent

/-- Art. 3(i): flag State inspector. -/
def Person.canBeInspector (p : Person) : Bool :=
  (p.employment == .publicExclusive || p.employment == .nonExclusive) &&
    p.authorisedByAuthority && p.qualified && p.independent

/-- Art. 3(j): other personnel who assist in the performance of surveys. -/
def Person.canAssistSurveys (p : Person) : Bool :=
  p.authorisedForAssistance && p.communicates && p.qualified && p.independent

/-- Art. 3(h): every flag State surveyor works exclusively for the competent authority. -/
theorem Person.surveyor_exclusive (p : Person) (h : p.canBeSurveyor = true) :
    p.employment = .publicExclusive := by
  simp only [Person.canBeSurveyor, Bool.and_eq_true, beq_iff_eq] at h; exact h.1.1

/-- Art. 3(h) and (i): a non-exclusive person may be an inspector but never a surveyor. -/
theorem Person.nonExclusive_inspector_not_surveyor :
    ({ employment := .nonExclusive } : Person).canBeInspector = true ∧
    ({ employment := .nonExclusive } : Person).canBeSurveyor = false := by decide

/-- Art. 4a(2)(a): a surveyor of a recognised organisation performs the tasks of a flag State
    surveyor only when authorised by the competent authority. -/
def roSurveyorMayActAsSurveyor (authorised : Bool) : Bool := authorised

/-! ## Art. 4: conditions for allowing a ship to operate -/

/-- Art. 4(1): who takes the measures before the ship operates. -/
inductive Verifier where
  /-- Art. 4(1): the Member State itself. -/
  | memberState
  /-- Art. 4(1), second sentence: a recognised organisation acting on its behalf. -/
  | recognisedOrganisation (dulyAuthorised : Bool)
  deriving DecidableEq, Repr

/-- Art. 4(1), third sentence: source of the safety records. -/
inductive RecordSource where
  /-- Art. 4(1): the Member State's own database. -/
  | ownDatabase
  /-- Arts. 4(1) and 6a: the Commission ship information database. -/
  | shipInformationDatabase
  deriving DecidableEq, Repr

/-- Art. 4(1), third sentence: the database to use, depending on whether the Member State opted
    for the ship information database of Art. 6a. -/
def recordSource (optedForDatabase : Bool) : RecordSource :=
  if optedForDatabase then .shipInformationDatabase else .ownDatabase

/-- Art. 4(1): the facts of a ship newly granted the right to fly the flag. -/
structure Registration where
  /-- Art. 4(1): compliance with international rules, including safety, social and
      environmental standards. -/
  compliesWithRules : Bool
  /-- Art. 4(1): who took the measures. -/
  verifier : Verifier := .memberState
  /-- Art. 4(1), third sentence: safety records verified. -/
  safetyRecordsVerified : Bool := true
  /-- Art. 4(1), last sentence: consultation of the losing flag State is necessary. -/
  consultationNecessary : Bool := false
  /-- Art. 4(1), last sentence: the losing flag State was consulted. -/
  losingFlagConsulted : Bool := false
  /-- Art. 4(1), last sentence: outstanding deficiencies identified by the losing flag State
      remain unresolved (Assumption 1). -/
  outstandingUnresolved : Bool := false
  deriving Repr

/-- Art. 4(1): the verifier is the Member State or a duly authorised recognised organisation. -/
def Verifier.ok : Verifier → Bool
  | .memberState => true
  | .recognisedOrganisation a => a

/-- Art. 4(1): the ship may be allowed to operate (Assumption 1). -/
def Registration.mayOperate (r : Registration) : Bool :=
  r.compliesWithRules && r.verifier.ok && r.safetyRecordsVerified &&
    (!r.consultationNecessary || r.losingFlagConsulted) && !r.outstandingUnresolved

/-- Art. 4(1): a ship that does not comply never operates. -/
theorem Registration.noncompliant_blocked (r : Registration) (h : r.compliesWithRules = false) :
    r.mayOperate = false := by
  simp [Registration.mayOperate, h]

/-- Art. 4(1): a necessary consultation must have taken place. -/
theorem Registration.consultation_needed (r : Registration) (h1 : r.consultationNecessary = true)
    (h2 : r.losingFlagConsulted = false) : r.mayOperate = false := by
  simp [Registration.mayOperate, h1, h2]

/-- Art. 4(1): an unauthorised recognised organisation cannot clear the ship. -/
theorem Registration.unauthorised_ro (r : Registration)
    (h : r.verifier = .recognisedOrganisation false) : r.mayOperate = false := by
  simp [Registration.mayOperate, h, Verifier.ok]

/-- Art. 4(1): a non-vacuity witness, a compliant ship checked by an authorised recognised
    organisation after consulting the losing flag State. -/
theorem Registration.witness :
    ({ compliesWithRules := true, verifier := .recognisedOrganisation true,
       consultationNecessary := true, losingFlagConsulted := true } : Registration).mayOperate
      = true := by decide

/-- Art. 4(2): a Member State must answer a flag State asking about a ship that previously
    flew its flag. -/
def mustProvideInformation (shipPreviouslyFlagged requestFromFlagState : Bool) : Bool :=
  shipPreviouslyFlagged && requestFromFlagState

/-! ## Art. 4a: flag State inspections and the five-year interval -/

/-- Art. 4a(2), second subparagraph: the criteria of the risk-based approach. -/
inductive RiskCriterion where
  /-- Art. 4a(2)(i): deficiencies and non-conformities from statutory surveys, audits and
      verifications. -/
  | surveyRecords
  /-- Art. 4a(2)(ii): accident investigation reports. -/
  | accidentReports
  /-- Art. 4a(2)(iii): port State detentions or prohibitions of operation. -/
  | portStateDetentions
  /-- Art. 4a(2)(iv): a port State control deficiency ratio above the national threshold. -/
  | deficiencyRatio
  /-- Art. 4a(2)(v): records of deficiencies from national flag State inspections. -/
  | flagInspectionRecords
  /-- Art. 4a(2)(vi): other relevant information. -/
  | otherInformation
  deriving DecidableEq, Repr

/-- Art. 4a(2), second subparagraph: the six criteria. -/
def riskCriteria : List RiskCriterion :=
  [.surveyRecords, .accidentReports, .portStateDetentions, .deficiencyRatio,
   .flagInspectionRecords, .otherInformation]

/-- Art. 4a(2): the risk-based approach includes six criteria. -/
theorem riskCriteria_length : riskCriteria.length = 6 := by decide

/-- Art. 4a(2)(iv): the ratio exceeds the threshold set by the Member State (basis points). -/
def exceedsDeficiencyRatio (ratioBp thresholdBp : Nat) : Bool := decide (thresholdBp < ratioBp)

/-- Art. 4a(2): the two approaches to flag State inspections. -/
inductive Approach where
  /-- Art. 4a(2), second and third subparagraphs: risk-based approach. -/
  | riskBased
  /-- Art. 4a(2), fourth subparagraph: own procedures under the III Code. -/
  | ownProcedures
  deriving DecidableEq, Repr

/-- Art. 4a(2), third and fourth subparagraphs: whether the five-year maximum applies to a
    ship. -/
def fiveYearRuleApplies : Approach → (sufficientData : Bool) → Bool
  | .riskBased, sufficient => !sufficient
  | .ownProcedures, _ => true

/-- Art. 4a(2), fourth subparagraph: without a risk-based approach every ship is covered. -/
theorem fiveYearRule_ownProcedures (b : Bool) : fiveYearRuleApplies .ownProcedures b = true :=
  rfl

/-- Art. 4a(2), third subparagraph: under a risk-based approach, a ship with sufficient data
    for a risk rating has no fixed interval in the Directive. -/
theorem fiveYearRule_riskBased_rated : fiveYearRuleApplies .riskBased true = false := rfl

/-- Art. 4a(2): the five years, in months (Assumption 2). -/
def inspectionIntervalMonths : Nat := 60

/-- Art. 4a(2): the latest date of the next flag State inspection. -/
def nextInspectionDue (last : Date) : Date := last.addMonths inspectionIntervalMonths

/-- Helper for Arts. 4a(2) and 7(1): a series of events after `prev`, checked at `asOf`, keeps
    each interval, and the interval since the last event, within `months` (Assumption 2). -/
def chainOk (months : Nat) : Date → List Date → Date → Bool
  | prev, [], asOf => decide (asOf ≤ prev.addMonths months)
  | prev, d :: ds, asOf =>
      decide (prev ≤ d) && decide (d ≤ prev.addMonths months) && chainOk months d ds asOf

/-- Art. 4a(2): the five-year periodicity of flag State inspections. -/
def inspectionsOk (start : Date) (inspections : List Date) (asOf : Date) : Bool :=
  chainOk inspectionIntervalMonths start inspections asOf

/-- Helper for Arts. 4a(2) and 7(1): a schedule meeting a shorter interval meets any longer
    one. -/
theorem chainOk_mono {m m' : Nat} (hm : m ≤ m') :
    ∀ (l : List Date) (prev asOf : Date), prev.Valid → (∀ d ∈ l, d.Valid) →
      chainOk m prev l asOf = true → chainOk m' prev l asOf = true := by
  intro l
  induction l with
  | nil =>
    intro prev asOf hp _ hc
    simp only [chainOk, decide_eq_true_eq] at hc ⊢
    exact Nat.le_trans hc (addMonths_le_addMonths hp hm)
  | cons d ds ih =>
    intro prev asOf hp hl hc
    simp only [chainOk, Bool.and_eq_true, decide_eq_true_eq] at hc ⊢
    obtain ⟨⟨h1, h2⟩, h3⟩ := hc
    refine ⟨⟨h1, Nat.le_trans h2 (addMonths_le_addMonths hp hm)⟩, ?_⟩
    exact ih d asOf (hl d (by simp)) (fun x hx => hl x (by simp [hx])) h3

/-- Helper for Arts. 4a(2) and 7(1): in a compliant series the events are in date order and the
    reference date is reached within one interval of the last event; the first step. -/
theorem chainOk_head {m : Nat} {prev d asOf : Date} {ds : List Date}
    (h : chainOk m prev (d :: ds) asOf = true) :
    prev ≤ d ∧ d ≤ prev.addMonths m := by
  simp only [chainOk, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1

/-- Helper for Art. 4a(2): an inspection exactly on the due date is in time. -/
theorem inspection_on_due_date (last : Date) :
    inspectionsOk last [] (nextInspectionDue last) = true := by
  simp only [inspectionsOk, chainOk, nextInspectionDue]
  exact decide_eq_true (Nat.le_refl _)

/-- Art. 4a(2): the due date is never before the last inspection. -/
theorem last_le_nextInspectionDue {last : Date} (h : last.Valid) :
    last ≤ nextInspectionDue last :=
  Date.toDays_le_addMonths h _

/-- Art. 4a(3): the deadline for rectifying a deficiency, the timeframe being set by the flag
    State in days. -/
def rectificationDeadline (found : Date) (timeframeDays : Nat) : Date :=
  found.addDays timeframeDays

/-- Art. 4a(3): a deficiency is in breach at `asOf` if not rectified by the deadline. -/
def rectificationBreach (found : Date) (timeframeDays : Nat) (rectified : Option Date)
    (asOf : Date) : Bool :=
  let dl := rectificationDeadline found timeframeDays
  match rectified with
  | some r => decide (dl < r)
  | none => decide (dl < asOf)

/-- Art. 4a(3): rectification on or before the deadline is never a breach. -/
theorem rectified_in_time (found r asOf : Date) (t : Nat)
    (h : r ≤ rectificationDeadline found t) :
    rectificationBreach found t (some r) asOf = false := by
  simp only [rectificationBreach, decide_eq_false_iff_not]
  intro h'
  exact absurd (Nat.lt_of_lt_of_le h' h) (Nat.lt_irrefl _)

/-! ## Arts. 4b, 4c, 5, 7(1) and 8(1): the administration -/

/-- Arts. 4b, 4c(1), 5(2), 7(1) and 8(1): duties of a flag administration, as findings. -/
structure Administration where
  /-- Art. 4b(1): resources appropriate for the size and type of the fleet. -/
  resourcesAdequate : Bool := true
  /-- Art. 4b(2): oversight of surveyors, inspectors, assisting personnel and recognised
      organisations. -/
  oversight : Bool := true
  /-- Art. 4b(3): design review and technical decision-making capability. -/
  designReview : Bool := true
  /-- Art. 4c(1): personnel trained for the specific activities. -/
  personnelTrained : Bool := true
  /-- Art. 5(2): control and monitoring programme for detained ships. -/
  detentionProgramme : Bool := true
  /-- Art. 7(1): outcome of the IMO audit published. -/
  auditPublished : Bool := true
  /-- Art. 8(1): quality management system implemented and maintained. -/
  qmsImplemented : Bool := true
  /-- Art. 8(1): certified under international quality standards such as ISO 9001. -/
  qmsCertified : Bool := true
  /-- Art. 8(1), fifth subparagraph: the system covers the aspects of Art. 8(1). -/
  qmsCoversAspects : Bool := true
  /-- Art. 8(1), fourth subparagraph: measures against conflicts of interest. -/
  conflictsPrevented : Bool := true
  deriving Repr

/-- Art. 8(1): the quality management system is compliant at `asOf`; the coverage of the
    listed aspects is required from 6 January 2028. -/
def Administration.qmsOk (a : Administration) (asOf : Date) : Bool :=
  a.qmsImplemented && a.qmsCertified && a.conflictsPrevented &&
    (decide (asOf < qmsAspectsBy) || a.qmsCoversAspects)

/-- Arts. 4b, 4c(1), 5(2), 7(1) and 8(1): all the administrative duties are met. -/
def Administration.compliant (a : Administration) (asOf : Date) : Bool :=
  a.resourcesAdequate && a.oversight && a.designReview && a.personnelTrained &&
    a.detentionProgramme && a.auditPublished && a.qmsOk asOf

/-- Art. 8(1): an uncertified quality management system is never compliant. -/
theorem Administration.uncertified (a : Administration) (asOf : Date)
    (h : a.qmsCertified = false) : a.qmsOk asOf = false := by
  simp [Administration.qmsOk, h]

/-- Art. 8(1), fifth subparagraph: from 6 January 2028 the aspects must be covered. -/
theorem Administration.aspects_required (a : Administration) (asOf : Date)
    (hd : qmsAspectsBy ≤ asOf) (h : a.qmsCoversAspects = false) : a.qmsOk asOf = false := by
  have : ¬ asOf < qmsAspectsBy := fun h' => absurd (Nat.lt_of_lt_of_le h' hd) (Nat.lt_irrefl _)
  simp [Administration.qmsOk, h, this]

/-- Art. 5(1): a detention of which the administration is informed. -/
structure Detention where
  /-- Art. 5(1): the administration has been informed of the port State detention. -/
  informed : Bool
  /-- Art. 5(1): it oversees the ship being brought into compliance. -/
  oversight : Bool
  deriving Repr

/-- Art. 5(1): the follow-up duty is met. -/
def Detention.followUpOk (d : Detention) : Bool := !d.informed || d.oversight

/-- Art. 5(1): once informed, the administration must oversee the ship. -/
theorem Detention.informed_requires (d : Detention) (h1 : d.informed = true)
    (h2 : d.followUpOk = true) : d.oversight = true := by
  simp [Detention.followUpOk, h1] at h2; exact h2

/-! ## Art. 6 and 6a: electronic information -/

/-- Art. 6(1): the electronic information is required at `asOf`. -/
def electronicInfoRequired (asOf : Date) : Bool := decide (electronicInfoBy ≤ asOf)

/-- Art. 6(1)(b): a ship ceased to fly the flag during the 12 months before `asOf`
    (Assumption 5). -/
def ceasedWithinPrevious12Months (ceased asOf : Date) : Bool :=
  decide (ceased ≤ asOf) && decide (asOf < ceased.addMonths 12)

/-- Art. 6a(2)(b): what a Member State may do with electronic certificates in the database. -/
inductive CertificateAction where
  /-- Art. 6a(2)(b): issue. -/
  | issue
  /-- Art. 6a(2)(b): sign. -/
  | sign
  /-- Art. 6a(2)(b): endorse. -/
  | endorse
  /-- Art. 6a(2)(b): extend. -/
  | extend
  /-- Art. 6a(2)(b): withdraw. -/
  | withdraw
  deriving DecidableEq, Repr

/-- Art. 6a(2)(b): the five actions. -/
def certificateActions : List CertificateAction := [.issue, .sign, .endorse, .extend, .withdraw]

/-- Art. 6a(2)(b): a Member State may use the database for an action only if it opted in. -/
def mayUseDatabase (optedIn : Bool) (_ : CertificateAction) : Bool := optedIn

/-! ## Art. 7: IMO audit -/

/-- Art. 7(1) and Art. 7 of the 2009 text: the maximum interval between IMO audits, in months,
    at date `d`; `none` where no Union interval applies (Assumption 3). -/
def auditIntervalMonths (imoCycleMonths : Nat) (d : Date) : Option Nat :=
  if d < inForce2009 then none
  else if d ≤ art7Expiry2009 then some 84
  else if d < inForce2024 then none
  else some imoCycleMonths

/-- Art. 7 of the 2009 text: seven years on 1 January 2015. -/
theorem audit_2015 (c : Nat) : auditIntervalMonths c ⟨2015, 1, 1⟩ = some 84 := by
  unfold auditIntervalMonths
  split
  · next h => exact absurd h (by decide)
  · split
    · rfl
    · next h => exact absurd h (by decide)

/-- Art. 7 of the 2009 text expired: no Union interval in 2020. -/
theorem audit_2020 (c : Nat) : auditIntervalMonths c ⟨2020, 1, 1⟩ = none := by
  unfold auditIntervalMonths
  split
  · next h => exact absurd h (by decide)
  · split
    · next h => exact absurd h (by decide)
    · split
      · rfl
      · next h => exact absurd h (by decide)

/-- Art. 7(1): from 5 January 2025 the IMO cycle governs. -/
theorem audit_current (c : Nat) (d : Date) (h : inForce2024 ≤ d) :
    auditIntervalMonths c d = some c := by
  have e1 : inForce2009.toDays < inForce2024.toDays := by decide
  have e2 : art7Expiry2009.toDays < inForce2024.toDays := by decide
  unfold auditIntervalMonths
  revert e1 e2 h
  generalize inForce2009 = a
  generalize art7Expiry2009 = b
  generalize inForce2024 = e
  intro h e1 e2
  have h0 : e.toDays ≤ d.toDays := h
  have h1 : ¬ d < a := fun h' => by
    have : d.toDays < a.toDays := h'
    omega
  have h2 : ¬ d ≤ b := fun h' => by
    have : d.toDays ≤ b.toDays := h'
    omega
  have h3 : ¬ d < e := fun h' => by
    have : d.toDays < e.toDays := h'
    omega
  simp [h1, h2, h3]

/-- Art. 7(1): a series of IMO audits respects the interval in force at `asOf`. -/
def auditsOk (imoCycleMonths : Nat) (start : Date) (audits : List Date) (asOf : Date) : Bool :=
  match auditIntervalMonths imoCycleMonths asOf with
  | some m => chainOk m start audits asOf
  | none => true

/-- Arts. 4a(2) and 7: inspections at least every five years also meet a seven-year cycle. -/
theorem five_implies_seven (l : List Date) (prev asOf : Date) (hp : prev.Valid)
    (hl : ∀ d ∈ l, d.Valid) (h : inspectionsOk prev l asOf = true) :
    chainOk 84 prev l asOf = true :=
  chainOk_mono (by decide) l prev asOf hp hl h

/-! ## Art. 8(2): Paris MOU performance lists -/

/-- Art. 8(2): a report to the Commission is due, given the latest and the previous Paris MOU
    lists (Assumption 4). -/
def performanceReportRequired : FlagList → FlagList → Bool
  | .low, _ => true
  | .medium, .medium => true
  | _, _ => false

/-- Art. 8(2): the report is due within four months of the Paris MOU report. -/
def performanceReportDeadline (parisMouPublished : Date) : Date := parisMouPublished.addMonths 4

/-- Art. 8(2): a flag on the high list never reports. -/
theorem high_never_reports (p : FlagList) : performanceReportRequired .high p = false := by
  cases p <;> rfl

/-- Art. 8(2): the low list always triggers the report. -/
theorem low_always_reports (p : FlagList) : performanceReportRequired .low p = true := rfl

/-- Art. 8(2): a single year on the medium list is not enough. -/
theorem one_medium_year : performanceReportRequired .medium .high = false := rfl

/-- Art. 8(2): the deadline is never before the publication of the Paris MOU report. -/
theorem published_le_deadline {p : Date} (h : p.Valid) : p ≤ performanceReportDeadline p :=
  Date.toDays_le_addMonths h 4

/-! ## Art. 9: five-yearly Commission reports -/

/-- Art. 9: the date of the k-th Commission report (k = 0 for the first). -/
def reportDue (k : Nat) : Date := firstReport.addMonths (60 * k)

/-- Art. 9: the first report is due on 6 January 2028. -/
theorem reportDue_zero : reportDue 0 = ⟨2028, 1, 6⟩ := by decide

/-- Art. 9: the second report is due on 6 January 2033. -/
theorem reportDue_one : reportDue 1 = ⟨2033, 1, 6⟩ := by decide

/-- Art. 9: each report is due strictly after the previous one. -/
theorem reportDue_lt (k : Nat) : reportDue k < reportDue (k + 1) :=
  addMonths_lt_addMonths (by decide) (by omega)

/-- Art. 9: the report dates are monotone. -/
theorem reportDue_mono {j k : Nat} (h : j ≤ k) : reportDue j ≤ reportDue k :=
  addMonths_le_addMonths (by decide) (Nat.mul_le_mul_left 60 h)

/-! ## Art. 9b: yearly information on flag State inspections -/

/-- Art. 9b, second subparagraph: one flag State inspection as reported. -/
structure InspectionRecord where
  /-- Art. 9b: IMO number of the ship. -/
  imoNumber : Nat
  /-- Art. 9b: date of the inspection. -/
  date : Date
  /-- Art. 9b: place of the inspection. -/
  place : String
  deriving Repr

/-- Art. 9b: the inspections reported for a calendar year. -/
def yearlyReport (year : Nat) (rs : List InspectionRecord) : List InspectionRecord :=
  rs.filter (fun r => r.date.year == year)

/-- Art. 9b: the number reported for a year never exceeds the inspections performed. -/
theorem yearlyReport_le (year : Nat) (rs : List InspectionRecord) :
    (yearlyReport year rs).length ≤ rs.length :=
  List.length_filter_le _ _

/-! ## Art. 11(3): derogations -/

/-- Art. 11(3): the register situation of a Member State. -/
structure RegisterSituation where
  /-- Art. 11(3)(a) and (b): ships flying its flag within the scope of the Directive. -/
  shipsInScope : Bool
  /-- Art. 11(3)(b): register closed for such ships. -/
  registerClosed : Bool
  deriving Repr

/-- Art. 11(3): the derogation available. -/
inductive Derogation where
  /-- No derogation. -/
  | none
  /-- Art. 11(3)(a): from Art. 6 only. -/
  | article6
  /-- Art. 11(3)(b): from the whole Directive. -/
  | wholeDirective
  deriving DecidableEq, Repr

/-- Art. 11(3): the widest derogation available (Assumption 6). -/
def availableDerogation (r : RegisterSituation) : Derogation :=
  if r.shipsInScope then .none else if r.registerClosed then .wholeDirective else .article6

/-- Art. 11(3): a Member State with ships in scope has no derogation. -/
theorem no_derogation_with_ships (r : RegisterSituation) (h : r.shipsInScope = true) :
    availableDerogation r = .none := by
  simp [availableDerogation, h]

/-- Art. 11(3)(b): only a closed register opens the derogation from the whole Directive. -/
theorem whole_requires_closed (r : RegisterSituation)
    (h : availableDerogation r = .wholeDirective) : r.registerClosed = true := by
  unfold availableDerogation at h
  by_cases h1 : r.shipsInScope <;> by_cases h2 : r.registerClosed <;> simp_all

/-- Art. 11(3), third subparagraph: a derogating Member State may flag a ship in scope only
    after complete transposition and implementation. -/
def mayFlagShipInScope (derogating fullyTransposed : Bool) : Bool :=
  !derogating || fullyTransposed

/-- Art. 13 of 32009L0021: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art13Addressees : List String := ["Member States"]

/-! ### Art. 10 of 32009L0021: committee procedure -/

/-- Art. 10(1) of 32009L0021: the Commission is assisted by the Committee on Safe Seas and the Prevention of Pollution from Ships (COSS) established by Regulation (EC) No 2099/2002, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art10Committee : String := "the Committee on Safe Seas and the Prevention of Pollution from Ships (COSS) established by Regulation (EC) No 2099/2002"

/-- Art. 10(2) of 32009L0021: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art10ExaminationProcedure : Bool := true

/-- Art. 10(2) of 32009L0021: no provision that a missing opinion bars adoption. -/
def art10NoOpinionBars : Bool := false

end EuLaw.Transport.FlagState
