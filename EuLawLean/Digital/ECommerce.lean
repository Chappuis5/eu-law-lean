import EuLawLean.Time.Calendar
import EuLawLean.Institutions.Population2026
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Digital.DSA

/-!
# Directive 2000/31/EC on electronic commerce

Source: Directive 2000/31/EC of the European Parliament and of the Council of 8 June 2000 on
certain legal aspects of information society services, in particular electronic commerce, in the
Internal Market (Directive on electronic commerce), OJ L 178, 17.7.2000, p. 1,
ELI <http://data.europa.eu/eli/dir/2000/31/oj>. Consolidated version used: 02000L0031-20240217,
retrieved from CELLAR on 11 December 2026, together with the original text 32000L0031 (for the
deleted Arts. 12 to 15) and Regulation (EU) 2022/2065 (Digital Services Act, 32022R2065).

## Legal status at 11 December 2026

* In force. The only amending act is Regulation (EU) 2022/2065 (DSA), whose Art. 89(1) deletes
  Arts. 12 to 15 (Section 4, liability of intermediary service providers); Art. 89(2): references
  to Arts. 12 to 15 are construed as references to DSA Arts. 4, 5, 6 and 8. DSA Art. 93(2): the
  DSA applies from 17 February 2024; Art. 89 is not among the provisions applying earlier, so the
  deletion takes effect on 17 February 2024 (the date of the consolidated version).
* Art. 2(a) refers to Art. 1(2) of Directive 98/34/EC; that definition is now Art. 1(1)(b) of
  Directive (EU) 2015/1535 ("any service normally provided for remuneration, at a distance, by
  electronic means and at the individual request of a recipient of services", quoted in C-390/18,
  Airbnb Ireland). Other references are stale too: Art. 1(5)(b) (Directives 95/46/EC and
  97/66/EC), Art. 2(g) (Directives 89/48/EEC and 92/51/EEC), Art. 5(1)(g) (Sixth VAT Directive)
  and the directives listed in the Annex; they are kept as in the text. Art. 16(1)(a) still names
  "Articles 5 to 15" and Art. 21(2) "Articles 12 and 13".

## What is modelled

* Arts. 1 and 2: scope (Art. 1(5) exclusions), information society service, established service
  provider (Art. 2(c)), consumer, commercial communication (Art. 2(f)), coordinated field
  (Art. 2(h)).
* Art. 3: control by the Member State of establishment (Art. 3(1)), freedom to provide services
  (Art. 3(2)), the Annex fields (Art. 3(3)), derogations (Art. 3(4)(a) substantive conditions,
  Art. 3(4)(b) prior request and notification, the court-proceedings carve-out), urgency
  (Art. 3(5)) and the Commission's examination (Art. 3(6)).
* Art. 4: no prior authorisation; Art. 5: general information and prices; Arts. 6 and 7:
  commercial communications and unsolicited e-mail; Art. 8: regulated professions; Arts. 9 to 11:
  contracts by electronic means, pre-contractual information, order acknowledgement and input
  correction, with the exceptions between non-consumers and for individual e-mail.
* Section 4 (Arts. 12 to 15, deleted): modelled only as the historic regime applying before
  17 February 2024, side by side with DSA Arts. 4 to 8, with a date switch.
  `EuLaw.Digital.DSA` (module `EuLawLean/Digital/DSA.lean`) models DSA thresholds, exemptions,
  fees and fines but not the liability exemptions, so the DSA conditions of Arts. 4 to 7 are
  defined here once, in the same structure as the historic ones.
* Ch. III and IV: the Member States' implementation duties of Arts. 17(1), 18(1), 19 and 20 as a
  checklist; the dates of Art. 21(1), Art. 22(1) and Art. 23.

## Case law (operative parts read on CELLAR on 11 December 2026)

* Joined Cases C-509/09 and C-161/10, eDate Advertising (25 October 2011), point 2: Art. 3 does
  not require a specific conflict-of-laws rule; in the coordinated field, subject to Art. 3(4),
  the provider is not made subject to stricter requirements than those of the substantive law
  of its Member State of establishment.
* Case C-390/18, Airbnb Ireland (19 December 2019): point 1, an intermediation platform for
  short-term accommodation is an information society service; point 2, an individual may oppose
  measures restricting the freedom to provide the service from another Member State that were
  not notified under the second indent of Art. 3(4)(b).
* Case C-376/22, Google Ireland (9 November 2023): general and abstract measures aimed at a
  category of information society services described in general terms and applying without
  distinction to any provider of that category are not measures taken against a "given
  information society service" within the meaning of Art. 3(4).

## Assumptions

* Qualitative standards ("without undue delay", "expeditiously", "in the shortest possible
  time", "proportionate", "necessary", "clearly identifiable") are Boolean inputs; the Directive
  sets no period in days.
* Art. 3(4)(b) and Art. 3(5) are read as conditions of a lawful (and enforceable) derogation.
  C-390/18 settles unenforceability only for failure to notify under the second indent of
  Art. 3(4)(b); applying the same consequence to a missing Art. 3(5) notification and to the
  first indent (request to the Member State of establishment) is a reading of the text, stated
  here as an assumption.
* The court-proceedings carve-out of Art. 3(4)(b) ("without prejudice to court proceedings,
  including preliminary proceedings and acts carried out in the framework of a criminal
  investigation") dispenses with the two indents of Art. 3(4)(b) only, never with Art. 3(4)(a).
* A provider that is not established in any Member State (`establishedIn = none`) does not enjoy
  Art. 3(2), which protects services "from another Member State". Only the 27 Member States are
  modelled; whether and how the Directive extends to other States (for instance through the EEA
  Agreement) is not modelled.
* The liability regime (Arts. 12 to 15 or DSA Arts. 4 to 8) is chosen by the date of the conduct
  giving rise to the claim (`regimeAt`). DSA Arts. 89 and 93(2) give the date of application but
  do not say which date of a dispute governs; this is a reading.
* DSA Art. 6(3) removes the hosting exemption only for liability under consumer protection law;
  the kind of claim is an input (`consumerLawClaim`).
* The exceptions "except when otherwise agreed by parties who are not consumers" (Arts. 10(1),
  10(2), 11(1), 11(2)) require both that no party is a consumer and that the parties agreed
  otherwise.
* Art. 14(1)(a) and DSA Art. 6(1)(a): actual knowledge bars the exemption for every claim;
  awareness of facts or circumstances bars it only for claims for damages.

Not modelled: the content of codes of conduct (Art. 16), the content of the Art. 21(2) report,
the substance of the regulated-profession rules referred to by Art. 8(1).
-/

namespace EuLaw.Digital.ECommerce

open EuLaw.Time
open EuLaw.Institutions (MemberState)

/-! ## Scope and definitions (Arts. 1 and 2) -/

/-- Art. 1(5): fields and activities to which the Directive does not apply. -/
inductive Excluded where
  /-- Art. 1(5)(a): the field of taxation. -/
  | taxation
  /-- Art. 1(5)(b): questions covered by Directives 95/46/EC and 97/66/EC (data protection). -/
  | dataProtection
  /-- Art. 1(5)(c): agreements or practices governed by cartel law. -/
  | cartelLaw
  /-- Art. 1(5)(d), first indent: notaries or equivalent professions, to the extent of a direct
      and specific connection with the exercise of public authority. -/
  | notaryPublicAuthority
  /-- Art. 1(5)(d), second indent: representation and defence of a client before the courts. -/
  | courtRepresentation
  /-- Art. 1(5)(d), third indent: gambling with a stake of monetary value in games of chance,
      including lotteries and betting. -/
  | gambling
  deriving DecidableEq, Repr

/-- Art. 2(a), referring to Art. 1(1)(b) of Directive (EU) 2015/1535: the four elements of an
    information society service. -/
structure ServiceFacts where
  /-- Normally provided for remuneration. -/
  remuneration : Bool
  /-- At a distance: without the parties being simultaneously present. -/
  atDistance : Bool
  /-- By electronic means. -/
  electronic : Bool
  /-- At the individual request of a recipient of services. -/
  individualRequest : Bool
  deriving DecidableEq, Repr

/-- Art. 2(a): information society service (all four elements, C-390/18 point 1). -/
def ServiceFacts.isISS (s : ServiceFacts) : Bool :=
  s.remuneration && s.atDistance && s.electronic && s.individualRequest

/-- Art. 2(c): the kind of presence a provider has in a Member State. -/
inductive Presence where
  /-- No presence. -/
  | none
  /-- Only the technical means and technologies required to provide the service (servers),
      which "do not, in themselves, constitute an establishment". -/
  | technicalMeansOnly
  /-- A fixed establishment used to pursue the economic activity. -/
  | fixedEstablishment
  deriving DecidableEq, Repr

/-- Art. 2(c): facts about a provider's presence in one Member State. -/
structure EstablishmentFacts where
  /-- The provider effectively pursues an economic activity. -/
  economicActivity : Bool
  /-- What it has there. -/
  presence : Presence
  /-- The establishment is used for an indefinite period. -/
  indefinitePeriod : Bool
  deriving DecidableEq, Repr

/-- Art. 2(c): an established service provider "effectively pursues an economic activity using a
    fixed establishment for an indefinite period". -/
def EstablishmentFacts.established (e : EstablishmentFacts) : Bool :=
  e.economicActivity && e.presence == .fixedEstablishment && e.indefinitePeriod

/-- Art. 2(c), second sentence: servers alone never make an establishment. -/
theorem servers_not_establishment (e : EstablishmentFacts) (h : e.presence = .technicalMeansOnly) :
    e.established = false := by
  simp [EstablishmentFacts.established, h]

/-- Art. 2(e): a consumer is a natural person acting outside his or her trade, business or
    profession. -/
def isConsumer (naturalPerson actingForTrade : Bool) : Bool := naturalPerson && !actingForTrade

/-- Art. 2(f): facts about a communication. -/
structure CommunicationFacts where
  /-- Designed to promote, directly or indirectly, goods, services or image of a person pursuing
      a commercial, industrial or craft activity or a regulated profession. -/
  promotes : Bool
  /-- Only information allowing direct access to the activity (domain name, e-mail address). -/
  directAccessInfoOnly : Bool
  /-- Compiled in an independent manner (in particular without financial consideration). -/
  independent : Bool
  deriving DecidableEq, Repr

/-- Art. 2(f): commercial communication, with its two exclusions. -/
def CommunicationFacts.isCommercial (c : CommunicationFacts) : Bool :=
  c.promotes && !c.directAccessInfoOnly && !c.independent

/-- Art. 2(h): kinds of national requirements. -/
inductive Requirement where
  /-- Art. 2(h)(i), first indent: taking up the activity (qualifications, authorisation,
      notification). -/
  | takingUp
  /-- Art. 2(h)(i), second indent: behaviour of the provider. -/
  | behaviour
  /-- Art. 2(h)(i), second indent: quality or content of the service, including advertising and
      contracts. -/
  | qualityOrContent
  /-- Art. 2(h)(i), second indent: liability of the provider. -/
  | liability
  /-- Art. 2(h)(ii): requirements applicable to goods as such. -/
  | goodsAsSuch
  /-- Art. 2(h)(ii): requirements applicable to the delivery of goods. -/
  | deliveryOfGoods
  /-- Art. 2(h)(ii): requirements applicable to services not provided by electronic means. -/
  | offlineService
  deriving DecidableEq, Repr

/-- Art. 2(h): the requirement falls within the coordinated field. -/
def Requirement.inCoordinatedField : Requirement → Bool
  | .takingUp | .behaviour | .qualityOrContent | .liability => true
  | .goodsAsSuch | .deliveryOfGoods | .offlineService => false

/-! ## The Annex: fields outside Art. 3(1) and (2) -/

/-- Annex (Art. 3(3)): fields to which Art. 3(1) and (2) do not apply. -/
inductive AnnexField where
  /-- Copyright, neighbouring rights, rights under Directives 87/54/EEC and 96/9/EC, industrial
      property rights. -/
  | intellectualProperty
  /-- Emission of electronic money by institutions benefiting from a derogation under
      Art. 8(1) of Directive 2000/46/EC. -/
  | electronicMoneyWaived
  /-- Art. 44(2) of Directive 85/611/EEC (UCITS marketing). -/
  | ucitsMarketing
  /-- Art. 30 and Title IV of Directive 92/49/EEC, Title IV of Directive 92/96/EEC, Arts. 7 and 8
      of Directive 88/357/EEC and Art. 4 of Directive 90/619/EEC (insurance). -/
  | insurance
  /-- The freedom of the parties to choose the law applicable to their contract. -/
  | choiceOfLaw
  /-- Contractual obligations concerning consumer contracts ("consumer contacts" in the text). -/
  | consumerContracts
  /-- Formal validity of contracts on real estate subject to mandatory formal requirements of the
      Member State where the real estate is situated. -/
  | realEstateForm
  /-- The permissibility of unsolicited commercial communications by electronic mail. -/
  | unsolicitedEmailPermissibility
  deriving DecidableEq, Repr

/-- Annex: the eight fields, in the order of the text. -/
def annexFields : List AnnexField :=
  [.intellectualProperty, .electronicMoneyWaived, .ucitsMarketing, .insurance, .choiceOfLaw,
   .consumerContracts, .realEstateForm, .unsolicitedEmailPermissibility]

/-- Annex: the list is complete (every field is listed). -/
theorem annexFields_complete (f : AnnexField) : f ∈ annexFields := by
  cases f <;> decide

/-! ## Internal market (Art. 3) -/

/-- Art. 3(1): the Member State responsible for the service is the Member State of
    establishment (`none` for a provider established in no Member State). -/
structure Provider where
  /-- The Member State where the provider is established within Art. 2(c). -/
  establishedIn : Option MemberState
  deriving DecidableEq, Repr

/-- Art. 3(1): the Member State that must ensure compliance with the national provisions within
    the coordinated field (home-country control). -/
def homeState (p : Provider) : Option MemberState := p.establishedIn

/-- Art. 3(1) (with Arts. 1(5), 2(h) and 3(3)): Member State `s` must ensure that the service
    complies with its national provisions on the requirement: `s` is the Member State of
    establishment, the Directive applies, the requirement is within the coordinated field and
    its field is not listed in the Annex. -/
def art3_1Applies (s : MemberState) (p : Provider) (excluded : Option Excluded)
    (req : Requirement) (annex : Option AnnexField) : Bool :=
  decide (p.establishedIn = some s) && excluded.isNone && req.inCoordinatedField && annex.isNone

/-- Art. 3(4)(a)(i): the four reasons a derogation may pursue, plus any other reason. -/
inductive Reason where
  /-- Public policy (prevention, investigation, detection and prosecution of criminal offences,
      protection of minors, incitement to hatred, human dignity). -/
  | publicPolicy
  /-- Protection of public health. -/
  | publicHealth
  /-- Public security, including national security and defence. -/
  | publicSecurity
  /-- Protection of consumers, including investors. -/
  | consumerProtection
  /-- Any other reason (for instance economic). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(4)(a)(i): the reason is one of those listed. -/
def Reason.listed : Reason → Bool
  | .other => false
  | _ => true

/-- Art. 3(4): the facts about a restrictive measure taken by a host Member State against an
    information society service provided by `provider`. -/
structure Measure where
  /-- The Member State taking the measure. -/
  host : MemberState
  /-- The provider concerned. -/
  provider : Provider
  /-- Art. 1(5): the measure concerns an excluded field, if any. -/
  excluded : Option Excluded
  /-- Art. 2(h): the kind of requirement imposed. -/
  requirement : Requirement
  /-- Art. 3(3) and the Annex: the Annex field concerned, if any. -/
  annexField : Option AnnexField
  /-- Art. 3(4)(a)(i): the reason pursued. -/
  reason : Reason
  /-- Art. 3(4)(a)(i): the measure is necessary for that reason. -/
  necessary : Bool
  /-- Art. 3(4)(a)(ii): taken against a given information society service (an individualised
      service, not a general and abstract measure for a category of services, C-376/22). -/
  givenService : Bool
  /-- Art. 3(4)(a)(ii): the service prejudices the objective or presents a serious and grave risk
      of prejudice to it. -/
  prejudiceOrRisk : Bool
  /-- Art. 3(4)(a)(iii): proportionate to the objective. -/
  proportionate : Bool
  /-- Art. 3(4)(b): the measure is taken in court proceedings, including preliminary proceedings,
      or is an act in a criminal investigation. -/
  courtProceedings : Bool
  /-- Art. 3(4)(b), first indent: the Member State of establishment was asked to take measures. -/
  askedHomeState : Bool
  /-- Art. 3(4)(b), first indent: it did not take measures, or they were inadequate. -/
  homeStateFailed : Bool
  /-- Art. 3(4)(b), second indent: the Commission and the Member State of establishment were
      notified of the intention, before the measure. -/
  notifiedIntention : Bool
  /-- Art. 3(5): there is urgency. -/
  urgency : Bool
  /-- Art. 3(5): the measure was notified to the Commission and the Member State of establishment
      in the shortest possible time, with the reasons for urgency. -/
  notifiedAfterwards : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2) (with Arts. 1(5), 2(h) and 3(3)): the freedom to provide information society
    services protects the provider against this measure: the Directive applies, the provider is
    established in another Member State, the restriction is for a reason within the coordinated
    field and the field is not listed in the Annex. -/
def Measure.art3_2Applies (m : Measure) : Bool :=
  m.excluded.isNone &&
  (match m.provider.establishedIn with
   | some s => s != m.host
   | none => false) &&
  m.requirement.inCoordinatedField &&
  m.annexField.isNone

/-- Art. 3(4)(a): the substantive conditions, cumulative. -/
def Measure.substantiveOK (m : Measure) : Bool :=
  m.reason.listed && m.necessary && m.givenService && m.prejudiceOrRisk && m.proportionate

/-- Art. 3(4)(b): both indents (request to the Member State of establishment which failed, and
    notification of the intention). -/
def Measure.priorProcedureOK (m : Measure) : Bool :=
  m.askedHomeState && m.homeStateFailed && m.notifiedIntention

/-- Art. 3(5): urgency with notification in the shortest possible time, with reasons. -/
def Measure.urgencyOK (m : Measure) : Bool := m.urgency && m.notifiedAfterwards

/-- Art. 3(4)(b) and 3(5): one of the three procedural routes (court-proceedings carve-out, the
    prior procedure of Art. 3(4)(b), urgency under Art. 3(5)). -/
def Measure.procedureOK (m : Measure) : Bool :=
  m.courtProceedings || m.priorProcedureOK || m.urgencyOK

/-- Art. 3(4): a valid derogation from Art. 3(2). -/
def Measure.derogationOK (m : Measure) : Bool := m.substantiveOK && m.procedureOK

/-- Art. 3(2) to (5): the measure is allowed by Art. 3 (either Art. 3(2) does not apply, or the
    derogation of Art. 3(4) is valid). Joined Cases C-509/09 and C-161/10 (eDate Advertising):
    within the coordinated field the provider may not be subject to stricter requirements than
    those of its Member State of establishment, subject to Art. 3(4). -/
def Measure.allowed (m : Measure) : Bool := !m.art3_2Applies || m.derogationOK

/-- Art. 3(6): outcome of the Commission's examination of a notified measure. -/
inductive CommissionOutcome where
  /-- No action: the measure is compatible with Union law. -/
  | noAction
  /-- The Commission asks the Member State to refrain from the proposed measures or urgently to
      put an end to them. -/
  | askToRefrainOrEnd
  deriving DecidableEq, Repr

/-- Art. 3(6): the Commission asks the Member State to refrain or to end the measures where it
    concludes they are incompatible with Union law. -/
def commissionOutcome (compatible : Bool) : CommissionOutcome :=
  if compatible then .noAction else .askToRefrainOrEnd

/-- Art. 3(6): the examination is "without prejudice to the Member State's possibility of
    proceeding with the measures": it is no standstill, so allowance under Art. 3(4) does not
    depend on the outcome. -/
def allowedPendingExamination (m : Measure) (_outcome : CommissionOutcome) : Bool := m.allowed

/-- Art. 3(4) (main theorem): when Art. 3(2) applies, a restrictive measure is allowed only if all
    the conditions of Art. 3(4)(a) hold and one procedural route of Art. 3(4)(b) or 3(5) is
    followed. -/
theorem allowed_only_under_art3_4 (m : Measure) (h : m.art3_2Applies = true)
    (ha : m.allowed = true) :
    m.reason.listed = true ∧ m.necessary = true ∧ m.givenService = true ∧
    m.prejudiceOrRisk = true ∧ m.proportionate = true ∧
    (m.courtProceedings = true ∨
      (m.askedHomeState = true ∧ m.homeStateFailed = true ∧ m.notifiedIntention = true) ∨
      (m.urgency = true ∧ m.notifiedAfterwards = true)) := by
  simp only [Measure.allowed, h, Bool.not_true, Bool.false_or, Measure.derogationOK,
    Measure.substantiveOK, Measure.procedureOK, Measure.priorProcedureOK, Measure.urgencyOK,
    Bool.and_eq_true, Bool.or_eq_true] at ha
  obtain ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩ := ha
  refine ⟨h1, h2, h3, h4, h5, ?_⟩
  rcases h6 with (h6 | h6) | h6
  · exact Or.inl h6
  · obtain ⟨⟨a, b⟩, c⟩ := h6; exact Or.inr (Or.inl ⟨a, b, c⟩)
  · obtain ⟨a, b⟩ := h6; exact Or.inr (Or.inr ⟨a, b⟩)

/-- Art. 3(4) (converse): the conditions are also sufficient. -/
theorem allowed_of_conditions (m : Measure) (hs : m.substantiveOK = true)
    (hp : m.procedureOK = true) : m.allowed = true := by
  simp [Measure.allowed, Measure.derogationOK, hs, hp]

/-- Art. 3(5): urgency waives only Art. 3(4)(b), never the substantive conditions of
    Art. 3(4)(a). -/
theorem urgency_never_waives_substance (m : Measure) (h : m.art3_2Applies = true)
    (hs : m.substantiveOK = false) : m.allowed = false := by
  simp [Measure.allowed, Measure.derogationOK, h, hs]

/-- Art. 3(4)(a)(ii) and C-376/22: a general and abstract measure for a category of services is
    not taken against a "given information society service", so it is never allowed where
    Art. 3(2) applies, whatever the procedure followed. -/
theorem general_abstract_never_allowed (m : Measure) (h : m.art3_2Applies = true)
    (hg : m.givenService = false) : m.allowed = false := by
  apply urgency_never_waives_substance m h
  simp [Measure.substantiveOK, hg]

/-- Art. 3(4)(b), second indent, and C-390/18 point 2: without notification of the intention,
    and outside court proceedings and urgency, the measure is not allowed (and cannot be
    enforced against the provider). -/
theorem unnotified_not_allowed (m : Measure) (h : m.art3_2Applies = true)
    (hn : m.notifiedIntention = false) (hc : m.courtProceedings = false)
    (hu : m.urgencyOK = false) : m.allowed = false := by
  simp [Measure.allowed, Measure.derogationOK, Measure.procedureOK, Measure.priorProcedureOK,
    h, hn, hc, hu]

/-- Art. 3(3) and the Annex: a measure in an Annex field is outside Art. 3(2), so Art. 3 never
    prevents it. -/
theorem annex_outside_art3 (m : Measure) (f : AnnexField) (h : m.annexField = some f) :
    m.art3_2Applies = false := by
  simp [Measure.art3_2Applies, h]

/-- Art. 3(3) and the Annex: a requirement in an Annex field is outside both Art. 3(1) (for every
    Member State, the Member State of establishment included) and Art. 3(2). -/
theorem annex_outside_art3_1_and_2 (m : Measure) (f : AnnexField) (h : m.annexField = some f)
    (s : MemberState) :
    art3_1Applies s m.provider m.excluded m.requirement m.annexField = false ∧
    m.art3_2Applies = false := by
  simp [art3_1Applies, Measure.art3_2Applies, h]

/-- Art. 3(1) (non-vacuity): outside the Annex, Ireland controls the coordinated-field
    requirements of a provider established in Ireland. -/
theorem art3_1_nonvacuous :
    art3_1Applies .ireland ⟨some .ireland⟩ none .qualityOrContent none = true := by decide

/-- Art. 3(3) and the Annex: hence a measure in an Annex field is allowed by Art. 3 even without
    any Art. 3(4) condition. -/
theorem annex_allowed (m : Measure) (f : AnnexField) (h : m.annexField = some f) :
    m.allowed = true := by
  simp [Measure.allowed, annex_outside_art3 m f h]

/-- Art. 2(h)(ii): requirements outside the coordinated field (goods as such, their delivery,
    offline services) are not caught by Art. 3(2). -/
theorem outside_field_allowed (m : Measure) (h : m.requirement.inCoordinatedField = false) :
    m.allowed = true := by
  simp [Measure.allowed, Measure.art3_2Applies, h]

/-- Art. 3(1) and (2): the Member State of establishment restricting its own providers is not
    caught by Art. 3(2) (it is the State responsible under Art. 3(1)). -/
theorem home_state_not_caught (m : Measure) (h : m.provider.establishedIn = some m.host) :
    m.art3_2Applies = false := by
  simp [Measure.art3_2Applies, h]

/-- Art. 3(2) ("from another Member State"): a provider established in no Member State does not
    enjoy the internal market clause. -/
theorem third_country_not_caught (m : Measure) (h : m.provider.establishedIn = none) :
    m.art3_2Applies = false := by
  simp [Measure.art3_2Applies, h]

/-- Art. 1(5): a measure in an excluded field (for instance taxation or gambling) is outside the
    Directive and so outside Art. 3(2). -/
theorem excluded_not_caught (m : Measure) (e : Excluded) (h : m.excluded = some e) :
    m.art3_2Applies = false := by
  simp [Measure.art3_2Applies, h]

/-- Art. 3(6): the Commission's examination is no standstill: allowance does not depend on its
    outcome. -/
theorem examination_no_standstill (m : Measure) (o₁ o₂ : CommissionOutcome) :
    allowedPendingExamination m o₁ = allowedPendingExamination m o₂ := rfl

/-- Art. 3(4) and 3(5): an urgent consumer-protection order of Germany against a given service
    of a provider established in Ireland, notified afterwards (witness and counterexample
    base). -/
def urgentOrder : Measure :=
  { host := .germany, provider := ⟨some .ireland⟩, excluded := none,
    requirement := .qualityOrContent, annexField := none, reason := .consumerProtection,
    necessary := true, givenService := true, prejudiceOrRisk := true, proportionate := true,
    courtProceedings := false, askedHomeState := false, homeStateFailed := false,
    notifiedIntention := false, urgency := true, notifiedAfterwards := true }

/-- Art. 3(4) and 3(5) (non-vacuity witness): a measure caught by Art. 3(2) can be allowed. -/
theorem art3_4_nonvacuous : ∃ m : Measure, m.art3_2Applies = true ∧ m.allowed = true :=
  ⟨urgentOrder, by decide, by decide⟩

/-- Art. 3(5) (counterexample): urgency without the notification "in the shortest possible time"
    does not suffice. -/
theorem urgency_needs_notification :
    ({ urgentOrder with notifiedAfterwards := false } : Measure).allowed = false := by decide

/-- Art. 3(4)(a)(i) (counterexample): an economic reason is not a listed reason, even in urgency
    and with notification. -/
theorem economic_reason_not_allowed :
    ({ urgentOrder with reason := .other } : Measure).allowed = false := by decide

/-- Art. 3(3) and the Annex (counterexample to "every restriction of a service from another
    Member State needs Art. 3(4)"): the same order on consumer contracts needs none of the
    conditions. -/
theorem annex_counterexample :
    ({ urgentOrder with
        annexField := some .consumerContracts, reason := .other, urgency := false,
        notifiedAfterwards := false } : Measure).allowed = true := by decide

/-! ## No prior authorisation (Art. 4) -/

/-- Art. 4: kinds of authorisation schemes. -/
inductive Scheme where
  /-- A scheme specifically and exclusively targeted at information society services, or any
      other requirement having equivalent effect. -/
  | specificToISS
  /-- A scheme not specifically and exclusively targeted at information society services. -/
  | general
  /-- A scheme covered by Directive 97/13/EC (telecommunications licences). -/
  | telecoms
  deriving DecidableEq, Repr

/-- Art. 4(1) and (2): whether a Member State may make the activity subject to the scheme. -/
def Scheme.permitted : Scheme → Bool
  | .specificToISS => false
  | .general | .telecoms => true

/-! ## General information (Art. 5) -/

/-- Art. 5(1): the information the provider must render easily, directly and permanently
    accessible; the `Option` fields apply only where the condition of the point is met. -/
structure GeneralInfo where
  /-- Art. 5(1)(a): name. -/
  name : Bool
  /-- Art. 5(1)(b): geographic address of establishment. -/
  geographicAddress : Bool
  /-- Art. 5(1)(c): contact details including e-mail address. -/
  contactDetailsWithEmail : Bool
  /-- Art. 5(1)(d): registered in a trade register (`some given`) or not (`none`). -/
  tradeRegister : Option Bool
  /-- Art. 5(1)(e): activity subject to authorisation (`some given`) or not. -/
  supervisoryAuthority : Option Bool
  /-- Art. 5(1)(f): regulated profession (`some given`, all three indents) or not. -/
  professionalDetails : Option Bool
  /-- Art. 5(1)(g): activity subject to VAT (`some given`) or not. -/
  vatNumber : Option Bool
  /-- Art. 5(1): easily, directly and permanently accessible. -/
  accessible : Bool
  deriving DecidableEq, Repr

/-- Helper for Art. 5(1): a conditional point is met if it does not apply or the item is
    given. -/
def condMet : Option Bool → Bool
  | none => true
  | some b => b

/-- Art. 5(1): all the general information is provided. -/
def GeneralInfo.compliant (g : GeneralInfo) : Bool :=
  g.name && g.geographicAddress && g.contactDetailsWithEmail && condMet g.tradeRegister &&
  condMet g.supervisoryAuthority && condMet g.professionalDetails && condMet g.vatNumber &&
  g.accessible

/-- Art. 5(2): where the service refers to prices, they are indicated clearly and unambiguously
    and say whether tax and delivery costs are included. -/
def pricesCompliant (refersToPrices clear indicatesTaxAndDelivery : Bool) : Bool :=
  !refersToPrices || (clear && indicatesTaxAndDelivery)

/-! ## Commercial communications (Arts. 6 to 8) -/

/-- Art. 6: facts about a commercial communication that is part of, or constitutes, an
    information society service. -/
structure CommercialComm where
  /-- Art. 6(a): clearly identifiable as a commercial communication. -/
  identifiable : Bool
  /-- Art. 6(b): the person on whose behalf it is made is clearly identifiable. -/
  senderIdentifiable : Bool
  /-- Art. 6(c): contains promotional offers (discounts, premiums, gifts). -/
  promotionalOffer : Bool
  /-- Art. 6(d): contains promotional competitions or games. -/
  promotionalGame : Bool
  /-- Art. 6(c) and (d): such offers or games are permitted in the Member State of
      establishment. -/
  permittedAtHome : Bool
  /-- Art. 6(c) and (d): the offer or game is identifiable as such and its conditions are easily
      accessible and presented clearly and unambiguously. -/
  promotionTransparent : Bool
  deriving DecidableEq, Repr

/-- Art. 6: the minimum conditions are met. -/
def CommercialComm.compliant (c : CommercialComm) : Bool :=
  c.identifiable && c.senderIdentifiable &&
  (!(c.promotionalOffer || c.promotionalGame) || (c.permittedAtHome && c.promotionTransparent))

/-- Art. 7: facts about unsolicited commercial communication by e-mail by a provider established
    in a Member State that permits it. -/
structure UnsolicitedEmail where
  /-- Art. 7(1): the Member State of establishment permits unsolicited e-mail. -/
  permittedAtHome : Bool
  /-- Art. 7(1): identifiable clearly and unambiguously as such as soon as received. -/
  identifiableOnReceipt : Bool
  /-- Art. 7(2): opt-out registers consulted regularly. -/
  consultsOptOut : Bool
  /-- Art. 7(2): the recipient is registered in an opt-out register. -/
  recipientOptedOut : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1) and (2): the e-mail complies (identification where the home State permits it;
    opt-out registers consulted and respected). -/
def UnsolicitedEmail.compliant (u : UnsolicitedEmail) : Bool :=
  (!u.permittedAtHome || u.identifiableOnReceipt) && u.consultsOptOut && !u.recipientOptedOut

/-- Art. 8(1): commercial communications by a member of a regulated profession are permitted
    subject to compliance with the professional rules (independence, dignity and honour,
    professional secrecy, fairness towards clients and colleagues); Art. 8(4) keeps the sectoral
    directives on regulated professions applicable in addition. -/
def regulatedProfessionCommPermitted (compliesWithProfessionalRules : Bool) : Bool :=
  compliesWithProfessionalRules

/-- Art. 8(1): a total ban of commercial communications by a regulated profession is
    incompatible: compliant communications are always permitted. -/
theorem compliant_professional_comm_permitted : regulatedProfessionCommPermitted true = true := rfl

/-! ## Contracts concluded by electronic means (Arts. 9 to 11) -/

/-- Art. 9(2): categories a Member State may exclude from Art. 9(1). -/
inductive ContractCategory where
  /-- Art. 9(2)(a): creating or transferring rights in real estate. -/
  | realEstate
  /-- Art. 9(2)(a): rental rights in real estate (excepted from point (a)). -/
  | realEstateRental
  /-- Art. 9(2)(b): requiring by law the involvement of courts, public authorities or professions
      exercising public authority. -/
  | publicAuthorityInvolvement
  /-- Art. 9(2)(c): suretyship and collateral securities by persons acting outside their trade. -/
  | consumerSuretyship
  /-- Art. 9(2)(d): family law or the law of succession. -/
  | familyOrSuccession
  /-- Any other contract. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 9(2): the Member State may disapply Art. 9(1) (electronic conclusion) to the
    category. -/
def ContractCategory.mayExclude : ContractCategory → Bool
  | .realEstate | .publicAuthorityInvolvement | .consumerSuretyship | .familyOrSuccession => true
  | .realEstateRental | .other => false

/-- Art. 9(3): the category for which the five-yearly report must explain why the exclusion is
    maintained. -/
def ContractCategory.needsFiveYearReport (c : ContractCategory) : Bool :=
  c == .publicAuthorityInvolvement

/-- Art. 9(3): interval in years of the report on the application of Art. 9(2). -/
def art9ReportIntervalYears : Nat := 5

/-- Arts. 10 and 11: facts about one contract. -/
structure Contract where
  /-- At least one party is a consumer (Art. 2(e)). -/
  consumerParty : Bool
  /-- The parties agreed otherwise. -/
  agreedOtherwise : Bool
  /-- Concluded exclusively by exchange of electronic mail or equivalent individual
      communications. -/
  emailOnly : Bool
  /-- The recipient places the order through technological means. -/
  orderByTechMeans : Bool
  deriving DecidableEq, Repr

/-- Arts. 10(1), 10(2), 11(1) and 11(2): "except when otherwise agreed by parties who are not
    consumers". -/
def Contract.optedOut (c : Contract) : Bool := !c.consumerParty && c.agreedOtherwise

/-- Art. 10(1) and (4): pre-contractual information (technical steps, filing, means for
    correcting input errors, languages) is due. -/
def Contract.art10InfoDue (c : Contract) : Bool := !c.optedOut && !c.emailOnly

/-- Art. 10(2) and (4): indication of codes of conduct is due. -/
def Contract.codesInfoDue (c : Contract) : Bool := !c.optedOut && !c.emailOnly

/-- Art. 10(3): contract terms and general conditions must be storable and reproducible, for
    every contract (no opt-out, no e-mail exception). -/
def Contract.storableTermsDue (_c : Contract) : Bool := true

/-- Art. 11(1), first indent, and 11(3): the provider must acknowledge receipt of the order
    without undue delay and by electronic means. -/
def Contract.ackDue (c : Contract) : Bool := c.orderByTechMeans && !c.optedOut && !c.emailOnly

/-- Art. 11(1), second indent: the order and the acknowledgement are deemed received when the
    addressee is able to access them (not excluded by Art. 11(3)). -/
def Contract.receiptRuleApplies (c : Contract) : Bool := c.orderByTechMeans && !c.optedOut

/-- Art. 11(2) and 11(3): technical means to identify and correct input errors before the order
    must be made available. -/
def Contract.correctionMeansDue (c : Contract) : Bool := !c.optedOut && !c.emailOnly

/-- Art. 10(1): the pre-contractual information given. -/
structure PreContractInfo where
  /-- Art. 10(1)(a): the technical steps to conclude the contract. -/
  technicalSteps : Bool
  /-- Art. 10(1)(b): whether the contract will be filed and accessible. -/
  filing : Bool
  /-- Art. 10(1)(c): the technical means for identifying and correcting input errors. -/
  correctionMeansInfo : Bool
  /-- Art. 10(1)(d): the languages offered. -/
  languages : Bool
  /-- Art. 10(1): given clearly, comprehensibly and unambiguously, before the order. -/
  clearAndPrior : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1): all four items given clearly and before the order. -/
def PreContractInfo.complete (i : PreContractInfo) : Bool :=
  i.technicalSteps && i.filing && i.correctionMeansInfo && i.languages && i.clearAndPrior

/-- Art. 11(1), first indent: how the provider acknowledged receipt. -/
structure Acknowledgement where
  /-- Acknowledged without undue delay. -/
  withoutUndueDelay : Bool
  /-- Acknowledged by electronic means. -/
  electronic : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1), first indent: an acknowledgement meets the requirement. -/
def Acknowledgement.ok (a : Acknowledgement) : Bool := a.withoutUndueDelay && a.electronic

/-- Arts. 10 and 11: the provider's conduct for one contract complies with every duty that
    applies to it. -/
def compliant (c : Contract) (info : PreContractInfo) (codesIndicated storable : Bool)
    (ack : Option Acknowledgement) (correctionMeans : Bool) : Bool :=
  (!c.art10InfoDue || info.complete) &&
  (!c.codesInfoDue || codesIndicated) &&
  storable &&
  (!c.ackDue || (match ack with | some a => a.ok | none => false)) &&
  (!c.correctionMeansDue || correctionMeans)

/-- Art. 11(1) and (3) (main theorem): the acknowledgement duty for an order placed by
    technological means lapses only by agreement of parties who are not consumers, or for
    contracts concluded exclusively by individual e-mail. -/
theorem ack_exceptions_only (c : Contract) (ht : c.orderByTechMeans = true)
    (h : c.ackDue = false) :
    (c.consumerParty = false ∧ c.agreedOtherwise = true) ∨ c.emailOnly = true := by
  cases hc : c.consumerParty <;> cases ha : c.agreedOtherwise <;> cases he : c.emailOnly <;>
    simp_all [Contract.ackDue, Contract.optedOut]

/-- Art. 11(2) and (3): the same for the technical means to correct input errors. -/
theorem correction_exceptions_only (c : Contract) (h : c.correctionMeansDue = false) :
    (c.consumerParty = false ∧ c.agreedOtherwise = true) ∨ c.emailOnly = true := by
  cases hc : c.consumerParty <;> cases ha : c.agreedOtherwise <;> cases he : c.emailOnly <;>
    simp_all [Contract.correctionMeansDue, Contract.optedOut]

/-- Arts. 10 and 11: with a consumer party, no agreement can remove the duties. -/
theorem consumer_cannot_opt_out (c : Contract) (h : c.consumerParty = true) :
    c.optedOut = false := by
  simp [Contract.optedOut, h]

/-- Art. 11(3) (counterexample to "the e-mail exception removes all of Art. 11"): the second
    indent of Art. 11(1) (deemed receipt) still applies to e-mail contracts. -/
theorem receipt_rule_survives_email (c : Contract) (ht : c.orderByTechMeans = true)
    (hc : c.consumerParty = true) : c.receiptRuleApplies = true := by
  simp [Contract.receiptRuleApplies, Contract.optedOut, ht, hc]

/-- Art. 10(3) (counterexample to "Art. 10 lapses for e-mail contracts"): storable terms are due
    even for e-mail contracts between businesses that agreed otherwise. -/
theorem storable_always (c : Contract) : c.storableTermsDue = true := rfl

/-! ## Liability of intermediaries: Arts. 12 to 15 (historic) and DSA Arts. 4 to 8 -/

/-- DSA Art. 93(2) with Art. 89(1): Arts. 12 to 15 of the Directive are deleted, and DSA
    Arts. 4 to 8 apply, from 17 February 2024. -/
def dsaApplication : Date := ⟨2024, 2, 17⟩

/-- DSA Art. 89: the liability regime applicable on a date (Arts. 12 to 15 of the Directive, or
    DSA Arts. 4 to 8). -/
inductive Regime where
  /-- Directive 2000/31/EC, Arts. 12 to 15 (until 16 February 2024). -/
  | directive
  /-- Regulation (EU) 2022/2065 (DSA), Arts. 4 to 8 (from 17 February 2024). -/
  | dsa
  deriving DecidableEq, Repr

/-- DSA Art. 89 and Art. 93(2): the regime by date (conduct on a given date). -/
def regimeAt (d : Date) : Regime := if d < dsaApplication then .directive else .dsa

/-- DSA Art. 89(2): references to Arts. 12, 13, 14 and 15 of the Directive are read as references
    to DSA Arts. 4, 5, 6 and 8. -/
def dsaArticleFor : Nat → Option Nat
  | 12 => some 4
  | 13 => some 5
  | 14 => some 6
  | 15 => some 8
  | _ => none

/-- Art. 12 / DSA Art. 4, Art. 13 / DSA Art. 5, Art. 14 / DSA Art. 6: the three intermediary
    activities. -/
inductive Activity where
  /-- Mere conduit (Art. 12, DSA Art. 4). -/
  | mereConduit
  /-- Caching (Art. 13, DSA Art. 5). -/
  | caching
  /-- Hosting (Art. 14, DSA Art. 6). -/
  | hosting
  deriving DecidableEq, Repr

/-- Art. 13(1) and DSA Art. 5(1): the purpose of the temporary storage. -/
inductive CachePurpose where
  /-- Making the onward transmission more efficient (both texts). -/
  | efficiency
  /-- Making it more secure (added by DSA Art. 5(1)). -/
  | security
  /-- Any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- Arts. 12 to 14 and DSA Arts. 4 to 7: facts relevant to the liability exemptions. -/
structure LiabilityFacts where
  /-- The intermediary activity. -/
  activity : Activity
  /-- Art. 12(1)(a), DSA Art. 4(1)(a): the provider initiates the transmission. -/
  initiates : Bool
  /-- Art. 12(1)(b), DSA Art. 4(1)(b): it selects the receiver. -/
  selectsReceiver : Bool
  /-- Art. 12(1)(c), 13(1)(a), DSA Arts. 4(1)(c) and 5(1)(a): it selects or modifies the
      information. -/
  modifies : Bool
  /-- Art. 12(2), DSA Art. 4(2): storage, if any, is automatic, intermediate and transient, for
      the sole purpose of the transmission and no longer than reasonably necessary. -/
  transientOnly : Bool
  /-- Art. 13(1), DSA Art. 5(1): the purpose of the caching. -/
  cachePurpose : CachePurpose
  /-- Art. 13(1)(b) to (d), DSA Art. 5(1)(b) to (d): complies with access conditions and
      updating rules, and does not interfere with lawful use of technology to obtain usage data. -/
  cacheRulesKept : Bool
  /-- Art. 13(1)(e), DSA Art. 5(1)(e): acts expeditiously once it knows that the source was
      removed or that removal was ordered (true when that knowledge never arose). -/
  cacheRemovedExpeditiously : Bool
  /-- Art. 14(1)(a), DSA Art. 6(1)(a): actual knowledge of illegal activity or content. -/
  actualKnowledge : Bool
  /-- Art. 14(1)(a), DSA Art. 6(1)(a): awareness of facts or circumstances from which the
      illegality is apparent. -/
  awareness : Bool
  /-- Art. 14(1)(a), DSA Art. 6(1)(a): the claim is a claim for damages. -/
  damagesClaim : Bool
  /-- Art. 14(1)(b), DSA Art. 6(1)(b): upon knowledge or awareness, acted expeditiously to remove
      or disable access. -/
  actedExpeditiously : Bool
  /-- Art. 14(2), DSA Art. 6(2): the recipient acts under the authority or control of the
      provider. -/
  recipientUnderControl : Bool
  /-- DSA Art. 6(3): an online platform allowing consumers to conclude distance contracts with
      traders presents the item or transaction so that an average consumer believes the platform
      (or someone under its control) provides it. -/
  consumerMisled : Bool
  /-- DSA Art. 6(3): the claim concerns liability under consumer protection law. -/
  consumerLawClaim : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1) and (2), DSA Art. 4(1) and (2): mere conduit conditions (identical). -/
def LiabilityFacts.conduitOK (f : LiabilityFacts) : Bool :=
  !f.initiates && !f.selectsReceiver && !f.modifies && f.transientOnly

/-- Art. 13(1) (purpose: efficiency only) and DSA Art. 5(1) (efficiency or security). -/
def CachePurpose.allowed : Regime → CachePurpose → Bool
  | _, .efficiency => true
  | .dsa, .security => true
  | _, _ => false

/-- Art. 13(1), DSA Art. 5(1): caching conditions. -/
def LiabilityFacts.cachingOK (r : Regime) (f : LiabilityFacts) : Bool :=
  CachePurpose.allowed r f.cachePurpose && !f.modifies && f.cacheRulesKept &&
  f.cacheRemovedExpeditiously

/-- Art. 14(1)(a), DSA Art. 6(1)(a): no disqualifying knowledge (awareness counts only for
    damages claims). -/
def LiabilityFacts.noKnowledge (f : LiabilityFacts) : Bool :=
  !f.actualKnowledge && (!f.damagesClaim || !f.awareness)

/-- DSA Art. 6(3): the consumer-law carve-out bites (misleading presentation and a claim under
    consumer protection law). -/
def LiabilityFacts.art6_3Bites (f : LiabilityFacts) : Bool := f.consumerMisled && f.consumerLawClaim

/-- Art. 14(1) and (2), DSA Art. 6(1) to (3): hosting conditions; DSA Art. 6(3) applies only
    under the DSA. -/
def LiabilityFacts.hostingOK (r : Regime) (f : LiabilityFacts) : Bool :=
  (f.noKnowledge || f.actedExpeditiously) && !f.recipientUnderControl &&
  (r == .directive || !f.art6_3Bites)

/-- Arts. 12 to 14 (until 16 February 2024) and DSA Arts. 4 to 6 (from 17 February 2024): the
    provider is exempt from liability for the information. -/
def exempt (r : Regime) (f : LiabilityFacts) : Bool :=
  match f.activity with
  | .mereConduit => f.conduitOK
  | .caching => f.cachingOK r
  | .hosting => f.hostingOK r

/-- Arts. 12 to 14 and DSA Arts. 4 to 6 with the date switch of DSA Arts. 89 and 93(2). -/
def exemptOn (d : Date) (f : LiabilityFacts) : Bool := exempt (regimeAt d) f

/-- Art. 15(1) and DSA Art. 8: no general obligation to monitor or actively to seek facts may be
    imposed, under both regimes. -/
def generalMonitoringMayBeImposed (_r : Regime) : Bool := false

/-- Art. 15(2) (historic only): Member States may impose duties to inform authorities of alleged
    illegal activities and to communicate identification data of hosting recipients on request;
    DSA Art. 8 has no such clause (orders follow DSA Arts. 9 and 10). -/
def art15_2Clause : Regime → Bool
  | .directive => true
  | .dsa => false

/-- DSA Art. 7: own-initiative investigations in good faith and with diligence do not, by
    themselves, make the provider ineligible for the exemptions; there was no such provision in
    the Directive. -/
def goodSamaritanClause : Regime → Bool
  | .directive => false
  | .dsa => true

/-- DSA Arts. 89 and 93(2): before 17 February 2024 the Directive applies. -/
theorem regime_before (d : Date) (h : d < dsaApplication) : regimeAt d = .directive := by
  simp [regimeAt, h]

/-- DSA Arts. 89 and 93(2): from 17 February 2024 the DSA applies. -/
theorem regime_from (d : Date) (h : dsaApplication ≤ d) : regimeAt d = .dsa := by
  have : ¬ d < dsaApplication := by
    intro h'
    have h1 : dsaApplication.toDays ≤ d.toDays := h
    have h2 : d.toDays < dsaApplication.toDays := h'
    omega
  simp [regimeAt, this]

/-- DSA Art. 4 and Art. 12: mere conduit is identical under both regimes. -/
theorem conduit_same (f : LiabilityFacts) (h : f.activity = .mereConduit) :
    exempt .directive f = exempt .dsa f := by
  simp [exempt, h]

/-- Art. 14 and DSA Art. 6: hosting is identical except where DSA Art. 6(3) bites. -/
theorem hosting_same_unless_misled (f : LiabilityFacts) (h : f.activity = .hosting)
    (hm : f.art6_3Bites = false) : exempt .directive f = exempt .dsa f := by
  simp [exempt, LiabilityFacts.hostingOK, h, hm]

/-- Art. 13 and DSA Art. 5: caching for efficiency is identical under both regimes. -/
theorem caching_same_for_efficiency (f : LiabilityFacts) (h : f.activity = .caching)
    (hp : f.cachePurpose = .efficiency) : exempt .directive f = exempt .dsa f := by
  simp [exempt, LiabilityFacts.cachingOK, CachePurpose.allowed, h, hp]

/-- DSA Arts. 4 to 6: the DSA never removes an exemption that the Directive granted, except
    through Art. 6(3) (consumer-law claims against consumer-misleading online marketplaces). -/
theorem dsa_keeps_exemption (f : LiabilityFacts) (h : exempt .directive f = true)
    (hm : f.art6_3Bites = false) : exempt .dsa f = true := by
  cases ha : f.activity <;> cases hp : f.cachePurpose <;>
    simp_all [exempt, LiabilityFacts.hostingOK, LiabilityFacts.cachingOK, CachePurpose.allowed]

/-- Art. 14(1)(b), DSA Art. 6(1)(b): a host with actual knowledge that acts expeditiously keeps
    the exemption (absent control over the recipient and DSA Art. 6(3)). -/
theorem expeditious_host_exempt (r : Regime) (f : LiabilityFacts) (h : f.activity = .hosting)
    (he : f.actedExpeditiously = true) (hc : f.recipientUnderControl = false)
    (hm : f.art6_3Bites = false) : exempt r f = true := by
  cases r <;> simp [exempt, LiabilityFacts.hostingOK, h, he, hc, hm]

/-- Art. 14(2), DSA Art. 6(2): no hosting exemption for content of recipients under the
    provider's authority or control. -/
theorem under_control_not_exempt (r : Regime) (f : LiabilityFacts) (h : f.activity = .hosting)
    (hc : f.recipientUnderControl = true) : exempt r f = false := by
  simp [exempt, LiabilityFacts.hostingOK, h, hc]

/-- Art. 14 and DSA Art. 6(3): an online marketplace presenting a trader's product as if it were
    its own, with no knowledge of illegality, facing a consumer's damages claim under consumer
    protection law (counterexample base). -/
def misleadingMarketplace : LiabilityFacts :=
  { activity := .hosting, initiates := false, selectsReceiver := false, modifies := false,
    transientOnly := false, cachePurpose := .other, cacheRulesKept := false,
    cacheRemovedExpeditiously := false, actualKnowledge := false, awareness := false,
    damagesClaim := true, actedExpeditiously := false, recipientUnderControl := false,
    consumerMisled := true, consumerLawClaim := true }

/-- DSA Art. 6(3) (counterexample to "the DSA merely renumbered Art. 14"): the marketplace was
    exempt under Art. 14 on 16 February 2024 but not under DSA Art. 6 on 17 February 2024. -/
theorem marketplace_switch :
    exemptOn ⟨2024, 2, 16⟩ misleadingMarketplace = true ∧
    exemptOn ⟨2024, 2, 17⟩ misleadingMarketplace = false := by decide

/-- DSA Art. 6(3) is limited to "liability under consumer protection law": the same marketplace
    facing another claim (for instance a trade mark holder's damages claim) stays exempt after
    17 February 2024. -/
theorem marketplace_other_claim_exempt :
    exemptOn ⟨2024, 2, 17⟩ { misleadingMarketplace with consumerLawClaim := false } = true := by
  decide

/-- DSA Art. 5(1) (counterexample in the other direction): caching for security is exempt only
    under the DSA. -/
theorem security_caching_switch :
    let f : LiabilityFacts := { misleadingMarketplace with
      activity := .caching, cachePurpose := .security, cacheRulesKept := true,
      cacheRemovedExpeditiously := true, consumerMisled := false }
    exemptOn ⟨2024, 2, 16⟩ f = false ∧ exemptOn ⟨2024, 2, 17⟩ f = true := by decide

/-- Art. 14(1)(a), DSA Art. 6(1)(a): mere awareness defeats the exemption for a damages claim
    but not for other claims (for instance criminal liability); the regime does not matter. -/
theorem awareness_only_damages (r : Regime) :
    let f : LiabilityFacts :=
      { misleadingMarketplace with awareness := true, consumerMisled := false }
    exempt r f = false ∧ exempt r { f with damagesClaim := false } = true := by
  cases r <;> decide

/-- Art. 15(1) and DSA Art. 8: no general monitoring obligation under either regime. -/
theorem no_general_monitoring (r : Regime) : generalMonitoringMayBeImposed r = false := rfl

/-- DSA Art. 89(2): the redirection of references for Arts. 12 to 15, and no other article. -/
theorem dsaArticleFor_values :
    dsaArticleFor 12 = some 4 ∧ dsaArticleFor 13 = some 5 ∧ dsaArticleFor 14 = some 6 ∧
    dsaArticleFor 15 = some 8 ∧ dsaArticleFor 16 = none := by decide

/-! ## Implementation and final provisions (Arts. 16 to 23) -/

/-- Arts. 17(1), 18(1), 19 and 20: a Member State's implementation duties. -/
structure Implementation where
  /-- Art. 17(1): legislation does not hamper out-of-court dispute settlement schemes. -/
  outOfCourtNotHampered : Bool
  /-- Art. 18(1): court actions allow rapid measures, including interim measures. -/
  rapidCourtMeasures : Bool
  /-- Art. 19(1): adequate means of supervision and investigation. -/
  supervision : Bool
  /-- Art. 19(2): contact points for cooperation communicated to the other Member States and the
      Commission. -/
  cooperationContactPoints : Bool
  /-- Art. 19(4): contact points accessible electronically for recipients and providers. -/
  recipientContactPoints : Bool
  /-- Art. 20: effective, proportionate and dissuasive sanctions. -/
  sanctions : Bool
  deriving DecidableEq, Repr

/-- Arts. 17(1), 18(1), 19 and 20: all implementation duties met. -/
def Implementation.compliant (i : Implementation) : Bool :=
  i.outOfCourtNotHampered && i.rapidCourtMeasures && i.supervision &&
  i.cooperationContactPoints && i.recipientContactPoints && i.sanctions

/-- Art. 23 and OJ L 178, 17.7.2000: date of publication. -/
def publication : Date := ⟨2000, 7, 17⟩

/-- Art. 23: entry into force on the day of publication in the Official Journal. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication (some .dayOfPublication)

/-- Art. 22(1): transposition "before 17 January 2002". -/
def transpositionLimit : Date := ⟨2002, 1, 17⟩

/-- Art. 22(1): national measures brought into force on `d` are in time. -/
def transposedInTime (d : Date) : Bool := decide (d < transpositionLimit)

/-- Art. 21(1): the `k`-th report on the application of the Directive is due before 17 July 2003
    plus two years per report. -/
def reportLimit (k : Nat) : Date := (⟨2003, 7, 17⟩ : Date).addMonths (24 * k)

/-- Art. 23: the Directive entered into force on 17 July 2000. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2000, 7, 17⟩ := rfl

/-- Art. 24 of 32000L0031: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art24Addressees : List String := ["Member States"]

end EuLaw.Digital.ECommerce
