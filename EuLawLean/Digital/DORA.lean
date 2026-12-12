import EuLawLean.Digital.NIS2

/-!
# Regulation (EU) 2022/2554 (DORA): major ICT-related incidents, classification and reporting
# time limits (Delegated Regulations (EU) 2024/1772 and 2025/301)

Sources, retrieved from CELLAR on 10 December 2026:
* Regulation (EU) 2022/2554, OJ L 333, 27.12.2022, p. 1
  (<http://publications.europa.eu/resource/celex/32022R2554>), Arts. 18 to 20. CELLAR lists only
  the consolidated version 02022R2554-20221227 (the original text): not amended.
* Commission Delegated Regulation (EU) 2024/1772 of 13 March 2024 (RTS on classification and
  materiality thresholds), OJ L, 2024/1772, 25.6.2024
  (<http://publications.europa.eu/resource/celex/32024R1772>), Arts. 1 to 10.
* Commission Delegated Regulation (EU) 2025/301 of 23 October 2024 (RTS on content and time
  limits of reports), OJ L, 2025/301, 20.2.2025
  (<http://publications.europa.eu/resource/celex/32025R0301>), Art. 5.
  Templates: Commission Implementing Regulation (EU) 2025/302 (not modelled).

Pending, not modelled: the Digital Omnibus proposal COM(2025) 837 (procedure 2025/0360(COD))
would route DORA major incident reports and voluntary cyber threat notifications through the
single entry point of new Art. 23a NIS2; commentators report that the DORA time limits stay as
they are. Not adopted at 10 December 2026 (Council position October 2026).

Interplay with NIS2: DORA Art. 1(2) makes DORA a sector-specific act under Art. 4 NIS2 for
financial entities that are essential or important under NIS2, so they report under DORA, not
under Art. 23 NIS2. Their NIS2 class still matters for the weekend derogation below.

## Classification (Delegated Regulation 2024/1772)

* Art. 8(1): an incident is major if it affected critical services (Art. 6: (a) ICT services or
  systems supporting critical or important functions, (b) financial services requiring
  authorisation, registration or supervision, or (c) a successful, malicious and unauthorised
  access to the entity's systems) and either (a) the threshold of Art. 9(5)(b) is met, or (b) two
  or more of the other materiality thresholds of Art. 9(1) to (6) are met.
* Art. 8(2): recurring incidents, individually not major, are one major incident if they occurred
  at least twice within 6 months, have the same apparent root cause and collectively meet
  Art. 8(1); assessed monthly; not for microenterprises and Art. 16(1) entities.
* Art. 9(1) clients, counterparts and transactions: affected clients more than 10 % of the clients
  using the service, or more than 100 000; affected financial counterparts more than 30 %;
  affected transactions more than 10 % of the daily average number, or amount more than 10 % of
  the daily average value; relevant clients or counterparts (Art. 1(3)) affected.
* Art. 9(2) reputational impact: media, repetitive complaints, regulatory requirements likely
  missed, likely loss of clients or counterparts with material impact (Art. 2(1)).
* Art. 9(3): duration longer than 24 hours, or service downtime longer than 2 hours for ICT
  services supporting critical or important functions.
* Art. 9(4): impact in two or more Member States.
* Art. 9(5): (a) data losses with adverse impact on business objectives or regulatory compliance;
  (b) any successful, malicious and unauthorised access not covered by (a) which may result in
  data losses.
* Art. 9(6): costs and losses exceeded or likely to exceed EUR 100 000.
* Art. 10: a cyber threat is significant if it could affect critical or important functions (or
  other entities, providers, clients or counterparts), has a high probability of materialisation,
  and could meet the criticality criterion, Art. 9(1) or Art. 9(4).
The brief's "10 % or 100 000 clients" is confirmed; both are strict ("higher than").

## Time limits (Delegated Regulation 2025/301, Art. 5)

* Art. 5(1)(a): initial notification as early as possible, within 4 hours from the classification
  as major and no later than 24 hours from becoming aware of the incident.
* Art. 5(2): if the incident is classified as major only after the 24 hours, within 4 hours of
  the classification.
* Art. 5(1)(b): intermediate report within 72 hours from the submission of the initial
  notification, even if the status has not changed; updated intermediate reports without undue
  delay and when regular activities are recovered (not modelled: no fixed time).
* Art. 5(1)(c): final report no later than one month after the intermediate report or the latest
  updated intermediate report.
* Art. 5(3): an entity that cannot meet a time limit informs the authority by that time limit,
  with reasons (not modelled).
* Art. 5(4): if a time limit falls on a weekend day or a bank holiday in the Member State of the
  entity, the report may be submitted by noon of the next working day.
* Art. 5(5): Art. 5(4) does not apply to the initial notification and intermediate report of
  credit institutions, central counterparties, operators of trading venues and entities that are
  essential or important under Art. 3 NIS2. Art. 5(6): competent authorities may also disapply
  it to other significant or systemic entities, for incidents reported after notification of
  the decision.
The brief's description is confirmed; it omitted Art. 5(5) and (6) (the derogation never
applies to initial and intermediate reports of those entities, but it always applies to the
final report).

Counting: as in `EuLaw.Digital.NIS2`, minutes on one clock and Regulation 1182/71 for the hours
(it applies directly: 2025/301 is a Commission act): `hourPeriodEnd` gives the first minute
after the period, the hour of the event not counted. The month runs under Art. 3(1) second
subparagraph and Art. 3(2)(c) of 1182/71 to the end of the same date one month later (or the last
day of that month); Art. 3(4) of 1182/71 is displaced by the specific rule of Art. 5(4) of
2025/301. A time limit "falls on" the day of its last minute; "by noon" means before 12:00.

Assumptions:
* Art. 9(4): "two or more Member States" counts every Member State with an impact, the home
  Member State included (the input is that count).
* The classification facts (critical functions, relevance of clients, adverse impact of data
  losses, estimates of Art. 9(1) last subparagraph) are inputs; daily averages are given.
* Time zone: the clock is the local time of the Member State of the entity.

Not modelled: Art. 19(3) client information, voluntary threat notifications (content of
Art. 6 of 2025/301), Art. 50 penalties (set by Member States, no amounts in DORA), Art. 35(8)
periodic penalty payments for critical ICT third-party providers, payment-related incidents
under PSD2.
-/

namespace EuLaw.Digital.DORA

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.GDPR.Breach (hourPeriodEnd)
open EuLaw.Digital.NIS2 (EntityClass monthLastDay day_le_monthLastDay)

/-! ## Classification (Delegated Regulation 2024/1772) -/

/-- Facts about an ICT-related incident. Durations in minutes, amounts in euros. -/
structure Incident where
  /-- Art. 6(a): affects ICT services or systems supporting critical or important functions. -/
  criticalFunctions : Bool := false
  /-- Art. 6(b): affects financial services requiring authorisation, registration or
      supervision. -/
  supervisedServices : Bool := false
  /-- Art. 6(c): successful, malicious and unauthorised access to the entity's systems. -/
  maliciousAccess : Bool := false
  /-- Art. 9(5)(b): that access may result in data losses. -/
  mayLoseData : Bool := false
  clientsAffected : Nat := 0
  /-- All clients using the affected service. -/
  clientsTotal : Nat := 0
  counterpartsAffected : Nat := 0
  counterpartsTotal : Nat := 0
  transactionsAffected : Nat := 0
  transactionsDailyAverage : Nat := 0
  amountAffected : Nat := 0
  amountDailyAverage : Nat := 0
  /-- Art. 9(1)(f): relevant clients or counterparts (Art. 1(3)) affected. -/
  relevantAffected : Bool := false
  /-- Art. 2(1)(a) to (d): media, complaints, regulatory requirements, loss of clients. -/
  reputational : Bool := false
  duration : Nat := 0
  downtime : Nat := 0
  /-- Number of Member States where the incident has an impact (Art. 4). -/
  memberStates : Nat := 1
  /-- Art. 9(5)(a): data losses with adverse impact on business objectives or compliance. -/
  adverseDataLoss : Bool := false
  /-- Art. 7: costs and losses, incurred or likely. -/
  costs : Nat := 0
  deriving Repr

/-- Art. 6: critical services affected. -/
def Incident.critical (i : Incident) : Bool :=
  i.criticalFunctions || i.supervisedServices || i.maliciousAccess

/-- Art. 9(1). Percentages compared exactly (cross-multiplication). -/
def Incident.clientsThreshold (i : Incident) : Bool :=
  i.clientsAffected * 10 > i.clientsTotal || i.clientsAffected > 100000
  || i.counterpartsAffected * 10 > i.counterpartsTotal * 3
  || i.transactionsAffected * 10 > i.transactionsDailyAverage
  || i.amountAffected * 10 > i.amountDailyAverage
  || i.relevantAffected

/-- Art. 9(3): more than 24 hours, or downtime more than 2 hours of a service supporting critical
    or important functions. -/
def Incident.durationThreshold (i : Incident) : Bool :=
  i.duration > 24 * 60 || (i.criticalFunctions && i.downtime > 2 * 60)

/-- Art. 9(4). -/
def Incident.geographyThreshold (i : Incident) : Bool := i.memberStates ≥ 2

/-- Art. 9(5)(b). -/
def Incident.accessThreshold (i : Incident) : Bool := i.maliciousAccess && i.mayLoseData

/-- Art. 9(5): (a) or (b). -/
def Incident.dataThreshold (i : Incident) : Bool := i.adverseDataLoss || i.accessThreshold

/-- Art. 9(6). -/
def Incident.economicThreshold (i : Incident) : Bool := i.costs > 100000

/-- Number of the six materiality thresholds of Art. 9(1) to (6) that are met. -/
def Incident.thresholdsMet (i : Incident) : Nat :=
  [i.clientsThreshold, i.reputational, i.durationThreshold, i.geographyThreshold,
    i.dataThreshold, i.economicThreshold].countP id

/-- Art. 8(1): a major incident. -/
def Incident.major (i : Incident) : Bool :=
  i.critical && (i.accessThreshold || i.thresholdsMet ≥ 2)

/-- Art. 8(2): recurring incidents. -/
structure Recurring where
  /-- Occurrences within 6 months. -/
  occurrences : Nat
  sameRootCause : Bool
  /-- Taken together they meet Art. 8(1). -/
  collectivelyMajor : Bool
  /-- Microenterprise or entity under Art. 16(1) DORA. -/
  exempt : Bool := false
  deriving Repr

/-- Art. 8(2): the recurring incidents count as one major incident. -/
def Recurring.major (r : Recurring) : Bool :=
  !r.exempt && r.occurrences ≥ 2 && r.sameRootCause && r.collectivelyMajor

/-- Art. 10: facts about a cyber threat. -/
structure CyberThreat where
  /-- (a): could affect critical or important functions, or other entities, providers, clients or
      counterparts. -/
  couldAffect : Bool
  /-- (b): high probability of materialisation. -/
  highProbability : Bool
  /-- (c): if materialised, could meet the criticality criterion, Art. 9(1) or Art. 9(4) (or,
      where the entity so concludes, the other thresholds). -/
  couldMeetCriteria : Bool
  deriving Repr

/-- Art. 10: significant cyber threat (all conditions). -/
def CyberThreat.significant (c : CyberThreat) : Bool :=
  c.couldAffect && c.highProbability && c.couldMeetCriteria

/-! ## Reporting time limits (Delegated Regulation 2025/301, Art. 5) -/

/-- Kind of financial entity, as relevant for Art. 5(5). -/
inductive Kind where
  | creditInstitution
  | centralCounterparty
  | tradingVenue
  | other
  deriving DecidableEq, Repr

/-- The reporting financial entity. -/
structure Entity where
  kind : Kind
  /-- Class under Art. 3 NIS2 (national transposition). -/
  nis2 : EntityClass := .outOfScope
  /-- Art. 5(6): competent authority decision disapplying Art. 5(4), notified before the
      incident was reported. -/
  authorityDecision : Bool := false
  deriving Repr

/-- The three reports of Art. 19(4) DORA. -/
inductive Report where
  | initial
  | intermediate
  | final
  deriving DecidableEq, Repr

/-- Art. 5(5), (6): entities for which Art. 5(4) does not apply to initial and intermediate
    reports. -/
def Entity.noWeekendRelief (e : Entity) : Bool :=
  e.kind != .other || e.nis2 == .essential || e.nis2 == .important || e.authorityDecision

/-- Art. 5(4) to (6): the weekend and bank holiday derogation is available. -/
def derogationAvailable (e : Entity) (r : Report) : Bool := r == .final || !e.noWeekendRelief

/-- Art. 5(1)(a), (2): first minute after the time limit for the initial notification, from
    awareness at `awareAt` and classification as major at `classifiedAt`. -/
def initialBase (awareAt classifiedAt : Nat) : Nat :=
  if classifiedAt < hourPeriodEnd 24 awareAt then
    min (hourPeriodEnd 4 classifiedAt) (hourPeriodEnd 24 awareAt)
  else hourPeriodEnd 4 classifiedAt

/-- Art. 5(1)(b): 72 hours from the submission of the initial notification. -/
def intermediateBase (initialAt : Nat) : Nat := hourPeriodEnd 72 initialAt

/-- Art. 5(1)(c): one month after the latest (updated) intermediate report, to the end of the
    last day. -/
def finalBase (latestIntermediateAt : Nat) : Nat := (monthLastDay 1 latestIntermediateAt + 1) * 1440

/-- The day on which a time limit ending before minute `d` falls (the day of its last minute). -/
def limitDay (d : Nat) : Nat := (d - 1) / 1440

/-- Art. 5(4): if available and the time limit falls on a weekend day or bank holiday, it moves to
    noon of the next working day. -/
def withDerogation (hol : List Date) (available : Bool) (d : Nat) : Nat :=
  if available && !isWorkingDay hol (limitDay d) then
    nextWorkingDay hol (limitDay d + 1) * 1440 + 12 * 60
  else d

/-- The effective time limit (first minute after it) for report `r` with base time limit `d`. -/
def deadline (hol : List Date) (e : Entity) (r : Report) (d : Nat) : Nat :=
  withDerogation hol (derogationAvailable e r) d

/-- Effective time limits of the three reports. -/
def initialDeadline (hol : List Date) (e : Entity) (awareAt classifiedAt : Nat) : Nat :=
  deadline hol e .initial (initialBase awareAt classifiedAt)

def intermediateDeadline (hol : List Date) (e : Entity) (initialAt : Nat) : Nat :=
  deadline hol e .intermediate (intermediateBase initialAt)

def finalDeadline (hol : List Date) (e : Entity) (latestIntermediateAt : Nat) : Nat :=
  deadline hol e .final (finalBase latestIntermediateAt)

/-! ## Theorems: classification -/

/-- Art. 8(1): without critical services affected, no incident is major. -/
theorem not_critical_not_major (i : Incident) (h : i.critical = false) : i.major = false := by
  simp [Incident.major, h]

/-- Art. 8(1)(a), 9(5)(b): a successful malicious unauthorised access that may result in data
    losses is always major (Art. 6(c) makes the service critical). -/
theorem malicious_access_major (i : Incident) (h1 : i.maliciousAccess = true)
    (h2 : i.mayLoseData = true) : i.major = true := by
  simp [Incident.major, Incident.critical, Incident.accessThreshold, h1, h2]

/-- Art. 8(1)(b): otherwise two thresholds are needed; one is never enough. -/
theorem one_threshold_not_major (i : Incident) (ha : i.accessThreshold = false)
    (h : i.thresholdsMet ≤ 1) : i.major = false := by
  simp [Incident.major, ha]; omega

/-- Art. 9(1)(b): more than 100 000 affected clients meet the client threshold, whatever the
    client base. -/
theorem many_clients (i : Incident) (h : i.clientsAffected > 100000) :
    i.clientsThreshold = true := by
  simp [Incident.clientsThreshold, h]

/-- Art. 8(2): a single occurrence is never a recurring major incident, nor any recurrence at an
    exempt entity. -/
theorem recurring_needs_two (r : Recurring) (h : r.occurrences < 2) : r.major = false := by
  simp [Recurring.major]; omega

theorem recurring_exempt (r : Recurring) (h : r.exempt = true) : r.major = false := by
  simp [Recurring.major, h]

/-! ## Theorems: time limits -/

/-- The initial notification is never due more than 4 hours (in 1182/71 counting) after the
    classification. -/
theorem initialBase_le_classification (a c : Nat) : initialBase a c ≤ hourPeriodEnd 4 c := by
  unfold initialBase; split <;> omega

/-- If the incident is classified as major within the 24 hours, the initial notification is due
    within those 24 hours. -/
theorem initialBase_le_awareness (a c : Nat) (h : c < hourPeriodEnd 24 a) :
    initialBase a c ≤ hourPeriodEnd 24 a := by
  simp [initialBase, h]; omega

/-- The initial notification is always due after the classification. -/
theorem classification_lt_initialBase (a c : Nat) : c < initialBase a c := by
  unfold initialBase hourPeriodEnd; split <;> omega

/-- Monotonicity in the classification time: classifying later never brings the time limit
    forward. -/
theorem initialBase_mono (a : Nat) {c₁ c₂ : Nat} (h : c₁ ≤ c₂) :
    initialBase a c₁ ≤ initialBase a c₂ := by
  unfold initialBase hourPeriodEnd
  have : c₁ / 60 ≤ c₂ / 60 := Nat.div_le_div_right h
  split <;> split <;> omega

/-- No monotonicity in the awareness time: becoming aware later can bring the time limit forward.
    Aware at 00:00 and classified at 01:00 the next day (after the 24 hours, which end at 01:00):
    Art. 5(2) gives 4 hours, until 06:00. Aware at 01:00 instead: the classification at 01:00 is
    within the 24 hours (which end at 02:00), so the limit is 02:00. -/
theorem initialBase_not_mono_awareness :
    initialBase 60 (24 * 60 + 60) < initialBase 0 (24 * 60 + 60) := by decide

/-- Bounds: classified within the 24 hours, the initial notification is due at most 25 hours of
    clock time after awareness. -/
theorem initialBase_bound (a c : Nat) (h : c < hourPeriodEnd 24 a) :
    initialBase a c ≤ a + 25 * 60 := by
  have := initialBase_le_awareness a c h
  unfold hourPeriodEnd at this; omega

/-- Cross-check with NIS2 Art. 23(4)(a): when the incident is classified within the 24 hours, the
    DORA initial notification is due no later than a NIS2 early warning would be. -/
theorem initial_le_nis2_earlyWarning (a c : Nat) (h : c < hourPeriodEnd 24 a) :
    initialBase a c ≤ NIS2.earlyWarningDeadline { awareAt := a } :=
  initialBase_le_awareness a c h

/-- The intermediate report: at least 72 hours after the initial notification, at most 73. -/
theorem intermediateBase_bounds (t : Nat) :
    t + 72 * 60 < intermediateBase t ∧ intermediateBase t ≤ t + 73 * 60 := by
  unfold intermediateBase hourPeriodEnd; omega

theorem intermediateBase_mono {t₁ t₂ : Nat} (h : t₁ ≤ t₂) :
    intermediateBase t₁ ≤ intermediateBase t₂ := by
  have : t₁ / 60 ≤ t₂ / 60 := Nat.div_le_div_right h
  unfold intermediateBase hourPeriodEnd; omega

/-- The final report is due after the intermediate report it follows... -/
theorem lt_finalBase (t : Nat) : t < finalBase t := by
  have := day_le_monthLastDay 1 t
  unfold finalBase; omega

/-- ...and later intermediate reports never bring it forward. -/
theorem finalBase_mono {t₁ t₂ : Nat} (h : t₁ ≤ t₂) : finalBase t₁ ≤ finalBase t₂ := by
  have hd : Date.ofDays (t₁ / 1440) ≤ Date.ofDays (t₂ / 1440) := by
    show (Date.ofDays _).toDays ≤ (Date.ofDays _).toDays
    simp only [Date.toDays_ofDays]; exact Nat.div_le_div_right h
  have := Date.addMonths_mono (Date.ofDays_valid _) (Date.ofDays_valid _) hd 1
  unfold finalBase monthLastDay; exact Nat.mul_le_mul_right _ (Nat.succ_le_succ this)

/-- Art. 5(4): the derogation only ever extends a time limit. -/
theorem le_withDerogation (hol : List Date) (b : Bool) (d : Nat) : d ≤ withDerogation hol b d := by
  unfold withDerogation limitDay
  split
  · have := le_nextWorkingDay hol ((d - 1) / 1440 + 1); omega
  · exact Nat.le_refl _

/-- The effective time limit is never earlier than the base one. -/
theorem base_le_deadline (hol : List Date) (e : Entity) (r : Report) (d : Nat) :
    d ≤ deadline hol e r d := le_withDerogation hol _ d

/-- A time limit falling on a working day is unchanged. -/
theorem withDerogation_working (hol : List Date) (b : Bool) (d : Nat)
    (h : isWorkingDay hol (limitDay d) = true) : withDerogation hol b d = d := by
  simp [withDerogation, h]

/-- Art. 5(5): no weekend relief for the initial notification and intermediate report of credit
    institutions, central counterparties, trading venues and NIS2 essential or important
    entities. -/
theorem no_relief_initial (hol : List Date) (e : Entity) (h : e.noWeekendRelief = true) (d : Nat) :
    deadline hol e .initial d = d ∧ deadline hol e .intermediate d = d := by
  simp [deadline, withDerogation, derogationAvailable, h]

/-- Art. 5(4), (5): the final report always benefits from the derogation. -/
theorem final_relief (hol : List Date) (e : Entity) (d : Nat) :
    deadline hol e .final d = withDerogation hol true d := rfl

/-- The derogation makes effective time limits non-monotone: a base time limit on Saturday
    6 December 2025 at 10:00 becomes Monday 8 December at 12:00, later than a base time limit on
    that Monday at 08:00. -/
theorem withDerogation_not_mono :
    let sat := EuLaw.GDPR.Breach.minuteOf ⟨2025, 12, 6⟩ 10 0
    let mon := EuLaw.GDPR.Breach.minuteOf ⟨2025, 12, 8⟩ 8 0
    sat < mon ∧ withDerogation [] true mon < withDerogation [] true sat := by decide

/-! ### Art. 64 of 32022R2554: entry into force -/

/-- Art. 64 of 32022R2554: publication in the Official Journal on 27 December 2022. -/
def art64Publication : EuLaw.Time.Date := ⟨2022, 12, 27⟩

/-- Art. 64 of 32022R2554: entry into force on the twentieth day following its publication, that is 16 January 2023. -/
def art64EntryIntoForce : EuLaw.Time.Date := ⟨2023, 1, 16⟩

/-- Art. 64 of 32022R2554: it applies from 17 January 2025. -/
def art64Application : EuLaw.Time.Date := ⟨2025, 1, 17⟩

end EuLaw.Digital.DORA
