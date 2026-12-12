import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.Population2026
import EuLawLean.Institutions.AccessToDocuments

/-!
# Directive (EU) 2022/2557: resilience of critical entities (CER Directive)

Source: OJ L 333, 27.12.2022, p. 164, ELI <https://eur-lex.europa.eu/eli/dir/2022/2557/oj>, text
retrieved from CELLAR on 11 December 2026. The Directive has never been amended: the only
consolidated version known to CELLAR is 02022L2557-20221227 (the original text).

## Status (11 December 2026)

* Supplemented by Commission Delegated Regulation (EU) 2023/2450 (non-exhaustive list of
  essential services, Art. 5(1)); Commission guidelines C/2025/4990 (Arts. 5(5), 6(6), 7(3)) and
  C/2026/3712 (Art. 13(5)). These inform the inputs of the model; they add no computable rule.
* Pending, not modelled: COM(2025) 502 (2025/0131(COD), "Omnibus IV", small mid-caps) would
  replace Art. 4(2)(h) to add small mid-cap enterprises to the strategy's description of
  facilitating measures; provisional agreement of 3 June 2026, Parliament first-reading position
  of 24 November 2026, Council adoption and publication outstanding on 11 December 2026.
  COM(2025) 837 (2025/0360(COD), "Digital Omnibus") would route CER incident notifications under
  Art. 15 through a single reporting point; still under negotiation.
* Art. 27: Directive 2008/114/EC is repealed with effect from 18 October 2024.

## Modelled

* Annex: the 11 sectors; Art. 8 exclusion of banking (3), financial market infrastructure (4)
  and digital infrastructure (8) from Art. 11 and Chapters III, IV and VI.
* Art. 1(3), (6), (7): sector-specific equivalent rules, public administration in national
  security and law enforcement, optional exemptions.
* Art. 6(2): identification criteria with the Art. 7(1) significant-disruptive-effect test as
  input; Art. 6(1) deadline (17 July 2026), Art. 6(3) one-month notification and Chapter III
  from 10 months after notification, Art. 6(5) delisting.
* Art. 4 and 5: strategy and Member State risk assessment by 17 January 2026, every four years,
  communication within three months.
* Art. 12: critical entity risk assessment within nine months of notification and every four
  years; Art. 13 resilience measures (applicable with Chapter III); Art. 14(3) ECRIS replies
  within 10 working days.
* Art. 15: incident notification: initial notification within 24 hours of awareness (unless
  operationally unable), detailed report within one month thereafter, notification to the
  Commission where six or more Member States are affected.
* Art. 17: critical entities of particular European significance (six or more Member States,
  Commission notification, Chapter IV from receipt); Art. 18 advisory missions (who may trigger,
  consent, report within three months).
* Art. 9(3), 19(4), 19(7), 22, 25, 26: reporting and transposition dates.

## Assumptions

* Whether an entity provides an essential service, whether an incident would have significant
  disruptive effects (Art. 7(1) criteria (a)-(f)) and whether a disruption is significant
  (Art. 15(1)(a)-(c)) are inputs: the Directive leaves thresholds to the Member States (Art. 7(2)(c)).
* Periods "within n months of" or "n months after" an event end on the same day n months later
  (Regulation 1182/71 Art. 3(2)(c), with `Date.addMonths`); the roll-over of Art. 3(4) to the next
  working day is not applied, as the holidays are national and the Directive addresses Member States.
* Art. 15(1): "no later than 24 hours after becoming aware" is counted in hours on a timeline of
  absolute hours; "a detailed report no later than one month thereafter" runs from the day of the
  initial notification.
* Art. 17(1)(b): "to or in six or more Member States" counts distinct Member States, including
  the identifying Member State when the service is provided there.
* Art. 22: the Directive fixes no amount of penalties; only the notification date is modelled.
-/

namespace EuLaw.Security.CriticalEntities

open EuLaw.Time EuLaw.Institutions

/-! ## Sectors (Annex) -/

/-- The 11 sectors of the Annex, in its order. -/
inductive Sector where
  | energy | transport | banking | financialMarketInfrastructure | health | drinkingWater
  | wasteWater | digitalInfrastructure | publicAdministration | space | food
  deriving DecidableEq, Repr

/-- All sectors of the Annex. -/
def allSectors : List Sector :=
  [.energy, .transport, .banking, .financialMarketInfrastructure, .health, .drinkingWater,
   .wasteWater, .digitalInfrastructure, .publicAdministration, .space, .food]

/-- The number of each sector in the table of the Annex. -/
def Sector.point : Sector → Nat
  | .energy => 1 | .transport => 2 | .banking => 3 | .financialMarketInfrastructure => 4
  | .health => 5 | .drinkingWater => 6 | .wasteWater => 7 | .digitalInfrastructure => 8
  | .publicAdministration => 9 | .space => 10 | .food => 11

/-- Art. 8: sectors in points 3, 4 and 8 (covered by DORA and NIS 2 for resilience obligations). -/
def Sector.article8 (s : Sector) : Bool := s.point == 3 || s.point == 4 || s.point == 8

/-- The Annex lists 11 sectors, three of them under Art. 8. -/
theorem sectors_count : allSectors.length = 11 ∧ (allSectors.filter Sector.article8).length = 3 := by
  decide

/-! ## Identification (Arts. 1, 6, 7) -/

/-- An entity considered for identification by a Member State. -/
structure Entity where
  sector : Sector
  /-- Art. 6(2)(a): provides one or more essential services. -/
  providesEssentialService : Bool
  /-- Art. 6(2)(b): operates, and its critical infrastructure is located, in the Member State. -/
  operatesInState : Bool
  /-- Art. 6(2)(c) and 7(1): an incident would have significant disruptive effects. -/
  significantDisruptiveEffect : Bool
  /-- Art. 1(6): public administration entity active in national security, public security,
      defence or law enforcement. -/
  securityPublicAdministration : Bool := false
  /-- Art. 1(7): the Member State exempted this entity (security activities or services provided
      exclusively to entities of Art. 1(6)). -/
  exemptedArt1_7 : Bool := false
  /-- Art. 1(3): sector-specific Union rules recognised as at least equivalent. -/
  equivalentSectoralRules : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(2) (and Art. 1(6)): the entity must be identified as a critical entity. -/
def Entity.critical (e : Entity) : Bool :=
  !e.securityPublicAdministration && e.providesEssentialService && e.operatesInState &&
    e.significantDisruptiveEffect

/-- Art. 6(2): the three criteria are cumulative. -/
theorem critical_needs_all (e : Entity) (h : e.critical = true) :
    e.providesEssentialService = true ∧ e.operatesInState = true ∧
      e.significantDisruptiveEffect = true := by
  simp [Entity.critical] at h; exact ⟨h.1.1.2, h.1.2, h.2⟩

/-- Arts. 1(3), 1(7) and 8: whether Chapter III (resilience obligations) can apply to a critical
    entity at all. -/
def Entity.chapter3Eligible (e : Entity) : Bool :=
  e.critical && !e.sector.article8 && !e.exemptedArt1_7 && !e.equivalentSectoralRules

/-- Art. 8: a bank identified as critical has no Chapter III obligations under the Directive. -/
theorem bank_no_chapter3 (e : Entity) (h : e.sector = .banking) : e.chapter3Eligible = false := by
  simp [Entity.chapter3Eligible, h, Sector.article8, Sector.point]

/-- Art. 6(1): identification deadline. -/
def identificationDeadline : Date := ⟨2026, 7, 17⟩

/-- Art. 6(3) and (4): notification of the entity (and of the NIS 2 authorities) within one month
    of identification. -/
def notificationDeadline (identified : Date) : Date := identified.addMonths 1

/-- Art. 6(3), second subparagraph: Chapter III applies 10 months after notification. -/
def chapter3Start (notified : Date) : Date := notified.addMonths 10

/-- Art. 12(1): first critical entity risk assessment within nine months of notification. -/
def riskAssessmentDeadline (notified : Date) : Date := notified.addMonths 9

private theorem key_step (ia ib da db : Nat) (h : ia < ib) (ha : da ≤ 31) :
    ia / 12 * 10000 + (ia % 12 + 1) * 100 + da ≤ ib / 12 * 10000 + (ib % 12 + 1) * 100 + db := by
  omega

/-- A period of more months ends later or on the same day (as in `Health/Regime`). -/
theorem addMonths_mono {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    d.addMonths m ≤ d.addMonths n := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
  rcases Nat.lt_or_eq_of_le h with h | h
  · obtain ⟨_, _, _, _, h5⟩ := hd
    have := daysInMonth_le d.year d.month
    simp only [Date.addMonths, Date.key]
    have hi : d.year * 12 + (d.month - 1) + m < d.year * 12 + (d.month - 1) + n := by omega
    generalize d.year * 12 + (d.month - 1) + m = ia at *
    generalize d.year * 12 + (d.month - 1) + n = ib at *
    exact key_step ia ib _ _ hi (Nat.le_trans (Nat.min_le_left _ _) (by omega))
  · rw [h]; exact Nat.le_refl _

/-- Art. 12(1): the risk assessment is due before Chapter III starts to apply (nine months
    against ten), for any notification date. -/
theorem riskAssessment_before_chapter3 {n : Date} (hn : n.Valid) :
    riskAssessmentDeadline n ≤ chapter3Start n :=
  addMonths_mono hn (by decide)

/-- Review period (years) for the list of critical entities (Art. 6(5)), the strategy (Art. 4(2)),
    Member State risk assessments (Art. 5(1)) and critical entity risk assessments (Art. 12(1)). -/
def reviewYears : Nat := 4

/-- Art. 12(1): latest date of the next critical entity risk assessment after one made on `last`. -/
def nextRiskAssessment (last : Date) : Date := last.addMonths (12 * reviewYears)

/-- Art. 6(5): after delisting, Chapter III stops applying from receipt of the notification. -/
def chapter3Applies (notified : Date) (delisted : Option Date) (today : Date) : Bool :=
  decide ((chapter3Start notified).toDays ≤ today.toDays) &&
    match delisted with
    | some d => today.toDays < d.toDays
    | none => true

/-! ## National framework (Arts. 4, 5, 9) -/

/-- Art. 4(1): strategy deadline; Art. 5(1): Member State risk assessment deadline. -/
def strategyDeadline : Date := ⟨2026, 1, 17⟩

/-- Art. 5(1): the Member State risk assessment is due on the same day. -/
def memberStateRiskAssessmentDeadline : Date := ⟨2026, 1, 17⟩

/-- Art. 4(3) and 5(4): communication to the Commission within three months. -/
def communicationDeadline (adopted : Date) : Date := adopted.addMonths 3

/-- Art. 9(3): first summary report of the single points of contact; then every two years. -/
def summaryReport (k : Nat) : Date := ⟨2028 + 2 * k, 7, 17⟩

/-- Identification comes after the risk assessment it relies on (Art. 6(2)). -/
theorem riskAssessment_before_identification :
    memberStateRiskAssessmentDeadline.toDays < identificationDeadline.toDays := by decide

/-! ## Background checks (Art. 14(3)) -/

/-- Art. 14(3): ECRIS central authorities reply within 10 working days of receipt. -/
def ecrisReplyDeadline (hol : List Date) (received : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol received.toDays 10

/-! ## Incident notification (Art. 15) -/

/-- A point in time: a day number and an hour of that day (0 to 23). -/
structure Instant where
  day : Nat
  hour : Nat
  deriving DecidableEq, Repr

/-- Absolute hour count. -/
def Instant.hours (t : Instant) : Nat := 24 * t.day + t.hour

/-- An instant on a calendar date. -/
def Instant.at (d : Date) (h : Nat) : Instant := ⟨d.toDays, h⟩

/-- Art. 15(1): initial notification within 24 hours. -/
def initialNotificationHours : Nat := 24

/-- Facts of an incident and its notification. -/
structure Incident where
  /-- The incident significantly disrupts or may significantly disrupt essential services
      (Art. 15(1)(a)-(c) parameters assessed). -/
  significant : Bool
  /-- When the critical entity became aware of it. -/
  aware : Instant
  /-- When the initial notification was made, if any. -/
  initial : Option Instant
  /-- The entity was operationally unable to notify within 24 hours. -/
  operationallyUnable : Bool := false
  /-- A detailed report is relevant (Art. 15(1): "where relevant"). -/
  reportRelevant : Bool := true
  /-- Day of the detailed report, if any. -/
  report : Option Date := none
  /-- Member States to or in which continuity of essential services is or may be significantly
      affected. -/
  affectedStates : List MemberState := []
  deriving Repr

/-- Art. 15(1): the initial notification is on time. -/
def Incident.initialOnTime (i : Incident) : Bool :=
  !i.significant || i.operationallyUnable ||
    match i.initial with
    | some t => t.hours ≤ i.aware.hours + initialNotificationHours
    | none => false

/-- Art. 15(1): the detailed report is on time (one month after the initial notification). -/
def Incident.reportOnTime (i : Incident) : Bool :=
  !i.significant || !i.reportRelevant ||
    match i.initial, i.report with
    | some t, some r => r.toDays ≤ ((Date.ofDays t.day).addMonths 1).toDays
    | _, _ => false

/-- Number of distinct Member States in a list. -/
def distinctCount (l : List MemberState) : Nat := l.eraseDups.length

/-- Art. 15(1), last subparagraph, and Art. 17(1)(b): the threshold of six Member States. -/
def sixStates : Nat := 6

/-- Art. 15(1), last subparagraph: the competent authorities must notify the Commission. -/
def Incident.commissionNotified (i : Incident) : Bool :=
  i.significant && sixStates ≤ distinctCount i.affectedStates

/-- Art. 15(1): notifying at hour 24 after awareness is on time, at hour 25 too late. -/
theorem initial_boundary (a : Instant) :
    ({ significant := true, aware := a, initial := some ⟨a.day + 1, a.hour⟩ } : Incident).initialOnTime
      = true ∧
    ({ significant := true, aware := a, initial := some ⟨a.day + 1, a.hour + 1⟩ } : Incident).initialOnTime
      = false := by
  constructor
  · simp only [Incident.initialOnTime, Instant.hours, initialNotificationHours]
    exact decide_eq_true (by omega)
  · simp only [Incident.initialOnTime, Instant.hours, initialNotificationHours]
    exact decide_eq_false (by omega)

/-- Art. 15(1): operational inability excuses a late initial notification. -/
theorem unable_excused (i : Incident) (h : i.operationallyUnable = true) : i.initialOnTime = true := by
  simp [Incident.initialOnTime, h]

/-! ## Critical entities of particular European significance (Arts. 17 and 18) -/

/-- Art. 17(1): status of a critical entity. -/
structure EuropeanCandidate where
  /-- Art. 17(1)(a): identified under Art. 6(1). -/
  identified : Bool
  /-- Art. 17(1)(b): Member States to or in which it provides the same or similar essential services. -/
  servedStates : List MemberState
  /-- Art. 17(1)(c) and (3): day of receipt of the Commission's notification, if any. -/
  commissionNotification : Option Date
  deriving Repr

/-- Art. 17(2): the entity must inform its competent authority. -/
def EuropeanCandidate.mustInform (c : EuropeanCandidate) : Bool :=
  c.identified && sixStates ≤ distinctCount c.servedStates

/-- Art. 17(1) and (4): Chapter IV applies on `today`. -/
def EuropeanCandidate.chapter4Applies (c : EuropeanCandidate) (today : Date) : Bool :=
  c.mustInform &&
    match c.commissionNotification with
    | some d => d.toDays ≤ today.toDays
    | none => false

/-- Art. 17(1)(c): without the Commission's notification, no Chapter IV obligations, however many
    Member States are served. -/
theorem no_notification_no_chapter4 (c : EuropeanCandidate) (h : c.commissionNotification = none)
    (t : Date) : c.chapter4Applies t = false := by
  simp [EuropeanCandidate.chapter4Applies, h]

/-- Who asks for an advisory mission (Art. 18(1)-(2)). -/
inductive MissionTrigger where
  /-- Art. 18(1): the Member State that identified the entity. -/
  | identifyingState
  /-- Art. 18(2): the Commission on its own initiative. -/
  | commission
  /-- Art. 18(2): one or more Member States served. -/
  | servedState
  deriving DecidableEq, Repr

/-- Art. 18(1)-(2): the Commission must organise the mission. -/
def missionRequired (t : MissionTrigger) (identifyingStateAgrees : Bool) : Bool :=
  match t with
  | .identifyingState => true
  | _ => identifyingStateAgrees

/-- Art. 18(2): the identifying Member State holds a veto over missions it did not request. -/
theorem mission_veto (t : MissionTrigger) (h : t ≠ .identifyingState) :
    missionRequired t false = false := by
  cases t <;> simp_all [missionRequired]

/-- Art. 18(4): report within three months of the conclusion of the mission. -/
def missionReportDeadline (concluded : Date) : Date := concluded.addMonths 3

/-! ## Transposition and reporting dates (Arts. 19, 22, 25, 26, 27) -/

/-- Art. 26(1): transposition deadline; Art. 22: notification of penalty rules. -/
def transpositionDeadline : Date := ⟨2024, 10, 17⟩

/-- Art. 26(1): national measures apply from this date; Art. 27: Directive 2008/114/EC repealed. -/
def applicationDate : Date := ⟨2024, 10, 18⟩

/-- Art. 19(4): first work programme of the Critical Entities Resilience Group, then every two years. -/
def workProgramme (k : Nat) : Date := ⟨2025 + 2 * k, 1, 17⟩

/-- Art. 19(7): summary report of the Commission to the Group. -/
def groupSummaryReport : Date := ⟨2027, 1, 17⟩

/-- Art. 25: Commission report on transposition. -/
def transpositionReport : Date := ⟨2027, 7, 17⟩

/-- Art. 25: first review report. -/
def firstReview : Date := ⟨2029, 6, 17⟩

/-- The timeline of the Directive is in order. -/
theorem timeline_ordered :
    transpositionDeadline.toDays < applicationDate.toDays ∧
    applicationDate.toDays < strategyDeadline.toDays ∧
    strategyDeadline.toDays < identificationDeadline.toDays ∧
    identificationDeadline.toDays < transpositionReport.toDays ∧
    transpositionReport.toDays < (summaryReport 0).toDays ∧
    (summaryReport 0).toDays < firstReview.toDays := by decide

/-! ### Art. 28 of 32022L2557: entry into force -/

/-- Art. 28 of 32022L2557: publication in the Official Journal on 27 December 2022. -/
def art28Publication : EuLaw.Time.Date := ⟨2022, 12, 27⟩

/-- Art. 28 of 32022L2557: entry into force on the twentieth day following its publication, that is 16 January 2023. -/
def art28EntryIntoForce : EuLaw.Time.Date := ⟨2023, 1, 16⟩

/-- Art. 29 of 32022L2557: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art29Addressees : List String := ["Member States"]

end EuLaw.Security.CriticalEntities
