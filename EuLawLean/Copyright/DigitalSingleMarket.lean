import EuLawLean.Copyright.InfoSoc
import EuLawLean.Copyright.TermAndRights
import EuLawLean.Copyright.OrphanWorks
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive (EU) 2019/790 on copyright and related rights in the Digital Single Market

Directive (EU) 2019/790 of the European Parliament and of the Council of 17 April 2019 on
copyright and related rights in the Digital Single Market and amending Directives 96/9/EC and
2001/29/EC (OJ L 130, 17.5.2019, p. 92), ELI <http://data.europa.eu/eli/dir/2019/790/oj>.
Version used: the base act, CELEX 32019L0790 (article list from CELLAR, 32 articles, none
deleted). CELLAR records no amending act and no corrigendum. Art. 24 (amendments to Directives
96/9/EC and 2001/29/EC) is reflected in `EuLaw.Copyright.InfoSoc` and
`EuLaw.Copyright.Databases`; here it is context only.

Reused modules: `InfoSoc` (Member States, the optional exceptions of Art. 5 of 2001/29 used by
Art. 17(7)), `TermAndRights.Term` (the press publishers' term of Art. 15(4) and the expired
term of Art. 14), `OrphanWorks.earliestOutOfCommerceUse` (the six months of Art. 10(1)),
`OfficialJournal.entryIntoForce` (Art. 31).

## Checked figures and rules

* Art. 2: research organisation (points (1)(a), (b) and the preferential-access proviso),
  text and data mining, cultural heritage institution, press publication (points (4)(a) to (c),
  scientific periodicals excluded), online content-sharing service provider (point (6) and the
  listed exclusions).
* Art. 3: mandatory TDM exception for research organisations and cultural heritage institutions
  with lawful access, for scientific research; rights of 96/9 Arts. 5(a), 7(1), 2001/29 Art. 2
  and Art. 15(1); retention with security for research and verification (Art. 3(2)).
* Art. 4: general TDM exception, also over 2009/24 Art. 4(1)(a), (b); applies only if the use has
  not been expressly reserved in an appropriate manner (Art. 4(3)); Art. 4(4) leaves Art. 3
  intact; retention as long as necessary (Art. 4(2)).
* Art. 5: illustration for teaching, non-commercial, under the responsibility of an educational
  establishment, on its premises, other venues or a secure electronic environment, with source
  indication unless impossible; Art. 5(2) licence carve-out; Art. 5(3) country of the
  establishment.
* Art. 6: preservation copies by cultural heritage institutions of works permanently in their
  collections, to the extent necessary.
* Art. 7(1): contractual provisions contrary to Arts. 3, 5 and 6 are unenforceable (not Art. 4).
* Art. 8: out-of-commerce works: extended licence by a sufficiently representative CMO
  (Art. 8(1)), fall-back exception only where no such CMO exists (Art. 8(2), (3)), opt-out at
  any time (Art. 8(4)), out-of-commerce presumption (Art. 8(5)), CMO of the institution's Member
  State (Art. 8(6)), third-country sets (Art. 8(7)).
* Art. 9: cross-border licences, use under the exception located where the institution is
  established.
* Art. 10(1): information on the EUIPO portal at least six months before distribution,
  communication or making available.
* Art. 11: consultation of stakeholders before national requirements under Art. 8(5).
* Art. 12: extended collective licensing, national option, safeguards of Art. 12(2), (3); not
  for mandatory collective management (Art. 12(4)); Commission report by 10 April 2021
  (Art. 12(6)).
* Art. 13: negotiation mechanism for video on demand, notification by 7 June 2021.
* Art. 14: reproductions of visual art in the public domain are not protected unless original.
* Art. 15: press publishers' right for online uses by information society service providers;
  not private non-commercial uses by individuals, hyperlinking, individual words or very short
  extracts (Art. 15(1)); not invocable against authors, other licensees or for expired works
  (Art. 15(2)); expiry two years after publication counted from 1 January of the following year,
  not for publications first published before 6 June 2019 (Art. 15(4)); authors' appropriate
  share (Art. 15(5)).
* Art. 16: national option for publishers' share of compensation.
* Art. 17: communication to the public by the provider (Art. 17(1)); authorisation covers
  non-commercial users (Art. 17(2)); no hosting safe harbour (Art. 17(3)); liability unless
  points (a), (b), (c) of Art. 17(4); new services regime under three years in the Union and
  turnover below EUR 10 million, plus stay-down above 5 million average monthly unique visitors
  (Art. 17(6)); quotation, criticism, review, caricature, parody, pastiche (Art. 17(7)); no
  general monitoring and information to rightholders (Art. 17(8)); complaint and redress with
  human review (Art. 17(9)).
* Art. 18: appropriate and proportionate remuneration.
* Art. 19: transparency at least once a year, sub-licensees, collective management exclusion
  (Art. 19(6)), insignificant contributions (Art. 19(4)); applies from 7 June 2022 (Art. 27).
* Art. 20: contract adjustment, unless a comparable collective agreement or a CMO agreement.
* Art. 21: alternative dispute resolution for Arts. 19 and 20.
* Art. 22: revocation for lack of exploitation of an exclusive licence or transfer, after a
  reasonable time, notification and an appropriate deadline; not where the author could remedy
  the lack (Art. 22(4)); Art. 22(5) option.
* Art. 23: provisions preventing compliance with Arts. 19, 20, 21 unenforceable; Arts. 18 to 22
  do not apply to authors of computer programs.
* Art. 26: application to works protected on or after 7 June 2021.
* Art. 29: transposition by 7 June 2021. Art. 30: Art. 17(6) assessment by 7 June 2024, review
  no sooner than 7 June 2026. Art. 31: entry into force on 6 June 2019 (publication
  17 May 2019).

## Case law

Poland v Parliament and Council (C-401/19, judgment of 26 April 2022, Grand Chamber): action
for annulment of Art. 17(4)(b) and (c) in fine (in the alternative, of Art. 17 as a whole)
dismissed. The Court held (paras. 86 and 90) that a
filtering system which does not distinguish adequately between lawful and unlawful content is
incompatible with Art. 11 of the Charter, and that providers cannot be required to prevent
uploads whose unlawfulness would require an independent assessment of the content
(`blockingRequired`).

## Assumptions

* Evaluative findings (lawful access, best efforts, high industry standards, sufficient
  representativeness, good faith, appropriateness of remuneration, disproportionately low
  remuneration, reasonable time) are Boolean inputs.
* Art. 4(3): following recital 18, for content made publicly available online only a
  machine-readable reservation (including metadata and website terms) is appropriate; for other
  content a contractual or unilateral reservation also counts. A contract term excluding TDM is
  therefore modelled as a reservation by other means (`Reservation.otherMeans`); the field
  `contractExcludes` only shows that Art. 3 ignores such a term (Art. 7(1)).
* Art. 17(4), (7) and C-401/19: `blockingRequired` says when a provider can be required to block
  an upload; lawful content must not be blocked (Art. 17(7), first subparagraph), and content
  whose unlawfulness needs an independent assessment cannot be required to be blocked
  (para. 90).
* Art. 17(6): "less than three years" is read as strictly before the date 36 months (by
  `Date.addMonths`) after first availability in the Union. Following recital 67,
  a service pursuing the activity of an existing provider (new name, successor) does not
  benefit. Turnover is in cents and is the annual turnover under Recommendation 2003/361/EC.
* Art. 15(4): the term is 1 January of the year after publication plus two years, so the right
  ends on 31 December of the second year after the year of publication; "first published
  before 6 June 2019" uses the date of first publication.
* Art. 19(1): "at least once a year" is read as each statement due no later than twelve months
  (by `Date.addMonths`) after the previous one or the start of the obligation.
* Member States are ISO codes, as in `InfoSoc.memberStates`.

Not modelled: Art. 1 and Art. 25 (relationship with other directives) beyond the module text,
Art. 24 (amendments, modelled in the amended acts), Art. 28 (data protection), Art. 32
(addressees); the exact content of national transpositions.
-/

namespace EuLaw.Copyright.DigitalSingleMarket

open EuLaw.Time

/-! ## Dates (Arts. 12, 13, 26, 27, 29, 30, 31) -/

/-- Art. 31: publication in the Official Journal, OJ L 130, 17.5.2019. -/
def published : Date := ⟨2019, 5, 17⟩

/-- Art. 31: entry into force on the twentieth day following publication. -/
def inForce : Date := ⟨2019, 6, 6⟩

/-- Art. 31: the twentieth day following 17 May 2019 is 6 June 2019. -/
theorem inForce_eq : EuLaw.Institutions.OfficialJournal.entryIntoForce published none = inForce := by
  decide

/-- Art. 29(1): transposition deadline; Art. 26(1): application date. -/
def transposition : Date := ⟨2021, 6, 7⟩

/-- Art. 27: agreements are subject to the transparency obligation of Art. 19 from this date. -/
def transparencyFrom : Date := ⟨2022, 6, 7⟩

/-- Art. 12(6): Commission report on extended collective licensing due by 10 April 2021. -/
def eclReportDue : Date := ⟨2021, 4, 10⟩

/-- Art. 13: notification of the impartial body or mediators no later than 7 June 2021. -/
def negotiationBodyNotification : Date := ⟨2021, 6, 7⟩

/-- Art. 30(1), second subparagraph: assessment of the Art. 17(6) regime by 7 June 2024. -/
def art17AssessmentDue : Date := ⟨2024, 6, 7⟩

/-- Art. 30(1), first subparagraph: the review is carried out no sooner than 7 June 2026. -/
def reviewNotBefore : Date := ⟨2026, 6, 7⟩

/-- Art. 15(4), second subparagraph: press publications first published before this date are
    excluded. -/
def pressCutOff : Date := ⟨2019, 6, 6⟩

/-- Art. 26: the Directive applies to works protected by national copyright law on or after
    7 June 2021; acts concluded and rights acquired before that date are not affected
    (Art. 26(2)). -/
def appliesToWork (protectedOnOrAfterApplication : Bool) : Bool := protectedOnOrAfterApplication

/-- Art. 26(2): an act concluded before 7 June 2021 is unaffected. -/
def actUnaffected (concluded : Date) : Bool := decide (concluded < transposition)

/-! ## Definitions (Art. 2) -/

/-- Art. 2(1): facts about an entity claiming to be a research organisation. -/
structure ResearchEntity where
  /-- A university (including its libraries), research institute or other entity whose primary
      goal is scientific research or education involving research. -/
  primaryGoalResearch : Bool
  /-- Art. 2(1)(a): not-for-profit or reinvesting all profits in its scientific research. -/
  notForProfitOrReinvests : Bool
  /-- Art. 2(1)(b): public interest mission recognised by a Member State. -/
  publicInterestMission : Bool
  /-- Proviso of Art. 2(1): an undertaking with decisive influence enjoys preferential access to
      the results. -/
  preferentialAccessByController : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1): research organisation. -/
def ResearchEntity.isResearchOrganisation (e : ResearchEntity) : Bool :=
  e.primaryGoalResearch && (e.notForProfitOrReinvests || e.publicInterestMission) &&
    !e.preferentialAccessByController

/-- Art. 2(3): kinds of institution. -/
inductive InstitutionKind where
  | library
  | museum
  | archive
  | filmOrAudioHeritage
  deriving DecidableEq, Repr

/-- Art. 2(3): an institution, with its accessibility. -/
structure Institution where
  kind : InstitutionKind
  publiclyAccessible : Bool := true
  /-- ISO code of the Member State of establishment (Arts. 5(3), 8(6), 9(2)). -/
  establishedIn : InfoSoc.Country
  deriving DecidableEq, Repr

/-- Art. 2(3): cultural heritage institution: a publicly accessible library or museum, an
    archive or a film or audio heritage institution. -/
def Institution.isCulturalHeritage (i : Institution) : Bool :=
  match i.kind with
  | .library | .museum => i.publiclyAccessible
  | .archive | .filmOrAudioHeritage => true

/-- Art. 2(4): facts about a publication. -/
structure Publication where
  /-- Composed mainly of literary works of a journalistic nature. -/
  mainlyJournalistic : Bool
  /-- Art. 2(4)(a): item within a periodical or regularly updated publication under one title. -/
  periodicalItem : Bool
  /-- Art. 2(4)(b): purpose of informing the general public on news or other topics. -/
  informsPublic : Bool
  /-- Art. 2(4)(c): published under the initiative, editorial responsibility and control of a
      service provider. -/
  editorialControl : Bool
  /-- Last sentence of Art. 2(4): scientific or academic periodical. -/
  scientificOrAcademic : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(4): press publication. -/
def Publication.isPress (p : Publication) : Bool :=
  p.mainlyJournalistic && p.periodicalItem && p.informsPublic && p.editorialControl &&
    !p.scientificOrAcademic

/-- Art. 2(6), second subparagraph: services that are never online content-sharing service
    providers. -/
inductive ExcludedService where
  | notForProfitEncyclopedia
  | notForProfitRepository
  | openSourcePlatform
  | electronicCommunications
  | onlineMarketplace
  | b2bCloud
  | personalCloud
  deriving DecidableEq, Repr

/-- Art. 2(5), (6): facts about an online service. -/
structure Service where
  /-- Art. 2(5): information society service within Directive (EU) 2015/1535. -/
  informationSociety : Bool
  /-- Main or one of the main purposes: storing and giving public access to a large amount of
      protected content uploaded by users. -/
  mainPurposeUserUploads : Bool
  /-- Organises and promotes that content for profit-making purposes. -/
  organisesForProfit : Bool
  excluded : Option ExcludedService := none
  deriving DecidableEq, Repr

/-- Art. 2(6): online content-sharing service provider. -/
def Service.isOCSSP (s : Service) : Bool :=
  s.informationSociety && s.mainPurposeUserUploads && s.organisesForProfit && s.excluded.isNone

/-! ## Exceptions of Title II and the rights they cover (Arts. 3 to 8) -/

/-- The rights to which the Title II and Art. 8(2) exceptions apply. -/
inductive TargetRight where
  /-- Directive 96/9/EC Art. 5(a), (b), (d), (e): database author's rights. -/
  | db5a | db5b | db5d | db5e
  /-- Directive 96/9/EC Art. 7(1): sui generis right. -/
  | db7
  /-- Directive 2001/29/EC Art. 2 (reproduction) and Art. 3 (communication). -/
  | infoSoc2 | infoSoc3
  /-- Directive 2009/24/EC Art. 4(1)(a), (b), (c). -/
  | sw4a | sw4b | sw4c
  /-- Art. 15(1) of this Directive (press publishers). -/
  | press15
  deriving DecidableEq, Repr

/-- The exceptions created by Arts. 3, 4, 5, 6 and 8(2). -/
inductive Exception where
  /-- Art. 3: TDM for scientific research. -/
  | tdmResearch
  /-- Art. 4: general TDM. -/
  | tdmGeneral
  /-- Art. 5: digital and cross-border teaching. -/
  | teaching
  /-- Art. 6: preservation of cultural heritage. -/
  | preservation
  /-- Art. 8(2): out-of-commerce works. -/
  | outOfCommerce
  deriving DecidableEq, Repr

/-- Arts. 3(1), 4(1), 5(1), 6, 8(2): the rights each exception covers, as listed. -/
def Exception.rights : Exception → List TargetRight
  | .tdmResearch => [.db5a, .db7, .infoSoc2, .press15]
  | .tdmGeneral => [.db5a, .db7, .infoSoc2, .sw4a, .sw4b, .press15]
  | .teaching => [.db5a, .db5b, .db5d, .db5e, .db7, .infoSoc2, .infoSoc3, .sw4a, .sw4b, .sw4c,
      .press15]
  | .preservation => [.db5a, .db7, .infoSoc2, .sw4a, .press15]
  | .outOfCommerce => [.db5a, .db5b, .db5d, .db5e, .db7, .infoSoc2, .infoSoc3, .sw4a, .sw4b,
      .sw4c, .press15]

/-- Art. 7(1): contractual provisions contrary to the exceptions of Arts. 3, 5 and 6 are
    unenforceable; Art. 4 (reservation, Art. 4(3)) and Art. 8(2) are not listed. -/
def Exception.contractProof : Exception → Bool
  | .tdmResearch | .teaching | .preservation => true
  | .tdmGeneral | .outOfCommerce => false

/-- Art. 7(2): the first, third and fifth subparagraphs of Art. 6(4) of 2001/29 (technological
    measures) apply to Arts. 3 to 6. -/
def Exception.tpmSafeguard : Exception → Bool
  | .outOfCommerce => false
  | _ => true

/-! ## Text and data mining (Arts. 3 and 4) -/

/-- Art. 3(1): who carries out the mining. -/
inductive Miner where
  | researchOrganisation
  | culturalHeritageInstitution
  /-- Anyone else, for instance a commercial developer. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4(3) and recital 18: how the rightholder reserved TDM. -/
inductive Reservation where
  | none
  /-- Machine-readable means (including metadata and website terms). -/
  | machineReadable
  /-- Contractual agreement or unilateral declaration. -/
  | otherMeans
  deriving DecidableEq, Repr

/-- Arts. 3 and 4: a reproduction or extraction for text and data mining. -/
structure TdmUse where
  miner : Miner
  lawfulAccess : Bool
  /-- Art. 3(1): for the purposes of scientific research. -/
  scientificResearch : Bool
  /-- Content made publicly available online (Art. 4(3)). -/
  publiclyOnline : Bool
  reservation : Reservation := .none
  /-- A contract term purporting to exclude TDM (Art. 7(1)). -/
  contractExcludes : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(3) with recital 18: an express reservation made in an appropriate manner. -/
def TdmUse.validReservation (u : TdmUse) : Bool :=
  match u.reservation with
  | .none => false
  | .machineReadable => true
  | .otherMeans => !u.publiclyOnline

/-- Art. 3(1): the research exception applies; Art. 7(1) makes a contrary contract term
    unenforceable and Art. 4(4) keeps reservations from affecting it. -/
def TdmUse.art3 (u : TdmUse) : Bool :=
  (u.miner == .researchOrganisation || u.miner == .culturalHeritageInstitution) &&
    u.lawfulAccess && u.scientificResearch

/-- Art. 4(1), (3): the general exception applies to lawfully accessible content unless validly
    reserved. A contract term excluding TDM (not made unenforceable by Art. 7(1)) is to be given
    as `Reservation.otherMeans`. -/
def TdmUse.art4 (u : TdmUse) : Bool :=
  u.lawfulAccess && !u.validReservation

/-- Arts. 3 and 4: the mining is permitted under at least one of them. -/
def TdmUse.permitted (u : TdmUse) : Bool := u.art3 || u.art4

/-- Art. 3(2): research copies may be kept if stored with appropriate security and for
    scientific research, including verification of results. Art. 4(2): general TDM copies only as
    long as necessary for the mining. -/
def mayRetain (art3Copy securelyStored forResearch stillNecessaryForTdm : Bool) : Bool :=
  if art3Copy then securelyStored && forResearch else stillNecessaryForTdm

/-- Art. 3(3): rightholders' security measures are allowed only as far as necessary. -/
def securityMeasureAllowed (necessaryForSecurityAndIntegrity : Bool) : Bool :=
  necessaryForSecurityAndIntegrity

/-! ## Teaching and preservation (Arts. 5 and 6) -/

/-- Art. 5(1)(a): where the teaching use takes place. -/
inductive Venue where
  | premises
  | otherVenue
  /-- Secure electronic environment accessible only to pupils, students and teaching staff. -/
  | secureEnvironment
  /-- The open internet. -/
  | openInternet
  deriving DecidableEq, Repr

/-- Art. 5: a digital teaching use. -/
structure TeachingUse where
  illustrationForTeaching : Bool
  nonCommercial : Bool
  underEstablishmentResponsibility : Bool
  venue : Venue
  sourceIndicated : Bool
  sourceImpossible : Bool := false
  /-- Art. 5(2): the Member State excluded this type of material because suitable licences are
      easily available on the market. -/
  licenceCarveOut : Bool := false
  establishmentIn : InfoSoc.Country
  deriving DecidableEq, Repr

/-- Art. 5(1), (2): the teaching exception applies. -/
def TeachingUse.permitted (u : TeachingUse) : Bool :=
  u.illustrationForTeaching && u.nonCommercial && u.underEstablishmentResponsibility &&
    u.venue != .openInternet && (u.sourceIndicated || u.sourceImpossible) && !u.licenceCarveOut

/-- Art. 5(3): a use through a secure electronic environment is deemed to occur solely in the
    Member State of the establishment. -/
def TeachingUse.deemedLocation (u : TeachingUse) : Option InfoSoc.Country :=
  if u.venue == .secureEnvironment then some u.establishmentIn else none

/-- Art. 6: a preservation copy. -/
def preservationPermitted (i : Institution) (permanentlyInCollection forPreservation
    necessary : Bool) : Bool :=
  i.isCulturalHeritage && permanentlyInCollection && forPreservation && necessary

/-- Art. 7(1): a contract term contrary to the exception is enforceable only for exceptions not
    listed in Art. 7(1). -/
def contractTermEnforceable (e : Exception) : Bool := !e.contractProof

/-! ## Out-of-commerce works (Arts. 8 to 11) -/

/-- Art. 8: facts about the out-of-commerce use. -/
structure OutOfCommerce where
  institution : Institution
  /-- Art. 8(1)(a): a CMO sufficiently representative for the type of work and rights exists in
      the Member State of the institution (Art. 8(6)). -/
  representativeCMO : Bool
  /-- Art. 8(1)(b): equal treatment of rightholders in the licence terms. -/
  equalTreatment : Bool
  nonCommercial : Bool
  permanentlyInCollection : Bool
  /-- Art. 8(5): presumed in good faith not available through customary channels after a
      reasonable effort. -/
  outOfCommerce : Bool
  /-- Art. 8(4): the rightholder excluded the work. -/
  optedOut : Bool := false
  /-- Art. 8(7)(a) to (c): the set predominantly consists of third-country works. -/
  predominantlyThirdCountry : Bool := false
  /-- Art. 8(7), second subparagraph: the CMO is representative of the third-country
      rightholders. -/
  cmoRepresentsThirdCountry : Bool := false
  /-- Art. 8(2)(a): author or rightholder named, unless impossible. -/
  attribution : Bool := true
  /-- Art. 8(2)(b): made available on non-commercial websites. -/
  nonCommercialWebsite : Bool := true
  /-- Art. 10(1): date from which the portal information is accessible. -/
  portalNotice : Option Date
  /-- The first distribution, communication or making available. -/
  firstUse : Date
  deriving DecidableEq, Repr

/-- Art. 8(7): the Article applies to the set. -/
def OutOfCommerce.inScope (o : OutOfCommerce) : Bool :=
  !o.predominantlyThirdCountry || o.cmoRepresentsThirdCountry

/-- Art. 10(1): the portal information was accessible at least six months before the use; the
    six months reuse `OrphanWorks.earliestOutOfCommerceUse`. -/
def OutOfCommerce.publicityMet (o : OutOfCommerce) : Bool :=
  match o.portalNotice with
  | none => false
  | some n => decide (OrphanWorks.earliestOutOfCommerceUse n ≤ o.firstUse)

/-- Conditions common to the licence and the exception (Arts. 8(1), (2), (4), (5), (7), 10(1)). -/
def OutOfCommerce.common (o : OutOfCommerce) : Bool :=
  o.institution.isCulturalHeritage && o.nonCommercial && o.permanentlyInCollection &&
    o.outOfCommerce && !o.optedOut && o.inScope && o.publicityMet

/-- Art. 8(1): use under an extended licence from a representative CMO. -/
def OutOfCommerce.licenceRoute (o : OutOfCommerce) : Bool :=
  o.common && o.representativeCMO && o.equalTreatment

/-- Art. 8(2), (3): use under the exception, available only where no representative CMO exists. -/
def OutOfCommerce.exceptionRoute (o : OutOfCommerce) : Bool :=
  o.common && !o.representativeCMO && o.attribution && o.nonCommercialWebsite

/-- Art. 9(2): a use under the exception is deemed to occur in the institution's Member State;
    Art. 9(1): a licence may allow use in any Member State. -/
def OutOfCommerce.deemedLocation (o : OutOfCommerce) : Option InfoSoc.Country :=
  if o.exceptionRoute then some o.institution.establishedIn else none

/-- Art. 11: national specific requirements under Art. 8(5) (such as a cut-off date) require
    prior consultation of rightholders, CMOs and institutions. -/
def specificRequirementsValid (consulted necessaryAndReasonable : Bool) : Bool :=
  consulted && necessaryAndReasonable

/-! ## Extended collective licensing and video on demand (Arts. 12 and 13) -/

/-- Art. 12: a national extended collective licensing mechanism. -/
structure ExtendedLicence where
  /-- Art. 12(1): the Member State opted for the mechanism. -/
  nationalOption : Bool
  /-- Art. 12(1): CMO subject to the national rules implementing Directive 2014/26/EU. -/
  cmoUnder2014_26 : Bool
  /-- Art. 12(2): well-defined area where individual authorisation is onerous and impractical. -/
  wellDefinedOnerousArea : Bool
  /-- Art. 12(3)(a). -/
  representative : Bool
  /-- Art. 12(3)(b). -/
  equalTreatment : Bool
  /-- Art. 12(3)(c): non-members may opt out at any time. -/
  optOut : Bool
  /-- Art. 12(3)(d): publicity from a reasonable period before the use. -/
  publicity : Bool
  /-- Art. 12(4): mandatory collective management (excluded). -/
  mandatoryManagement : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12(1) to (4): the extended effect is lawful. -/
def ExtendedLicence.valid (e : ExtendedLicence) : Bool :=
  e.nationalOption && e.cmoUnder2014_26 && e.wellDefinedOnerousArea && e.representative &&
    e.equalTreatment && e.optOut && e.publicity && !e.mandatoryManagement

/-- Art. 13: the impartial body or mediators were notified to the Commission in time. -/
def negotiationNotifiedInTime (notified : Date) : Bool := decide (notified ≤ negotiationBodyNotification)

/-! ## Visual art in the public domain (Art. 14) -/

/-- Art. 14: material reproducing a work of visual art whose term (`TermAndRights.Term`) has
    expired is not protected on day `d`, unless it is original. Returns whether Art. 14 bars
    protection of the reproduction. -/
def art14Bars (workTerm : TermAndRights.Term) (d : Date) (original : Bool) : Bool :=
  !workTerm.protectedOn d && !original

/-! ## Press publishers (Arts. 15 and 16) -/

/-- Art. 15(4): the term of the press publishers' right, ending on 31 December of the second
    year after the year of publication. -/
def pressTerm (pub : Date) : TermAndRights.Term := .endsIn (pub.year + 2)

/-- Art. 15(1): extent of the reuse. -/
inductive Extent where
  | individualWords
  | veryShortExtract
  | substantial
  deriving DecidableEq, Repr

/-- Art. 15(1): an online use of a press publication. -/
structure PressUse where
  publication : Publication
  publisherIn : InfoSoc.Country
  firstPublished : Date
  useDate : Date
  /-- The user is an information society service provider. -/
  issProvider : Bool
  /-- Private or non-commercial use by an individual user. -/
  privateIndividual : Bool := false
  hyperlink : Bool := false
  extent : Extent
  deriving DecidableEq, Repr

/-- Art. 15(1), (4): the use falls under the press publisher's right. -/
def PressUse.infringes (u : PressUse) (authorised : Bool := false) : Bool :=
  u.publication.isPress && InfoSoc.isMemberState u.publisherIn &&
    decide (pressCutOff ≤ u.firstPublished) && decide (u.firstPublished ≤ u.useDate) &&
    (pressTerm u.firstPublished).protectedOn u.useDate &&
    u.issProvider && !u.privateIndividual && !u.hyperlink && u.extent == .substantial &&
    !authorised

/-- Art. 15(2): against whom the publisher's right may not be invoked. -/
inductive PressDefendant where
  /-- Authors and rightholders of incorporated works exploiting them independently. -/
  | incorporatedRightholder
  /-- Other users authorised under a non-exclusive licence. -/
  | otherLicensee
  /-- Users of incorporated works whose protection has expired. -/
  | expiredWorkUser
  /-- An information society service provider (the target of Art. 15(1)). -/
  | serviceProvider
  deriving DecidableEq, Repr

/-- Art. 15(2): the right may be invoked only against service providers. -/
def invocableAgainst : PressDefendant → Bool
  | .serviceProvider => true
  | _ => false

/-- Art. 15(5): authors receive an appropriate share of the publisher's revenues; the share is
    a national parameter in basis points (its appropriateness is not modelled). -/
def authorsShare (revenueCents shareBp : Nat) : Nat := revenueCents * shareBp / 10000

/-- Art. 16: a Member State may entitle publishers to a share of compensation for uses under an
    exception to a right transferred or licensed by the author. -/
def publisherCompensationShare (nationalOption transferredOrLicensed : Bool) : Bool :=
  nationalOption && transferredOrLicensed

/-! ## Online content-sharing service providers (Art. 17) -/

/-- Art. 17(6): EUR 10 million, in cents. -/
def turnoverCap : Nat := 1000000000

/-- Art. 17(6), second subparagraph: 5 million average monthly unique visitors. -/
def visitorThreshold : Nat := 5000000

/-- Art. 17(4), (6): the liability regime that applies. -/
inductive Tier where
  /-- Art. 17(4): all of points (a), (b) and (c). -/
  | full
  /-- Art. 17(6), first subparagraph: point (a) and takedown. -/
  | newSmall
  /-- Art. 17(6), second subparagraph: point (a), takedown and stay-down. -/
  | newLarge
  deriving DecidableEq, Repr

/-- Art. 17(6): the tier from the facts: services available in the Union for less than three
    years, annual turnover below EUR 10 million, average monthly unique visitors of the previous
    calendar year; a successor of an existing service never benefits (recital 67). -/
def tierOf (underThreeYears : Bool) (turnoverCents visitors : Nat) (successor : Bool) : Tier :=
  if underThreeYears && decide (turnoverCents < turnoverCap) && !successor then
    if visitors > visitorThreshold then .newLarge else .newSmall
  else .full

/-- Art. 17(6): a provider. -/
structure Provider where
  service : Service
  /-- First availability to the public in the Union. -/
  firstAvailable : Date
  turnoverCents : Nat
  /-- Average monthly unique visitors in the previous calendar year. -/
  monthlyVisitors : Nat
  successor : Bool := false
  deriving DecidableEq, Repr

/-- Art. 17(6): less than three years in the Union on `asOf`. -/
def Provider.underThreeYears (p : Provider) (asOf : Date) : Bool :=
  decide (asOf < p.firstAvailable.addMonths 36)

/-- Art. 17(6): the tier of a provider on a date. -/
def Provider.tier (p : Provider) (asOf : Date) : Tier :=
  tierOf (p.underThreeYears asOf) p.turnoverCents p.monthlyVisitors p.successor

/-- Art. 17(4): what the provider demonstrates. -/
structure Conduct where
  /-- Authorisation obtained (Art. 17(1)). -/
  authorised : Bool
  /-- Art. 17(4)(a): best efforts to obtain an authorisation. -/
  effortsAuthorisation : Bool
  /-- Art. 17(4)(b): best efforts, under high industry standards, to ensure unavailability of
      works for which rightholders gave relevant and necessary information. -/
  effortsUnavailability : Bool
  /-- Art. 17(4)(c): expeditious takedown on a sufficiently substantiated notice. -/
  takedown : Bool
  /-- Art. 17(4)(c) and 17(6) second subparagraph: best efforts to prevent future uploads. -/
  stayDown : Bool
  deriving DecidableEq, Repr

/-- Art. 17(4), (6): the defence for each tier. -/
def defence : Tier → Conduct → Bool
  | .full, c => c.effortsAuthorisation && c.effortsUnavailability && c.takedown && c.stayDown
  | .newSmall, c => c.effortsAuthorisation && c.takedown
  | .newLarge, c => c.effortsAuthorisation && c.takedown && c.stayDown

/-- Art. 17(1), (4): liability for unauthorised communication to the public. -/
def liable (t : Tier) (c : Conduct) : Bool := !c.authorised && !defence t c

/-- Art. 17(2): the provider's authorisation also covers users not acting commercially or whose
    activity does not generate significant revenues. -/
def authorisationCoversUser (providerAuthorised commercial significantRevenue : Bool) : Bool :=
  providerAuthorised && (!commercial || !significantRevenue)

/-- Art. 17(3): the hosting exemption of Art. 14(1) of Directive 2000/31/EC is available to an
    OCSSP only for purposes outside this Directive. -/
def hostingSafeHarbour (s : Service) (withinDirective : Bool) : Bool :=
  !(s.isOCSSP && withinDirective)

/-- Art. 17(7), second subparagraph: the exceptions of 2001/29 users must be able to rely on
    (quotation, criticism, review; caricature, parody, pastiche). -/
def mandatoryForUploads : InfoSoc.Exception → Bool
  | .quotation | .parodyPastiche => true
  | _ => false

/-- An uploaded item, for Art. 17(7), (8) and C-401/19. -/
structure Upload where
  /-- It matches a work notified with relevant and necessary information. -/
  matchesNotified : Bool
  /-- It is covered by an exception or otherwise does not infringe. -/
  lawful : Bool
  /-- Its unlawfulness could only be found by an independent assessment by the provider
      (C-401/19, para. 90). -/
  needsIndependentAssessment : Bool
  deriving DecidableEq, Repr

/-- Art. 17(4)(b), (c), (7), (8) as read in C-401/19 (paras. 86 and 90): the provider can be
    required to block an upload only if it matches notified content, is not lawful and its
    unlawfulness is apparent without an independent assessment. -/
def blockingRequired (u : Upload) : Bool :=
  u.matchesNotified && !u.lawful && !u.needsIndependentAssessment

/-- Art. 17(8), (9): procedural safeguards. -/
structure Safeguards where
  /-- Art. 17(8), second subparagraph: information to rightholders on request. -/
  informationToRightholders : Bool
  /-- Art. 17(9), first subparagraph: effective and expeditious complaint and redress. -/
  complaintMechanism : Bool
  /-- Art. 17(9), second subparagraph: processing without undue delay. -/
  withoutUndueDelay : Bool
  /-- Art. 17(9), second subparagraph: human review of removal decisions. -/
  humanReview : Bool
  /-- Art. 17(9), second subparagraph: out-of-court redress and court access. -/
  outOfCourtRedress : Bool
  /-- Art. 17(9), fourth subparagraph: terms and conditions inform users of the exceptions. -/
  termsInformUsers : Bool
  deriving DecidableEq, Repr

/-- Art. 17(8), (9): all safeguards are in place. -/
def Safeguards.compliant (s : Safeguards) : Bool :=
  s.informationToRightholders && s.complaintMechanism && s.withoutUndueDelay && s.humanReview &&
    s.outOfCourtRedress && s.termsInformUsers

/-! ## Authors and performers (Arts. 18 to 23) -/

/-- Arts. 18 and 23(2): the creator. -/
inductive Creator where
  | author
  | performer
  /-- Author of a computer program (Directive 2009/24/EC): excluded by Art. 23(2). -/
  | softwareAuthor
  deriving DecidableEq, Repr

/-- Arts. 18 to 22: an exploitation contract. -/
structure Contract where
  creator : Creator
  concluded : Date
  exclusive : Bool
  /-- Arts. 19(6), 20(2): concluded by a CMO or independent management entity. -/
  collectiveManagementEntity : Bool := false
  /-- Art. 20(1): a collective bargaining agreement provides a comparable mechanism. -/
  comparableCollectiveAgreement : Bool := false
  /-- Art. 19(4): the contribution is not significant (national option used). -/
  insignificantContribution : Bool := false
  deriving DecidableEq, Repr

/-- Art. 23(2): Arts. 18 to 22 apply only to authors and performers other than software
    authors. -/
def Contract.chapterApplies (c : Contract) : Bool := c.creator != .softwareAuthor

/-- Art. 18(1): appropriate and proportionate remuneration is owed. -/
def remunerationPrincipleApplies (c : Contract) : Bool := c.chapterApplies

/-- Arts. 19(1), (4), (6), 23(2), 27: the transparency obligation applies on `asOf`; an author
    with an insignificant contribution still gets information if he needs it for Art. 20(1) and
    asks for it. -/
def transparencyApplies (c : Contract) (asOf : Date) (needsForAdjustment : Bool := false) :
    Bool :=
  c.chapterApplies && decide (transparencyFrom ≤ asOf) && !c.collectiveManagementEntity &&
    (!c.insignificantContribution || needsForAdjustment)

/-- Art. 19(1): the next statement is due at the latest twelve months after the previous one
    (or after the start of the obligation). -/
def nextStatementDue (previous : Date) : Date := previous.addMonths 12

/-- Art. 19(1): a statement history (sorted, starting from the start of the obligation) meets
    "at least once a year" up to `asOf`. -/
def statementsOnTime : Date → List Date → Date → Bool
  | prev, [], asOf => decide (asOf ≤ nextStatementDue prev)
  | prev, s :: rest, asOf => decide (s ≤ nextStatementDue prev) && statementsOnTime s rest asOf

/-- Art. 20: the contract adjustment claim exists when the agreed remuneration turns out
    disproportionately low compared with subsequent revenues. -/
def adjustmentClaim (c : Contract) (disproportionatelyLow : Bool) : Bool :=
  c.chapterApplies && !c.comparableCollectiveAgreement && !c.collectiveManagementEntity &&
    disproportionatelyLow

/-- Art. 21: disputes on Arts. 19 and 20 may go to voluntary ADR. -/
def adrAvailable (article : Nat) : Bool := article == 19 || article == 20

/-- Art. 22: facts for revocation. -/
structure Revocation where
  lackOfExploitation : Bool
  /-- Art. 22(3): a reasonable time has elapsed since the licence or transfer. -/
  reasonableTimeElapsed : Bool
  /-- Art. 22(3): the deadline set in the notification. -/
  deadline : Option Date
  /-- Art. 22(4): the lack is predominantly due to circumstances the creator can remedy. -/
  remediableByCreator : Bool := false
  deriving DecidableEq, Repr

/-- Art. 22(1), (3), (4): revocation (or termination of exclusivity) is available on `asOf`. -/
def canRevoke (c : Contract) (r : Revocation) (asOf : Date) : Bool :=
  c.chapterApplies && c.exclusive && r.lackOfExploitation && r.reasonableTimeElapsed &&
    !r.remediableByCreator &&
    (match r.deadline with
     | none => false
     | some d => decide (d < asOf))

/-- Art. 22(5): where the Member State uses the option, a contractual derogation from revocation
    is enforceable only if based on a collective bargaining agreement; otherwise the Directive
    does not make it unenforceable (Art. 23(1) does not list Art. 22). -/
def revocationDerogationEnforceable (nationalOption basedOnCBA : Bool) : Bool :=
  !nationalOption || basedOnCBA

/-- Art. 23(1): a contract term preventing compliance with Art. 19, 20 or 21 is unenforceable. -/
def clauseUnenforceable (article : Nat) : Bool := article == 19 || article == 20 || article == 21

/-! ## Theorems -/

/-- Art. 15(4): the press publishers' right of a publication in year `y` covers every day of
    year `y + 2`. -/
theorem press_protected_second_year (pub d : Date) (h : d.year = pub.year + 2) :
    (pressTerm pub).protectedOn d = true := by
  simp [pressTerm, TermAndRights.Term.protectedOn, TermAndRights.Term.protectedIn, h]

/-- Art. 15(4): the right has ended from 1 January of the third year after publication. -/
theorem press_expired (pub d : Date) (h : pub.year + 3 ≤ d.year) :
    (pressTerm pub).protectedOn d = false := by
  simp [pressTerm, TermAndRights.Term.protectedOn, TermAndRights.Term.protectedIn]
  omega

/-- Art. 15(4): the last day of protection is 31 December two years after the year of
    publication. -/
theorem press_lastDay (pub : Date) :
    (pressTerm pub).lastDay = some ⟨pub.year + 2, 12, 31⟩ := rfl

/-- Art. 15(4), second subparagraph: a publication first published before 6 June 2019 is never
    protected. -/
theorem press_before_cutoff (u : PressUse) (h : u.firstPublished < pressCutOff) (a : Bool) :
    u.infringes a = false := by
  have : ¬ pressCutOff ≤ u.firstPublished := by
    show ¬ pressCutOff.toDays ≤ u.firstPublished.toDays
    have h' : u.firstPublished.toDays < pressCutOff.toDays := h
    omega
  simp [PressUse.infringes, this]

/-- Art. 15(1), third subparagraph: hyperlinking never infringes. -/
theorem press_hyperlink (u : PressUse) (h : u.hyperlink = true) (a : Bool) :
    u.infringes a = false := by
  simp [PressUse.infringes, h]

/-- Art. 15(1), fourth subparagraph: very short extracts and individual words never infringe. -/
theorem press_short (u : PressUse) (h : u.extent ≠ .substantial) (a : Bool) :
    u.infringes a = false := by
  cases hx : u.extent <;> simp_all [PressUse.infringes]

/-- Arts. 3(1), 4(4), 7(1): the research exception does not depend on any reservation or
    contract term. -/
theorem art3_ignores_reservation (u : TdmUse) (r : Reservation) (k : Bool) :
    ({ u with reservation := r, contractExcludes := k } : TdmUse).art3 = u.art3 := rfl

/-- Arts. 3, 4(4): a research organisation with lawful access mining for scientific research is
    always permitted, whatever the reservation or contract. -/
theorem research_always_permitted (u : TdmUse) (hm : u.miner = .researchOrganisation)
    (ha : u.lawfulAccess = true) (hs : u.scientificResearch = true) : u.permitted = true := by
  simp [TdmUse.permitted, TdmUse.art3, hm, ha, hs]

/-- Art. 4(3): a machine-readable reservation defeats the general exception. -/
theorem machineReadable_defeats_art4 (u : TdmUse) (h : u.reservation = .machineReadable) :
    u.art4 = false := by
  simp [TdmUse.art4, TdmUse.validReservation, h]

/-- Art. 7(1): Art. 3 is contract-proof while Art. 4 is not. -/
theorem art3_contractProof_art4_not :
    Exception.contractProof .tdmResearch = true ∧ Exception.contractProof .tdmGeneral = false :=
  ⟨rfl, rfl⟩

/-- Art. 7(1): exactly Arts. 3, 5 and 6 are contract-proof. -/
theorem contractProof_iff (e : Exception) :
    e.contractProof = true ↔ e = .tdmResearch ∨ e = .teaching ∨ e = .preservation := by
  cases e <;> simp [Exception.contractProof]

/-- Arts. 3(1), 4(1): the general TDM exception covers computer programs, the research one does
    not. -/
theorem software_only_in_art4 :
    TargetRight.sw4a ∉ Exception.tdmResearch.rights ∧ TargetRight.sw4a ∈ Exception.tdmGeneral.rights :=
  by decide

/-- Art. 8(3): the licence and the exception routes are mutually exclusive. -/
theorem ooc_routes_exclusive (o : OutOfCommerce) (h : o.licenceRoute = true) :
    o.exceptionRoute = false := by
  simp only [OutOfCommerce.licenceRoute, Bool.and_eq_true] at h
  simp [OutOfCommerce.exceptionRoute, h.1.2]

/-- Art. 10(1): no route without portal information. -/
theorem ooc_needs_portal (o : OutOfCommerce) (h : o.portalNotice = none) :
    o.licenceRoute = false ∧ o.exceptionRoute = false := by
  simp [OutOfCommerce.licenceRoute, OutOfCommerce.exceptionRoute, OutOfCommerce.common,
    OutOfCommerce.publicityMet, h]

/-- Art. 8(4): no route after an opt-out by the rightholder. -/
theorem ooc_optOut (o : OutOfCommerce) (h : o.optedOut = true) :
    o.licenceRoute = false ∧ o.exceptionRoute = false := by
  simp [OutOfCommerce.licenceRoute, OutOfCommerce.exceptionRoute, OutOfCommerce.common, h]

/-- Art. 15(4), counterexample to "the right lasts two years from publication": a publication of
    1 January 2021 is still protected on 31 December 2023, almost three years later, while one of
    31 December 2020 is no longer protected on 1 January 2023. -/
theorem press_not_two_years_from_publication :
    (pressTerm ⟨2021, 1, 1⟩).protectedOn ⟨2023, 12, 31⟩ = true ∧
      (pressTerm ⟨2020, 12, 31⟩).protectedOn ⟨2023, 1, 1⟩ = false := by
  decide

/-- Helper for Art. 17(6): the new-service tiers. -/
theorem tierOf_full_of_turnover (u : Bool) (t v : Nat) (s : Bool) (h : turnoverCap ≤ t) :
    tierOf u t v s = .full := by
  have : ¬ t < turnoverCap := by omega
  simp [tierOf, this]

/-- Art. 17(6): a provider with exactly EUR 10 million turnover is under the full regime. -/
theorem tier_exactly_ten_million (u : Bool) (v : Nat) (s : Bool) :
    tierOf u 1000000000 v s = .full :=
  tierOf_full_of_turnover u _ v s (Nat.le_refl _)

/-- Art. 17(6): three years or more in the Union means the full regime. -/
theorem tier_old_service (t v : Nat) (s : Bool) : tierOf false t v s = .full := by
  simp [tierOf]

/-- Art. 17(6) and recital 67: a successor service never benefits. -/
theorem tier_successor (u : Bool) (t v : Nat) : tierOf u t v true = .full := by
  simp [tierOf]

/-- Art. 17(6): a new, small provider with at most 5 million visitors is in the light tier. -/
theorem tier_newSmall (t v : Nat) (ht : t < turnoverCap) (hv : v ≤ visitorThreshold) :
    tierOf true t v false = .newSmall := by
  have : ¬ v > visitorThreshold := by omega
  simp [tierOf, ht, this]

/-- Art. 17(6), second subparagraph: above 5 million visitors the stay-down duty is added. -/
theorem tier_newLarge (t v : Nat) (ht : t < turnoverCap) (hv : visitorThreshold < v) :
    tierOf true t v false = .newLarge := by
  simp [tierOf, ht, hv]

/-- Art. 17(4), (6): whoever satisfies the full defence satisfies the new-service defences. -/
theorem defence_full_imp (c : Conduct) (h : defence .full c = true) :
    defence .newLarge c = true ∧ defence .newSmall c = true := by
  simp [defence] at *
  simp_all

/-- Art. 17(6): the large new-service defence implies the small one. -/
theorem defence_large_imp_small (c : Conduct) (h : defence .newLarge c = true) :
    defence .newSmall c = true := by
  simp [defence] at *
  simp_all

/-- Art. 17(1), (4): an authorised provider is never liable. -/
theorem authorised_not_liable (t : Tier) (c : Conduct) (h : c.authorised = true) :
    liable t c = false := by
  simp [liable, h]

/-- Art. 17(6), counterexample to "the new-service regime only lowers duties for small audiences": without
    stay-down efforts, the same conduct is a defence at 5 million visitors and not above. -/
theorem visitors_counterexample :
    let c : Conduct := ⟨false, true, false, true, false⟩
    liable (tierOf true 0 5000000 false) c = false ∧
      liable (tierOf true 0 5000001 false) c = true := by
  decide

/-- Art. 17(7) and C-401/19 (para. 86): blocking of lawful content is never required. -/
theorem lawful_never_blocked (u : Upload) (h : u.lawful = true) : blockingRequired u = false := by
  simp [blockingRequired, h]

/-- Art. 17(7): quotation and parody are mandatory for uploads, private copying is not. -/
theorem uploads_exceptions :
    mandatoryForUploads .quotation = true ∧ mandatoryForUploads .parodyPastiche = true ∧
      mandatoryForUploads .privateCopying = false := ⟨rfl, rfl, rfl⟩

/-- Art. 23(2): no chapter rights for authors of computer programs. -/
theorem software_author_excluded (c : Contract) (h : c.creator = .softwareAuthor) (d : Date)
    (n : Bool) : transparencyApplies c d n = false := by
  simp [transparencyApplies, Contract.chapterApplies, h]

/-- Art. 27: no transparency obligation before 7 June 2022. -/
theorem no_transparency_before (c : Contract) (d : Date) (h : d < transparencyFrom) (n : Bool) :
    transparencyApplies c d n = false := by
  have : ¬ transparencyFrom ≤ d := by
    show ¬ transparencyFrom.toDays ≤ d.toDays
    have h' : d.toDays < transparencyFrom.toDays := h
    omega
  simp [transparencyApplies, this]

/-- Art. 23(1): exactly Arts. 19, 20 and 21 are protected against contract override. -/
theorem clauseUnenforceable_iff (n : Nat) :
    clauseUnenforceable n = true ↔ n = 19 ∨ n = 20 ∨ n = 21 := by
  simp [clauseUnenforceable]
  omega

/-- Arts. 15(1) and 22(1), non-vacuity: a press use that infringes and a
    revocation all exist. -/
theorem nonVacuity :
    PressUse.infringes ⟨⟨true, true, true, true, false⟩, "FR", ⟨2024, 3, 1⟩, ⟨2025, 6, 1⟩, true,
      false, false, .substantial⟩ = true ∧
    canRevoke ⟨.author, ⟨2020, 1, 1⟩, true, false, false, false⟩
      ⟨true, true, some ⟨2025, 1, 1⟩, false⟩ ⟨2025, 2, 1⟩ = true := by
  decide

/-- Art. 32 of 32019L0790: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art32Addressees : List String := ["Member States"]

end EuLaw.Copyright.DigitalSingleMarket
