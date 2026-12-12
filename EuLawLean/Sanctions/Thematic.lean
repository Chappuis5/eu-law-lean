import EuLawLean.Sanctions.AssetFreeze

/-!
# Thematic sanctions regimes and the Sanctions Crimes Directive

This module models three "horizontal" (thematic) asset-freeze regimes, which target persons
for what they do and not for the country they belong to, and the Directive harmonising the
criminal offences for breaching any Union restrictive measure.

* Council Regulation (EU) 2018/1542 of 15 October 2018 concerning restrictive measures
  against the proliferation and use of chemical weapons
  (ELI <http://data.europa.eu/eli/reg/2018/1542/oj>), with Council Decision (CFSP) 2018/1544.
  Consolidated version used: 02018R1542-20260703 (after Council Implementing Regulation (EU)
  2026/1541, M11); Decision consolidated as 02018D1544-20261014 (after Decision (CFSP)
  2026/2286). The Regulation was amended by Council Regulation (EU) 2024/1965 (M8), which
  inserted Art. 2a (humanitarian exemption, model of Regulation (EU) 2024/2694).
* Council Regulation (EU) 2019/796 of 17 May 2019 concerning restrictive measures against
  cyber-attacks threatening the Union or its Member States
  (ELI <http://data.europa.eu/eli/reg/2019/796/oj>), with Decision (CFSP) 2019/797.
  Consolidated version used: 02019R0796-20261116 (after Implementing Regulation (EU)
  2026/2550, M14); Decision consolidated as 02019D0797-20261116. Art. 4a (humanitarian
  exemption of the model of Regulation (EU) 2023/331) was inserted by M5.
* Council Regulation (EU) 2020/1998 of 7 December 2020 concerning restrictive measures
  against serious human rights violations and abuses (EU Global Human Rights Sanctions
  Regime, ELI <http://data.europa.eu/eli/reg/2020/1998/oj>), with Decision (CFSP) 2020/1999.
  Consolidated version used: 02020R1998-20260730, plus two implementing regulations not yet
  consolidated on 11 December 2026: Council Implementing Regulation (EU) 2026/2569 of
  16 November 2026 (four Haitian gangs added as entities 46 to 49) and Council Implementing
  Regulation (EU) 2026/2665 of 1 December 2026 (OJ L, 2.12.2026; entries of 12 natural
  persons and 4 entities updated after the Art. 14(4) review). Decision (CFSP) 2020/1999 is
  consolidated as 02020D1999-20261116, plus Decision (CFSP) 2026/2664 of 1 December 2026,
  not yet consolidated, which replaced Art. 10(1). Art. 5(-1) and (-1a) (humanitarian
  exemption, with the asterisk carve-out) were inserted by Council Regulation (EU) 2024/1034.
* Directive (EU) 2024/1226 of the European Parliament and of the Council of 24 April 2024 on
  the definition of criminal offences and penalties for the violation of Union restrictive
  measures and amending Directive (EU) 2018/1673 (ELI <http://data.europa.eu/eli/dir/2024/1226/oj>,
  OJ L, 29.4.2024). Never amended; the only corrigendum (32024L1226R(01), 4 July 2025)
  exists in Greek only and does not touch the English text.

All texts retrieved from CELLAR on 11 December 2026.

## Duration (CFSP Decisions)

* Chemical weapons: Decision 2018/1544 Art. 8(1) as replaced by Decision (CFSP) 2026/2286:
  the Decision applies until 30 October 2031; the measures apply to the listed persons until
  30 October 2027 (before: until 16 October 2026).
* Cyber-attacks: Decision 2019/797 Art. 10 as replaced by Decision (CFSP) 2026/1079 of
  11 May 2026: the Decision applies until 18 May 2028; the
  measures apply to the listed persons until 18 May 2027.
* Human rights: Decision 2020/1999 Art. 10(1) as replaced by Decision (CFSP) 2026/2664: the
  Decision applies until 8 December 2031; the measures apply to the listed persons until
  8 December 2027 (before: until 8 December 2026).

In all three Regulations the list in Annex I is reviewed "at regular intervals and at least
every 12 months" (Art. 12(4), 13(4) and 14(4) respectively).

## Shared skeleton

The three Regulations follow the same Council template, which is also that of Regulation
269/2014; the module reuses `EuLaw.Sanctions.Reg269` (decisions under the judicial-decision
derogation, the deemed authorisation after 5 working days, circumvention, liability, scope)
and `EuLaw.Sanctions.Ownership` (owned or controlled entities). The thematic Regulations do
not define "owning" or "controlling"; the Council's Best Practices for the effective
implementation of restrictive measures (update of 3 July 2024, paras. 63 and 66) apply the
same test as Regulation 269/2014 Art. 1(i), (j): 50 % or more of the proprietary rights, or
control; this is an assumption of the model (the Best Practices are not binding).

Article numbers per regime (chemical / cyber / human rights):

| Provision | 2018/1542 | 2019/796 | 2020/1998 |
|---|---|---|---|
| freeze, making available, criteria | 2 | 3 | 3 |
| basic needs etc. (points (a) to (e)) | 3 | 4 | 4 |
| humanitarian exemption and authorisation | 2a | 4a | 5 |
| prior judicial or arbitral decision | 4 | 5 | 6 |
| prior contract | 5 | 6 | 7 |
| crediting of frozen accounts | 6 | 7 | 8 |
| information duties | 7 | 8 | 9 |
| circumvention | 8 | 9 | 10 |
| liability | 9 | 10 | 11 |
| no claims | 10 | 11 | 12 |
| listing, review | 12 | 13 | 14 |
| penalties (national law) | 14 | 15 | 16 |
| scope | 17 | 18 | 19 |

Differences that matter:
* Humanitarian exemption. Chemical weapons (Art. 2a(1)): only pillar-assessed organisations
  and agencies acting as humanitarian partners of the Union under a financial framework
  partnership agreement, for exclusively humanitarian purposes; authorisations notified to
  the other Member States within two weeks (Art. 2a(4)). Cyber (Art. 4a(1)) and human rights
  (Art. 5(-1)): the seven categories of actors of the Regulation 2023/331 model (UN,
  international organisations, UNGA observers, NGOs in UN plans, holders of the Humanitarian
  Partnership Certificate or nationally certified organisations, Member States' specialised
  agencies, and their employees, grantees, subsidiaries or implementing partners), for the
  timely delivery of humanitarian assistance or activities supporting basic human needs;
  authorisations notified within four weeks (Art. 4a(4), Art. 5(2)). Human rights only:
  the exemption does not apply to entries marked with an asterisk in Annex I (Art. 5(-1a)).
* In all three the authorisation for humanitarian purposes is deemed granted without a
  negative decision, request for information or notification for additional time within
  5 working days of receipt (Art. 2a(3), 4a(3), 5(1a)).
* Prior contract: chemical weapons Art. 5, cyber Art. 6, human rights Art. 7: same text.
* Cyber only: the field of application (Art. 1: cyber-attacks with a significant effect
  constituting an external threat, attempted attacks with a potentially significant effect,
  attacks against third States or international organisations where necessary for the CFSP
  objectives of Art. 21 TEU) and the factors of significant effect (Art. 2).
* Human rights only: the violations covered (Art. 2(1)) and the actors (Art. 2(3)).

## Annexes

Annex I (names) is not modelled. Counts on the consolidated versions used: chemical weapons
25 natural persons and 6 entities; cyber-attacks 27 natural persons and 12 entities; human
rights: section B numbered up to 49 after Implementing Regulation 2026/2569 (the numbering
of section A has gaps after deletions and is not counted).

## Not modelled

Travel bans (in the CFSP Decisions, not in the Regulations), Annex II (competent
authorities' websites), personal data processing (Art. 15, 16, 17), penalties at national
level (now harmonised by Directive 2024/1226, modelled below).

Assumptions: whether a listing criterion is met, whether a purpose is shown, the Council's
finding of significant effect (cyber) or of serious concern (human rights) are inputs.
-/

namespace EuLaw.Sanctions.Thematic

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Sanctions.Reg269

/-! ## Regimes and duration -/

/-- The three thematic regimes modelled. -/
inductive Regime where
  /-- Regulation (EU) 2018/1542, chemical weapons. -/
  | chemical
  /-- Regulation (EU) 2019/796, cyber-attacks. -/
  | cyber
  /-- Regulation (EU) 2020/1998, serious human rights violations and abuses. -/
  | humanRights
  deriving DecidableEq, Repr

/-- The date until which the CFSP Decision applies: Decision 2018/1544 Art. 8(1) (as replaced
    by Decision 2026/2286), Decision 2019/797 Art. 10, Decision 2020/1999 Art. 10(1) (as
    replaced by Decision 2026/2664). -/
def Regime.decisionEnd : Regime → Date
  | .chemical => ⟨2031, 10, 30⟩
  | .cyber => ⟨2028, 5, 18⟩
  | .humanRights => ⟨2031, 12, 8⟩

/-- The date until which the measures apply to the persons listed (same provisions). -/
def Regime.listingsEnd : Regime → Date
  | .chemical => ⟨2027, 10, 30⟩
  | .cyber => ⟨2027, 5, 18⟩
  | .humanRights => ⟨2027, 12, 8⟩

/-- The previous end dates of the listings, before the 2026 renewals (Decision 2026/2286
    recital 2: "applies until 16 October 2026"; Decision 2020/1999 Art. 10(1) before
    Decision 2026/2664: 8 December 2026; Decision 2019/797 Art. 10 as replaced by Decision
    (CFSP) 2025/887: 18 May 2026, before Decision (CFSP) 2026/1079 of 11 May 2026). -/
def Regime.previousListingsEnd : Regime → Date
  | .chemical => ⟨2026, 10, 16⟩
  | .cyber => ⟨2026, 5, 18⟩
  | .humanRights => ⟨2026, 12, 8⟩

/-- The listings never outlast the framework Decision. -/
theorem listingsEnd_le_decisionEnd (r : Regime) : r.listingsEnd ≤ r.decisionEnd := by
  cases r <;> decide

/-- Every 2026 renewal extended the listings: a renewal only adds time. -/
theorem renewal_extends (r : Regime) : r.previousListingsEnd < r.listingsEnd := by
  cases r <;> decide

/-- Art. 12(4) (chemical), 13(4) (cyber), 14(4) (human rights): review of Annex I at least
    every 12 months. -/
def reviewMonths : Nat := 12

/-- The person, listed on `listedOn` and not delisted, is subject to the freeze on `d`: the
    listing is not yet expired. Reuses `Reg269.Listing`. -/
def subjectOn (r : Regime) (l : Listing) (d : Date) : Bool :=
  l.activeOn d r.listingsEnd

/-- Without a renewal, nobody remains listed after the listings' end date. -/
theorem not_subject_after_end (r : Regime) (l : Listing) {d : Date}
    (h : r.listingsEnd < d) : subjectOn r l d = false :=
  not_active_after_end l h

/-! ## Listing criteria -/

/-- Art. 2(3) (chemical), 3(3) (cyber, human rights): points (a) to (c). -/
inductive Criterion where
  /-- (a) responsible for the conduct: for chemical weapons, also providing financial,
      technical or material support for, or being otherwise involved in, manufacturing,
      acquiring, possessing, developing, transporting, stockpiling, transferring, using or
      preparing to use chemical weapons. -/
  | responsible
  /-- (b) chemical: assisting, encouraging or inducing an activity of (a) and thereby causing
      or contributing to a danger that it is carried out; cyber and human rights: providing
      financial, technical or material support for, or otherwise being involved in, the
      conduct, including by planning, directing, assisting, preparing, facilitating or
      encouraging it (cyber: "whether by action or omission"). -/
  | support
  /-- (c) associated with persons covered by (a) or (b). -/
  | associated
  deriving DecidableEq, Repr

/-- Art. 2(3)(b) (chemical): inducement is a criterion only if it causes or contributes to a
    danger that the activity is carried out; for the other regimes the support criterion has no
    such condition. -/
def criterionMet (r : Regime) (c : Criterion) (conduct dangerCaused : Bool) : Bool :=
  match r, c with
  | .chemical, .support => conduct && dangerCaused
  | _, _ => conduct

/-- Art. 2(3)(b) (chemical): encouragement without any resulting danger is not a criterion. -/
theorem chemical_inducement_needs_danger :
    criterionMet .chemical .support true false = false := rfl

/-! ## Cyber-attacks: field of application (Reg. 2019/796 Art. 1 and 2) -/

/-- Art. 1(3): the actions that may constitute a cyber-attack. -/
inductive CyberAction where
  /-- (a) access to information systems. -/
  | access
  /-- (b) information system interference (Art. 1(7)(b)). -/
  | systemInterference
  /-- (c) data interference, including theft of data, funds, economic resources or
      intellectual property (Art. 1(7)(c)). -/
  | dataInterference
  /-- (d) data interception (Art. 1(7)(d)). -/
  | interception
  deriving DecidableEq, Repr

/-- Art. 2: factors determining whether a cyber-attack has a significant effect. -/
structure EffectFactors where
  /-- (a) scope, scale, impact or severity of disruption. -/
  disruption : Bool := false
  /-- (b) number of persons affected. -/
  personsAffected : Bool := false
  /-- (c) number of Member States concerned. -/
  memberStates : Bool := false
  /-- (d) economic loss, such as large-scale theft. -/
  economicLoss : Bool := false
  /-- (e) economic benefit gained by the perpetrator. -/
  perpetratorBenefit : Bool := false
  /-- (f) amount or nature of data stolen, scale of data breaches. -/
  dataStolen : Bool := false
  /-- (g) nature of commercially sensitive data accessed. -/
  sensitiveData : Bool := false

/-- At least one factor of Art. 2 is present. -/
def EffectFactors.any (f : EffectFactors) : Bool :=
  f.disruption || f.personsAffected || f.memberStates || f.economicLoss
    || f.perpetratorBenefit || f.dataStolen || f.sensitiveData

/-- What the Council has to establish under Art. 1. -/
structure CyberIncident where
  actions : List CyberAction
  /-- Art. 1(3): duly authorised by the owner or another right holder. -/
  authorisedByOwner : Bool := false
  /-- Art. 1(3): permitted under the law of the Union or of the Member State concerned. -/
  permittedByLaw : Bool := false
  /-- Art. 1(1): an attempt (then a potentially significant effect suffices). -/
  attempted : Bool := false
  factors : EffectFactors := {}
  /-- Art. 1(2)(a) to (d): originates or is carried out from outside the Union, uses
      infrastructure outside the Union, is carried out by a person established or operating
      outside the Union, or with the support, at the direction or under the control of such a
      person. -/
  externalOrigin : Bool := false
  /-- Art. 1(4): affects information systems relating to critical infrastructure, essential
      services, critical State functions, classified information or government emergency
      response teams of a Member State. -/
  threatensMemberState : Bool := false
  /-- Art. 1(5): directed at Union institutions, bodies, delegations, CSDP missions or special
      representatives. -/
  threatensUnion : Bool := false
  /-- Art. 1(6): directed at a third State or an international organisation. -/
  againstThirdState : Bool := false
  /-- Art. 1(6): the Council deems measures necessary for the CFSP objectives of Art. 21 TEU. -/
  cfspNecessary : Bool := false

/-- Art. 1(3): the actions are a cyber-attack where they are not duly authorised by the right
    holder, or are not permitted by law (either suffices). -/
def CyberIncident.isAttack (c : CyberIncident) : Bool :=
  !c.actions.isEmpty && (!c.authorisedByOwner || !c.permittedByLaw)

/-- Art. 1(1) and 2. Assumption: the factors of Art. 2 are non-exhaustive ("include"), but the
    Council's finding of significant (or, for attempts, potentially significant) effect must
    rest on at least one of them; the model requires one. -/
def CyberIncident.significant (c : CyberIncident) : Bool := c.factors.any

/-- Art. 1: the incident falls within the field of application of the Regulation. -/
def CyberIncident.inScope (c : CyberIncident) : Bool :=
  c.isAttack && c.significant
    && ((c.externalOrigin && (c.threatensMemberState || c.threatensUnion))
        || (c.againstThirdState && c.cfspNecessary))

/-- Art. 1(3): a penetration test authorised by the owner and permitted by law is not a
    cyber-attack, whatever its effect. -/
theorem authorised_lawful_not_attack (c : CyberIncident) (h1 : c.authorisedByOwner = true)
    (h2 : c.permittedByLaw = true) : c.inScope = false := by
  simp [CyberIncident.inScope, CyberIncident.isAttack, h1, h2]

/-- Art. 1(1), (2): an attack on a Member State that is purely internal (no external element)
    and not directed at a third State is outside the Regulation. -/
theorem internal_attack_outside (c : CyberIncident) (h1 : c.externalOrigin = false)
    (h2 : c.againstThirdState = false) : c.inScope = false := by
  simp [CyberIncident.inScope, h1, h2]

/-! ## Human rights: violations covered (Reg. 2020/1998 Art. 2) -/

/-- Art. 2(1). -/
inductive Violation where
  /-- (a) genocide. -/
  | genocide
  /-- (b) crimes against humanity. -/
  | crimesAgainstHumanity
  /-- (c)(i) torture and other cruel, inhuman or degrading treatment or punishment. -/
  | torture
  /-- (c)(ii) slavery. -/
  | slavery
  /-- (c)(iii) extrajudicial, summary or arbitrary executions and killings. -/
  | executions
  /-- (c)(iv) enforced disappearance. -/
  | enforcedDisappearance
  /-- (c)(v) arbitrary arrests or detentions. -/
  | arbitraryDetention
  /-- (d)(i) trafficking in human beings, abuses by migrant smugglers. -/
  | trafficking
  /-- (d)(ii) sexual and gender-based violence. -/
  | sexualViolence
  /-- (d)(iii) freedom of peaceful assembly and of association. -/
  | assembly
  /-- (d)(iv) freedom of opinion and expression. -/
  | expression
  /-- (d)(v) freedom of religion or belief. -/
  | religion
  /-- (d) other violations or abuses ("including but not limited to"). -/
  | otherAbuse
  deriving DecidableEq, Repr

/-- Points (a) to (c) are covered as such; point (d) only in so far as the violations are
    widespread, systematic or otherwise of serious concern for the CFSP objectives. -/
def Violation.qualifiedOnly : Violation → Bool
  | .trafficking | .sexualViolence | .assembly | .expression | .religion | .otherAbuse => true
  | _ => false

/-- Art. 2(1)(d): the qualifiers. -/
structure Gravity where
  widespread : Bool := false
  systematic : Bool := false
  seriousConcern : Bool := false

/-- Art. 2(1): the violation is within the Regulation. -/
def covered (v : Violation) (g : Gravity) : Bool :=
  !v.qualifiedOnly || g.widespread || g.systematic || g.seriousConcern

/-- Art. 2(3): State actors, actors exercising effective control or authority over a
    territory, and other non-State actors (subject to Art. 1(4) of Decision 2020/1999). -/
inductive Actor where
  | state
  | territorialControl
  | nonState
  deriving DecidableEq, Repr

/-- Art. 2(1)(c): torture is covered even if isolated. -/
theorem torture_always_covered (g : Gravity) : covered .torture g = true := rfl

/-- Art. 2(1)(d): an isolated violation of freedom of expression, neither widespread,
    systematic nor of serious concern, is not covered. -/
theorem isolated_expression_not_covered : covered .expression {} = false := rfl

/-! ## Grounds for releasing or making available funds -/

/-- Grounds common to the three Regulations. -/
inductive Ground where
  /-- Point (a): basic needs of the listed person and dependent family members. -/
  | basicNeeds
  /-- Point (b): reasonable professional fees and expenses for legal services. -/
  | legalFees
  /-- Point (c): fees for routine holding or maintenance. -/
  | holdingFees
  /-- Point (d): extraordinary expenses, notified at least two weeks before. -/
  | extraordinaryExpenses
  /-- Point (e): diplomatic or consular missions, international organisations. -/
  | diplomatic
  /-- Humanitarian exemption (Art. 2a(1), 4a(1), 5(-1)): no authorisation needed. -/
  | humanitarianExemption
  /-- Humanitarian authorisation (Art. 2a(2), 4a(2), 5(1)). -/
  | humanitarianAuthorisation
  /-- Prior judicial, administrative or arbitral decision (Art. 4, 5, 6). -/
  | priorDecision
  /-- Payment due under a prior contract (Art. 5, 6, 7). -/
  | priorContract
  /-- Crediting of frozen accounts (Art. 6, 7, 8): exemption, additions frozen. -/
  | crediting
  deriving DecidableEq, Repr

/-- Exemptions apply by law; every other ground needs an authorisation. -/
def Ground.isExemption : Ground → Bool
  | .humanitarianExemption | .crediting => true
  | _ => false

/-- The organisation carrying out humanitarian activities. -/
inductive HumanitarianActor where
  /-- Pillar-assessed organisation or agency with a financial framework partnership agreement,
      acting as a humanitarian partner of the Union (chemical, Art. 2a(1)). -/
  | pillarAssessedPartner
  /-- (a) the United Nations, its programmes, funds, specialised agencies. -/
  | unitedNations
  /-- (b) international organisations. -/
  | internationalOrganisation
  /-- (c) humanitarian organisations with UNGA observer status and their members. -/
  | unObserver
  /-- (d) NGOs participating in UN response plans, appeals or clusters. -/
  | unPlanNgo
  /-- (e) holders of the Humanitarian Partnership Certificate, or organisations certified or
      recognised by a Member State. -/
  | certified
  /-- (f) Member States' specialised agencies. -/
  | memberStateAgency
  /-- (g) employees, grantees, subsidiaries or implementing partners of (a) to (f), acting in
      that capacity. -/
  | implementingPartner
  /-- Any other actor. -/
  | other
  deriving DecidableEq, Repr

/-- The actors covered by the humanitarian exemption of each regime. Assumption: for the
    chemical regime only pillar-assessed partners qualify, even if they also fall in a
    category of the 2023/331 model; for cyber and human rights the categories (a) to (g)
    apply and a pillar-assessed partner qualifies only through one of them (the model treats
    it as not qualifying by itself). -/
def Regime.exemptActor : Regime → HumanitarianActor → Bool
  | .chemical, a => a == .pillarAssessedPartner
  | _, .pillarAssessedPartner | _, .other => false
  | _, _ => true

/-- Time limit, in weeks, to inform the other Member States and the Commission of a
    humanitarian authorisation: Art. 2a(4) (chemical) two weeks, Art. 4a(4) (cyber) and
    Art. 5(2) (human rights) four weeks. -/
def Regime.humanitarianInformWeeks : Regime → Nat
  | .chemical => 2
  | .cyber | .humanRights => 4

/-- Time limit, in weeks, to inform of the other authorisations: Art. 3(2), 4(2), 5(2)
    (chemical), 4(2), 5(2), 6(2) (cyber), 4(2), 6(2), 7(2) (human rights): two weeks. -/
def otherInformWeeks : Nat := 2

/-- Working days after which a humanitarian authorisation is deemed granted (Art. 2a(3),
    4a(3), 5(1a)). -/
def silenceWorkingDays : Nat := 5

/-- A request to release frozen funds, or to make funds available, to or for a listed
    person. -/
structure Request where
  regime : Regime
  ground : Ground
  /-- Date of listing of the person concerned. -/
  listedOn : Date
  /-- The competent authority has authorised (including a deemed grant). -/
  authorised : Bool := false
  authorisedOn : Option Date := none
  /-- Point (d): notification to the other Member States and the Commission. -/
  notifiedOn : Option Date := none
  /-- Prior-decision ground: the decision relied on. -/
  decision : Option Decision := none
  /-- The decision or payment benefits a listed person (prior-decision ground point (c);
      prior-contract ground point (b), payment in breach of the making-available ban). -/
  benefitsListed : Bool := false
  /-- Prior-decision ground point (d): recognition not contrary to public policy. -/
  publicPolicyOk : Bool := true
  /-- Prior-decision ground point (b): used exclusively for the claims secured. -/
  limitedToClaims : Bool := true
  /-- Prior-contract ground: date of the contract, or when the obligation arose. -/
  contractOn : Option Date := none
  /-- Crediting: additions are frozen. -/
  additionsFrozen : Bool := true
  /-- Humanitarian grounds: the actor carrying out the activity. -/
  actor : HumanitarianActor := .other
  /-- Human rights Art. 5(-1a): the listed person is marked with an asterisk in Annex I. -/
  asterisk : Bool := false
  /-- The humanitarian exemption only lifts the ban on making available (Art. 2a(1):
      "Article 2(2) shall not apply"; Art. 4a(1) and 5(-1): "the making available"); it never
      releases frozen funds. -/
  releasesFrozenFunds : Bool := false
  /-- The purpose required by the ground, as determined by the competent authority or the
      operator (exclusively humanitarian purposes for chemical weapons; timely delivery of
      humanitarian assistance or support for basic human needs for the others). -/
  purposeShown : Bool := true

/-- Point (d): notification at least two weeks before the authorisation. -/
def notifiedInTime (r : Request) : Bool :=
  match r.notifiedOn, r.authorisedOn with
  | some n, some a => decide (n.toDays + 14 ≤ a.toDays)
  | _, _ => false

/-- The substantive conditions of the ground, other than the authorisation. -/
def conditions (r : Request) : Bool :=
  match r.ground with
  | .extraordinaryExpenses => r.purposeShown && notifiedInTime r
  | .humanitarianExemption =>
      r.purposeShown && r.regime.exemptActor r.actor && !r.releasesFrozenFunds
        && !(r.regime == .humanRights && r.asterisk)
  | .priorDecision =>
      decisionQualifies r.listedOn r.decision && r.limitedToClaims && !r.benefitsListed
        && r.publicPolicyOk
  | .priorContract =>
      (match r.contractOn with | some c => decide (c < r.listedOn) | none => false)
        && !r.benefitsListed
  | .crediting => r.additionsFrozen
  | _ => r.purposeShown

/-- The release or making available is lawful. -/
def permitted (r : Request) : Bool :=
  conditions r && (r.ground.isExemption || r.authorised)

/-- Derogations need an authorisation: the conditions alone never suffice. -/
theorem derogation_requires_authorisation (r : Request) (hg : r.ground.isExemption = false)
    (h : permitted r = true) : r.authorised = true := by
  simp [permitted, hg] at h; exact h.2

/-- An authorisation never makes lawful what the conditions exclude. -/
theorem permitted_conditions (r : Request) (h : permitted r = true) : conditions r = true := by
  simp only [permitted, Bool.and_eq_true] at h; exact h.1

/-- Art. 5(-1a) (human rights): the humanitarian exemption never covers a person marked with
    an asterisk, whoever the actor. -/
theorem asterisk_excludes_exemption (r : Request) (hr : r.regime = .humanRights)
    (hg : r.ground = .humanitarianExemption) (ha : r.asterisk = true) :
    permitted r = false := by
  simp [permitted, conditions, hr, hg, ha]

/-- Art. 5(1) (human rights): for a person marked with an asterisk, the humanitarian route is
    the authorisation, which the asterisk does not exclude. -/
theorem asterisk_authorisation_possible (r : Request) (hg : r.ground = .humanitarianAuthorisation)
    (ha : r.authorised = true) (hp : r.purposeShown = true) : permitted r = true := by
  simp [permitted, conditions, hg, ha, hp]

/-- Art. 2a(1) (chemical): a UN agency that is not a pillar-assessed partner is not exempt,
    whereas it is under Art. 4a(1)(a) (cyber) and Art. 5(-1)(a) (human rights). -/
theorem un_agency_exempt_differs :
    Regime.exemptActor .chemical .unitedNations = false ∧
    Regime.exemptActor .cyber .unitedNations = true ∧
    Regime.exemptActor .humanRights .unitedNations = true := ⟨rfl, rfl, rfl⟩

/-- The humanitarian exemption never releases frozen funds: that needs an authorisation. -/
theorem exemption_does_not_release (r : Request) (hg : r.ground = .humanitarianExemption)
    (h : r.releasesFrozenFunds = true) : permitted r = false := by
  simp [permitted, conditions, hg, h]

/-- Prior-decision ground point (a): an arbitral award rendered on or after the listing date
    cannot be relied on, even with an authorisation. -/
theorem late_award_excluded (r : Request) (hg : r.ground = .priorDecision) {d : Date}
    (hd : r.decision = some ⟨.arbitral, d⟩) (hlate : r.listedOn ≤ d) : permitted r = false := by
  have : ¬ d < r.listedOn := by
    show ¬ d.toDays < r.listedOn.toDays
    have : r.listedOn.toDays ≤ d.toDays := hlate; omega
  simp [permitted, conditions, hg, hd, decisionQualifies, this]

/-- Prior-contract ground: a contract concluded on or after the listing date never
    qualifies. -/
theorem later_contract_excluded (r : Request) (hg : r.ground = .priorContract) {c : Date}
    (hc : r.contractOn = some c) (hlate : r.listedOn ≤ c) : permitted r = false := by
  have : ¬ c < r.listedOn := by
    show ¬ c.toDays < r.listedOn.toDays
    have : r.listedOn.toDays ≤ c.toDays := hlate; omega
  simp [permitted, conditions, hg, hc, this]

/-- Point (d): an authorisation for extraordinary expenses less than two weeks after the
    notification is not lawful. -/
theorem extraordinary_two_weeks (r : Request) (hg : r.ground = .extraordinaryExpenses)
    {n a : Date} (hn : r.notifiedOn = some n) (ha : r.authorisedOn = some a)
    (h : a.toDays < n.toDays + 14) : permitted r = false := by
  have : ¬ n.toDays + 14 ≤ a.toDays := by omega
  simp [permitted, conditions, hg, notifiedInTime, hn, ha, this]

/-! ## Time limits -/

/-- The day by which the Member State informs the others and the Commission of an
    authorisation granted on `granted` (Reg. 1182/71 applied to periods in weeks). -/
def informDeadline (hol : List Date) (r : Regime) (g : Ground) (granted : Date) : Nat :=
  match g with
  | .humanitarianAuthorisation => periodEnd hol granted (.weeks r.humanitarianInformWeeks)
  | _ => periodEnd hol granted (.weeks otherInformWeeks)

/-- The humanitarian notification period of the cyber and human rights regimes (four weeks)
    is never shorter than that of the chemical regime (two weeks). -/
theorem humanitarian_inform_weeks_order (r : Regime) :
    Regime.humanitarianInformWeeks .chemical ≤ r.humanitarianInformWeeks := by
  cases r <;> decide

/-- Art. 2a(3), 4a(3), 5(1a): the humanitarian authorisation is deemed granted unless the
    authority reacts within 5 working days of receipt (reuses `Reg269.deemedGranted`, which
    counts the same 5 working days). -/
def humanitarianDeemedGranted (hol : List Date) (receipt : Date) (reaction : Option Date) :
    Bool :=
  deemedGranted hol receipt reaction

/-- A reaction within the 5 working days prevents the deemed grant. -/
theorem reaction_in_time_blocks (hol : List Date) (receipt r : Date)
    (h : r.toDays ≤ silenceEnd hol receipt) :
    humanitarianDeemedGranted hol receipt (some r) = false :=
  Reg269.reaction_in_time_blocks hol receipt r h

/-! ## No claims (Art. 10, 11, 12) -/

/-- A claim in connection with a contract or transaction. -/
structure Claim where
  /-- The performance was affected, directly or indirectly, in whole or in part, by the
      measures. -/
  affected : Bool
  /-- Point (a): made by a listed person. -/
  byListed : Bool := false
  /-- Point (b): made by a person acting through or on behalf of a listed person. -/
  onBehalfOfListed : Bool := false
  /-- Paragraph 2: the claimant has proved that satisfying the claim is not prohibited. -/
  provedNotProhibited : Bool := false

/-- Paragraph 1: the claim is barred. -/
def Claim.barred (c : Claim) : Bool := c.affected && (c.byListed || c.onBehalfOfListed)

/-- Paragraph 2: in enforcement proceedings the burden of proof is on the claimant: the claim
    is enforced only if it is proved not to be barred. Assumption: the proof succeeds only for
    a claim that is in fact not barred. -/
def Claim.enforceable (c : Claim) : Bool := c.provedNotProhibited && !c.barred

/-- Paragraph 2: without proof, no enforcement, even of a claim that is not barred. -/
theorem no_proof_no_enforcement (c : Claim) (h : c.provedNotProhibited = false) :
    c.enforceable = false := by simp [Claim.enforceable, h]

/-- Paragraph 1: a listed claimant never enforces a claim affected by the measures. -/
theorem listed_claim_barred (c : Claim) (ha : c.affected = true) (hl : c.byListed = true) :
    c.enforceable = false := by simp [Claim.enforceable, Claim.barred, ha, hl]

/-! ## Owned or controlled entities -/

/-- Art. 2(1) (chemical), 3(1) (cyber, human rights): funds "owned, held or controlled" by a
    listed person are frozen. With the Best Practices (2024) the test is that of
    `Ownership.frozen` (50 % or more, aggregation, control). -/
def frozenEntity (N : Ownership.Network) (e : Nat) : Bool := Ownership.frozen N e

/-- A listed person's funds are frozen. -/
theorem listed_entity_frozen (N : Ownership.Network) {e : Nat} (h : N.listed e = true) :
    frozenEntity N e = true := Ownership.listed_frozen N h

/-! ## Implementing acts not yet consolidated (Reg. 2020/1998) -/

/-- Implementing Regulation 2026/2569: entities added under heading B, with their numbers. -/
def added2026_2569 : List Nat := [46, 47, 48, 49]

/-- Date of listing of the entities added by Implementing Regulation 2026/2569 (in force on
    the date of publication, 16 November 2026, Art. 2). -/
def listed2026_2569 : Date := ⟨2026, 11, 16⟩

/-- Implementing Regulation 2026/2665: entries of natural persons updated (section A). -/
def updated2026_2665A : List Nat := [2, 3, 6, 7, 8, 9, 27, 43, 89, 99, 101, 103]

/-- Implementing Regulation 2026/2665 enters into force on the day following its publication
    (OJ L, 2.12.2026): 3 December 2026. -/
def inForce2026_2665 : Date := ⟨2026, 12, 3⟩

/-- 2026/2569 added four entities, and 2026/2665 updated twelve natural persons. -/
theorem implementing_counts : added2026_2569.length = 4 ∧ updated2026_2665A.length = 12 :=
  ⟨rfl, rfl⟩

/-- The four Haitian gangs listed on 16 November 2026 are subject to the freeze until
    8 December 2027 unless renewed, and no longer after. -/
theorem haiti_listing_window :
    subjectOn .humanRights { listedOn := listed2026_2569 } ⟨2027, 12, 8⟩ = true ∧
    subjectOn .humanRights { listedOn := listed2026_2569 } ⟨2027, 12, 9⟩ = false := by
  decide

end EuLaw.Sanctions.Thematic

/-!
# Directive (EU) 2024/1226: criminal offences for violating Union restrictive measures

Model of the minimum rules of the Directive (ELI <http://data.europa.eu/eli/dir/2024/1226/oj>):
the offences (Art. 3), the optional EUR 10 000 threshold and aggregation (Art. 3(2)), serious
negligence (Art. 3(3)), the carve-outs for legal professionals and humanitarian assistance
(Art. 3(4), (5)), attempt (Art. 4(2)), the minimum maximum terms of imprisonment (Art. 5(3),
(4)), fines for legal persons (Art. 7(2)), aggravating and mitigating circumstances (Art. 8,
9), limitation periods (Art. 11), jurisdiction (Art. 12) and the dates (Art. 19 to 21).

Amounts are in euro cents. Turnover-based fines are computed in basis points of turnover,
rounded down (a floor on the maximum: rounding down favours no one, the Member State may set
a higher maximum).

Assumptions:
* A Member State may decline the EUR 10 000 threshold (it is an option, "may provide");
  the parameter `usesThreshold` says whether it did.
* The minimum maximum terms are Union floors: a Member State may provide higher maxima.
* The value of a series of linked conduct of the same kind by the same offender is the sum
  of the values (Art. 3(2) last subparagraph, Art. 5(4)).
* Art. 7(2): the Member State chooses between the turnover-based floor and the fixed floor
  ("or"); the turnover year (preceding the offence or preceding the decision) is an input.

Status on 11 December 2026: transposition deadline 20 May 2025 (Art. 20(1)) has passed; the
Commission's compliance report is due by 20 May 2027 (Art. 19(1)) and the evaluation by
20 May 2030 (Art. 19(2)). No amendment and no pending proposal to amend.

Not modelled: freezing and confiscation (Art. 10, by reference to Directive 2014/42/EU),
investigative tools (Art. 13), whistleblowers (Art. 14), coordination and cooperation
(Art. 15, 16), statistics (Art. 17), the amendment of Directive 2018/1673 (Art. 18, adding
"violation of Union restrictive measures" as point (w) of Art. 2(1)).
-/

namespace EuLaw.Sanctions.Directive2024_1226

open EuLaw.Time

/-! ## Offences (Art. 3(1)) -/

/-- Art. 3(1), points (a) to (i), with (h) split into (i) to (iv). -/
inductive Offence where
  /-- (a) making funds or economic resources available to a designated person. -/
  | makingAvailable
  /-- (b) failing to freeze. -/
  | failingToFreeze
  /-- (c) enabling designated persons to enter or transit. -/
  | enablingEntry
  /-- (d) transactions with a third State or its bodies, including public contracts. -/
  | thirdStateTransactions
  /-- (e) trading, importing, exporting, transporting goods, brokering, technical assistance. -/
  | goods
  /-- (f) financial services or financial activities. -/
  | financialServices
  /-- (g) other services. -/
  | otherServices
  /-- (h)(i) using, transferring or disposing of frozen funds to conceal them. -/
  | concealment
  /-- (h)(ii) false or misleading information concealing the ultimate owner. -/
  | falseInformation
  /-- (h)(iii) failing by a designated person to report own funds. -/
  | failingToReportOwn
  /-- (h)(iv) failing to provide information obtained in a professional duty. -/
  | failingToInform
  /-- (i) breaching the conditions of an authorisation. -/
  | breachingAuthorisation
  deriving DecidableEq, Repr

/-- What the value of the conduct is measured on (Art. 3(2)). -/
inductive ValueBasis where
  /-- Funds or economic resources (points (a), (b), (h)). -/
  | funds
  /-- Goods, services, transactions or activities (points (d) to (g), (i)). -/
  | goodsServices
  /-- No value threshold (point (c)). -/
  | none
  deriving DecidableEq, Repr

def Offence.basis : Offence → ValueBasis
  | .makingAvailable | .failingToFreeze | .concealment | .falseInformation
  | .failingToReportOwn | .failingToInform => .funds
  | .enablingEntry => .none
  | _ => .goodsServices

/-- Art. 3(2)(a), (b): EUR 10 000, in cents. -/
def threshold : Nat := 1_000_000

/-- Art. 5(3): EUR 100 000, in cents. -/
def aggravatedValue : Nat := 10_000_000

/-- Art. 3(2): the conduct may be left outside criminal law below EUR 10 000. -/
def Offence.thresholdApplies (o : Offence) : Bool := o.basis != .none

/-- Art. 3(2) last subparagraph, Art. 5(4): a series of linked conduct of the same kind by the
    same offender is aggregated (points (a), (b), (d) to (i): every point except (c)). -/
def Offence.aggregable (o : Offence) : Bool := o != .enablingEntry

/-- One act of a series. -/
structure Act where
  offence : Offence
  /-- Value in euro cents on the date of the conduct. -/
  value : Nat
  offender : Nat
  /-- The act is linked to the others of the series. -/
  linked : Bool := true

/-- The aggregated value of a series, for the first act's offence and offender: only linked
    acts of the same kind by the same offender count. -/
def seriesValue (o : Offence) (offender : Nat) : List Act → Nat
  | [] => 0
  | a :: as =>
      (if a.offence = o ∧ a.offender = offender ∧ a.linked = true then a.value else 0)
        + seriesValue o offender as

/-- The value relevant for the thresholds: the series value for aggregable offences, the
    value of the single act otherwise. -/
def relevantValue (a : Act) (series : List Act) : Nat :=
  if a.offence.aggregable then max a.value (seriesValue a.offence a.offender series)
  else a.value

/-- The mental element of Art. 3. -/
structure MentalElement where
  intentional : Bool := false
  seriousNegligence : Bool := false

/-- Circumstances of a case. -/
structure Case where
  act : Act
  /-- The other acts of the series (including or not the act itself). -/
  series : List Act := []
  mind : MentalElement := {}
  /-- Point (e) concerns items of the Common Military List or dual-use items of Annexes I and
      IV to Regulation (EU) 2021/821. -/
  listedItems : Bool := false
  /-- Art. 3(5): humanitarian assistance or support for basic human needs provided in
      accordance with impartiality, humanity, neutrality and independence. -/
  humanitarian : Bool := false

/-- Art. 3(1), (3): the mental element required at least. Intent always suffices; serious
    negligence suffices for point (e) at least for listed military and dual-use items. -/
def mentalOk (c : Case) : Bool :=
  c.mind.intentional
    || (c.act.offence == .goods && c.listedItems && c.mind.seriousNegligence)

/-- Art. 3: the conduct must be criminalised in every Member State: the mental element is
    met, it is not humanitarian assistance (Art. 3(5)), and, where the Member State uses the
    option of Art. 3(2), the value reaches EUR 10 000. -/
def mustCriminalise (usesThreshold : Bool) (c : Case) : Bool :=
  mentalOk c && !c.humanitarian
    && !(usesThreshold && c.act.offence.thresholdApplies
          && decide (relevantValue c.act c.series < threshold))

/-- Art. 3(2): point (c) (enabling entry) is never below a threshold. -/
theorem entry_no_threshold (c : Case) (h : c.act.offence = .enablingEntry) :
    mustCriminalise true c = mustCriminalise false c := by
  simp [mustCriminalise, Offence.thresholdApplies, Offence.basis, h]

/-- Art. 3(2): a Member State that does not use the option criminalises every intentional
    violation, whatever its value. -/
theorem no_threshold_all_values (c : Case) (hi : c.mind.intentional = true)
    (hh : c.humanitarian = false) : mustCriminalise false c = true := by
  simp [mustCriminalise, mentalOk, hi, hh]

/-- Art. 3(5): humanitarian assistance is never required to be criminalised. -/
theorem humanitarian_not_criminalised (u : Bool) (c : Case) (h : c.humanitarian = true) :
    mustCriminalise u c = false := by
  simp [mustCriminalise, h]

/-- Art. 3(3): serious negligence alone does not require criminalisation of making funds
    available (point (a)). -/
theorem negligent_making_available (c : Case) (h : c.act.offence = .makingAvailable)
    (hi : c.mind.intentional = false) (u : Bool) : mustCriminalise u c = false := by
  simp [mustCriminalise, mentalOk, h, hi]

/-- Seriously negligent export of a dual-use item listed in Annex I to Regulation 2021/821,
    worth EUR 5 000 (a single act), may stay outside criminal law in a Member State that uses
    the threshold, but not in one that does not. -/
theorem negligent_dual_use_threshold :
    let c : Case := { act := { offence := .goods, value := 500_000, offender := 1 },
                      mind := { seriousNegligence := true }, listedItems := true }
    mustCriminalise true c = false ∧ mustCriminalise false c = true := by
  decide

/-- Art. 3(2) last subparagraph: aggregation never lowers the relevant value. -/
theorem relevantValue_ge (a : Act) (s : List Act) : a.value ≤ relevantValue a s := by
  unfold relevantValue; split <;> omega

/-! ## Attempt (Art. 4(2)) -/

/-- Art. 4(2): attempt is punishable for points (a), (c) to (g), (h)(i) and (ii). Not for
    (b), (h)(iii), (h)(iv) and (i). Inciting, aiding and abetting are punishable for all
    (Art. 4(1)). -/
def Offence.attemptPunishable : Offence → Bool
  | .failingToFreeze | .failingToReportOwn | .failingToInform | .breachingAuthorisation => false
  | _ => true

/-- Omissions (failing to freeze, failing to report) carry no attempt liability. -/
theorem omissions_no_attempt :
    Offence.attemptPunishable .failingToFreeze = false ∧
    Offence.attemptPunishable .failingToReportOwn = false := ⟨rfl, rfl⟩

/-! ## Imprisonment (Art. 5) -/

/-- Art. 5(3): the minimum, in years, of the maximum term of imprisonment that the Member
    State must provide; `none` where Art. 5(2) only requires "a maximum penalty of
    imprisonment". `value` is the relevant value (Art. 5(4)) in cents. -/
def minMaxPrison (o : Offence) (value : Nat) (listedItems : Bool) : Option Nat :=
  match o with
  | .failingToReportOwn | .failingToInform =>
      if aggravatedValue ≤ value then some 1 else none
  | .makingAvailable | .failingToFreeze | .concealment | .falseInformation =>
      if aggravatedValue ≤ value then some 5 else none
  | .enablingEntry => some 3
  | .goods => if listedItems || aggravatedValue ≤ value then some 5 else none
  | _ => if aggravatedValue ≤ value then some 5 else none

/-- Art. 5(3)(c): enabling entry always carries a maximum of at least three years. -/
theorem entry_three_years (v : Nat) (b : Bool) : minMaxPrison .enablingEntry v b = some 3 := rfl

/-- Art. 5(3)(e): for military or dual-use items the five-year floor applies irrespective of
    value. -/
theorem listed_items_five_years (v : Nat) : minMaxPrison .goods v true = some 5 := rfl

/-- Art. 5(3)(b): making EUR 99 999.99 available sets no floor; EUR 100 000 sets five years. -/
theorem hundred_thousand_boundary :
    minMaxPrison .makingAvailable 9_999_999 false = none ∧
    minMaxPrison .makingAvailable 10_000_000 false = some 5 := ⟨rfl, rfl⟩

/-- The floors are monotone in value: a higher value never lowers the floor. -/
theorem minMaxPrison_mono (o : Offence) {v w : Nat} (b : Bool) (h : v ≤ w) (n : Nat)
    (hv : minMaxPrison o v b = some n) : minMaxPrison o w b = some n := by
  have key : aggravatedValue ≤ v → aggravatedValue ≤ w := fun h' => Nat.le_trans h' h
  cases o <;> cases b <;> simp only [minMaxPrison, Bool.true_or, Bool.false_or] at hv ⊢ <;>
    (try split at hv) <;> (try split) <;> simp_all

/-- No floor ever exceeds five years. -/
theorem minMaxPrison_le_five (o : Offence) (v : Nat) (b : Bool) (n : Nat)
    (h : minMaxPrison o v b = some n) : n ≤ 5 := by
  cases o <;> simp only [minMaxPrison] at h <;> (try split at h) <;> (try split at h) <;>
    simp_all <;> omega

/-! ## Fines for legal persons (Art. 7(2)) -/

/-- The two tiers of Art. 7(2): (a) points (h)(iii), (iv); (b) all other offences of
    Art. 3(1). -/
def Offence.lowerTier (o : Offence) : Bool :=
  o == .failingToReportOwn || o == .failingToInform

/-- Turnover share, in basis points: 1 % (tier (a)) or 5 % (tier (b)). -/
def Offence.turnoverBp (o : Offence) : Nat := if o.lowerTier then 100 else 500

/-- Fixed amount, in cents: EUR 8 000 000 (tier (a)) or EUR 40 000 000 (tier (b)). -/
def Offence.fixedFloor (o : Offence) : Nat := if o.lowerTier then 800_000_000 else 4_000_000_000

/-- The Member State's choice under Art. 7(2). -/
inductive FineMethod where
  /-- Points (a)(i), (b)(i): a percentage of total worldwide turnover. -/
  | turnover
  /-- Points (a)(ii), (b)(ii): a fixed amount. -/
  | fixed
  deriving DecidableEq, Repr

/-- Art. 7(2): the floor on the maximum fine, in cents. `turnover` is the total worldwide
    turnover, in cents, of the business year preceding the offence or the decision. -/
def maxFineFloor (m : FineMethod) (o : Offence) (turnover : Nat) : Nat :=
  match m with
  | .turnover => turnover * o.turnoverBp / 10000
  | .fixed => o.fixedFloor

/-- The turnover at which both methods coincide is the same in the two tiers: EUR 800 million
    (8 000 000 / 1 % = 40 000 000 / 5 %). -/
theorem break_even_same (o : Offence) :
    maxFineFloor .turnover o 80_000_000_000 = maxFineFloor .fixed o 80_000_000_000 := by
  cases o <;> decide

/-- Neither method dominates: for a company with EUR 100 million turnover the fixed floor is
    higher, for one with EUR 2 billion the turnover floor is higher. -/
theorem no_method_dominates :
    maxFineFloor .turnover .goods 10_000_000_000 < maxFineFloor .fixed .goods 10_000_000_000 ∧
    maxFineFloor .fixed .goods 200_000_000_000 < maxFineFloor .turnover .goods 200_000_000_000 :=
  by decide

/-- The turnover floor is monotone in turnover. -/
theorem turnover_floor_mono (o : Offence) {t u : Nat} (h : t ≤ u) :
    maxFineFloor .turnover o t ≤ maxFineFloor .turnover o u := by
  unfold maxFineFloor
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Tier (b) floors are five times tier (a) floors (fixed amounts). -/
theorem tiers_ratio :
    Offence.fixedFloor .goods = 5 * Offence.fixedFloor .failingToInform := by decide

/-! ## Aggravating and mitigating circumstances (Art. 8, 9) -/

/-- Art. 8(a) to (g). -/
inductive Aggravating where
  | criminalOrganisation
  | forgedDocuments
  | professionalServiceProvider
  | publicOfficial
  | substantialBenefit
  | destroyedEvidence
  | previousConviction
  deriving DecidableEq, Repr

/-- Art. 8 opening words: a circumstance counts as aggravating only to the extent it is not a
    constituent element of the offence. -/
def aggravating (present constituent : List Aggravating) : List Aggravating :=
  present.filter (fun a => !constituent.contains a)

/-- Art. 9(a), (b): information the authorities could not otherwise have obtained, to identify
    or bring to justice other offenders, or to find evidence. -/
inductive Mitigating where
  | identifiesOffenders
  | findsEvidence
  deriving DecidableEq, Repr

/-- A constituent element is never counted twice. -/
theorem constituent_not_aggravating (p c : List Aggravating) (a : Aggravating)
    (h : a ∈ c) : a ∉ aggravating p c := by
  simp [aggravating, h]

/-! ## Limitation periods (Art. 11) -/

/-- National limitation rules for an offence. -/
structure Limitation where
  /-- Prosecution limitation, in years from the commission of the offence. -/
  prosecutionYears : Nat
  /-- Enforcement limitation, in years from the final conviction. -/
  enforcementYears : Nat
  /-- Art. 11(4): the period may be interrupted or suspended by specified acts. -/
  interruptible : Bool

/-- Art. 11(2), (4): for an offence punishable by a maximum of at least five years, at least
    five years, or at least three years if interruptible or suspendable. -/
def prosecutionOk (l : Limitation) (maxPenaltyYears : Nat) : Bool :=
  maxPenaltyYears < 5 || 5 ≤ l.prosecutionYears || (l.interruptible && 3 ≤ l.prosecutionYears)

/-- Art. 11(3), (4): for a penalty of imprisonment of more than one year (`imposedMonths`
    above 12), or any prison penalty for an offence punishable by at least five years, at least
    five years from the final conviction (three if interruptible). -/
def enforcementOk (l : Limitation) (imposedMonths maxPenaltyYears : Nat) : Bool :=
  !(12 < imposedMonths || (0 < imposedMonths && 5 ≤ maxPenaltyYears))
    || 5 ≤ l.enforcementYears || (l.interruptible && 3 ≤ l.enforcementYears)

/-- Art. 11(4): a compliant prosecution period for an offence punishable by five years is
    never shorter than three years. -/
theorem prosecution_at_least_three (l : Limitation) {m : Nat} (hm : 5 ≤ m)
    (h : prosecutionOk l m = true) : 3 ≤ l.prosecutionYears := by
  simp only [prosecutionOk, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 11(4): a three-year period that cannot be interrupted is not enough. -/
theorem three_years_needs_interruption :
    prosecutionOk ⟨3, 5, false⟩ 5 = false ∧ prosecutionOk ⟨3, 5, true⟩ 5 = true := ⟨rfl, rfl⟩

/-! ## Jurisdiction (Art. 12) -/

/-- Connecting factors. -/
structure Links where
  /-- Art. 12(1)(a): committed in whole or in part within the territory. -/
  territory : Bool := false
  /-- Art. 12(1)(b): on board a ship or aircraft registered in or flying the flag of the
      Member State. -/
  flag : Bool := false
  /-- Art. 12(1)(c): the offender is a national. -/
  national : Bool := false
  /-- Art. 12(2)(a) to (d): habitual residence, official, benefit of a legal person
      established there or doing business there. -/
  optional : Bool := false
  /-- The Member State has extended its jurisdiction under Art. 12(2) (and informed the
      Commission). -/
  extended : Bool := false

/-- Art. 12(1): jurisdiction the Member State must establish. -/
def mandatoryJurisdiction (l : Links) : Bool := l.territory || l.flag || l.national

/-- Art. 12: jurisdiction the Member State has. -/
def hasJurisdiction (l : Links) : Bool :=
  mandatoryJurisdiction l || (l.optional && l.extended)

/-- Art. 12(2): residence alone gives jurisdiction only after an extension. -/
theorem residence_needs_extension :
    hasJurisdiction { optional := true } = false ∧
    hasJurisdiction { optional := true, extended := true } = true := ⟨rfl, rfl⟩

/-! ## Dates (Art. 19 to 21) -/

/-- Publication in the Official Journal. -/
def published : Date := ⟨2024, 4, 29⟩

/-- Art. 21: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 20(1): transposition by 20 May 2025. -/
def transpositionDeadline : Date := ⟨2025, 5, 20⟩

/-- Art. 19(1): Commission compliance report by 20 May 2027. -/
def complianceReport : Date := ⟨2027, 5, 20⟩

/-- Art. 19(2): evaluation by 20 May 2030. -/
def evaluation : Date := ⟨2030, 5, 20⟩

/-- Entry into force on 19 May 2024. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2024, 5, 19⟩ := by decide

/-- The dates are in order: entry into force, transposition, report, evaluation. -/
theorem dates_in_order :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < complianceReport ∧
    complianceReport < evaluation := by decide

/-! ### Art. 20 of 32020R1998: entry into force -/

/-- Art. 20 of 32020R1998: publication in the Official Journal on 7 December 2020. -/
def art20Publication : EuLaw.Time.Date := ⟨2020, 12, 7⟩

/-- Art. 20 of 32020R1998: entry into force on the day following its publication, that is 8 December 2020. -/
def art20EntryIntoForce : EuLaw.Time.Date := ⟨2020, 12, 8⟩

/-- Art. 22 of 32024L1226: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art22Addressees : List String := ["Member States"]

/-! ### Art. 19 of 32019R0796: entry into force -/

/-- Art. 19 of 32019R0796: publication in the Official Journal on 17 May 2019. -/
def art19Publication : EuLaw.Time.Date := ⟨2019, 5, 17⟩

/-- Art. 19 of 32019R0796: entry into force on the day following its publication, that is 18 May 2019. -/
def art19EntryIntoForce : EuLaw.Time.Date := ⟨2019, 5, 18⟩

/-! ### Art. 18 of 32018R1542: entry into force -/

/-- Art. 18 of 32018R1542: publication in the Official Journal on 16 October 2018. -/
def art18Publication : EuLaw.Time.Date := ⟨2018, 10, 16⟩

/-- Art. 18 of 32018R1542: entry into force on the day of its publication, that is 16 October 2018. -/
def art18EntryIntoForce : EuLaw.Time.Date := ⟨2018, 10, 16⟩

end EuLaw.Sanctions.Directive2024_1226
