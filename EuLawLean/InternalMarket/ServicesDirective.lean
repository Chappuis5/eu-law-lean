import EuLawLean.Time.Reg1182_71

/-!
# Directive 2006/123/EC on services in the internal market (Services Directive)

Directive 2006/123/EC of the European Parliament and of the Council of 12 December 2006 on
services in the internal market, OJ L 376, 27.12.2006, p. 36,
ELI <http://data.europa.eu/eli/dir/2006/123/oj>, CELEX 32006L0123, text retrieved from CELLAR on
11 December 2026. CELLAR holds no consolidated version: the Directive has never been amended.
CELLAR records only a corrigendum (32006L0123R(01)) and the implicit repeal of the spent Art. 42
(which added the Directive to the Annex of Directive 98/27/EC) by the codified injunctions
Directive 2009/22/EC. Several acts it refers to have since been replaced (Directive 2006/48/EC,
Directive 95/46/EC, Regulation (EEC) No 1408/71, Directive 89/552/EEC); the references are read
as references to their successors, which does not change the model.

No proposal amending the Directive is modelled.

## Modelled

* Scope (Arts. 1 to 4): subject matter, the criminal-law clause of Art. 1(5) as read in
  Kirschstein (C-393/17, paras. 61 to 63); services supplied by providers established in a
  Member State (Art. 2(1)); the twelve excluded activities of Art. 2(2)(a) to (l) with their
  internal conditions (electronic communications only for the matters covered by the 2002
  framework, social services only when provided or mandated by the State or by recognised
  charities, notaries and bailiffs only when appointed by an official act); taxation (Art. 2(3));
  the definition of service (Art. 4(1)), under which retail trade in goods is a service (Visser,
  C-360/15 and C-31/16, para. 97); overriding reasons relating to the public interest
  (Art. 4(8)); the precedence of sector-specific Union acts (Art. 3(1)).
* Administrative simplification (Arts. 5 to 8): documents from other Member States (Art. 5(3)),
  points of single contact (Art. 6), the information list of Art. 7(1) and the no-legal-advice
  rule of Art. 7(6), electronic procedures and their exceptions (Art. 8(1), (2)).
* Freedom of establishment (Chapter III, which also applies in purely internal situations,
  Visser para. 110): authorisation schemes (Art. 9(1), (3)), criteria and decisions (Art. 10),
  duration (Art. 11), selection where authorisations are scarce (Art. 12, Promoimpresa,
  C-458/14 and C-67/15, paras. 49 to 57), procedures with the period, its single extension and
  tacit authorisation (Art. 13), prohibited requirements (Art. 14) and requirements to be
  evaluated (Art. 15), the date of Art. 15(6) and the three-month examination of Art. 15(7).
* Free movement of services (Chapter IV): the Art. 16(1) test with its narrower list of four
  reasons, the requirements of Art. 16(2), employment conditions (Art. 16(3)), the derogations
  of Art. 17, the case-by-case derogation of Art. 18 with the procedure of Art. 35 and its
  fifteen working days, recipients' rights (Arts. 19 and 20).
* Quality of services (Chapter V): information duties (Art. 22), professional liability
  insurance (Art. 23), commercial communications (Art. 24), multidisciplinary activities
  (Art. 25), settlement of disputes (Art. 27).
* Administrative cooperation (Chapter VI): motivated requests and purpose limitation
  (Art. 28(3)), the alert duties (Arts. 29(3) and 32(1)), the allocation of supervision between
  the Member State of establishment and the Member State where the service is provided
  (Arts. 30 and 31), information on good repute (Art. 33(1), (2)).
* Dates: entry into force (Art. 45), transposition (Art. 44(1)), reports (Arts. 16(4), 39(1),
  41).

## Assumptions

* Evaluative findings (discrimination, necessity, proportionality, scarcity, risk) are Boolean
  inputs: the model checks how the Directive combines them, not the facts.
* Art. 16(2): the list is read as categorical, the exceptions being those written into its
  points ((b): authorisation provided for in the Directive or other Union instruments; (f):
  health and safety at work). The other reading, under which a listed requirement may still be
  saved under Art. 16(3) when it meets Art. 16(1), is available as `Art16Reading.justifiable`;
  `art16_strict_stricter` proves that the strict reading is never more permissive, and
  `art16_readings_differ` that the two readings differ.
* Art. 13(3): the period fixed in national law is counted in days with the rules of Regulation
  1182/71 (Art. 3), from the day all documentation is submitted; an extension adds days to the
  original period. National rules on computation may differ.
* Art. 35(4): "may not be taken until fifteen working days after the date of notification" is
  read as: the fifteen working days run from the day after notification, and the measure may be
  taken from the day after the fifteenth working day.
* Economic aims are not overriding reasons: Art. 14(5) prohibits economic tests and keeps
  only planning requirements "which do not pursue economic aims"; Art. 4(8) and recital 40 list
  no economic ground.
* Art. 16(1)(b) is read literally: of the Art. 4(8) grounds, only public policy, public security,
  public health and the protection of the environment qualify; the urban environment, which
  Art. 4(8) names as a separate limb, does not.
* A requirement that falls within a matter listed in Art. 17 escapes Art. 16 as a whole; the
  Treaty (Art. 56 TFEU) still applies but is not modelled.

Not modelled: Arts. 5(1), (2), (4), 7(2) to (5), 21 (assistance for recipients), 26 and 37
(voluntary quality policy and codes of conduct), the mutual evaluation reports beyond their
dates (Art. 39(2) to (5)), Arts. 28(1), (2), (4) to (8), 29(1), (2), 34, 36, 38, 40, 42, 43.
-/

namespace EuLaw.InternalMarket.ServicesDirective

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Scope: Arts. 1 to 4 -/

/-- The field of the activity, with the excluded activities of Art. 2(2)(a) to (l) and taxation
    (Art. 2(3)); the other constructors are examples of activities within the Directive
    (recital 33). -/
inductive Field where
  /-- Art. 2(2)(a): non-economic services of general interest. -/
  | nonEconomicSGI
  /-- Art. 2(2)(b): financial services (banking, credit, insurance, pensions, securities, funds,
      payment and investment advice). -/
  | financial
  /-- Art. 2(2)(c): electronic communications services and networks; excluded only with respect
      to matters covered by the 2002 framework Directives. -/
  | electronicCommunications (frameworkMatter : Bool)
  /-- Art. 2(2)(d): transport services, including port services, within Title V of the Treaty. -/
  | transport
  /-- Art. 2(2)(e): services of temporary work agencies. -/
  | temporaryWorkAgency
  /-- Art. 2(2)(f): healthcare services, public or private. -/
  | healthcare
  /-- Art. 2(2)(g): audiovisual services, including cinema, and radio broadcasting. -/
  | audiovisual
  /-- Art. 2(2)(h): gambling with a stake of pecuniary value, lotteries, casinos, betting. -/
  | gambling
  /-- Art. 2(2)(i): activities connected with the exercise of official authority. -/
  | officialAuthority
  /-- Art. 2(2)(j): social housing, childcare and support of persons in need; excluded only when
      provided by the State, by providers mandated by it or by charities recognised by it. -/
  | socialServices (stateOrMandated : Bool)
  /-- Art. 2(2)(k): private security services. -/
  | privateSecurity
  /-- Art. 2(2)(l): notaries and bailiffs; excluded only when appointed by an official act of
      government. -/
  | notaryOrBailiff (appointedByOfficialAct : Bool)
  /-- Art. 2(3): the field of taxation. -/
  | taxation
  /-- Retail trade in goods, a service (Art. 4(1); C-360/15, para. 97). -/
  | retail
  /-- Construction and crafts (recital 33). -/
  | construction
  /-- Tourism, travel agencies, leisure (recital 33). -/
  | tourism
  /-- Business services: consultancy, advertising, certification (recital 33). -/
  | businessServices
  /-- Regulated professions such as architects or legal advice (recital 33). -/
  | professional
  /-- Private education (C-393/17). -/
  | education
  /-- Any other service activity. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(2): the activity is excluded from the Directive. -/
def Field.excludedArt2_2 : Field → Bool
  | .nonEconomicSGI | .financial | .transport | .temporaryWorkAgency | .healthcare
  | .audiovisual | .gambling | .officialAuthority | .privateSecurity => true
  | .electronicCommunications m => m
  | .socialServices s => s
  | .notaryOrBailiff a => a
  | _ => false

/-- Art. 2(3): the Directive does not apply to the field of taxation. -/
def Field.isTaxation : Field → Bool
  | .taxation => true
  | _ => false

/-- An economic activity examined under the Directive (Arts. 2(1) and 4(1), (2)). -/
structure Activity where
  /-- The field (Art. 2(2), (3)). -/
  field : Field
  /-- Art. 4(1): a self-employed activity. -/
  selfEmployed : Bool := true
  /-- Art. 4(1): normally provided for remuneration. -/
  remunerated : Bool := true
  /-- Arts. 2(1) and 4(2): the provider is established in a Member State. -/
  providerInEU : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4(1): a service is a self-employed economic activity normally provided for
    remuneration. -/
def Activity.isService (a : Activity) : Bool := a.selfEmployed && a.remunerated

/-- Arts. 2(1) to (3) and 4(1): the Directive applies to the activity. -/
def Activity.inScope (a : Activity) : Bool :=
  a.isService && a.providerInEU && !a.field.excludedArt2_2 && !a.field.isTaxation

/-- Art. 3(1): Union acts which prevail in case of conflict, as listed in points (a) to (d), and
    any other sector-specific act. -/
inductive OtherAct where
  /-- Art. 3(1)(a): Directive 96/71/EC (posting of workers). -/
  | postingOfWorkers
  /-- Art. 3(1)(b): Regulation (EEC) No 1408/71 (social security, now Regulation 883/2004). -/
  | socialSecurity
  /-- Art. 3(1)(c): Directive 89/552/EEC (television broadcasting, now Directive 2010/13/EU). -/
  | televisionBroadcasting
  /-- Art. 3(1)(d): Directive 2005/36/EC (professional qualifications). -/
  | professionalQualifications
  /-- Art. 3(1): another Union act governing specific aspects of a service activity. -/
  | sectorSpecific
  deriving DecidableEq, Repr

/-- The rule that governs a point (Art. 3(1)). -/
inductive Governing where
  /-- The Services Directive. -/
  | servicesDirective
  /-- The other Union act (Art. 3(1)). -/
  | otherAct (act : OtherAct)
  deriving DecidableEq, Repr

/-- Art. 3(1): in case of conflict with another Union act governing specific aspects of access to
    or exercise of a service activity, the other act prevails. -/
def governing (conflict : Option OtherAct) : Governing :=
  match conflict with
  | some act => .otherAct act
  | none => .servicesDirective

/-- Art. 4(8): reasons that may justify a restriction. The listed grounds and any other reason
    recognised by the Court of Justice are overriding reasons relating to the public interest;
    economic aims are read as not being one (see the assumptions). -/
inductive Reason where
  /-- Art. 4(8): public policy. -/
  | publicPolicy
  /-- Art. 4(8): public security. -/
  | publicSecurity
  /-- Art. 4(8): public safety. -/
  | publicSafety
  /-- Art. 4(8): public health. -/
  | publicHealth
  /-- Art. 4(8): financial equilibrium of the social security system. -/
  | socialSecurityBalance
  /-- Art. 4(8): protection of consumers, recipients of services and workers. -/
  | consumerProtection
  /-- Art. 4(8): fairness of trade transactions. -/
  | fairTrading
  /-- Art. 4(8): combating fraud. -/
  | combatingFraud
  /-- Art. 4(8): protection of the environment. -/
  | environment
  /-- Art. 4(8): protection of the urban environment (C-360/15, para. 135). -/
  | urbanEnvironment
  /-- Art. 4(8): animal health. -/
  | animalHealth
  /-- Art. 4(8): intellectual property. -/
  | intellectualProperty
  /-- Art. 4(8): conservation of the national historic and artistic heritage. -/
  | heritage
  /-- Art. 4(8): social policy objectives. -/
  | socialPolicy
  /-- Art. 4(8): cultural policy objectives. -/
  | culturalPolicy
  /-- Art. 4(8): another reason recognised by the case law of the Court of Justice. -/
  | otherRecognised
  /-- An economic aim, such as economic need, market demand or economic planning objectives
      (Art. 14(5)). -/
  | economic
  deriving DecidableEq, Repr

/-- Art. 4(8): an overriding reason relating to the public interest. -/
def Reason.overriding : Reason → Bool
  | .economic => false
  | _ => true

/-- Art. 16(1)(b) and 16(3): the four reasons that may justify a requirement on a provider
    established in another Member State. -/
def Reason.art16 : Reason → Bool
  | .publicPolicy | .publicSecurity | .publicHealth | .environment => true
  | _ => false

/-- Art. 16(1)(b): the Art. 16 reasons are all overriding reasons under Art. 4(8). -/
theorem art16_reason_overriding (r : Reason) (h : r.art16 = true) : r.overriding = true := by
  cases r <;> simp_all [Reason.art16, Reason.overriding]

/-- Arts. 4(8) and 16(1)(b): consumer protection justifies restrictions on establishment but not
    on the free provision of services. -/
theorem consumer_protection_not_art16 :
    Reason.consumerProtection.overriding = true ∧ Reason.consumerProtection.art16 = false :=
  ⟨rfl, rfl⟩

/-- Art. 1(5), as read in C-393/17 (paras. 61 to 63): a rule of criminal law that regulates or
    affects access to or exercise of a service activity is assessed under the Directive like any
    other requirement; only criminal law without that effect is outside it. -/
def criminalRuleAssessed (affectsServiceActivity : Bool) : Bool := affectsServiceActivity

/-! ## Administrative simplification: Arts. 5 to 8 -/

/-- Art. 5(3): what a Member State asks for when a provider relies on a document from another
    Member State. -/
inductive DocumentDemand where
  /-- Art. 5(3): accepting the equivalent foreign document. -/
  | acceptEquivalent
  /-- Art. 5(3): the original. -/
  | original
  /-- Art. 5(3): a certified copy. -/
  | certifiedCopy
  /-- Art. 5(3): a certified translation. -/
  | certifiedTranslation
  /-- Art. 5(3), second subparagraph: a non-certified translation into an official language. -/
  | nonCertifiedTranslation
  deriving DecidableEq, Repr

/-- Art. 5(3): originals, certified copies and certified translations may be required only where
    another Union instrument provides for it or an overriding reason justifies it. -/
def documentDemandAllowed (d : DocumentDemand) (otherInstrument justified : Bool) : Bool :=
  match d with
  | .acceptEquivalent | .nonCertifiedTranslation => true
  | .original | .certifiedCopy | .certifiedTranslation => otherInstrument || justified

/-- Art. 8(2): procedures excluded from the electronic-means obligation. -/
inductive ProcedureKind where
  /-- A formality that can be completed at a distance. -/
  | formality
  /-- Art. 8(2): inspection of premises or equipment. -/
  | inspection
  /-- Art. 8(2): physical examination of the capability or personal integrity of the provider or
      his staff. -/
  | physicalExamination
  deriving DecidableEq, Repr

/-- Art. 8(1), (2): the electronic-means obligation applies. -/
def ProcedureKind.electronicRequired : ProcedureKind → Bool
  | .formality => true
  | _ => false

/-- A national procedure or formality relating to a service activity (Arts. 6 and 8). -/
structure Procedure where
  /-- The kind of procedure (Art. 8(2)). -/
  kind : ProcedureKind
  /-- Art. 6(1): it can be completed through the point of single contact. -/
  viaPointOfSingleContact : Bool
  /-- Art. 8(1): it can be completed at a distance and by electronic means. -/
  electronic : Bool
  deriving DecidableEq, Repr

/-- Arts. 6(1) and 8(1), (2): the procedure can be completed through the point of single
    contact, and electronically unless it is an inspection or physical examination. -/
def Procedure.compliant (p : Procedure) : Bool :=
  p.viaPointOfSingleContact && (!p.kind.electronicRequired || p.electronic)

/-- Art. 7(1)(a) to (e): information easily accessible through the points of single contact. -/
inductive PSCInfo where
  /-- Art. 7(1)(a): requirements, procedures and formalities. -/
  | requirements
  /-- Art. 7(1)(b): contact details of the competent authorities. -/
  | authorities
  /-- Art. 7(1)(c): access to public registers and databases. -/
  | registers
  /-- Art. 7(1)(d): means of redress. -/
  | redress
  /-- Art. 7(1)(e): associations giving practical assistance. -/
  | assistance
  deriving DecidableEq, Repr

/-- Art. 7(1): the full list. -/
def PSCInfo.all : List PSCInfo := [.requirements, .authorities, .registers, .redress, .assistance]

/-- Art. 7(1): a point of single contact giving access to every item of the list. -/
def pscInfoComplete (items : List PSCInfo) : Bool := PSCInfo.all.all (items.contains ·)

/-- Art. 7(6): the assistance does not include legal advice in individual cases. -/
def legalAdviceRequired : Bool := false

/-! ## Authorisation schemes: Arts. 9 to 13 -/

/-- Art. 9(1): the three conditions for an authorisation scheme. -/
structure AuthorisationScheme where
  /-- Art. 9(1)(a): it does not discriminate against the provider. -/
  nonDiscriminatory : Bool
  /-- Art. 9(1)(b): the reason for which it is needed. -/
  reason : Reason
  /-- Art. 9(1)(c): no less restrictive measure (such as an a posteriori inspection) would
      attain the objective. -/
  noLessRestrictive : Bool
  /-- Art. 9(3): the aspect is governed by another Union instrument. -/
  governedByOtherInstrument : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(1), (3): an authorisation scheme may be maintained. -/
def AuthorisationScheme.permitted (s : AuthorisationScheme) : Bool :=
  s.governedByOtherInstrument ||
    (s.nonDiscriminatory && s.reason.overriding && s.noLessRestrictive)

/-- Art. 9(1): outside Art. 9(3), a scheme is permitted exactly when the three conditions hold. -/
theorem scheme_permitted_iff (s : AuthorisationScheme) (h : s.governedByOtherInstrument = false) :
    s.permitted = true ↔
      s.nonDiscriminatory = true ∧ s.reason.overriding = true ∧ s.noLessRestrictive = true := by
  simp [AuthorisationScheme.permitted, h, Bool.and_assoc]

/-- Art. 9(1)(b): an authorisation scheme justified by an economic aim is never permitted. -/
theorem scheme_economic_reason (s : AuthorisationScheme) (h : s.governedByOtherInstrument = false)
    (he : s.reason = .economic) : s.permitted = false := by
  simp [AuthorisationScheme.permitted, h, he, Reason.overriding]

/-- Art. 10(2)(a) to (g): the criteria of an authorisation scheme. -/
structure Criteria where
  /-- Art. 10(2)(a). -/
  nonDiscriminatory : Bool
  /-- Art. 10(2)(b). -/
  justified : Bool
  /-- Art. 10(2)(c). -/
  proportionate : Bool
  /-- Art. 10(2)(d). -/
  clear : Bool
  /-- Art. 10(2)(e). -/
  objective : Bool
  /-- Art. 10(2)(f). -/
  publicInAdvance : Bool
  /-- Art. 10(2)(g). -/
  transparent : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1), (2): the criteria preclude arbitrary assessment when they meet every point of
    Art. 10(2). -/
def Criteria.valid (c : Criteria) : Bool :=
  c.nonDiscriminatory && c.justified && c.proportionate && c.clear && c.objective &&
    c.publicInAdvance && c.transparent

/-- Art. 10(2): criteria meeting every point. -/
def Criteria.good : Criteria := ⟨true, true, true, true, true, true, true⟩

/-- Art. 10(3): conditions for a new establishment may not duplicate equivalent requirements to
    which the provider is already subject in another or the same Member State. -/
def conditionAllowed (duplicatesEquivalent : Bool) : Bool := !duplicatesEquivalent

/-- Art. 10(4): an authorisation is valid for the whole national territory unless a narrower
    scope is justified by an overriding reason. -/
def territorialLimitAllowed (reason : Option Reason) : Bool :=
  match reason with
  | some r => r.overriding
  | none => false

/-- Art. 10(6): any decision other than a grant must be fully reasoned and open to challenge. -/
def decisionLawful (grant reasoned challengeable : Bool) : Bool :=
  grant || (reasoned && challengeable)

/-- Art. 11(1)(a) to (c): the cases where an authorisation may be for a limited period. -/
structure DurationGrounds where
  /-- Art. 11(1)(a): automatically renewed or subject only to continued fulfilment. -/
  autoRenewedOrContinued : Bool := false
  /-- Art. 11(1)(b): the number of authorisations is limited by an overriding reason. -/
  numberLimitedByORPI : Bool := false
  /-- Art. 11(1)(c): a limited period is justified by an overriding reason. -/
  periodJustifiedByORPI : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(1): an authorisation for a limited period is lawful only in the listed cases. -/
def limitedDurationAllowed (g : DurationGrounds) : Bool :=
  g.autoRenewedOrContinued || g.numberLimitedByORPI || g.periodJustifiedByORPI

/-- Art. 11(1): a time limit is allowed if and only if one of the three grounds applies. -/
theorem limited_duration_iff (g : DurationGrounds) :
    limitedDurationAllowed g = true ↔
      g.autoRenewedOrContinued = true ∨ g.numberLimitedByORPI = true ∨
        g.periodJustifiedByORPI = true := by
  simp [limitedDurationAllowed, Bool.or_assoc]

/-- Art. 11(1): without any ground, a limited duration is never allowed. -/
theorem limited_duration_default : limitedDurationAllowed {} = false := rfl

/-- Art. 11(2): the period within which the provider must start his activity is not a limit on
    the duration of the authorisation. -/
def startPeriodIsDurationLimit : Bool := false

/-- Art. 11(3)(a), (b): changes the provider must report to the point of single contact. -/
inductive ReportableChange where
  /-- Art. 11(3)(a): a subsidiary within the scope of the authorisation scheme. -/
  | newSubsidiary
  /-- Art. 11(3)(b): the conditions for authorisation are no longer met. -/
  | conditionsNoLongerMet
  deriving DecidableEq, Repr

/-- Art. 11(4): the authorisation may be revoked when the conditions are no longer met. -/
def revocable (c : ReportableChange) : Bool :=
  match c with
  | .conditionsNoLongerMet => true
  | .newSubsidiary => false

/-- How authorisations limited by scarcity are granted (Art. 12). -/
structure ScarceGrant where
  /-- Art. 12(1): the number is limited by scarcity of natural resources or technical capacity. -/
  scarce : Bool
  /-- Art. 12(1): a selection procedure with guarantees of impartiality and transparency. -/
  selectionProcedure : Bool
  /-- Art. 12(1): adequate publicity about launch, conduct and completion. -/
  publicity : Bool
  /-- Art. 12(2): granted for a limited period. -/
  limitedPeriod : Bool
  /-- Art. 12(2): open to automatic renewal; a statutory extension of the term is an automatic
      renewal (C-458/14, para. 50). -/
  automaticRenewal : Bool
  /-- Art. 12(2): any other advantage to the outgoing provider or persons linked to him. -/
  advantageToOutgoing : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1), (2): the conditions where authorisations are scarce. Where they are not scarce,
    Art. 12 does not apply. -/
def ScarceGrant.compliant (g : ScarceGrant) : Bool :=
  !g.scarce ||
    (g.selectionProcedure && g.publicity && g.limitedPeriod && !g.automaticRenewal &&
      !g.advantageToOutgoing)

/-- Art. 12(2) and C-458/14 (paras. 50, 56 and 57): an automatic extension of scarce
    authorisations is never compliant, whatever the investments or expectations of holders. -/
theorem promoimpresa (g : ScarceGrant) (hs : g.scarce = true) (ha : g.automaticRenewal = true) :
    g.compliant = false := by
  simp [ScarceGrant.compliant, hs, ha]

/-- Arts. 11(1) and 12(2): where authorisations are scarce a limited period is mandatory, while
    without any Art. 11(1) ground it is forbidden. -/
theorem scarce_unlimited_not_compliant (g : ScarceGrant) (hs : g.scarce = true)
    (hl : g.limitedPeriod = false) : g.compliant = false := by
  simp [ScarceGrant.compliant, hs, hl]

/-- Art. 12(3): the reasons that may be taken into account in the selection rules are overriding
    reasons; economic aims are not among them. -/
def selectionConsideration (r : Reason) : Bool := r.overriding

/-- Art. 13(3): the extension of the period. -/
structure Extension where
  /-- Art. 13(3): the length of the extension, in days. -/
  days : Nat
  /-- Art. 13(3): justified by the complexity of the issue. -/
  complexity : Bool
  /-- Art. 13(3): duly motivated. -/
  motivated : Bool
  /-- Art. 13(3): day on which it is notified to the applicant. -/
  notified : Date
  deriving DecidableEq, Repr

/-- An application for authorisation (Art. 13). -/
structure Application where
  /-- Art. 13(3): the day all documentation was submitted; the period runs from it. -/
  complete : Date
  /-- Art. 13(3): the period fixed and made public in advance, in days. -/
  periodDays : Nat
  /-- Art. 13(3): at most one extension (the type allows only one). -/
  extension : Option Extension := none
  /-- The response of the authority: day and whether it grants (Art. 13(4)). -/
  response : Option (Date × Bool) := none
  /-- Art. 13(4), second sentence: different arrangements justified by an overriding reason,
      including a legitimate interest of third parties. -/
  noTacitAuthorisation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 13(3): last day of the original period (Regulation 1182/71 counting, see the
    assumptions). -/
def Application.originalEnd (hol : List Date) (a : Application) : Nat :=
  periodEnd hol a.complete (.days a.periodDays)

/-- Art. 13(3): an extension is valid if justified by complexity, motivated and notified before
    the original period expired. -/
def Application.extensionValid (hol : List Date) (a : Application) : Bool :=
  match a.extension with
  | some e => e.complexity && e.motivated && decide (e.notified.toDays ≤ a.originalEnd hol)
  | none => false

/-- Art. 13(3): last day of the period, original or validly extended once. -/
def Application.deadline (hol : List Date) (a : Application) : Nat :=
  match a.extension with
  | some e =>
    if a.extensionValid hol then periodEnd hol a.complete (.days (a.periodDays + e.days))
    else a.originalEnd hol
  | none => a.originalEnd hol

/-- The state of an application on a given day (Art. 13(4)). -/
inductive Outcome where
  /-- No decision yet and the period has not expired. -/
  | pending
  /-- Express grant within the period. -/
  | granted
  /-- Express refusal within the period. -/
  | refused
  /-- Art. 13(4): deemed granted for failing a response within the period. -/
  | tacitlyGranted
  /-- Art. 13(4): period expired where national law excludes tacit authorisation. -/
  | expiredWithoutTacit
  deriving DecidableEq, Repr

/-- Art. 13(4): the outcome on day `today`. A response after the period does not undo the tacit
    authorisation. -/
def Application.outcome (hol : List Date) (a : Application) (today : Date) : Outcome :=
  let d := a.deadline hol
  match a.response with
  | some (r, g) =>
    if r.toDays ≤ d ∧ r.toDays ≤ today.toDays then (if g then .granted else .refused)
    else if d < today.toDays then (if a.noTacitAuthorisation then .expiredWithoutTacit
      else .tacitlyGranted)
    else .pending
  | none =>
    if d < today.toDays then (if a.noTacitAuthorisation then .expiredWithoutTacit
      else .tacitlyGranted)
    else .pending

/-- Helper for Art. 13(3): a longer period in days never ends earlier (Regulation 1182/71). -/
theorem periodEnd_days_le (hol : List Date) (e : Date) {m n : Nat} (h : m ≤ n) :
    periodEnd hol e (.days m) ≤ periodEnd hol e (.days n) := by
  unfold periodEnd
  simp only [Period.lastDay, Period.twoDaysOrMore]
  have h1 := nextWorkingDay_mono hol (show e.toDays + m ≤ e.toDays + n by omega)
  by_cases hm : m ≥ 2 <;> by_cases hn : n ≥ 2 <;> simp [hm, hn] <;> omega

/-- Art. 13(3): an extension never shortens the period. -/
theorem originalEnd_le_deadline (hol : List Date) (a : Application) :
    a.originalEnd hol ≤ a.deadline hol := by
  unfold Application.deadline
  cases a.extension with
  | none => exact Nat.le_refl _
  | some e =>
    simp only
    split
    · exact periodEnd_days_le hol a.complete (Nat.le_add_right _ _)
    · exact Nat.le_refl _

/-- Art. 13(4): with no response, once the period has expired the authorisation is deemed
    granted unless national law excludes it on an overriding reason. -/
theorem tacit_authorisation (hol : List Date) (a : Application) (today : Date)
    (hr : a.response = none) (hn : a.noTacitAuthorisation = false)
    (ht : a.deadline hol < today.toDays) : a.outcome hol today = .tacitlyGranted := by
  simp [Application.outcome, hr, hn, ht]

/-- Art. 13(4): before the period has expired, silence is not a grant. -/
theorem no_tacit_before_deadline (hol : List Date) (a : Application) (today : Date)
    (ht : today.toDays ≤ a.deadline hol) : a.outcome hol today ≠ .tacitlyGranted := by
  unfold Application.outcome
  have : ¬ a.deadline hol < today.toDays := by omega
  cases a.response with
  | none => simp [this]
  | some p =>
    obtain ⟨r, g⟩ := p
    simp only
    by_cases hc : r.toDays ≤ a.deadline hol ∧ r.toDays ≤ today.toDays
    · cases g <;> simp [hc]
    · simp [hc, this]

/-- Art. 13(2): charges are reasonable, proportionate and do not exceed the cost of the
    procedure (amounts in cents). -/
def chargeAllowed (chargeCents costCents : Nat) (proportionate : Bool) : Bool :=
  proportionate && decide (chargeCents ≤ costCents)

/-- Art. 13(5)(a) to (c): contents of the acknowledgement of receipt. -/
structure Acknowledgement where
  /-- Art. 13(5)(a): the period. -/
  statesPeriod : Bool
  /-- Art. 13(5)(b): the means of redress. -/
  statesRedress : Bool
  /-- Art. 13(5)(c): where applicable, that silence means authorisation. -/
  statesTacit : Bool
  deriving DecidableEq, Repr

/-- Art. 13(5): the acknowledgement states the period, the redress and, where tacit
    authorisation applies, that fact. -/
def Acknowledgement.compliant (k : Acknowledgement) (tacitApplies : Bool) : Bool :=
  k.statesPeriod && k.statesRedress && (!tacitApplies || k.statesTacit)

/-! ## Requirements prohibited or subject to evaluation: Arts. 14 and 15 -/

/-- Kinds of requirement, following Arts. 14, 15(2) and 16(2). -/
inductive Kind where
  /-- Art. 14(1)(a): nationality requirements for the provider, staff, shareholders or managers. -/
  | nationality
  /-- Art. 14(1)(b): residence requirements for the same persons. -/
  | residence
  /-- Art. 14(2): a ban on establishment or registration in more than one Member State. -/
  | singleEstablishmentInUnion
  /-- Art. 14(3): restrictions on the choice between principal or secondary establishment or
      between agency, branch or subsidiary. -/
  | choiceOfEstablishment
  /-- Art. 14(4): reciprocity with the Member State of establishment; `energy` for reciprocity
      provided for in Union instruments on energy. -/
  | reciprocity (energy : Bool)
  /-- Art. 14(5): a case-by-case economic test (economic need, market demand, economic effects,
      economic planning). -/
  | economicTest
  /-- Art. 14(5): planning requirements which do not pursue economic aims. -/
  | nonEconomicPlanning
  /-- Art. 14(6): involvement of competing operators in granting authorisations; `competentBody`
      for professional bodies acting as the competent authority. -/
  | competitorInvolvement (competentBody : Bool)
  /-- Art. 14(7): an obligation to obtain a guarantee or insurance from a provider established in
      the territory. -/
  | localInsurer
  /-- Art. 14(7): insurance or a financial guarantee as such, or a collective compensation fund. -/
  | insuranceAsSuch
  /-- Art. 14(8): prior registration or prior exercise of the activity in the territory for a
      given period. -/
  | priorRegistration
  /-- Art. 15(2)(a): quantitative or territorial restrictions (population limits, minimum
      distances, zoning, C-360/15, para. 131). -/
  | quantitativeOrTerritorial
  /-- Art. 15(2)(b): a specific legal form. -/
  | legalForm
  /-- Art. 15(2)(c): shareholding requirements. -/
  | shareholding
  /-- Art. 15(2)(d): activity reserved to particular providers. -/
  | reservedActivity
  /-- Art. 15(2)(e): a ban on more than one establishment in the same Member State. -/
  | singleEstablishmentInState
  /-- Art. 15(2)(f): a minimum number of employees. -/
  | minimumEmployees
  /-- Art. 15(2)(g): fixed minimum or maximum tariffs. -/
  | fixedTariffs
  /-- Art. 15(2)(h): an obligation to supply other services jointly. -/
  | jointServices
  /-- Art. 16(2)(a): an obligation to have an establishment in the territory. -/
  | establishmentObligation
  /-- Art. 16(2)(b): an obligation to obtain an authorisation or registration;
      `providedForInUnionLaw` when the Directive or another Union instrument provides for it. -/
  | authorisationObligation (providedForInUnionLaw : Bool)
  /-- Art. 16(2)(c): a ban on setting up infrastructure the provider needs. -/
  | infrastructureBan
  /-- Art. 16(2)(d): contractual arrangements restricting service provision by the
      self-employed. -/
  | contractualRestriction
  /-- Art. 16(2)(e): a specific identity document for the activity. -/
  | identityDocument
  /-- Art. 16(2)(f): requirements on equipment integral to the service; `healthAndSafetyAtWork`
      for those necessary for health and safety at work. -/
  | equipment (healthAndSafetyAtWork : Bool)
  /-- Art. 16(2)(g): restrictions on the services referred to in Art. 19. -/
  | recipientRestriction
  /-- Art. 16(3): rules on employment conditions, including collective agreements. -/
  | employmentConditions
  /-- Any other requirement (Art. 4(7)). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 14: the requirement is prohibited outright. -/
def Kind.art14 : Kind → Bool
  | .nationality | .residence | .singleEstablishmentInUnion | .choiceOfEstablishment
  | .economicTest | .localInsurer | .priorRegistration => true
  | .reciprocity energy => !energy
  | .competitorInvolvement competentBody => !competentBody
  | _ => false

/-- Art. 15(2)(a) to (h): the requirement is to be evaluated. -/
def Kind.art15 : Kind → Bool
  | .quantitativeOrTerritorial | .legalForm | .shareholding | .reservedActivity
  | .singleEstablishmentInState | .minimumEmployees | .fixedTariffs | .jointServices => true
  | _ => false

/-- Arts. 14 and 15(2): no requirement is both prohibited and to be evaluated. -/
theorem art14_art15_disjoint (k : Kind) : ¬ (k.art14 = true ∧ k.art15 = true) := by
  cases k <;> simp [Kind.art14, Kind.art15]

/-- Arts. 15(3), 16(1) and 9(1): the evaluation of a requirement. -/
structure Requirement where
  /-- The kind (Arts. 14, 15(2), 16(2)). -/
  kind : Kind
  /-- Arts. 15(3)(a), 16(1)(a): neither directly nor indirectly discriminatory. -/
  nonDiscriminatory : Bool
  /-- Arts. 15(3)(b), 16(1)(b): the reason relied on. -/
  reason : Reason
  /-- Arts. 15(3)(c), 16(1)(c): suitable, not beyond what is necessary, no less restrictive
      measure. -/
  proportionate : Bool
  /-- Art. 15(4): applying Art. 15 would obstruct the particular task of a service of general
      economic interest. -/
  obstructsSGEI : Bool := false
  /-- Art. 1(5): the requirement is laid down in criminal law (C-393/17, paras. 61 to 63). -/
  criminal : Bool := false
  deriving DecidableEq, Repr

/-- Art. 15(3)(a) to (c): the three conditions. -/
def Requirement.art15Conditions (r : Requirement) : Bool :=
  r.nonDiscriminatory && r.reason.overriding && r.proportionate

/-- The result of applying Art. 14, 15 or 16 to a requirement. -/
inductive Verdict where
  /-- The provision does not catch the requirement (other rules, such as the Treaty, apply). -/
  | notCaught
  /-- The requirement complies. -/
  | compliant
  /-- The requirement is precluded. -/
  | precluded
  deriving DecidableEq, Repr

/-- Arts. 14 and 15 (Chapter III, Section 2): verdict on a requirement imposed on access to or
    exercise of a service activity by a provider establishing in the territory. Art. 15 does not
    apply where it would obstruct a service of general economic interest (Art. 15(4)). The
    criminal nature of the rule is irrelevant (Art. 1(5); C-393/17, para. 62). -/
def establishmentVerdict (r : Requirement) : Verdict :=
  if r.kind.art14 then .precluded
  else if r.kind.art15 then
    (if r.obstructsSGEI then .notCaught
     else if r.art15Conditions then .compliant else .precluded)
  else .notCaught

/-- Art. 14: a prohibited requirement is never compliant, whatever its justification. -/
theorem art14_never_compliant (r : Requirement) (h : r.kind.art14 = true) :
    establishmentVerdict r = .precluded := by
  simp [establishmentVerdict, h]

/-- Art. 15(3): outside Art. 15(4), a listed requirement is compliant if and only if it is
    non-discriminatory, necessary and proportionate. -/
theorem art15_iff (r : Requirement) (h : r.kind.art15 = true) (hs : r.obstructsSGEI = false) :
    establishmentVerdict r = .compliant ↔
      r.nonDiscriminatory = true ∧ r.reason.overriding = true ∧ r.proportionate = true := by
  have h14 : r.kind.art14 = false := by
    cases hk : r.kind <;> simp_all [Kind.art14, Kind.art15]
  by_cases hc : r.art15Conditions = true
  · simp only [Requirement.art15Conditions, Bool.and_eq_true] at hc
    simp [establishmentVerdict, h14, h, hs, Requirement.art15Conditions, hc]
  · simp only [Requirement.art15Conditions, Bool.and_eq_true, not_and] at hc
    simp only [establishmentVerdict, h14, h, hs, Requirement.art15Conditions]
    constructor
    · intro hv
      by_cases h1 : r.nonDiscriminatory = true <;> by_cases h2 : r.reason.overriding = true <;>
        simp_all
    · intro ⟨h1, h2, h3⟩
      exact absurd h3 (hc ⟨h1, h2⟩)

/-- Non-vacuity witness for `art14_never_compliant` and `art15_iff` (Arts. 14 and 15(3)): a
    prohibited requirement exists, and an Art. 15 requirement outside Art. 15(4) may be compliant
    or precluded. -/
theorem art14_art15_witness :
    (∃ r : Requirement, r.kind.art14 = true) ∧
    (∃ r : Requirement, r.kind.art15 = true ∧ r.obstructsSGEI = false ∧
      establishmentVerdict r = .compliant) ∧
    (∃ r : Requirement, r.kind.art15 = true ∧ r.obstructsSGEI = false ∧
      establishmentVerdict r = .precluded) :=
  ⟨⟨⟨.nationality, true, .publicHealth, true, false, false⟩, rfl⟩,
   ⟨⟨.legalForm, true, .consumerProtection, true, false, false⟩, rfl, rfl, rfl⟩,
   ⟨⟨.legalForm, true, .economic, true, false, false⟩, rfl, rfl, rfl⟩⟩

/-- Art. 15(3)(b): a listed requirement justified only by an economic aim is precluded. -/
theorem art15_economic_precluded (r : Requirement) (h : r.kind.art15 = true)
    (hs : r.obstructsSGEI = false) (he : r.reason = .economic) :
    establishmentVerdict r = .precluded := by
  have h14 : r.kind.art14 = false := by
    cases hk : r.kind <;> simp_all [Kind.art14, Kind.art15]
  simp [establishmentVerdict, h14, h, hs, Requirement.art15Conditions, he, Reason.overriding]

/-- Art. 1(5) and C-393/17 (para. 62): laying a requirement down in criminal law changes nothing
    in its assessment. -/
theorem criminal_irrelevant (r : Requirement) :
    establishmentVerdict { r with criminal := true } = establishmentVerdict r := rfl

/-- Art. 15(6): from 28 December 2006 no new requirement of a kind listed in Art. 15(2) may be
    introduced unless it meets Art. 15(3). -/
def art15Start : Date := ⟨2006, 12, 28⟩

/-- Art. 15(6): a new listed requirement introduced on `introduced` is lawful. -/
def newRequirementLawful (r : Requirement) (introduced : Date) : Bool :=
  !r.kind.art15 || decide (introduced.toDays < art15Start.toDays) || r.obstructsSGEI ||
    r.art15Conditions

/-- Art. 15(7), second subparagraph: last day of the Commission's three-month examination of a
    notified requirement, under Regulation 1182/71 (`hol`: Commission holidays). -/
def commissionExaminationEnd (hol : List Date) (received : Date) : Date :=
  periodEndDate hol received (.months 3)

/-! ## Free movement of services: Arts. 16 to 20 -/

/-- Art. 17(1) to (15): matters to which Art. 16 does not apply. -/
inductive Art17Matter where
  /-- Art. 17(1)(a): postal services of general economic interest. -/
  | postal
  /-- Art. 17(1)(b): electricity services of general economic interest. -/
  | electricity
  /-- Art. 17(1)(c): gas services of general economic interest. -/
  | gas
  /-- Art. 17(1)(d): water distribution and supply, waste water. -/
  | water
  /-- Art. 17(1)(e): treatment of waste. -/
  | wasteTreatment
  /-- Art. 17(1): other services of general economic interest provided in another Member State. -/
  | otherSGEI
  /-- Art. 17(2): matters covered by Directive 96/71/EC (posting of workers). -/
  | postingOfWorkers
  /-- Art. 17(3): matters covered by Directive 95/46/EC (data protection, now the GDPR). -/
  | dataProtection
  /-- Art. 17(4): matters covered by Directive 77/249/EEC (lawyers' services). -/
  | lawyers
  /-- Art. 17(5): judicial recovery of debts. -/
  | judicialDebtRecovery
  /-- Art. 17(6): Title II of Directive 2005/36/EC and activities reserved to a profession. -/
  | reservedProfession
  /-- Art. 17(7): matters covered by Regulation (EEC) No 1408/71. -/
  | socialSecurity
  /-- Art. 17(8): administrative formalities of Directive 2004/38/EC. -/
  | residenceFormalities
  /-- Art. 17(9): visas and residence permits of third-country nationals. -/
  | thirdCountryNationals
  /-- Art. 17(10): shipments of waste. -/
  | wasteShipment
  /-- Art. 17(11): copyright, neighbouring rights, topographies, databases, industrial property. -/
  | intellectualProperty
  /-- Art. 17(12): acts requiring by law the involvement of a notary. -/
  | notarialActs
  /-- Art. 17(13): matters covered by Directive 2006/43/EC (statutory audit). -/
  | statutoryAudit
  /-- Art. 17(14): registration of vehicles leased in another Member State. -/
  | leasedVehicles
  /-- Art. 17(15): contractual and non-contractual obligations under private international
      law. -/
  | privateInternationalLaw
  deriving DecidableEq, Repr

/-- Art. 16(2): the requirement is listed. -/
def Kind.art16List : Kind → Bool
  | .establishmentObligation | .infrastructureBan | .contractualRestriction | .identityDocument
  | .recipientRestriction => true
  | .authorisationObligation provided => !provided
  | .equipment hs => !hs
  | _ => false

/-- The reading of Art. 16(2) and (3) (see the assumptions). -/
inductive Art16Reading where
  /-- Art. 16(2) is categorical. -/
  | strict
  /-- A listed requirement may still be saved under Art. 16(3) if it meets Art. 16(1). -/
  | justifiable
  deriving DecidableEq, Repr

/-- Art. 16(1)(a) to (c): non-discrimination, necessity for one of the four reasons, and
    proportionality. -/
def Requirement.art16Conditions (r : Requirement) : Bool :=
  r.nonDiscriminatory && r.reason.art16 && r.proportionate

/-- Arts. 16 and 17: verdict on a requirement imposed by the Member State where the service is
    provided on a provider established in another Member State. `matter` is the Art. 17 matter
    the requirement concerns, if any. -/
def serviceVerdict (rd : Art16Reading) (matter : Option Art17Matter) (r : Requirement) :
    Verdict :=
  match matter with
  | some _ => .notCaught
  | none =>
    if r.kind = .employmentConditions then .compliant
    else if r.kind.art16List then
      (match rd with
       | .strict => .precluded
       | .justifiable => if r.art16Conditions then .compliant else .precluded)
    else if r.art16Conditions then .compliant else .precluded

/-- Art. 17: Art. 16 does not apply to a requirement concerning a derogated matter, whatever its
    content. -/
theorem art17_derogated (rd : Art16Reading) (m : Art17Matter) (r : Requirement) :
    serviceVerdict rd (some m) r = .notCaught := rfl

/-- Art. 16(1): outside Art. 17 and the list of Art. 16(2), a requirement complies exactly when
    the three principles are respected. -/
theorem art16_iff (rd : Art16Reading) (r : Requirement) (he : r.kind ≠ .employmentConditions)
    (hl : r.kind.art16List = false) :
    serviceVerdict rd none r = .compliant ↔ r.art16Conditions = true := by
  simp [serviceVerdict, he, hl]

/-- Arts. 16(1)(b) and 15(3)(b): consumer protection may justify a requirement on establishment
    but not on the free provision of services. -/
theorem consumer_protection_contrast (rd : Art16Reading) :
    let r : Requirement :=
      { kind := .fixedTariffs, nonDiscriminatory := true, reason := .consumerProtection,
        proportionate := true }
    establishmentVerdict r = .compliant ∧ serviceVerdict rd none r = .precluded := by
  cases rd <;> decide

/-- Non-vacuity witness for `art16_iff` (Art. 16(1)): outside Art. 17 and Art. 16(2), a
    requirement may be compliant or precluded. -/
theorem art16_witness :
    (∃ r : Requirement, r.kind ≠ .employmentConditions ∧ r.kind.art16List = false ∧
      serviceVerdict .strict none r = .compliant) ∧
    (∃ r : Requirement, r.kind ≠ .employmentConditions ∧ r.kind.art16List = false ∧
      serviceVerdict .strict none r = .precluded) :=
  ⟨⟨⟨.other, true, .publicHealth, true, false, false⟩, by decide, rfl, rfl⟩,
   ⟨⟨.other, true, .consumerProtection, true, false, false⟩, by decide, rfl, rfl⟩⟩

/-- Art. 16(2): under the strict reading a listed requirement is never compliant. -/
theorem art16_list_precluded (r : Requirement) (h : r.kind.art16List = true) :
    serviceVerdict .strict none r = .precluded := by
  have he : r.kind ≠ .employmentConditions := by
    intro hk; rw [hk] at h; simp [Kind.art16List] at h
  simp [serviceVerdict, he, h]

/-- Art. 16(2), (3): the strict reading is never more permissive than the other one. -/
theorem art16_strict_stricter (m : Option Art17Matter) (r : Requirement)
    (h : serviceVerdict .strict m r = .compliant) : serviceVerdict .justifiable m r = .compliant := by
  cases m with
  | some _ => simp [serviceVerdict] at h
  | none =>
    simp only [serviceVerdict] at h ⊢
    by_cases he : r.kind = .employmentConditions
    · simp [he]
    · by_cases hl : r.kind.art16List = true
      · simp [he, hl] at h
      · simp_all

/-- Art. 16(2), (3): the two readings differ: an establishment obligation for public-health
    reasons, non-discriminatory and proportionate. -/
theorem art16_readings_differ :
    let r : Requirement :=
      { kind := .establishmentObligation, nonDiscriminatory := true, reason := .publicHealth,
        proportionate := true }
    serviceVerdict .strict none r = .precluded ∧ serviceVerdict .justifiable none r = .compliant :=
  by decide

/-- Art. 18(1), (2): a case-by-case measure on the safety of a service supplied by a provider
    established in another Member State. -/
structure SafetyMeasure where
  /-- Art. 18(1): exceptional circumstances, safety of services. -/
  exceptional : Bool
  /-- Art. 18(2)(a): the national provisions are not harmonised at Union level. -/
  notHarmonised : Bool
  /-- Art. 18(2)(b): higher protection than a measure of the Member State of establishment. -/
  higherProtection : Bool
  /-- Art. 18(2)(c): the Member State of establishment took no or insufficient measures. -/
  establishmentInsufficient : Bool
  /-- Art. 18(2)(d): proportionate. -/
  proportionate : Bool
  /-- Art. 35(6): urgency. -/
  urgent : Bool := false
  /-- Art. 35(3): day of notification to the Commission and the Member State of establishment. -/
  notified : Option Date
  deriving DecidableEq, Repr

/-- Helper for Art. 35(4): day number of the `n`-th working day after day `start` (Regulation
    1182/71, Art. 2(2)). -/
def nthWorkingDayAfter (hol : List Date) (start : Nat) : Nat → Nat
  | 0 => start
  | n + 1 => nextWorkingDay hol (nthWorkingDayAfter hol start n + 1)

/-- Art. 35(4): first day on which the measure may be taken: the day after the fifteenth working
    day following notification (see the assumptions). -/
def earliestMeasureDay (hol : List Date) (notified : Date) : Nat :=
  nthWorkingDayAfter hol notified.toDays 15 + 1

/-- Helper for Art. 35(4): the `n`-th working day after a day is at least `n` days later. -/
theorem nthWorkingDayAfter_ge (hol : List Date) (s n : Nat) : s + n ≤ nthWorkingDayAfter hol s n := by
  induction n with
  | zero => simp [nthWorkingDayAfter]
  | succ k ih =>
    have := le_nextWorkingDay hol (nthWorkingDayAfter hol s k + 1)
    simp only [nthWorkingDayAfter]
    omega

/-- Art. 35(4): the measure can never be taken earlier than 16 days after notification. -/
theorem earliestMeasureDay_ge (hol : List Date) (d : Date) :
    d.toDays + 16 ≤ earliestMeasureDay hol d := by
  have := nthWorkingDayAfter_ge hol d.toDays 15
  unfold earliestMeasureDay
  omega

/-- Arts. 18 and 35: the measure may be taken on day `today`. -/
def SafetyMeasure.lawfulOn (hol : List Date) (m : SafetyMeasure) (today : Date) : Bool :=
  m.exceptional && m.notHarmonised && m.higherProtection && m.establishmentInsufficient &&
    m.proportionate &&
    (m.urgent ||
      match m.notified with
      | some d => decide (earliestMeasureDay hol d ≤ today.toDays)
      | none => false)

/-- Art. 19(a), (b): restrictions on recipients using a service from another Member State. -/
inductive RecipientRestriction where
  /-- Art. 19(a): obligation to obtain authorisation or make a declaration. -/
  | authorisationOrDeclaration
  /-- Art. 19(b): discriminatory limits on financial assistance. -/
  | discriminatoryAssistance
  /-- Any other restriction on the use of the service. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 19: Member States may not impose on recipients requirements restricting the use of a
    service from another Member State; every restriction, listed or not, is caught. -/
def recipientRestrictionAllowed (_ : RecipientRestriction) : Bool := false

/-- Who sets the access condition differentiating between recipients (Art. 20). -/
inductive Author where
  /-- Art. 20(1): a Member State requirement. -/
  | memberState
  /-- Art. 20(2): the provider's general conditions of access. -/
  | provider
  deriving DecidableEq, Repr

/-- Art. 20: an access condition differentiating by the recipient's nationality or residence is
    lawful only in the provider's general conditions, and only where directly justified by
    objective criteria. -/
def accessConditionLawful (author : Author) (differentiates objectivelyJustified : Bool) : Bool :=
  !differentiates ||
    match author with
    | .memberState => false
    | .provider => objectivelyJustified

/-- Art. 20: the same justified difference is lawful for a provider and unlawful for a Member
    State. -/
theorem art20_contrast :
    accessConditionLawful .provider true true = true ∧
      accessConditionLawful .memberState true true = false := ⟨rfl, rfl⟩

/-! ## Quality of services: Arts. 22 to 27 -/

/-- Art. 22(1)(a) to (k) and 22(3)(a) to (e): items of information. -/
inductive InfoItem where
  /-- Art. 22(1)(a): name, legal status and form, address, contact details. -/
  | identity
  /-- Art. 22(1)(b): trade register and number. -/
  | register
  /-- Art. 22(1)(c): competent authority or point of single contact. -/
  | authority
  /-- Art. 22(1)(d): VAT identification number. -/
  | vatNumber
  /-- Art. 22(1)(e): professional body, title and Member State of grant. -/
  | professionalBody
  /-- Art. 22(1)(f): general conditions and clauses. -/
  | generalConditions
  /-- Art. 22(1)(g): clauses on applicable law or competent courts. -/
  | lawAndForum
  /-- Art. 22(1)(h): an after-sales guarantee not imposed by law. -/
  | afterSalesGuarantee
  /-- Art. 22(1)(i): the price, where pre-determined. -/
  | price
  /-- Art. 22(1)(j): the main features of the service. -/
  | mainFeatures
  /-- Art. 22(1)(k): insurance or guarantees under Art. 23(1). -/
  | insurance
  /-- Art. 22(3)(a): price or method of calculation or estimate, on request. -/
  | priceMethod
  /-- Art. 22(3)(b): applicable professional rules, on request. -/
  | professionalRules
  /-- Art. 22(3)(c): multidisciplinary activities and conflicts of interest, on request. -/
  | multidisciplinary
  /-- Art. 22(3)(d): codes of conduct, on request. -/
  | codesOfConduct
  /-- Art. 22(3)(e): non-judicial dispute settlement, on request. -/
  | disputeSettlement
  deriving DecidableEq, Repr

/-- Facts about a provider which determine its information duties (Art. 22). -/
structure ProviderFacts where
  /-- Art. 22(1)(b). -/
  registered : Bool := false
  /-- Art. 22(1)(c). -/
  authorised : Bool := false
  /-- Art. 22(1)(d). -/
  vatLiable : Bool := true
  /-- Art. 22(1)(e), 22(3)(b). -/
  regulatedProfession : Bool := false
  /-- Art. 22(1)(f). -/
  generalConditions : Bool := false
  /-- Art. 22(1)(g). -/
  lawOrForumClauses : Bool := false
  /-- Art. 22(1)(h). -/
  afterSalesGuarantee : Bool := false
  /-- Art. 22(1)(i), 22(3)(a): the price is pre-determined. -/
  predeterminedPrice : Bool := true
  /-- Art. 22(1)(j): the main features are apparent from the context. -/
  featuresApparent : Bool := false
  /-- Art. 22(1)(k). -/
  insured : Bool := false
  /-- Art. 22(3)(c). -/
  multidisciplinary : Bool := false
  /-- Art. 22(3)(d). -/
  codeOfConduct : Bool := false
  /-- Art. 22(3)(e), 27(4). -/
  adrScheme : Bool := false
  deriving DecidableEq, Repr

/-- Helper for Art. 22: keep an item if its condition holds. -/
def keepIf (c : Bool) (i : InfoItem) : List InfoItem := if c then [i] else []

/-- Art. 22(1): information the provider must make available in every case. -/
def requiredInfo (p : ProviderFacts) : List InfoItem :=
  [.identity] ++ keepIf p.registered .register ++ keepIf p.authorised .authority ++
    keepIf p.vatLiable .vatNumber ++ keepIf p.regulatedProfession .professionalBody ++
    keepIf p.generalConditions .generalConditions ++ keepIf p.lawOrForumClauses .lawAndForum ++
    keepIf p.afterSalesGuarantee .afterSalesGuarantee ++ keepIf p.predeterminedPrice .price ++
    keepIf (!p.featuresApparent) .mainFeatures ++ keepIf p.insured .insurance

/-- Art. 22(3): additional information the provider must supply at the recipient's request. -/
def onRequestInfo (p : ProviderFacts) : List InfoItem :=
  keepIf (!p.predeterminedPrice) .priceMethod ++ keepIf p.regulatedProfession .professionalRules ++
    keepIf p.multidisciplinary .multidisciplinary ++ keepIf p.codeOfConduct .codesOfConduct ++
    keepIf p.adrScheme .disputeSettlement

/-- Art. 22(1), (3) and (4): every required item (and, if requested, every on-request item) is
    given in good time before the contract is concluded or the service provided. The way it is
    given (Art. 22(2)(a) to (d)) is the provider's choice. -/
def informationCompliant (p : ProviderFacts) (requested : Bool) (shown : List InfoItem)
    (inGoodTime : Bool) : Bool :=
  inGoodTime && (requiredInfo p).all (shown.contains ·) &&
    (!requested || (onRequestInfo p).all (shown.contains ·))

/-- Art. 22(1)(a): identity is always required. -/
theorem identity_always_required (p : ProviderFacts) : InfoItem.identity ∈ requiredInfo p := by
  simp [requiredInfo]

/-- Art. 22(1)(i), 22(3)(a): the price is either given up front or available on request, never
    both and never neither. -/
theorem price_or_method (p : ProviderFacts) :
    (InfoItem.price ∈ requiredInfo p) ≠ (InfoItem.priceMethod ∈ onRequestInfo p) := by
  cases h : p.predeterminedPrice <;> simp [requiredInfo, onRequestInfo, keepIf, h]

/-- Art. 23(1), (2): the insurance a Member State may require of a provider. -/
structure InsuranceRequirement where
  /-- Art. 23(1): direct and particular risk to health, safety or financial security. -/
  directParticularRisk : Bool
  /-- Art. 23(1): appropriate to the nature and extent of the risk. -/
  appropriate : Bool
  /-- Art. 23(2): the provider is already covered by an equivalent guarantee in another Member
      State of establishment (`some true` if fully, `some false` if only partly equivalent). -/
  existingCover : Option Bool
  /-- Art. 23(2): the requirement asks only for a supplement covering the gaps. -/
  onlySupplement : Bool := false
  deriving DecidableEq, Repr

/-- Art. 23(1), (2): the Member State may impose the insurance requirement. `existingCover` is
    `some true` for full and `some false` for partial equivalence. -/
def InsuranceRequirement.allowed (i : InsuranceRequirement) : Bool :=
  i.directParticularRisk && i.appropriate &&
    match i.existingCover with
    | none => true
    | some true => false
    | some false => i.onlySupplement

/-- Art. 24(1), (2): rules on commercial communications by regulated professions. -/
def commercialCommunicationRuleLawful (totalBan : Bool) (r : Requirement) : Bool :=
  !totalBan && r.art15Conditions

/-- Art. 24(1): a total ban on commercial communications by a regulated profession is never
    lawful. -/
theorem total_ban_unlawful (r : Requirement) : commercialCommunicationRuleLawful true r = false :=
  rfl

/-- Art. 25(1): providers that may be subject to exclusivity or partnership restrictions. -/
inductive ProviderType where
  /-- Art. 25(1)(a): regulated professions. -/
  | regulatedProfession
  /-- Art. 25(1)(b): certification, accreditation, technical monitoring, test or trial
      services. -/
  | certification
  /-- Other providers. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 25(1): a requirement of exclusive activity or restricting multidisciplinary activities
    is lawful only for the providers of points (a) and (b), where justified to secure
    independence and impartiality (and professional ethics for regulated professions). -/
def multidisciplinaryRestrictionLawful (t : ProviderType) (justified : Bool) : Bool :=
  match t with
  | .regulatedProfession | .certification => justified
  | .other => false

/-- Art. 27(1), (2) and (4): the provider's dispute-settlement duties. -/
structure ComplaintHandling where
  /-- Art. 27(1): contact details for complaints, including postal address. -/
  contactDetails : Bool
  /-- Art. 27(1): response in the shortest possible time with best efforts. -/
  prompt : Bool
  /-- Art. 27(2): the provider can demonstrate compliance with information duties. -/
  canProveInformation : Bool
  /-- Art. 27(4): information on the non-judicial dispute settlement scheme, if any. -/
  adrInformed : Bool
  deriving DecidableEq, Repr

/-- Art. 27(1), (2) and (4): the duties are met. -/
def ComplaintHandling.compliant (c : ComplaintHandling) (adrScheme : Bool) : Bool :=
  c.contactDetails && c.prompt && c.canProveInformation && (!adrScheme || c.adrInformed)

/-- Art. 27(3): an equivalent guarantee from a credit institution or insurer authorised in
    another Member State must be recognised for compliance with a judicial decision. -/
def guaranteeRecognised (equivalent authorisedInMemberState : Bool) : Bool :=
  equivalent && authorisedInMemberState

/-! ## Administrative cooperation: Arts. 28 to 35 -/

/-- Who supervises a requirement during a temporary provision of services (Arts. 30 and 31). -/
inductive Supervisor where
  /-- Art. 31(1): the Member State where the service is provided. -/
  | hostState
  /-- Art. 30(1): the Member State of establishment, with checks by the host State on request
      (Art. 31(3)). -/
  | establishmentState
  deriving DecidableEq, Repr

/-- Arts. 30(1) and 31(1): requirements imposed by the host State under Art. 16 or 17 are
    supervised by it; other requirements by the Member State of establishment. -/
def supervisor (imposedByHostUnderArt16or17 : Bool) : Supervisor :=
  if imposedByHostUnderArt16or17 then .hostState else .establishmentState

/-- Art. 31(4): on-the-spot checks by the host State on its own initiative are lawful if not
    discriminatory, not motivated by establishment elsewhere and proportionate. -/
def ownInitiativeCheckLawful (nonDiscriminatory notMotivatedByEstablishment proportionate : Bool) :
    Bool :=
  nonDiscriminatory && notMotivatedByEstablishment && proportionate

/-- Art. 30(2): the Member State of establishment may not refrain from acting because the
    service was provided or caused damage in another Member State. -/
def mayRefrainForForeignDamage : Bool := false

/-- Art. 28(3): a request for information or checks is lawful if motivated; the information is
    used only for the matter for which it was requested. -/
def requestLawful (motivated usedOnlyForMatter : Bool) : Bool := motivated && usedOnlyForMatter

/-- Arts. 29(3) and 32(1): an alert to all (Art. 29(3)) or the concerned (Art. 32(1)) Member
    States and the Commission is due on serious damage to health, safety or the environment. -/
def alertDue (seriousDamageRisk : Bool) : Bool := seriousDamageRisk

/-- Art. 33(1), (2): disciplinary, administrative or criminal sanctions are communicated only once
    final and only if directly relevant to the provider's competence or reliability; the
    provider is informed. -/
def reputeInformationCommunicable (final directlyRelevant : Bool) : Bool := final && directlyRelevant

/-! ## Dates: Arts. 16(4), 39, 41, 44 and 45 -/

/-- Art. 45: publication in OJ L 376 of 27 December 2006; entry into force on the following day. -/
def published : Date := ⟨2006, 12, 27⟩

/-- Art. 45: entry into force on the day following publication. -/
def entryIntoForce : Date := published.addDays 1

/-- Art. 44(1): transposition before 28 December 2009, so the last day is 27 December 2009. -/
def transpositionDeadline : Date := ⟨2009, 12, 27⟩

/-- Art. 39(1), (5): mutual evaluation reports by 28 December 2009. -/
def mutualEvaluationReports : Date := ⟨2009, 12, 28⟩

/-- Arts. 16(4) and 41: first Commission report by 28 December 2011, then every three years. -/
def reviewReport (n : Nat) : Date := ⟨2011 + 3 * n, 12, 28⟩

/-- Art. 45: the Directive entered into force on 28 December 2006, the date of Art. 15(6). -/
theorem entryIntoForce_eq : entryIntoForce = art15Start := by decide

/-- Art. 46 of 32006L0123: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art46Addressees : List String := ["Member States"]

end EuLaw.InternalMarket.ServicesDirective
