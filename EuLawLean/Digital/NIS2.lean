import EuLawLean.Time.Reg1182_71
import EuLawLean.GDPR.Breach

/-!
# Directive (EU) 2022/2555 (NIS2): scope, essential and important entities, incident reporting,
# fines; Commission Implementing Regulation (EU) 2024/2690 (significant incidents)

Sources, retrieved from CELLAR on 10 December 2026:
* Directive (EU) 2022/2555, OJ L 333, 27.12.2022, p. 80
  (<http://publications.europa.eu/resource/celex/32022L2555>). CELLAR lists only the consolidated
  version 02022L2555-20221227 (the original text): the Directive has not been amended.
* Commission Implementing Regulation (EU) 2024/2690 of 17 October 2024, OJ L, 2024/2690,
  18.10.2024 (<http://publications.europa.eu/resource/celex/32024R2690>), Arts. 3 to 14
  (significant incidents for digital infrastructure and digital providers), unamended.
* Commission Recommendation 2003/361/EC (SME definition), Annex, Art. 2.

Pending proposals at that date, described here and not modelled:
* Proposal of 20 January 2026 for targeted amendments to NIS2 (procedure 2026/0012(COD)),
  companion to the Cybersecurity Act 2 proposal: adds a "small mid-cap" category (fewer than 750
  persons and turnover up to EUR 150 million or balance sheet up to EUR 129 million, as reported
  by commentators) that would as a rule be important rather than essential, adds European Digital
  Identity Wallet and European Business Wallet providers as essential entities, and adds
  ransomware reporting details. No agreement between Parliament and Council was found. If adopted,
  the change is a new size predicate used in `isEssential` point (a).
* Digital Omnibus proposal COM(2025) 837 of 19 November 2025 (procedure 2025/0360(COD)): a single
  entry point for incident reporting (new Art. 23a NIS2) shared with the GDPR, DORA, CER and
  eIDAS regimes; it keeps the NIS2 24-hour early warning. The Council adopted a position in
  October 2026; not adopted.

## Scope (Art. 2) and size (Recommendation 2003/361, Annex, Art. 2)

* Art. 2(1): entities of a type in Annex I or II which qualify as medium-sized enterprises or
  exceed the ceilings for medium-sized enterprises, and provide services or carry out activities
  in the Union. Art. 3(4) of the Annex to the Recommendation (public bodies) does not apply.
  A medium-sized enterprise has fewer than 250 persons and turnover not exceeding EUR 50 million
  and/or balance sheet total not exceeding EUR 43 million; a small enterprise fewer than 50
  persons and turnover and/or balance sheet not exceeding EUR 10 million. Hence (the "and/or"
  read as "or"): medium or larger iff 50 or more persons, or both turnover and balance sheet above
  EUR 10 million; above the medium ceilings (large) iff 250 or more persons, or both turnover
  above EUR 50 million and balance sheet above EUR 43 million. The brief's figures are confirmed.
* Art. 2(2), regardless of size: (a) providers of public electronic communications networks or
  publicly available electronic communications services, trust service providers, TLD name
  registries and DNS service providers; (b) to (e) entities identified by a Member State (sole
  provider, impact on public safety, security or health, systemic risk, national or regional
  importance); (f) public administration entities of central government, and at regional level
  following a risk-based assessment.
* Art. 2(3): critical entities under Directive (EU) 2022/2557; Art. 2(4): domain name
  registration service providers (in scope, but neither essential nor important: Art. 3(3) lists
  them separately; mainly Art. 28 applies to them).
* Art. 2(7): public administration entities active in national security, public security,
  defence or law enforcement are excluded; Art. 2(9): not if they act as trust service provider.
* Art. 2(10): entities exempted from DORA under its Art. 2(4) are excluded.

## Essential and important entities (Art. 3)

* Art. 3(1): essential are (a) Annex I entities exceeding the medium-sized ceilings; (b) qualified
  trust service providers, TLD name registries and DNS service providers, regardless of size;
  (c) public electronic communications providers qualifying as medium-sized; (d) central
  government public administration entities; (e) entities identified by a Member State as
  essential under Art. 2(2)(b) to (e); (f) critical entities under Directive 2022/2557; (g) if
  the Member State so provides, former operators of essential services.
* Art. 3(2): every other Annex I or II entity in scope is important.
  The brief said that "large entities in Annex I are essential": correct, but Art. 3(1) also makes
  essential the entities in points (b) to (g), whatever their size or annex.

## Incident reporting (Art. 23)

* Art. 23(3): a significant incident has caused or can cause severe operational disruption or
  financial loss for the entity, or considerable material or non-material damage to others.
* Art. 23(4): (a) early warning within 24 hours of becoming aware; (b) incident notification
  within 72 hours of becoming aware; (c) intermediate report upon request of the CSIRT or
  competent authority; (d) final report not later than one month after the submission of the
  incident notification; (e) for an incident still ongoing then, a progress report at that time
  and a final report within one month of the handling of the incident. Derogation: a trust
  service provider notifies within 24 hours for significant incidents affecting its trust
  services. All confirmed against the text; the final report runs from the submission of the
  notification, not from awareness.

Counting: Regulation (EEC, Euratom) No 1182/71 as in `EuLaw.GDPR.Breach`: time is in minutes on
one clock (`EuLaw.GDPR.Breach.minuteOf`); hour periods start at the next full hour and the
deadline is the first minute after the period (`EuLaw.GDPR.Breach.hourPeriodEnd`); a submission
at minute `t` is in time iff `t < deadline`. For the one-month periods, Art. 3(1) second
subparagraph and Art. 3(2)(c) (the day of the event does not count, the period ends with the last
hour of the same date one month later, or of the last day of that month) and Art. 3(4) (a last
day that is a public holiday, Saturday or Sunday moves to the end of the next working day) apply;
holidays are a parameter.

## Fines (Art. 34)

* Art. 34(4): for infringements of Art. 21 or 23, essential entities: a maximum of at least
  EUR 10 000 000 or at least 2 % of the total worldwide annual turnover in the preceding financial
  year of the undertaking to which the entity belongs, whichever is higher.
* Art. 34(5): important entities: at least EUR 7 000 000 or 1.4 %, whichever is higher.
  Confirmed. These are minimum harmonisation floors for the national maximum, not fines.
* Art. 34(7): Member States decide whether fines apply to public administration entities.

## Implementing Regulation 2024/2690

* Art. 3(1)(a): direct financial loss exceeding EUR 500 000 or 5 % of the entity's total annual
  turnover of the preceding financial year, whichever is lower; (b) exfiltration of trade
  secrets; (c) death; (d) considerable damage to health; (e) successful, suspectedly malicious
  and unauthorised access capable of causing severe operational disruption; (f) recurring
  incidents (Art. 4: at least twice within 6 months, same apparent root cause, collectively
  meeting point (a)); (g) the entity-specific criteria of Arts. 5 to 14.
* Art. 3(2): scheduled interruptions and planned maintenance consequences are not significant.
* Arts. 7, 9, 10 (cloud computing, content delivery network, managed (security) service
  providers): complete unavailability for more than 30 minutes; limited availability for more than
  5 % of Union users or more than 1 million of them, whichever is smaller, for more than one hour;
  data compromised by a suspectedly malicious action; data compromised for more than 5 % or
  1 million users, whichever is smaller.
* Art. 14 (trust service providers): complete unavailability for more than 20 minutes;
  unavailability for more than one hour per calendar week; limited availability for more than 1 %
  or 200 000 users or relying parties, whichever is smaller; compromised restricted physical
  access; data compromised for more than 0.1 % or 100 users or relying parties, whichever is
  smaller.
"More than the smaller of x and y" is "more than x or more than y"; percentages are compared
exactly by cross-multiplication (no rounding).

Assumptions:
* Size figures are the aggregated figures of the Recommendation (linked and partner enterprises,
  Art. 6 of its Annex) and the two-period rule of its Art. 4 is already applied: inputs.
* A public administration entity at regional level not retained by the risk-based assessment of
  Art. 2(2)(f)(ii) is still subject to the general size rule of Art. 2(1) (literal reading).
* "Qualify as medium-sized" in Art. 3(1)(c) is read as "medium-sized or larger" (larger ones are
  essential under point (a) anyway, so the result is the same).
* Regulation 1182/71 applies to the Directive's periods; in practice the national transposing
  law governs.

Not modelled: Art. 2(5) (Member State option for local public administration and education
institutions), Art. 2(8) exemptions, Art. 4 sector-specific acts (see `EuLaw.Digital.DORA` for
the financial sector), Art. 21 measures, Art. 26 jurisdiction, Art. 32(7) factors, Art. 35
interplay with the GDPR, Arts. 5, 6, 8 and 11 to 13 of Implementing Regulation 2024/2690.
-/

namespace EuLaw.Digital.NIS2

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.GDPR.Breach (hourPeriodEnd)

/-! ## Size (Recommendation 2003/361, Annex, Art. 2) -/

/-- Headcount (annual work units), annual turnover and balance sheet total, in euros. -/
structure Size where
  staff : Nat
  turnover : Nat
  balanceSheet : Nat
  deriving DecidableEq, Repr

/-- Art. 2(1) NIS2: qualifies as medium-sized or exceeds the medium-sized ceilings, i.e. is not a
    micro or small enterprise (50 persons; EUR 10 million turnover and balance sheet). -/
def Size.mediumOrLarger (s : Size) : Bool :=
  s.staff ≥ 50 || (s.turnover > 10000000 && s.balanceSheet > 10000000)

/-- Art. 3(1)(a) NIS2: exceeds the ceilings for medium-sized enterprises (250 persons; EUR 50
    million turnover and EUR 43 million balance sheet). -/
def Size.large (s : Size) : Bool :=
  s.staff ≥ 250 || (s.turnover > 50000000 && s.balanceSheet > 43000000)

/-- Componentwise order: `s'` is at least as big as `s` on every figure. -/
def Size.le (s s' : Size) : Prop :=
  s.staff ≤ s'.staff ∧ s.turnover ≤ s'.turnover ∧ s.balanceSheet ≤ s'.balanceSheet

/-! ## Sectors (Annexes I and II) -/

/-- Annex I, sectors of high criticality. -/
inductive SectorI where
  | energy | transport | banking | financialMarketInfrastructures | health | drinkingWater
  | wasteWater | digitalInfrastructure | ictServiceManagement | publicAdministration | space
  deriving DecidableEq, Repr

/-- Annex II, other critical sectors. -/
inductive SectorII where
  | postalAndCourier | wasteManagement | chemicals | food | manufacturing | digitalProviders
  | research
  deriving DecidableEq, Repr

/-- Type of entity. The constructors other than `annexI`, `annexII`, `domainRegistration` and
    `other` are Annex I types with special rules in Arts. 2 and 3. -/
inductive EntityType where
  /-- Any other entity of a type in Annex I, in the given sector. -/
  | annexI (s : SectorI)
  /-- An entity of a type in Annex II, in the given sector. -/
  | annexII (s : SectorII)
  /-- Annex I point 8: provider of public electronic communications networks or publicly
      available electronic communications services (Art. 2(2)(a)(i), Art. 3(1)(c)). -/
  | publicECommsProvider
  /-- Annex I point 8: trust service provider, qualified or not (Art. 2(2)(a)(ii), 3(1)(b)). -/
  | trustServiceProvider (qualified : Bool)
  /-- Annex I point 8: TLD name registry (Art. 2(2)(a)(iii), 3(1)(b)). -/
  | tldRegistry
  /-- Annex I point 8: DNS service provider, excluding root name servers. -/
  | dnsServiceProvider
  /-- Annex I point 10: public administration entity of central government (Art. 2(2)(f)(i)). -/
  | centralGovernment
  /-- Annex I point 10: public administration entity at regional level; `riskBased` if retained
      by the risk-based assessment of Art. 2(2)(f)(ii). -/
  | regionalGovernment (riskBased : Bool)
  /-- Art. 2(4): entity providing domain name registration services. -/
  | domainRegistration
  /-- Not of a type in Annex I or II. -/
  | other
  deriving DecidableEq, Repr

/-- The type is listed in Annex I. -/
def EntityType.inAnnexI : EntityType → Bool
  | .annexI _ | .publicECommsProvider | .trustServiceProvider _ | .tldRegistry
  | .dnsServiceProvider | .centralGovernment | .regionalGovernment _ => true
  | _ => false

/-- The type is listed in Annex II. -/
def EntityType.inAnnexII : EntityType → Bool
  | .annexII _ => true
  | _ => false

/-- The type is listed in Annex I or II. -/
def EntityType.inAnnex (t : EntityType) : Bool := t.inAnnexI || t.inAnnexII

/-- Art. 2(2)(a) and (f): types in scope regardless of size. -/
def EntityType.sizeIndependent : EntityType → Bool
  | .publicECommsProvider | .trustServiceProvider _ | .tldRegistry | .dnsServiceProvider
  | .centralGovernment | .regionalGovernment true => true
  | _ => false

/-- Public administration entity (Annex I point 10). -/
def EntityType.publicAdministration : EntityType → Bool
  | .centralGovernment | .regionalGovernment _ | .annexI .publicAdministration => true
  | _ => false

/-! ## The entity -/

/-- The classes of Art. 3. -/
inductive EntityClass where
  | essential
  | important
  /-- Art. 2(4), 3(3): domain name registration service provider, neither essential nor
      important. -/
  | domainRegistrationOnly
  | outOfScope
  deriving DecidableEq, Repr

/-- Facts about an entity. -/
structure Entity where
  type : EntityType
  size : Size
  /-- Provides its services or carries out its activities within the Union (Art. 2(1)). -/
  inUnion : Bool := true
  /-- Art. 2(2)(b) to (e): identified by a Member State, as essential or as important. -/
  memberStateIdentified : Option EntityClass := none
  /-- Art. 2(3), 3(1)(f): critical entity under Directive (EU) 2022/2557. -/
  criticalEntity : Bool := false
  /-- Art. 3(1)(g): former operator of essential services, where the Member State so provides. -/
  formerOES : Bool := false
  /-- Art. 2(7): public administration entity active in national security, public security,
      defence or law enforcement. -/
  securityActivities : Bool := false
  /-- Art. 2(10): exempted from Regulation (EU) 2022/2554 under its Art. 2(4). -/
  doraExempted : Bool := false
  deriving Repr

/-- Art. 2(7), (9), (10): excluded from the Directive. -/
def Entity.excluded (e : Entity) : Bool :=
  (e.type.publicAdministration && e.securityActivities
    && !(match e.type with | .trustServiceProvider _ => true | _ => false))
  || e.doraExempted

/-- Art. 2(1) to (3): an essential or important entity candidate (Annex I or II, in the Union,
    not excluded, and medium-sized or larger unless size does not matter). -/
def Entity.inScope (e : Entity) : Bool :=
  e.type.inAnnex && e.inUnion && !e.excluded &&
    (e.size.mediumOrLarger || e.type.sizeIndependent || e.memberStateIdentified.isSome
      || e.criticalEntity)

/-- Art. 3(1)(a) to (g): grounds for being essential (scope checked separately). -/
def Entity.essentialGround (e : Entity) : Bool :=
  (e.type.inAnnexI && e.size.large)
  || (match e.type with
      | .trustServiceProvider true | .tldRegistry | .dnsServiceProvider => true
      | _ => false)
  || (e.type == .publicECommsProvider && e.size.mediumOrLarger)
  || e.type == .centralGovernment
  || e.memberStateIdentified == some .essential
  || e.criticalEntity
  || e.formerOES

/-- Art. 3: classification. -/
def classify (e : Entity) : EntityClass :=
  if e.type == .domainRegistration && e.inUnion then .domainRegistrationOnly
  else if !e.inScope then .outOfScope
  else if e.essentialGround then .essential
  else .important

/-- Rank: out of scope 0, domain registration only 1, important 2, essential 3. -/
def EntityClass.rank : EntityClass → Nat
  | .outOfScope => 0
  | .domainRegistrationOnly => 1
  | .important => 2
  | .essential => 3

/-! ## Incident reporting (Art. 23(4)) -/

/-- First minute after the period of `months` months from an event at minute `t`
    (Regulation 1182/71 Art. 3(1), (2)(c)): the same date `months` later, or the last day of
    that month. -/
def monthLastDay (months t : Nat) : Nat := ((Date.ofDays (t / 1440)).addMonths months).toDays

/-- End (first minute after) of a period of `months` months from minute `t`, with
    Regulation 1182/71 Art. 3(4): a last day that is not a working day moves to the next working
    day. -/
def monthPeriodEnd (hol : List Date) (months t : Nat) : Nat :=
  (nextWorkingDay hol (monthLastDay months t) + 1) * 1440

/-- Facts about a significant incident. -/
structure Incident where
  /-- Minute at which the entity became aware of the significant incident. -/
  awareAt : Nat
  /-- Art. 23(4) second subparagraph: trust service provider, incident affecting its trust
      services. -/
  trustServiceIncident : Bool := false
  deriving Repr

/-- Art. 23(4)(a): early warning, within 24 hours of awareness. -/
def earlyWarningDeadline (i : Incident) : Nat := hourPeriodEnd 24 i.awareAt

/-- Art. 23(4)(b) and second subparagraph: incident notification, within 72 hours of awareness
    (24 hours for a trust service provider's trust service incident). -/
def notificationDeadline (i : Incident) : Nat :=
  hourPeriodEnd (if i.trustServiceIncident then 24 else 72) i.awareAt

/-- Art. 23(4)(d): final report, one month after the submission of the incident notification at
    minute `notifiedAt`. Art. 23(4)(e): if the incident is still ongoing then, this is the time of
    the progress report. -/
def finalReportDeadline (hol : List Date) (notifiedAt : Nat) : Nat :=
  monthPeriodEnd hol 1 notifiedAt

/-- Art. 23(4)(e): final report for an incident ongoing at the time of the final report, one month
    after the handling of the incident (minute `handledAt`). -/
def finalReportDeadlineOngoing (hol : List Date) (handledAt : Nat) : Nat :=
  monthPeriodEnd hol 1 handledAt

/-- A report submitted at minute `t` meets deadline `d`. -/
def inTime (d t : Nat) : Bool := t < d

/-! ## Fines (Art. 34(4), (5)) -/

/-- The infringed provision. -/
inductive Infringement where
  | art21
  | art23
  /-- Any other provision: Art. 34(4), (5) set no floor (Member States lay down penalties,
      Art. 36). -/
  | other
  deriving DecidableEq, Repr

/-- Fixed part of the floor, in euros. -/
def fixedFloor : EntityClass → Nat
  | .essential => 10000000
  | .important => 7000000
  | _ => 0

/-- Turnover part of the floor, in per mille (2 % = 20, 1.4 % = 14). -/
def perMilleFloor : EntityClass → Nat
  | .essential => 20
  | .important => 14
  | _ => 0

/-- Art. 34(4), (5): the lowest maximum fine a Member State may provide, in euros, for an entity
    of class `c` whose undertaking had worldwide annual turnover `turnover` in the preceding
    financial year (percentage rounded down). `none` where no floor is set. -/
def maxFineFloor (c : EntityClass) (inf : Infringement) (turnover : Nat) : Option Nat :=
  match c, inf with
  | .essential, .art21 | .essential, .art23 | .important, .art21 | .important, .art23 =>
      some (max (fixedFloor c) (turnover * perMilleFloor c / 1000))
  | _, _ => none

/-- A national maximum `nationalMax` complies with Art. 34(4), (5). -/
def nationalMaxCompliant (c : EntityClass) (inf : Infringement) (turnover nationalMax : Nat) :
    Bool :=
  match maxFineFloor c inf turnover with
  | some f => f ≤ nationalMax
  | none => true

/-! ## Significant incidents (Implementing Regulation 2024/2690) -/

/-- Relevant entities with specific criteria modelled here. -/
inductive RelevantType where
  /-- Arts. 7, 9, 10: cloud computing, content delivery network, managed service and managed
      security service providers (identical criteria). -/
  | cloudLike
  /-- Art. 14: trust service providers. -/
  | trustService
  /-- Other relevant entities: only the general criteria of Art. 3(1)(a) to (f) are modelled. -/
  | otherRelevant
  deriving DecidableEq, Repr

/-- Facts about an incident at a relevant entity. Durations in minutes. -/
structure IncidentFacts where
  /-- Art. 3(2): scheduled interruption or planned consequence of scheduled maintenance. -/
  scheduled : Bool := false
  /-- Direct financial loss caused or capable of being caused, in euros. -/
  financialLoss : Nat := 0
  /-- Total annual turnover of the preceding financial year, in euros. -/
  turnover : Nat
  tradeSecretExfiltration : Bool := false
  death : Bool := false
  healthDamage : Bool := false
  /-- Art. 3(1)(e): successful, suspectedly malicious and unauthorised access capable of causing
      severe operational disruption. -/
  maliciousAccess : Bool := false
  /-- Art. 4: recurring incidents meeting its conditions together. -/
  recurring : Bool := false
  /-- Users (or users and relying parties) in the Union. -/
  unionUsers : Nat := 0
  completeUnavailability : Nat := 0
  /-- Users affected by limited availability, and for how long. -/
  limitedUsers : Nat := 0
  limitedDuration : Nat := 0
  /-- Art. 14(b): unavailability within the calendar week, minutes. -/
  weeklyUnavailability : Nat := 0
  /-- Data compromised by a suspectedly malicious action. -/
  dataMalicious : Bool := false
  /-- Users whose data integrity, confidentiality or authenticity was compromised. -/
  dataUsers : Nat := 0
  /-- Art. 14(d): restricted physical access compromised. -/
  physicalAccess : Bool := false
  deriving Repr

/-- `x` is more than `perMille / 1000` of `total` or more than `abs`, i.e. more than the smaller
    of the two (compared exactly). -/
def moreThanSmaller (x total perMille abs : Nat) : Bool := x * 1000 > total * perMille || x > abs

/-- Art. 3(1)(a): direct financial loss above EUR 500 000 or 5 % of turnover, whichever is
    lower. -/
def lossThreshold (f : IncidentFacts) : Bool := moreThanSmaller f.financialLoss f.turnover 50 500000

/-- Art. 3(1)(a) to (f). -/
def generalCriteria (f : IncidentFacts) : Bool :=
  lossThreshold f || f.tradeSecretExfiltration || f.death || f.healthDamage || f.maliciousAccess
  || f.recurring

/-- Arts. 7, 9, 10 and 14 (Art. 3(1)(g)). -/
def specificCriteria : RelevantType → IncidentFacts → Bool
  | .cloudLike, f =>
      f.completeUnavailability > 30
      || (moreThanSmaller f.limitedUsers f.unionUsers 50 1000000 && f.limitedDuration > 60)
      || f.dataMalicious
      || moreThanSmaller f.dataUsers f.unionUsers 50 1000000
  | .trustService, f =>
      f.completeUnavailability > 20
      || f.weeklyUnavailability > 60
      || moreThanSmaller f.limitedUsers f.unionUsers 10 200000
      || f.physicalAccess
      || moreThanSmaller f.dataUsers f.unionUsers 1 100
  | .otherRelevant, _ => false

/-- Art. 3: the incident is significant. -/
def significant (t : RelevantType) (f : IncidentFacts) : Bool :=
  !f.scheduled && (generalCriteria f || specificCriteria t f)

/-! ## Theorems -/

/-- Recommendation 2003/361: an enterprise above the medium-sized ceilings is at least
    medium-sized. -/
theorem large_mediumOrLarger (s : Size) (h : s.large = true) : s.mediumOrLarger = true := by
  simp [Size.large, Size.mediumOrLarger] at *; omega

/-- Size predicates grow with the enterprise. -/
theorem mediumOrLarger_mono {s s' : Size} (h : s.le s') (hs : s.mediumOrLarger = true) :
    s'.mediumOrLarger = true := by
  obtain ⟨h1, h2, h3⟩ := h
  simp [Size.mediumOrLarger] at *; omega

theorem large_mono {s s' : Size} (h : s.le s') (hs : s.large = true) : s'.large = true := by
  obtain ⟨h1, h2, h3⟩ := h
  simp [Size.large] at *; omega

/-- Exclusivity: every entity has exactly one class, and an entity of a type in Annex I or II
    that is in scope is either essential or important, never both. -/
theorem inScope_essential_or_important (e : Entity) (h : e.inScope = true) :
    (classify e = .essential ∧ e.essentialGround = true) ∨
    (classify e = .important ∧ e.essentialGround = false) := by
  have hd : e.type ≠ .domainRegistration := by
    intro ht; simp [Entity.inScope, ht, EntityType.inAnnex, EntityType.inAnnexI,
      EntityType.inAnnexII] at h
  unfold classify
  cases hg : e.essentialGround <;> simp [hd, h]

/-- Essential and important are disjoint. -/
theorem essential_ne_important (e : Entity) :
    ¬ (classify e = .essential ∧ classify e = .important) := by
  intro ⟨h1, h2⟩; rw [h1] at h2; cases h2

/-- Art. 3(1)(a): a large Annex I entity in scope is essential. -/
theorem large_annexI_essential (e : Entity) (hs : e.inScope = true)
    (ha : e.type.inAnnexI = true) (hl : e.size.large = true) : classify e = .essential := by
  have := inScope_essential_or_important e hs
  rcases this with ⟨h, _⟩ | ⟨_, h⟩
  · exact h
  · simp [Entity.essentialGround, ha, hl] at h

/-- Art. 3(2): an Annex II entity not identified as essential by a Member State, not a critical
    entity and not a former operator of essential services is at most important, whatever its
    size. -/
theorem annexII_at_most_important (e : Entity) (s : SectorII) (ht : e.type = .annexII s)
    (hm : e.memberStateIdentified ≠ some .essential) (hc : e.criticalEntity = false)
    (ho : e.formerOES = false) : classify e ≠ .essential := by
  unfold classify Entity.essentialGround
  simp [ht, EntityType.inAnnexI, hc, ho, hm]
  split <;> simp

/-- Art. 2(1): a micro or small Annex entity, not size-independent, not identified and not a
    critical entity, is outside the Directive. -/
theorem small_outOfScope (e : Entity) (hs : e.size.mediumOrLarger = false)
    (ht : e.type.sizeIndependent = false) (hm : e.memberStateIdentified = none)
    (hc : e.criticalEntity = false) (hd : e.type ≠ .domainRegistration) :
    classify e = .outOfScope := by
  simp [classify, Entity.inScope, hs, ht, hm, hc, hd]

/-- Art. 3(1)(b): a qualified trust service provider, in the Union and not excluded, is essential
    whatever its size (even a micro-enterprise). -/
theorem qualifiedTSP_essential (e : Entity) (ht : e.type = .trustServiceProvider true)
    (hu : e.inUnion = true) (hx : e.doraExempted = false) : classify e = .essential := by
  simp [classify, Entity.inScope, Entity.excluded, Entity.essentialGround, ht, hu, hx,
    EntityType.inAnnex, EntityType.inAnnexI, EntityType.sizeIndependent,
    EntityType.publicAdministration]

/-- Growing never demotes: with the same facts and a bigger size, the class rank does not
    decrease. -/
theorem classify_size_mono (e : Entity) (s' : Size) (h : e.size.le s') :
    (classify e).rank ≤ (classify { e with size := s' }).rank := by
  have hm := mediumOrLarger_mono h
  have hl := large_mono h
  have hx : ({ e with size := s' } : Entity).excluded = e.excluded := rfl
  unfold classify Entity.inScope Entity.essentialGround
  simp only [hx]
  cases h1 : e.size.mediumOrLarger <;> cases h2 : e.size.large <;>
    cases h3 : s'.mediumOrLarger <;> cases h4 : s'.large <;>
    simp_all <;> (repeat' split) <;> simp_all [EntityClass.rank]

/-- Art. 23(4): the early warning is never due after the incident notification. -/
theorem earlyWarning_le_notification (i : Incident) :
    earlyWarningDeadline i ≤ notificationDeadline i := by
  unfold earlyWarningDeadline notificationDeadline hourPeriodEnd
  split <;> omega

/-- Art. 23(4) second subparagraph: for a trust service incident both are due at the same time;
    otherwise the notification comes 48 hours later. -/
theorem notification_tsp (i : Incident) (h : i.trustServiceIncident = true) :
    notificationDeadline i = earlyWarningDeadline i := by
  simp [notificationDeadline, earlyWarningDeadline, h]

theorem notification_gap (i : Incident) (h : i.trustServiceIncident = false) :
    notificationDeadline i = earlyWarningDeadline i + 48 * 60 := by
  simp [notificationDeadline, earlyWarningDeadline, h, hourPeriodEnd]; omega

/-- The early warning period is at least 24 and at most 25 hours of clock time (1182/71
    Art. 3(1): the hour of awareness does not count). -/
theorem earlyWarning_bounds (i : Incident) :
    i.awareAt + 24 * 60 < earlyWarningDeadline i ∧
    earlyWarningDeadline i ≤ i.awareAt + 25 * 60 := by
  unfold earlyWarningDeadline hourPeriodEnd; omega

/-- The last day of a month period is not before the day of the event. -/
theorem day_le_monthLastDay (months t : Nat) : t / 1440 ≤ monthLastDay months t := by
  have := Date.toDays_le_addMonths (Date.ofDays_valid (t / 1440)) months
  simpa [monthLastDay] using this

/-- A month period ends after the event. -/
theorem lt_monthPeriodEnd (hol : List Date) (months t : Nat) : t < monthPeriodEnd hol months t := by
  have h1 := day_le_monthLastDay months t
  have h2 := le_nextWorkingDay hol (monthLastDay months t)
  unfold monthPeriodEnd; omega

/-- A month period ending later when started later. -/
theorem monthPeriodEnd_mono (hol : List Date) (months : Nat) {t₁ t₂ : Nat} (h : t₁ ≤ t₂) :
    monthPeriodEnd hol months t₁ ≤ monthPeriodEnd hol months t₂ := by
  have hd : Date.ofDays (t₁ / 1440) ≤ Date.ofDays (t₂ / 1440) := by
    show (Date.ofDays _).toDays ≤ (Date.ofDays _).toDays
    simp only [Date.toDays_ofDays]; exact Nat.div_le_div_right h
  have := Date.addMonths_mono (Date.ofDays_valid _) (Date.ofDays_valid _) hd months
  have := nextWorkingDay_mono hol this
  unfold monthPeriodEnd monthLastDay; omega

/-- Art. 23(4)(d): the final report is due after the notification it follows, and a later
    notification never brings the final report forward. -/
theorem finalReport_after (hol : List Date) (n : Nat) : n < finalReportDeadline hol n :=
  lt_monthPeriodEnd hol 1 n

theorem finalReport_mono (hol : List Date) {n₁ n₂ : Nat} (h : n₁ ≤ n₂) :
    finalReportDeadline hol n₁ ≤ finalReportDeadline hol n₂ :=
  monthPeriodEnd_mono hol 1 h

/-- Art. 34(4), (5): the floors apply only to infringements of Arts. 21 and 23 by essential or
    important entities. -/
theorem floor_only_21_23 (c : EntityClass) (turnover : Nat) :
    maxFineFloor c .other turnover = none := by cases c <;> rfl

/-- The floor for essential entities is never below that for important entities. -/
theorem essential_floor_ge_important (inf : Infringement) (hi : inf ≠ .other) (turnover : Nat) :
    ∃ a b, maxFineFloor .important inf turnover = some a ∧
      maxFineFloor .essential inf turnover = some b ∧ a ≤ b := by
  cases inf <;> simp [maxFineFloor, fixedFloor, perMilleFloor] at * <;> omega

/-- For both classes, the turnover-based amount is above the fixed one exactly when turnover
    exceeds EUR 500 million (2 % of 500 million is 10 million, 1.4 % is 7 million). -/
theorem turnover_dominates_essential (turnover : Nat) :
    turnover * 20 / 1000 > 10000000 ↔ turnover > 500000000 + 49 := by omega

theorem turnover_dominates_important (turnover : Nat) :
    turnover * 14 / 1000 > 7000000 ↔ turnover > 500000000 + 71 := by omega

/-- The floor grows with turnover. -/
theorem floor_mono (c : EntityClass) (inf : Infringement) {t₁ t₂ : Nat} (h : t₁ ≤ t₂) :
    ∀ a b, maxFineFloor c inf t₁ = some a → maxFineFloor c inf t₂ = some b → a ≤ b := by
  intro a b ha hb
  have hm : t₁ * perMilleFloor c / 1000 ≤ t₂ * perMilleFloor c / 1000 :=
    Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
  cases c <;> cases inf <;> simp [maxFineFloor] at ha hb <;> subst ha hb <;> omega

/-- Implementing Regulation 2024/2690 Art. 3(2): a scheduled interruption is never
    significant. -/
theorem scheduled_not_significant (t : RelevantType) (f : IncidentFacts) (h : f.scheduled = true) :
    significant t f = false := by simp [significant, h]

/-- Art. 3(1)(a): a direct loss above EUR 500 000 is significant whatever the turnover. -/
theorem loss_above_500k (t : RelevantType) (f : IncidentFacts) (hs : f.scheduled = false)
    (h : f.financialLoss > 500000) : significant t f = true := by
  simp [significant, generalCriteria, lossThreshold, moreThanSmaller, hs, h]

/-- A larger loss never makes an incident less significant. -/
theorem significant_loss_mono (t : RelevantType) (f : IncidentFacts) (x : Nat)
    (hx : f.financialLoss ≤ x) (h : significant t f = true) :
    significant t { f with financialLoss := x } = true := by
  simp only [significant, generalCriteria, lossThreshold, moreThanSmaller, Bool.and_eq_true,
    Bool.or_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at *
  obtain ⟨hs, h⟩ := h
  refine ⟨hs, ?_⟩
  rcases h with h | h
  · left
    rcases h with ((((h | h) | h) | h) | h) | h
    · left; left; left; left; left
      rcases h with h | h
      · left; exact Nat.lt_of_lt_of_le h (Nat.mul_le_mul_right _ hx)
      · right; omega
    all_goals simp_all
  · right; cases t <;> exact h

/-! ### Art. 44 of 32022L2555: repeal -/

/-- Art. 44 of 32022L2555: Directive (EU) 2016/1148 is repealed with effect from 18 October 2024. -/
def art44Repealed : String := "Directive (EU) 2016/1148"

/-- Art. 44 of 32022L2555: the repeal takes effect on 18 October 2024. -/
def art44RepealEffective : EuLaw.Time.Date := ⟨2024, 10, 18⟩

/-- Art. 44 of 32022L2555: references to the repealed act are read as references to this act, in
    accordance with the correlation table in Annex III. -/
def art44CorrelationAnnex : String := "Annex III"

end EuLaw.Digital.NIS2
