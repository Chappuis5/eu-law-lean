import EuLawLean.Time.Reg1182_71
import EuLawLean.GDPR.Breach

/-!
# Directive 2002/58/EC (ePrivacy Directive)

Directive 2002/58/EC of the European Parliament and of the Council of 12 July 2002 concerning the
processing of personal data and the protection of privacy in the electronic communications
sector, OJ L 201, 31.7.2002, p. 37, ELI <http://data.europa.eu/eli/dir/2002/58/oj>, in the
consolidated version 02002L0058-20091219 read on CELLAR (the latest one). It is amended by:

* Directive 2006/24/EC (data retention), which inserted Art. 15(1a). The Court of Justice declared
  Directive 2006/24/EC invalid in Joined Cases C-293/12 and C-594/12 Digital Rights Ireland
  (judgment of 8 April 2014, read on CELLAR), so Art. 15(1a), which refers to the data "required
  by Directive 2006/24/EC", no longer has an object. It is cited here and not modelled.
* Directive 2009/136/EC, which rewrote Arts. 1(1), 2(c), 3, 4(3) to (5), 5(3), 6(3) and 13,
  deleted Art. 2(e) and inserted Arts. 2(i), 4(1a), 14a, 15(1b) and 15a. Art. 15a(1) sets
  25 May 2011 for notifying the national rules on penalties.

Temporary derogation, not modelled: Regulation (EU) 2021/1232, Art. 3(1), disapplied Arts. 5(1)
and 6(1) of this Directive for providers of number-independent interpersonal communications
services that detect, report and remove online child sexual abuse material. By its Art. 10 as
amended by Regulation (EU) 2024/1307 (consolidated version 02021R1232-20240515, read on CELLAR)
it applied "until 3 April 2026". CELLAR now lists it as no longer in force, so the rules below
apply without that derogation.

Breach notification details come from Commission Regulation (EU) No 611/2013 (CELEX 32013R0611,
read on CELLAR), adopted under Art. 4(5): Art. 2(2), notification to the competent national
authority no later than 24 hours after detection, where feasible; Art. 2(3), a second
notification at the latest within three days following an initial one; Art. 4, the
technological protection exemption. The 24 hours are counted like the 72 hours of the GDPR in
`EuLaw.GDPR.Breach` (`hourPeriodEnd`). Regulation 1182/71 applies directly here because
611/2013 is a Commission act (Art. 1 of 1182/71). The three days use `Reg1182_71.periodEnd`.

## What is modelled

* Arts. 1(3) and 3: scope (`Processing.inScope`).
* Art. 4: minimum security measures (4(1a)), information on a particular network risk (4(2)),
  personal data breach notification to the authority and to subscribers (4(3)), the inventory
  (4(4)), with the deadlines of Regulation 611/2013.
* Art. 5: confidentiality (5(1)), business recording (5(2)), the terminal equipment rule (5(3))
  with the consent criteria of Case C-673/17 Planet49 (judgment of 1 October 2019, read on
  CELLAR): a pre-checked checkbox is no consent (ruling 1); the rule applies whether or not the
  information is personal data (ruling 2); the information includes the duration of the cookies
  and whether third parties may access them (ruling 3).
* Art. 6: traffic data (erase or anonymise, billing until the end of the challenge period,
  marketing and value added services with prior, withdrawable consent).
* Art. 7(1): non-itemised bills; Art. 8: calling and connected line identification, with
  Art. 8(5) on calls to and from third countries; Art. 10: overrides for malicious call tracing
  and emergency services; Art. 11: automatic call forwarding.
* Art. 9: location data other than traffic data.
* Art. 12: directories, with Art. 16 (editions and entries made before transposition).
* Art. 13: unsolicited communications (opt-in for automatic calling machines, fax and electronic
  mail; the soft opt-in for customers; the national choice for other communications; no
  concealed sender; legal persons).
* Art. 15(1): restrictions as an input, with the limits on data retention measures set by the
  operative part (ruling 1) of Joined Cases C-511/18, C-512/18 and C-520/18 La Quadrature du Net
  (judgment of 6 October 2020, read on CELLAR), read with Articles 7, 8 and 11 and Article 52(1)
  of the Charter.
* Dates: Art. 17(1) (transposition before 31 October 2003), Art. 19 (repeal of Directive
  97/66/EC from that date), Art. 20 (entry into force on publication, 31 July 2002) and
  Art. 15a(1) (penalties notified by 25 May 2011).

## Assumptions

* Arts. 5(3) and 13 bind anyone who stores information on terminal equipment or sends direct
  marketing (in Planet49 the operator of a promotional lottery website), not only providers of
  electronic communications services. Their checks therefore take no `Processing`. Arts. 4, 6, 7,
  8, 9 and 12 are duties of providers and apply when `Processing.inScope` holds.
* Art. 4(3): the authority's power to require notification of subscribers (fourth subparagraph)
  overrides the technological protection exemption (third subparagraph), as in
  `EuLaw.GDPR.Breach`. The text says the power applies "without prejudice to the provider's
  obligation", so the reading is open.
* Whether a breach is "likely to adversely affect" (Art. 4(3), Regulation 611/2013 Art. 3(2)) is
  an input: the provider's assessment.
* "Without undue delay" and "where feasible" are not decidable from the facts. `authorityOnTime`
  checks only the 24 hours of Regulation 611/2013 Art. 2(2).
* Time in Art. 4 is in minutes (`minuteOf`). In Arts. 6 and 9 it is in day numbers, and a ground
  given with a "last day" covers that day.
* Art. 5(1): the consent required is that of all users concerned (both ends of the
  communication).
* Art. 6: anonymised data no longer relate to a subscriber or user, so they may be kept. Art. 6(5)
  (persons allowed to process) and Art. 6(6) (information to competent bodies settling disputes)
  are not modelled.
* Art. 13: "electronic mail" is defined broadly in Art. 2(h) (any text, voice, sound or image
  message stored in the network), so SMS falls under `Channel.email`. A later objection by a
  customer ends the soft opt-in. Under Art. 13(5), the rule for a legal person subscriber is left
  to national law (`Verdict.nationalLaw`), except Art. 13(4), which applies "in any event".
* La Quadrature du Net: "combating crime and safeguarding public security" (civil identity
  data) includes serious crime and serious threats to public security. The common condition of
  "clear and precise rules" and "effective safeguards" is one input.

Not modelled: Art. 1(1) and (2) (aims, legal persons); the definitions of Art. 2 other than
"electronic mail"; Art. 7(2) (national reconciliation of itemised billing); Art. 14 (technical
features); Art. 14a (committee); Art. 15(1b) to (3); Art. 15a(2) to (4) (enforcement powers);
Art. 18 (review); Art. 21 (addressees); the content of notifications (Art. 4(3) fifth
subparagraph, Annexes I and II of Regulation 611/2013), including the delay of the subscriber
notification with the authority's agreement (Regulation 611/2013 Art. 3(5)).
-/

namespace EuLaw.Digital.EPrivacy

open EuLaw.Time
open EuLaw.GDPR.Breach (hourPeriodEnd minuteOf)

/-! ## Dates (Arts. 15a, 17, 19, 20) -/

/-- Art. 20: entry into force on the day of publication in the Official Journal
    (OJ L 201, 31.7.2002). -/
def entryIntoForce : Date := ⟨2002, 7, 31⟩

/-- Art. 17(1): Member States bring the national provisions into force before 31 October 2003. -/
def transpositionDate : Date := ⟨2003, 10, 31⟩

/-- Art. 19: Directive 97/66/EC is repealed with effect from the date referred to in
    Art. 17(1). -/
def directive97_66Repealed (d : Date) : Bool := decide (transpositionDate ≤ d)

/-- Art. 15a(1): Member States notify their rules on penalties to the Commission by
    25 May 2011. -/
def penaltiesNotificationDate : Date := ⟨2011, 5, 25⟩

/-! ## Scope (Arts. 1(3) and 3) -/

/-- The facts that decide whether a processing falls under the Directive (Arts. 1(3) and 3). -/
structure Processing where
  /-- Art. 3: in connection with the provision of a publicly available electronic communications
      service. -/
  publiclyAvailableService : Bool
  /-- Art. 3: in a public communications network, including one supporting data collection and
      identification devices. -/
  publicNetwork : Bool
  /-- Art. 3: in the Union. -/
  inUnion : Bool
  /-- Art. 1(3): an activity outside Union law or concerning public security, defence, State
      security or the activities of the State in areas of criminal law. -/
  excludedStateActivity : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 1(3) and 3: the Directive applies. -/
def Processing.inScope (p : Processing) : Bool :=
  p.publiclyAvailableService && p.publicNetwork && p.inUnion && !p.excludedStateActivity

/-! ## Security and personal data breaches (Art. 4) -/

/-- Art. 4(1a): the three minimum security measures. -/
structure SecurityMeasures where
  /-- Art. 4(1a), first indent: access only by authorised personnel for legally authorised
      purposes. -/
  authorisedAccessOnly : Bool
  /-- Art. 4(1a), second indent: protection against destruction, loss, alteration and unlawful
      storage, processing, access or disclosure. -/
  protectsData : Bool
  /-- Art. 4(1a), third indent: a security policy for the processing of personal data. -/
  securityPolicy : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1a): the measures of Art. 4(1) include at least the three listed ones. -/
def SecurityMeasures.meetsMinimum (s : SecurityMeasures) : Bool :=
  s.authorisedAccessOnly && s.protectsData && s.securityPolicy

/-- Art. 4(2): a particular risk of a breach of network security. -/
structure NetworkRisk where
  /-- There is a particular risk of a breach of the security of the network. -/
  particularRisk : Bool
  /-- The risk lies outside the scope of the measures the provider must take. -/
  outsideProviderMeasures : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2): the subscribers must be informed of the risk. -/
def NetworkRisk.informOfRisk (r : NetworkRisk) : Bool := r.particularRisk

/-- Art. 4(2): the subscribers must also be informed of possible remedies and their likely
    costs. -/
def NetworkRisk.informOfRemedies (r : NetworkRisk) : Bool :=
  r.particularRisk && r.outsideProviderMeasures

/-- A personal data breach (Art. 2(i)) at a provider of a publicly available electronic
    communications service, as Art. 4(3) needs it. -/
structure DataBreach where
  /-- Regulation 611/2013 Art. 2(2): minute of detection (sufficient awareness that a security
      incident compromised personal data). -/
  detectedAt : Nat
  /-- Art. 4(3), second subparagraph: likely to adversely affect the personal data or privacy of
      a subscriber or individual. -/
  likelyAdverse : Bool
  /-- Art. 4(3), third subparagraph: appropriate technological protection measures, rendering
      the data unintelligible, were implemented and applied to the data concerned. -/
  protectionApplied : Bool := false
  /-- Art. 4(3), third subparagraph: the provider demonstrated this to the satisfaction of the
      competent authority. -/
  demonstratedToAuthority : Bool := false
  /-- Art. 4(3), fourth subparagraph: the authority required notification of the subscribers. -/
  authorityRequires : Bool := false
  deriving DecidableEq, Repr

/-- What a provider must do after a personal data breach (Art. 4(3) and (4)). -/
structure BreachObligations where
  /-- Art. 4(3), first subparagraph: notify the competent national authority. -/
  notifyAuthority : Bool
  /-- Art. 4(3), second to fourth subparagraphs: notify the subscriber or individual. -/
  notifySubscribers : Bool
  /-- Art. 4(4), second subparagraph: record the breach in the inventory. -/
  recordInInventory : Bool
  deriving DecidableEq, Repr

/-- Art. 4(3), third subparagraph: the exemption from notifying subscribers. -/
def DataBreach.protectionExemption (b : DataBreach) : Bool :=
  b.protectionApplied && b.demonstratedToAuthority

/-- Art. 4(3) and (4): the obligations arising from a personal data breach. -/
def breachObligations (b : DataBreach) : BreachObligations where
  notifyAuthority := true
  notifySubscribers := b.authorityRequires || (b.likelyAdverse && !b.protectionExemption)
  recordInInventory := true

/-- Art. 4(3) with Regulation 611/2013 Art. 2(2): first minute after the 24 hours from
    detection (hour of detection not counted, Regulation 1182/71 Art. 3(1)). -/
def authorityDeadline (b : DataBreach) : Nat := hourPeriodEnd 24 b.detectedAt

/-- Regulation 611/2013 Art. 2(2): a notification to the authority at minute `t` is within the
    24 hours. -/
def authorityOnTime (b : DataBreach) (t : Nat) : Bool := decide (t < authorityDeadline b)

/-- Regulation 611/2013 Art. 2(3) with Regulation 1182/71 Art. 3: day number of the last day for
    the second notification, three days following an initial notification made at minute
    `initialAt`, given the public holidays `hol`. -/
def secondNotificationLastDay (hol : List Date) (initialAt : Nat) : Nat :=
  Reg1182_71.periodEnd hol (Date.ofDays (initialAt / 1440)) (.days 3)

/-- Regulation 611/2013 Art. 2(3): a second notification at minute `t` is in time. -/
def secondNotificationOnTime (hol : List Date) (initialAt t : Nat) : Bool :=
  decide (t / 1440 ≤ secondNotificationLastDay hol initialAt)

/-! ## Confidentiality of communications (Art. 5(1) and (2)) -/

/-- Listening, tapping, storage or other interception or surveillance of a communication and the
    related traffic data (Art. 5(1)). -/
structure Interception where
  /-- Art. 5(1): carried out by a user of the communication (only persons other than users are
      prohibited). -/
  byUser : Bool := false
  /-- Art. 5(1): consent of all the users concerned. -/
  allUsersConsent : Bool := false
  /-- Art. 5(1): legally authorised under a national measure of Art. 15(1). -/
  art15Authorised : Bool := false
  /-- Art. 5(1), last sentence: technical storage necessary for the conveyance of the
      communication. -/
  conveyanceStorage : Bool := false
  /-- Art. 5(2): legally authorised recording in the course of lawful business practice to
      provide evidence of a commercial transaction or business communication. -/
  businessRecording : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(1) and (2): the interception is not prohibited. -/
def Interception.lawful (i : Interception) : Bool :=
  i.byUser || i.allUsersConsent || i.art15Authorised || i.conveyanceStorage || i.businessRecording

/-! ## Terminal equipment (Art. 5(3)) -/

/-- Art. 5(3): the purpose of storing information on, or accessing information in, the terminal
    equipment of a subscriber or user. -/
inductive TerminalPurpose where
  /-- Art. 5(3), second sentence: the sole purpose of carrying out the transmission of a
      communication over an electronic communications network. -/
  | transmission
  /-- Art. 5(3), second sentence: strictly necessary for the provider of an information society
      service to provide it; `explicitlyRequested` says whether the subscriber or user explicitly
      requested that service. -/
  | strictlyNecessary (explicitlyRequested : Bool)
  /-- Any other purpose (analytics, advertising, tracking). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5(3), second sentence: the purpose is exempt from consent. -/
def TerminalPurpose.exempt : TerminalPurpose → Bool
  | .transmission => true
  | .strictlyNecessary r => r
  | .other => false

/-- Art. 5(3) with Art. 2(f) and Case C-673/17 Planet49: how consent was collected. -/
structure ConsentRecord where
  /-- The subscriber or user expressed consent. -/
  given : Bool := false
  /-- C-673/17 Planet49, ruling 1: consent by a pre-checked checkbox that the user must
      deselect to refuse. -/
  preChecked : Bool := false
  /-- Art. 5(3): clear and comprehensive information about the purposes of the processing. -/
  informedOfPurposes : Bool := false
  /-- C-673/17 Planet49, ruling 3: information on the duration of the operation of cookies. -/
  informedOfDuration : Bool := false
  /-- C-673/17 Planet49, ruling 3: information on whether third parties may have access. -/
  informedOfThirdParties : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(3) as read in C-673/17 Planet49: the consent is valid. -/
def ConsentRecord.valid (c : ConsentRecord) : Bool :=
  c.given && !c.preChecked && c.informedOfPurposes && c.informedOfDuration &&
    c.informedOfThirdParties

/-- Art. 5(3): storing information (for example a cookie) on, or accessing information in, the
    terminal equipment of a subscriber or user. -/
structure TerminalAccess where
  /-- The purpose of the storage or access. -/
  purpose : TerminalPurpose
  /-- The consent obtained, if any. -/
  consent : ConsentRecord := {}
  /-- C-673/17 Planet49, ruling 2: whether the information is personal data (irrelevant). -/
  personalData : Bool := false
  /-- Art. 15(1): a national measure restricting Art. 5 applies. -/
  art15Measure : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(3): the storage or access is allowed. -/
def TerminalAccess.allowed (a : TerminalAccess) : Bool :=
  a.purpose.exempt || a.consent.valid || a.art15Measure

/-! ## Restrictions (Art. 15(1)) and La Quadrature du Net -/

/-- Art. 15(1): the provisions a Member State may restrict. -/
inductive Provision where
  /-- Art. 4 (security and breaches). -/
  | art4
  /-- Art. 5 (confidentiality, terminal equipment). -/
  | art5
  /-- Art. 6 (traffic data). -/
  | art6
  /-- Art. 7 (itemised billing). -/
  | art7
  /-- Art. 8(1) to (4) (line identification). -/
  | art8_1to4
  /-- Art. 9 (location data). -/
  | art9
  /-- Art. 12 (directories). -/
  | art12
  /-- Art. 13 (unsolicited communications). -/
  | art13
  deriving DecidableEq, Repr

/-- Art. 15(1): only Art. 5, Art. 6, Art. 8(1) to (4) and Art. 9 may be restricted. -/
def Provision.restrictable : Provision → Bool
  | .art5 | .art6 | .art8_1to4 | .art9 => true
  | .art4 | .art7 | .art12 | .art13 => false

/-- Art. 15(1): the objective of a restriction, as refined in C-511/18 La Quadrature du Net. -/
inductive Objective where
  /-- National security (State security). -/
  | nationalSecurity
  /-- Defence. -/
  | defence
  /-- Combating serious crime. -/
  | seriousCrime
  /-- Combating crime in general. -/
  | crime
  /-- Preventing serious threats to public security. -/
  | seriousPublicSecurityThreat
  /-- Safeguarding public security in general. -/
  | publicSecurity
  /-- Unauthorised use of the electronic communication system. -/
  | unauthorisedUse
  /-- Any other objective (not listed in Art. 15(1)). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 15(1): the objective is one of those listed. -/
def Objective.listed : Objective → Bool
  | .other => false
  | _ => true

/-- C-511/18 La Quadrature du Net, ruling 1, second and third indents: national security,
    combating serious crime or preventing serious threats to public security. -/
def Objective.serious : Objective → Bool
  | .nationalSecurity | .seriousCrime | .seriousPublicSecurityThreat => true
  | _ => false

/-- C-511/18 La Quadrature du Net, ruling 1, fourth indent: national security, combating crime
    and safeguarding public security (each including its serious form). -/
def Objective.forCivilIdentity : Objective → Bool
  | .nationalSecurity | .seriousCrime | .crime | .seriousPublicSecurityThreat
  | .publicSecurity => true
  | _ => false

/-- C-511/18 La Quadrature du Net, ruling 1, fifth indent: combating serious crime or national
    security. -/
def Objective.forExpedited : Objective → Bool
  | .nationalSecurity | .seriousCrime => true
  | _ => false

/-- C-511/18 La Quadrature du Net, ruling 1: the kind of data retention measure. -/
inductive Scheme where
  /-- General and indiscriminate retention of traffic and location data. -/
  | generalTrafficLocation
  /-- Targeted retention of traffic and location data; `objectiveCriteria` says whether it is
      limited by objective and non-discriminatory factors (categories of persons or a
      geographical criterion). -/
  | targeted (objectiveCriteria : Bool)
  /-- General and indiscriminate retention of IP addresses assigned to the source of a
      connection. -/
  | generalIPSource
  /-- General and indiscriminate retention of data on the civil identity of users. -/
  | civilIdentity
  /-- Expedited retention of traffic and location data in the possession of providers. -/
  | expedited
  deriving DecidableEq, Repr

/-- C-511/18 La Quadrature du Net, ruling 1: review of the measure. -/
inductive Review where
  /-- No independent review. -/
  | none
  /-- Review by an independent administrative body whose decision is binding. -/
  | independentBody
  /-- Review by a court. -/
  | court
  deriving DecidableEq, Repr

/-- Art. 15(1): a national legislative measure providing for the retention of data. -/
structure RetentionMeasure where
  /-- The kind of retention (C-511/18 La Quadrature du Net, ruling 1). -/
  scheme : Scheme
  /-- The objective pursued (Art. 15(1)). -/
  objective : Objective
  /-- C-511/18, ruling 1: the period is limited in time to what is strictly necessary. -/
  limitedInTime : Bool
  /-- C-511/18, ruling 1, first indent: a serious threat to national security that is shown to
      be genuine and present or foreseeable. -/
  genuineThreat : Bool := false
  /-- C-511/18, ruling 1, first and fifth indents: the review of the decision. -/
  review : Review := .none
  /-- C-511/18, ruling 1, last paragraph: clear and precise rules and effective safeguards
      against abuse. -/
  safeguards : Bool
  /-- Last day (day number) of the retention period. -/
  lastDay : Nat
  deriving DecidableEq, Repr

/-- Art. 15(1) read in C-511/18 La Quadrature du Net, ruling 1, with Articles 7, 8 and 11 and
    Article 52(1) of the Charter: the measure is not precluded. -/
def RetentionMeasure.permitted (m : RetentionMeasure) : Bool :=
  m.objective.listed && m.safeguards &&
    match m.scheme with
    | .generalTrafficLocation =>
        m.objective == .nationalSecurity && m.genuineThreat && m.review != .none &&
          m.limitedInTime
    | .targeted c => c && m.objective.serious && m.limitedInTime
    | .generalIPSource => m.objective.serious && m.limitedInTime
    | .civilIdentity => m.objective.forCivilIdentity
    | .expedited => m.objective.forExpedited && m.review == .court && m.limitedInTime

/-- Art. 15(1): a permitted retention measure covers day `t`. -/
def RetentionMeasure.coversDay (m : RetentionMeasure) (t : Nat) : Bool :=
  m.permitted && decide (t ≤ m.lastDay)

/-! ## Traffic data (Art. 6) -/

/-- Consent to the processing of traffic data (Art. 6(3) and (4)) or location data (Art. 9(1)),
    with withdrawal at any time. -/
structure Consent where
  /-- Day the consent was given. -/
  givenOn : Nat
  /-- Arts. 6(4) and 9(1): the subscriber or user was informed before consenting. -/
  informedBefore : Bool
  /-- Arts. 6(3) and 9(1): day of withdrawal, if any. -/
  withdrawnOn : Option Nat := none
  deriving DecidableEq, Repr

/-- Arts. 6(3) and 9(1): the consent is in force on day `t`. -/
def Consent.activeOn (c : Consent) (t : Nat) : Bool :=
  c.informedBefore && decide (c.givenOn ≤ t) &&
    match c.withdrawnOn with
    | none => true
    | some w => decide (t < w)

/-- Art. 6(3): consent to processing for marketing electronic communications services or for
    value added services, for the duration necessary. -/
structure MarketingUse where
  /-- The prior consent. -/
  consent : Consent
  /-- Last day (day number) of the duration necessary for the marketing or service. -/
  necessaryUntil : Nat
  deriving DecidableEq, Repr

/-- Traffic data (Art. 2(b)) relating to a subscriber or user, held by a provider (Art. 6). -/
structure TrafficData where
  /-- Art. 6(1): the data were made anonymous. -/
  anonymised : Bool := false
  /-- Art. 6(1): last day on which the data are needed for the transmission. -/
  transmissionLastDay : Nat
  /-- Art. 6(2): the data are necessary for subscriber billing or interconnection payments. -/
  billingRelevant : Bool := false
  /-- Art. 6(2): last day of the period during which the bill may lawfully be challenged or
      payment pursued. -/
  challengeLastDay : Nat := 0
  /-- Art. 6(3): marketing or value added service use, if consented. -/
  marketing : Option MarketingUse := none
  /-- Art. 15(1): national retention measure, if any. -/
  retention : Option RetentionMeasure := none
  deriving DecidableEq, Repr

/-- Art. 6(2): the billing ground covers day `t`. -/
def TrafficData.billingGround (d : TrafficData) (t : Nat) : Bool :=
  d.billingRelevant && decide (t ≤ d.challengeLastDay)

/-- Art. 6(3): the consent ground covers day `t`. -/
def TrafficData.consentGround (d : TrafficData) (t : Nat) : Bool :=
  match d.marketing with
  | none => false
  | some u => u.consent.activeOn t && decide (t ≤ u.necessaryUntil)

/-- Art. 6(1) with Art. 15(1): the retention ground covers day `t`. -/
def TrafficData.retentionGround (d : TrafficData) (t : Nat) : Bool :=
  match d.retention with
  | none => false
  | some m => m.coversDay t

/-- Art. 6(1) to (3) and Art. 15(1): the provider may keep the data in identifiable form on
    day `t`. -/
def TrafficData.mayKeep (d : TrafficData) (t : Nat) : Bool :=
  d.anonymised || decide (t ≤ d.transmissionLastDay) || d.billingGround t ||
    d.consentGround t || d.retentionGround t

/-- Art. 6(1): the data must be erased or made anonymous on day `t`. -/
def TrafficData.mustEraseOrAnonymise (d : TrafficData) (t : Nat) : Bool := !d.mayKeep t

/-! ## Billing, line identification, call forwarding (Arts. 7, 8, 10, 11) -/

/-- Arts. 7(1), 8 and 11: what a provider of a voice service offers. -/
structure CallService where
  /-- Art. 7(1): the subscriber can receive non-itemised bills. -/
  nonItemisedBills : Bool
  /-- Art. 8: presentation of calling line identification is offered. -/
  clipOffered : Bool := false
  /-- Art. 8(3): the calling line identification is presented before the call is established. -/
  clipBeforeCall : Bool := false
  /-- Art. 8(4): presentation of connected line identification is offered. -/
  colpOffered : Bool := false
  /-- Art. 8(1): the calling user can prevent presentation per call, simply and free of charge. -/
  perCallBlocking : Bool := false
  /-- Art. 8(1): the calling subscriber can prevent presentation per line. -/
  perLineBlocking : Bool := false
  /-- Art. 8(2): the called subscriber can prevent presentation of incoming calls' identity. -/
  incomingSuppression : Bool := false
  /-- Art. 8(3): the called subscriber can reject calls whose identification was prevented. -/
  rejectAnonymous : Bool := false
  /-- Art. 8(4): the called subscriber can prevent presentation of the connected line. -/
  connectedSuppression : Bool := false
  /-- Art. 8(6): the public is informed of the possibilities. -/
  publicInformed : Bool := false
  /-- Art. 11: the subscriber can stop automatic call forwarding by a third party, simply and
      free of charge. -/
  stopForwarding : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1) to (4) and (6): the line identification facilities are compliant. -/
def CallService.art8Compliant (s : CallService) : Bool :=
  (!s.clipOffered ||
      (s.perCallBlocking && s.perLineBlocking && s.incomingSuppression &&
        (!s.clipBeforeCall || s.rejectAnonymous))) &&
    (!s.colpOffered || s.connectedSuppression) &&
    (!(s.clipOffered || s.colpOffered) || s.publicInformed)

/-- Arts. 7(1), 8 and 11: the call service is compliant. -/
def CallService.compliant (s : CallService) : Bool :=
  s.nonItemisedBills && s.art8Compliant && s.stopForwarding

/-- Art. 8(5): where a call starts and ends. -/
inductive CallRoute where
  /-- Within the Union. -/
  | withinUnion
  /-- From the Union to a third country. -/
  | toThirdCountry
  /-- From a third country into the Union. -/
  | fromThirdCountry
  deriving DecidableEq, Repr

/-- Art. 8(5): paragraph `n` of Art. 8 applies to the call. Paragraph 1 applies to calls to third
    countries; paragraphs 2, 3 and 4 to incoming calls from third countries. -/
def CallRoute.paragraphApplies : CallRoute → Nat → Bool
  | .withinUnion, _ => true
  | .toThirdCountry, n => n == 1
  | .fromThirdCountry, n => n == 2 || n == 3 || n == 4

/-- Art. 10: overrides of the elimination of calling line identification. -/
inductive Override where
  /-- Art. 10(a): tracing of malicious or nuisance calls, on application of a subscriber. -/
  | maliciousCallTracing
  /-- Art. 10(b): organisations dealing with emergency calls (law enforcement, ambulance, fire
      brigades). -/
  | emergencyService
  deriving DecidableEq, Repr

/-- Art. 10(b): only the emergency override also overrides the refusal of location data. -/
def Override.coversLocation : Override → Bool
  | .maliciousCallTracing => false
  | .emergencyService => true

/-- Arts. 8(1) and 10: the calling line identification is presented to the called party. -/
def cliPresented (blockedByCaller : Bool) (override : Option Override) : Bool :=
  !blockedByCaller || override.isSome

/-! ## Location data other than traffic data (Arts. 9 and 10(b)) -/

/-- Art. 9: processing of location data other than traffic data. -/
structure LocationProcessing where
  /-- Art. 9(1): the data are made anonymous. -/
  anonymised : Bool := false
  /-- Art. 9(1): the consent of the user or subscriber, if any. -/
  consent : Option Consent := none
  /-- Art. 9(1): for the provision of a value added service (Art. 2(g)). -/
  valueAddedService : Bool := false
  /-- Art. 9(1) and (3): to the extent and for the duration necessary. -/
  withinNecessary : Bool := false
  /-- Art. 9(2): the user has temporarily refused the processing for this connection or
      transmission. -/
  temporarilyRefused : Bool := false
  /-- Art. 10(b): an emergency organisation overrides the refusal. -/
  override : Option Override := none
  /-- Art. 15(1): a national measure restricting Art. 9 applies. -/
  art15Measure : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 9(1), 9(2), 10(b) and 15(1): the processing is allowed on day `t`. -/
def LocationProcessing.allowed (l : LocationProcessing) (t : Nat) : Bool :=
  l.anonymised || (l.override.map Override.coversLocation).getD false || l.art15Measure ||
    ((l.consent.map (·.activeOn t)).getD false && l.valueAddedService && l.withinNecessary &&
      !l.temporarilyRefused)

/-! ## Directories (Arts. 12 and 16) -/

/-- Art. 12: the entry of a subscriber in a public directory. -/
structure DirectoryEntry where
  /-- Art. 12(4): the subscriber is a natural person. -/
  naturalPerson : Bool
  /-- Art. 12(1): informed, free of charge and before inclusion, of the purposes of the
      directory and of search functions. -/
  informedBefore : Bool := false
  /-- Art. 12(2): given the opportunity to determine whether, and which, data are included. -/
  opportunityGiven : Bool := false
  /-- Art. 12(2) and Art. 16(2): the subscriber chose not to be included or withdrew the data. -/
  objected : Bool := false
  /-- Art. 12(2): non-inclusion, verification, correction and withdrawal are free of charge. -/
  freeOfCharge : Bool := false
  /-- Art. 12(3): the directory serves a purpose other than the search of contact details on the
      basis of a name (for example reverse search). -/
  otherPurpose : Bool := false
  /-- Art. 12(3): the additional consent for that purpose. -/
  additionalConsent : Bool := false
  /-- Art. 16(1): an edition produced or placed on the market in printed or off-line electronic
      form before the national provisions entered into force. -/
  legacyEdition : Bool := false
  /-- Art. 16(2): an entry made before the national provisions entered into force, in
      conformity with Directive 97/66/EC. -/
  preExistingEntry : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 12 and 16: the entry meets the Directive. `nationalAdditionalConsent` is the Member
    State option of Art. 12(3). For subscribers other than natural persons, Art. 12(1) and (2) do
    not apply (Art. 12(4)). -/
def DirectoryEntry.lawful (nationalAdditionalConsent : Bool) (e : DirectoryEntry) : Bool :=
  e.legacyEdition || !e.naturalPerson ||
    (if e.preExistingEntry then !e.objected
     else e.informedBefore && e.opportunityGiven && !e.objected && e.freeOfCharge &&
       (!(nationalAdditionalConsent && e.otherPurpose) || e.additionalConsent))

/-! ## Unsolicited communications (Art. 13) -/

/-- Art. 13: the means of the direct marketing communication. -/
inductive Channel where
  /-- Art. 13(1): automated calling and communication systems without human intervention. -/
  | automatedCall
  /-- Art. 13(1): facsimile machines. -/
  | fax
  /-- Art. 13(1) and Art. 2(h): electronic mail, including SMS. -/
  | email
  /-- Art. 13(3): other communications, such as calls made by a person. -/
  | personCall
  deriving DecidableEq, Repr

/-- Art. 13(3): the Member State's choice for other communications. -/
inductive NationalChoice where
  /-- Not allowed without the consent of the subscriber or user. -/
  | optIn
  /-- Not allowed in respect of subscribers or users who do not wish to receive them. -/
  | optOut
  deriving DecidableEq, Repr

/-- Art. 13(2): the customer relationship of the sender with the recipient. -/
structure CustomerRelation where
  /-- The sender obtained the electronic contact details from its customer in the context of
      the sale of a product or a service, in accordance with data protection law. -/
  obtainedInSale : Bool
  /-- The marketing is for the sender's own similar products or services. -/
  similarProducts : Bool
  /-- The customer was given the opportunity to object at the time of collection. -/
  objectionOfferedAtCollection : Bool
  /-- The customer initially refused such use. -/
  refusedAtCollection : Bool := false
  /-- The customer objected later (assumption: this ends the soft opt-in). -/
  objectedLater : Bool := false
  deriving DecidableEq, Repr

/-- A direct marketing communication (Art. 13). -/
structure Message where
  /-- The channel. -/
  channel : Channel
  /-- Art. 13(5): the recipient subscriber is a natural person. -/
  naturalPerson : Bool := true
  /-- Art. 13(1) and (3): prior consent of the subscriber or user. -/
  consent : Bool := false
  /-- Art. 13(2): the customer relationship, if any. -/
  customer : Option CustomerRelation := none
  /-- Art. 13(2): the message gives the opportunity to object, free and easily. -/
  optOutInMessage : Bool := false
  /-- Art. 13(3): the recipient has said it does not wish to receive such communications. -/
  objectedToCalls : Bool := false
  /-- Art. 13(4): the identity of the sender is disguised or concealed. -/
  senderConcealed : Bool := false
  /-- Art. 13(4): there is a valid address to which the recipient may send a request to stop. -/
  validStopAddress : Bool := true
  /-- Art. 13(4): the message contravenes Art. 6 of Directive 2000/31/EC or encourages visits to
      websites that do. -/
  contravenesECommerce : Bool := false
  deriving DecidableEq, Repr

/-- Art. 13 outcome. -/
inductive Verdict where
  /-- The communication is allowed. -/
  | allowed
  /-- The communication is prohibited. -/
  | prohibited
  /-- Art. 13(5): legal person subscriber; national law protects its legitimate interests. -/
  | nationalLaw
  deriving DecidableEq, Repr

/-- Art. 13(2): the soft opt-in for existing customers applies. -/
def softOptIn (m : Message) : Bool :=
  m.channel == .email &&
    match m.customer with
    | none => false
    | some c =>
        c.obtainedInSale && c.similarProducts && c.objectionOfferedAtCollection &&
          !c.refusedAtCollection && !c.objectedLater && m.optOutInMessage

/-- Art. 13(4): an electronic mail that conceals the sender, has no valid stop address or
    contravenes Art. 6 of Directive 2000/31/EC. -/
def art13_4Breached (m : Message) : Bool :=
  m.channel == .email && (m.senderConcealed || !m.validStopAddress || m.contravenesECommerce)

/-- Art. 13(1) to (5): the outcome for a direct marketing communication, under the national
    choice `nc` of Art. 13(3). -/
def verdict (nc : NationalChoice) (m : Message) : Verdict :=
  if art13_4Breached m then .prohibited
  else
    match m.channel with
    | .automatedCall | .fax | .email =>
        if m.consent || softOptIn m then .allowed
        else if m.naturalPerson then .prohibited
        else .nationalLaw
    | .personCall =>
        if !m.naturalPerson then (if m.consent then .allowed else .nationalLaw)
        else
          match nc with
          | .optIn => if m.consent then .allowed else .prohibited
          | .optOut => if m.objectedToCalls then .prohibited else .allowed

/-! ## Theorems -/

/-- Art. 3: no provision of a publicly available service, no application. -/
theorem not_public_out_of_scope (p : Processing) (h : p.publiclyAvailableService = false) :
    p.inScope = false := by
  simp [Processing.inScope, h]

/-- Art. 4(3), first subparagraph: every personal data breach is notified to the authority,
    whatever its effects. -/
theorem every_breach_notified (b : DataBreach) : (breachObligations b).notifyAuthority = true :=
  rfl

/-- Art. 4(4): every breach is recorded in the inventory. -/
theorem every_breach_recorded (b : DataBreach) :
    (breachObligations b).recordInInventory = true := rfl

/-- Contrast with GDPR Art. 33(1): a breach unlikely to result in a risk needs no GDPR
    notification, but an ePrivacy breach (Art. 4(3)) is notified even when it is unlikely to
    adversely affect anyone. -/
theorem stricter_than_gdpr (g : EuLaw.GDPR.Breach.Breach) (hg : g.risk = .unlikely)
    (b : DataBreach) :
    EuLaw.GDPR.Breach.notificationDue g = none ∧ (breachObligations b).notifyAuthority = true :=
  ⟨EuLaw.GDPR.Breach.unlikely_no_notification g hg, rfl⟩

/-- Art. 4(3), second subparagraph: without likely adverse effect and without a requirement of
    the authority, subscribers are not notified. -/
theorem not_adverse_no_subscriber_notice (b : DataBreach) (ha : b.likelyAdverse = false)
    (hr : b.authorityRequires = false) : (breachObligations b).notifySubscribers = false := by
  simp [breachObligations, ha, hr]

/-- Art. 4(3), third subparagraph: protection demonstrated to the authority exempts from
    notifying subscribers, unless the authority requires it. -/
theorem protection_exempts (b : DataBreach) (hp : b.protectionApplied = true)
    (hd : b.demonstratedToAuthority = true) (hr : b.authorityRequires = false) :
    (breachObligations b).notifySubscribers = false := by
  simp [breachObligations, DataBreach.protectionExemption, hp, hd, hr]

/-- Counterexample, Art. 4(3), third subparagraph: encryption alone is not enough; without
    demonstration to the authority, an adverse breach is notified to subscribers. -/
theorem encryption_alone_not_enough (b : DataBreach) (ha : b.likelyAdverse = true)
    (hd : b.demonstratedToAuthority = false) :
    (breachObligations b).notifySubscribers = true := by
  simp [breachObligations, DataBreach.protectionExemption, ha, hd]

/-- Art. 4(3), fourth subparagraph (assumption): a requirement of the authority always leads to
    notification of subscribers. -/
theorem authority_requirement_notifies (b : DataBreach) (h : b.authorityRequires = true) :
    (breachObligations b).notifySubscribers = true := by
  simp [breachObligations, h]

/-- Regulation 611/2013 Art. 2(2): the 24 hours last more than 24 hours of clock time... -/
theorem authorityDeadline_gt (b : DataBreach) : b.detectedAt + 24 * 60 < authorityDeadline b := by
  unfold authorityDeadline hourPeriodEnd; omega

/-- ...and at most 25 (Regulation 1182/71 Art. 3(1): the hour of detection does not count). -/
theorem authorityDeadline_le (b : DataBreach) : authorityDeadline b ≤ b.detectedAt + 25 * 60 := by
  unfold authorityDeadline hourPeriodEnd; omega

/-- Regulation 611/2013 Art. 2(2): notifying within 24 hours of clock time is on time. -/
theorem within_24_onTime (b : DataBreach) (t : Nat) (h : t ≤ b.detectedAt + 24 * 60) :
    authorityOnTime b t = true := by
  have := authorityDeadline_gt b
  unfold authorityOnTime
  exact decide_eq_true (by omega)

/-- Regulation 611/2013 Art. 2(2): 25 hours or more after detection is always late. -/
theorem after_25_late (b : DataBreach) (t : Nat) (h : b.detectedAt + 25 * 60 ≤ t) :
    authorityOnTime b t = false := by
  have := authorityDeadline_le b
  unfold authorityOnTime
  exact decide_eq_false (by omega)

/-- Regulation 611/2013 Art. 2(3) with Regulation 1182/71 Art. 3: the second notification may
    always be made at least three days after the day of the initial one. -/
theorem second_notification_three_days (hol : List Date) (initialAt : Nat) :
    initialAt / 1440 + 3 ≤ secondNotificationLastDay hol initialAt := by
  have h := Reg1182_71.lastDay_le_periodEnd hol (Date.ofDays (initialAt / 1440)) (.days 3)
  have hd := (Date.ofDays_spec (initialAt / 1440)).2
  simp only [Reg1182_71.Period.lastDay, hd] at h
  exact h

/-- Art. 5(3) with C-673/17 Planet49: storing a cookie for a purpose that is not exempt, without
    an Art. 15(1) measure, requires valid consent. -/
theorem no_cookie_without_consent (a : TerminalAccess) (hp : a.purpose.exempt = false)
    (h15 : a.art15Measure = false) (ha : a.allowed = true) : a.consent.valid = true := by
  simp [TerminalAccess.allowed, hp, h15] at ha
  exact ha

/-- C-673/17 Planet49, ruling 1: a pre-checked checkbox is never valid consent. -/
theorem preChecked_not_consent (c : ConsentRecord) (h : c.preChecked = true) :
    c.valid = false := by
  simp [ConsentRecord.valid, h]

/-- C-673/17 Planet49, ruling 3: consent without information on the duration of the cookies is
    not valid. -/
theorem duration_info_needed (c : ConsentRecord) (h : c.informedOfDuration = false) :
    c.valid = false := by
  simp [ConsentRecord.valid, h]

/-- C-673/17 Planet49, ruling 2: Art. 5(3) applies whether or not the information is personal
    data. -/
theorem allowed_indep_personalData (a : TerminalAccess) (x : Bool) :
    { a with personalData := x }.allowed = a.allowed := rfl

/-- Art. 5(3), second sentence: a service not explicitly requested by the user does not exempt
    from consent, even if the storage is strictly necessary for it. -/
theorem not_requested_needs_consent (a : TerminalAccess)
    (hp : a.purpose = .strictlyNecessary false) (h15 : a.art15Measure = false)
    (ha : a.allowed = true) : a.consent.valid = true :=
  no_cookie_without_consent a (by simp [hp, TerminalPurpose.exempt]) h15 ha

/-- Counterexample, Art. 5(3), second sentence: storage for the transmission of a communication
    needs no consent at all. -/
theorem transmission_needs_no_consent :
    ∃ a : TerminalAccess,
      a.allowed = true ∧ a.consent.given = false ∧ a.art15Measure = false :=
  ⟨{ purpose := .transmission }, rfl, rfl, rfl⟩

/-- Non-vacuity of `no_cookie_without_consent` (Art. 5(3)): an advertising cookie with valid
    consent is allowed. -/
theorem advertising_cookie_with_consent :
    ∃ a : TerminalAccess, a.purpose = .other ∧ a.art15Measure = false ∧ a.allowed = true :=
  ⟨{ purpose := .other,
     consent := { given := true, informedOfPurposes := true, informedOfDuration := true,
                  informedOfThirdParties := true } }, rfl, rfl, rfl⟩

/-- Art. 6(1) to (3) with Art. 15(1): identifiable traffic data kept after they are no longer
    needed for transmission and after the billing challenge period require consent under
    Art. 6(3) or a retention measure permitted under Art. 15(1). -/
theorem retention_beyond_billing (d : TrafficData) (t : Nat) (hA : d.anonymised = false)
    (hT : d.transmissionLastDay < t) (hB : d.challengeLastDay < t) (hk : d.mayKeep t = true) :
    d.consentGround t = true ∨ d.retentionGround t = true := by
  have h1 : decide (t ≤ d.transmissionLastDay) = false := decide_eq_false (by omega)
  have h2 : d.billingGround t = false := by
    have : decide (t ≤ d.challengeLastDay) = false := decide_eq_false (by omega)
    simp [TrafficData.billingGround, this]
  simp only [TrafficData.mayKeep, hA, h1, h2, Bool.false_or] at hk
  cases hc : d.consentGround t
  · simp [hc] at hk
    exact Or.inr hk
  · exact Or.inl rfl

/-- Art. 15(1): the retention ground requires a measure that La Quadrature du Net permits. -/
theorem retentionGround_permitted (d : TrafficData) (t : Nat) (h : d.retentionGround t = true) :
    ∃ m, d.retention = some m ∧ m.permitted = true := by
  unfold TrafficData.retentionGround at h
  cases hr : d.retention with
  | none => simp [hr] at h
  | some m =>
    simp only [hr, RetentionMeasure.coversDay, Bool.and_eq_true] at h
    exact ⟨m, rfl, h.1⟩

/-- Art. 6(3): after withdrawal, the consent no longer covers the processing. -/
theorem withdrawal_ends_consent (c : Consent) (w t : Nat) (hw : c.withdrawnOn = some w)
    (ht : w ≤ t) : c.activeOn t = false := by
  have : decide (t < w) = false := decide_eq_false (by omega)
  simp [Consent.activeOn, hw, this]

/-- Non-vacuity of `retention_beyond_billing` (Art. 6(3)): data kept after the billing period
    with marketing consent. -/
theorem kept_with_consent :
    ∃ d : TrafficData, ∃ t, d.anonymised = false ∧ d.transmissionLastDay < t ∧
      d.challengeLastDay < t ∧ d.mayKeep t = true :=
  ⟨{ transmissionLastDay := 1, billingRelevant := true, challengeLastDay := 60,
     marketing := some ⟨⟨0, true, none⟩, 365⟩ }, 100, rfl, by decide, by decide, rfl⟩

/-- C-511/18 La Quadrature du Net, ruling 1: general and indiscriminate retention of traffic and
    location data is precluded for any objective other than national security. -/
theorem general_retention_only_national_security (m : RetentionMeasure)
    (hs : m.scheme = .generalTrafficLocation) (ho : m.objective ≠ .nationalSecurity) :
    m.permitted = false := by
  have : (m.objective == .nationalSecurity) = false := by simp [ho]
  simp [RetentionMeasure.permitted, hs, this]

/-- C-511/18 La Quadrature du Net, ruling 1, first indent: even for national security, general
    retention needs a genuine and present or foreseeable serious threat. -/
theorem general_retention_needs_threat (m : RetentionMeasure)
    (hs : m.scheme = .generalTrafficLocation) (ht : m.genuineThreat = false) :
    m.permitted = false := by
  simp [RetentionMeasure.permitted, hs, ht]

/-- C-511/18 La Quadrature du Net, ruling 1, fourth indent: civil identity data may be retained
    to combat crime in general. -/
theorem civil_identity_for_crime :
    ∃ m : RetentionMeasure, m.scheme = .civilIdentity ∧ m.objective = .crime ∧
      m.permitted = true :=
  ⟨{ scheme := .civilIdentity, objective := .crime, limitedInTime := false, safeguards := true,
     lastDay := 0 }, rfl, rfl, rfl⟩

/-- Art. 15(1): Art. 13 cannot be restricted. -/
theorem art13_not_restrictable : Provision.restrictable .art13 = false := rfl

/-- Art. 15(1): Art. 4 cannot be restricted. -/
theorem art4_not_restrictable : Provision.restrictable .art4 = false := rfl

/-- Art. 9(2): a temporary refusal blocks the consent ground. -/
theorem refusal_blocks_consent (l : LocationProcessing) (t : Nat) (hr : l.temporarilyRefused = true)
    (ha : l.anonymised = false) (ho : l.override = none) (h15 : l.art15Measure = false) :
    l.allowed t = false := by
  simp [LocationProcessing.allowed, hr, ha, ho, h15]

/-- Art. 10(b): an emergency service overrides a refusal of location data. -/
theorem emergency_overrides_refusal (l : LocationProcessing) (t : Nat)
    (ho : l.override = some .emergencyService) : l.allowed t = true := by
  simp [LocationProcessing.allowed, ho, Override.coversLocation]

/-- Art. 13(2): the soft opt-in never applies to a person who is not a customer of the sender. -/
theorem softOptIn_requires_customer (m : Message) (h : softOptIn m = true) :
    ∃ c, m.customer = some c ∧ c.obtainedInSale = true := by
  unfold softOptIn at h
  cases hc : m.customer with
  | none => simp [hc] at h
  | some c =>
    simp only [hc, Bool.and_eq_true] at h
    exact ⟨c, rfl, h.2.1.1.1.1.1⟩

/-- Art. 13(2): the soft opt-in covers electronic mail only. -/
theorem softOptIn_email_only (m : Message) (h : m.channel ≠ .email) : softOptIn m = false := by
  have : (m.channel == .email) = false := by simp [h]
  simp [softOptIn, this]

/-- Art. 13(1) and (2): direct marketing email to a natural person who is not a customer and did
    not consent is prohibited, whatever the national choice. -/
theorem non_customer_email_prohibited (nc : NationalChoice) (m : Message)
    (hch : m.channel = .email) (hc : m.customer = none) (hk : m.consent = false)
    (hn : m.naturalPerson = true) : verdict nc m = .prohibited := by
  by_cases h4 : art13_4Breached m = true
  · simp [verdict, h4]
  · simp [verdict, h4, hch, hc, hk, hn, softOptIn]

/-- Art. 13(1): an automated call to a natural person without consent is prohibited, even to a
    customer. -/
theorem automated_call_needs_consent (nc : NationalChoice) (m : Message)
    (hch : m.channel = .automatedCall) (hk : m.consent = false) (hn : m.naturalPerson = true) :
    verdict nc m = .prohibited := by
  have hs : softOptIn m = false := softOptIn_email_only m (by simp [hch])
  have h4 : art13_4Breached m = false := by simp [art13_4Breached, hch]
  simp [verdict, h4, hch, hk, hs, hn]

/-- Art. 13(4): a concealed sender is prohibited "in any event", even with consent. -/
theorem concealed_sender_prohibited (nc : NationalChoice) (m : Message)
    (hch : m.channel = .email) (hs : m.senderConcealed = true) : verdict nc m = .prohibited := by
  have h4 : art13_4Breached m = true := by simp [art13_4Breached, hch, hs]
  simp [verdict, h4]

/-- Art. 13(2): a customer who refused at collection cannot be reached by the soft opt-in. -/
theorem refused_at_collection (m : Message) (c : CustomerRelation) (hc : m.customer = some c)
    (hr : c.refusedAtCollection = true) : softOptIn m = false := by
  simp [softOptIn, hc, hr]

/-- Non-vacuity of `softOptIn_requires_customer` (Art. 13(2)): a compliant soft opt-in email is
    allowed. -/
theorem soft_opt_in_witness (nc : NationalChoice) :
    ∃ m : Message, m.consent = false ∧ verdict nc m = .allowed :=
  ⟨{ channel := .email,
     customer := some { obtainedInSale := true, similarProducts := true,
                        objectionOfferedAtCollection := true },
     optOutInMessage := true }, rfl, by cases nc <;> rfl⟩

/-- Art. 13(3): under an opt-out system, a person call to a natural person who has not objected
    is allowed without consent. -/
theorem optOut_call_allowed (m : Message) (hch : m.channel = .personCall)
    (hn : m.naturalPerson = true) (ho : m.objectedToCalls = false) :
    verdict .optOut m = .allowed := by
  have h4 : art13_4Breached m = false := by simp [art13_4Breached, hch]
  simp [verdict, h4, hch, hn, ho]

/-- Art. 13(5): an automated call without consent to a legal person is left to national law. -/
theorem legal_person_national_law (nc : NationalChoice) (m : Message)
    (hch : m.channel = .automatedCall) (hk : m.consent = false) (hn : m.naturalPerson = false) :
    verdict nc m = .nationalLaw := by
  have hs : softOptIn m = false := softOptIn_email_only m (by simp [hch])
  have h4 : art13_4Breached m = false := by simp [art13_4Breached, hch]
  simp [verdict, h4, hch, hk, hs, hn]

/-- Art. 12(2): a natural person who objected is not in a current directory edition. -/
theorem objected_not_listed (n : Bool) (e : DirectoryEntry) (hn : e.naturalPerson = true)
    (hl : e.legacyEdition = false) (ho : e.objected = true) : e.lawful n = false := by
  simp [DirectoryEntry.lawful, hn, hl, ho]

/-- Art. 8(5): paragraph 1 does not apply to incoming calls from third countries. -/
theorem incoming_no_per_call_blocking : CallRoute.paragraphApplies .fromThirdCountry 1 = false :=
  rfl

/-- Art. 19: Directive 97/66/EC is repealed from the transposition date of Art. 17(1). -/
theorem repeal_on_transposition : directive97_66Repealed transpositionDate = true := by decide

/-- Art. 21 of 32002L0058: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art21Addressees : List String := ["Member States"]

end EuLaw.Digital.EPrivacy
