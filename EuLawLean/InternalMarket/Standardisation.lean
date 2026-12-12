import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Comitology
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.InternalMarket.TechnicalRegulations

/-!
# Regulation (EU) No 1025/2012 on European standardisation

Regulation (EU) No 1025/2012 of the European Parliament and of the Council of 25 October 2012 on
European standardisation, OJ L 316, 14.11.2012, p. 12,
ELI <http://data.europa.eu/eli/reg/2012/1025/oj>, CELEX 32012R1025. Version used: the
consolidated text 02012R1025-20241213 retrieved from CELLAR on 11 December 2026, which includes
amendments M1 to M9: Directives 2014/28/EU, 2014/29/EU, 2014/31/EU, 2014/32/EU, 2014/33/EU,
2014/34/EU and 2015/1535 (deletions in Art. 26), Regulation (EU) 2022/2480 and Regulation (EU)
2023/988. CELLAR records no amending act after 2023/988. Two amending acts were read on CELLAR in
this run:

* Regulation (EU) 2022/2480 (OJ L 323, 19.12.2022, p. 1) replaced Art. 10(1) (the proviso
  "provided that the European standardisation organisation concerned complies with paragraph
  2a") and inserted Art. 10(2a); by its Art. 2 it entered into force on the twentieth day
  following publication and applies from 9 July 2023.
* Regulation (EU) 2023/988 (General Product Safety Regulation, GPSR), Art. 48, added Art. 10(7)
  and extended Art. 11 to European standards drafted in support of the GPSR; by its Art. 52 it
  applies from 13 December 2024.

Any pending proposal to revise the Regulation is not modelled.

## Checked figures and rules

* Art. 2: the four kinds of standard (international, European, harmonised, national), European
  standardisation deliverable, technical specification with its four limbs (a) to (d), ICT
  technical specification, product (same wording as Art. 1(1)(a) of Directive 2015/1535, reused
  from `TechnicalRegulations`), international standardisation bodies ISO, IEC and ITU (point 9),
  national standardisation bodies notified under Art. 27 (point 10).
* Annex I: three European standardisation organisations, CEN, Cenelec and ETSI.
* Art. 3: work programmes at least once a year, without identical or equivalent transpositions
  (3(1)); notification no later than publication (3(4)); standstill of national standardisation
  bodies while a harmonised standard is prepared or after its approval, and withdrawal of
  conflicting national standards (3(6)).
* Art. 4(2): reply to comments on drafts within three months; Art. 4(3): consultation before
  adopting a draft said to harm the internal market.
* Art. 5(1): the five stages (a) to (e) at which stakeholder participation is facilitated.
* Art. 8(2): requests without prior indication in the annual Union work programme only in cases
  of urgency.
* Art. 10(1) and (2a): standardisation requests only to an organisation whose three reserved
  decisions are taken exclusively by representatives of the national standardisation bodies
  (from 9 July 2023); Art. 10(2): requests adopted by the examination procedure (Art. 22(3));
  Art. 10(3): acceptance indicated within one month following receipt; Art. 10(4): information
  on a grant within two months following receipt of the acceptance; Art. 10(6): publication of
  the reference of a harmonised standard that satisfies the requirements it aims to cover;
  Art. 10(7): the same for European standards in support of the GPSR (from 13 December 2024).
* Art. 11: formal objections by a Member State or the European Parliament; three outcomes under
  point (a) (publish, not publish, publish with restriction) by the advisory procedure (11(4))
  and three under point (b) (maintain, maintain with restriction, withdraw) by the examination
  procedure (11(5)); Art. 28 second paragraph: Art. 11 does not apply where the Union act has its
  own objection procedure.
* Art. 13 and Annex II: identification of ICT technical specifications that are not standards,
  with the four groups of Annex II requirements; Art. 13(2): modification and withdrawal;
  Art. 14: identified specifications are common technical specifications in public procurement.
* Arts. 15 to 17: eligible activities (15(1)(a) to (g), 16(a) to (d)) and recipients
  (15(2)), forms of financing (17(1)), lump sums and their payment conditions (17(4)).
* Annex III: four categories of stakeholder organisation (SMEs, consumers, environmental and
  social interests), non-governmental and non-profit, independent of industry except for SME
  organisations, mandated from at least two thirds of the Member States (18 of 27).
* Art. 21: delegation for five years from 1 January 2013, tacitly extended for periods of
  identical duration (21(2)); objection period of two months, extended by two months (21(5)).
* Art. 22(2) and (3): advisory and examination procedures of Regulation (EU) No 182/2011, reused
  from `Institutions.Comitology`.
* Art. 24(3): Commission report by 31 December 2015 and every five years thereafter.
* Art. 30: entry into force on the twentieth day following publication (4 December 2012),
  application from 1 January 2013.
* Case law read on CELLAR in this run: James Elliott Construction (C-613/14,
  EU:C:2016:821), operative part point 1: the Court has jurisdiction to interpret, in a
  preliminary ruling, a harmonised standard whose reference has been published in the Official
  Journal; Public.Resource.Org and Right to Know v Commission (C-588/21 P, EU:C:2024:201),
  paras. 70, 80, 85 and 89: a harmonised standard whose reference is published forms part of EU
  law, and there is an overriding public interest, within Art. 4(2) of Regulation 1049/2001, in
  its disclosure (modelled with `Institutions.AccessToDocuments`).

Not modelled: the contents of work programmes (Art. 3(2)), Art. 4(1) and 4(4), SME access
measures (Art. 6, illustrative), Arts. 7 and 9, the contents of the annual Union work programme
(Art. 8(1), (3) to (5)), the consultation duties of Arts. 10(2), 12 and 13(3) (only the list of
occasions of Art. 12), the management and protection of financial interests (Arts. 18 and 19),
committee cooperation (Art. 23), the annual reports of Art. 24(1) and (2), the spent review of
Art. 25, the amendments of Art. 26, Art. 27 (only as the definition of a national standardisation
body), the repeal of Art. 29 and the correlation table of Annex IV.

## Assumptions

* Evaluative findings (whether a document prescribes technical requirements, whether a
  harmonised standard satisfies the requirements, whether an action prejudices harmonisation,
  each Annex II criterion) are Boolean inputs: the model checks how the Regulation combines them.
* Art. 2(1): a body that is not an ESO, ISO, IEC, ITU or a notified national body (a forum or
  consortium) is not a recognised standardisation body, so its documents are not standards.
* Art. 2(1)(c): "adopted on the basis of a request made by the Commission for the application
  of Union harmonisation legislation" is read as two flags, both required.
* Art. 3(6): a national standard not completely in line with an existing harmonised standard
  is prejudicial by definition; the standstill runs only while a harmonised standard is being
  prepared or after its approval.
* Art. 10(3) and (4): the one-month and two-month periods are counted with Regulation 1182/71
  (Art. 3), from the day of receipt; the deadline is the day at whose end the period expires.
* Art. 11: the Regulation does not say which decision follows which finding. The model reads
  the three outcomes of each point as following the Commission's finding: the standard satisfies
  the requirements (publish, maintain), it fails on a severable part (with restriction), or it
  fails as a whole (not publish, withdraw). Point (a) is read as applying to references not yet
  published and point (b) to references already published.
* Art. 15(2)(b): "in cooperation with the European standardisation organisations" governs all
  three activities. Art. 17(1)(a)(ii): bodies identified by a basic act carry out only the
  activities of Art. 15(1)(c).
* Art. 17(4): "within a period not exceeding the period specified in the request" is read as
  adoption on or before the deadline set in the request.
* Art. 21(2): the delegation is assumed to have been tacitly extended each time (no
  opposition), so the periods are 2013 to 2017, 2018 to 2022, 2023 to 2027 and so on.
  Art. 21(5): the extended objection period is counted as four months from notification.
* Annex II point 3: a developer that is an ESO, an international standardisation body or a
  national body (notified or not) is excluded; only a non-profit forum or consortium qualifies.
* Annex III: "at least two thirds of the Member States" is `3 * mandating >= 2 * memberStates`,
  with 27 Member States by default.
* Public.Resource.Org: the overriding public interest is attached to a harmonised standard whose
  reference is published (with or without restriction). For an unpublished standard the model
  assumes no other overriding public interest, so commercial interests (copyright of the ESO)
  bar access under Art. 4(2) of Regulation 1049/2001.
* Arts. 13 and 14: Directives 2004/17/EC and 2004/18/EC referred to in Art. 14 have been
  repealed by Directives 2014/25/EU and 2014/24/EU; the reference is read as a reference to
  their successors, which does not change the model.
-/

namespace EuLaw.InternalMarket.Standardisation

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Bodies (Art. 2(8) to (10), Annex I) -/

/-- Annex I: the European standardisation organisations (Art. 2(8)). -/
inductive ESO where
  /-- Annex I point 1: European Committee for Standardisation. -/
  | cen
  /-- Annex I point 2: European Committee for Electrotechnical Standardisation. -/
  | cenelec
  /-- Annex I point 3: European Telecommunications Standards Institute. -/
  | etsi
  deriving DecidableEq, Repr

/-- Annex I: the list of European standardisation organisations. -/
def ESO.all : List ESO := [.cen, .cenelec, .etsi]

/-- Annex I: full names of the European standardisation organisations. -/
def ESO.fullName : ESO → String
  | .cen => "European Committee for Standardisation"
  | .cenelec => "European Committee for Electrotechnical Standardisation"
  | .etsi => "European Telecommunications Standards Institute"

/-- Annex I: there are exactly three European standardisation organisations. -/
theorem eso_count : ESO.all.length = 3 := rfl

/-- Annex I: every European standardisation organisation is CEN, Cenelec or ETSI. -/
theorem eso_mem_all (e : ESO) : e ∈ ESO.all := by
  cases e <;> decide

/-- Art. 2(9): the international standardisation bodies. -/
inductive InternationalBody where
  /-- International Organisation for Standardisation. -/
  | iso
  /-- International Electrotechnical Commission. -/
  | iec
  /-- International Telecommunication Union. -/
  | itu
  deriving DecidableEq, Repr

/-- Art. 2(1), (8) to (10): the body adopting a document. -/
inductive Body where
  /-- Art. 2(8): a European standardisation organisation. -/
  | eso (e : ESO)
  /-- Art. 2(9): an international standardisation body. -/
  | international (i : InternationalBody)
  /-- Art. 2(10), Art. 27: a national body; `notified`: notified to the Commission by a Member
      State, so a national standardisation body. -/
  | national (notified : Bool)
  /-- Any other body (a forum or consortium); `nonProfit` for Annex II point 3. -/
  | other (nonProfit : Bool)
  deriving DecidableEq, Repr

/-- Art. 2(1): a recognised standardisation body. -/
def Body.recognised : Body → Bool
  | .eso _ | .international _ => true
  | .national notified => notified
  | .other _ => false

/-! ## Definitions (Art. 2(1) to (7)) -/

/-- Art. 2(6): "product" has the same definition as in Art. 1(1)(a) of Directive 2015/1535
    (industrially manufactured and agricultural products, including fish products). -/
abbrev Product := TechnicalRegulations.ProductKind

/-- Art. 2(4): what a document lays down. -/
structure TechnicalContent where
  /-- Art. 2(4): the document prescribes technical requirements to be fulfilled by a product,
      process, service or system. -/
  prescribesRequirements : Bool := true
  /-- Art. 2(4)(a): characteristics required of a product (quality, performance,
      interoperability, environment, health, safety, dimensions, labelling, testing, conformity
      assessment). -/
  productCharacteristics : Bool := false
  /-- Art. 2(4)(b): production methods and processes for agricultural, food, feed and medicinal
      products, or for other products where they affect their characteristics. -/
  productionMethods : Bool := false
  /-- Art. 2(4)(c): characteristics required of a service, including information under
      Art. 22(1) to (3) of Directive 2006/123/EC. -/
  serviceCharacteristics : Bool := false
  /-- Art. 2(4)(d): methods and criteria for assessing the performance of construction
      products. -/
  constructionAssessment : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(4): a technical specification prescribes requirements and lays down at least one of
    the matters in points (a) to (d). -/
def TechnicalContent.isTechnicalSpecification (c : TechnicalContent) : Bool :=
  c.prescribesRequirements &&
    (c.productCharacteristics || c.productionMethods || c.serviceCharacteristics ||
      c.constructionAssessment)

/-- Art. 2(1) to (5): a document and the facts that classify it. -/
structure Document where
  /-- Art. 2(4): its content. -/
  content : TechnicalContent
  /-- Art. 2(5): it is in the field of information and communication technologies. -/
  ict : Bool := false
  /-- Art. 2(1): the body that adopted it. -/
  adoptedBy : Body
  /-- Art. 2(1), (2): for repeated or continuous application. -/
  repeatedUse : Bool := true
  /-- Art. 2(1), (2): compliance with it is compulsory. -/
  compulsory : Bool := false
  /-- Art. 2(1)(b), (2): for a document of an ESO, adopted as a European standard rather than
      as another deliverable (such as a technical specification or workshop agreement). -/
  asEuropeanStandard : Bool := true
  /-- Art. 2(1)(c): adopted on the basis of a request made by the Commission. -/
  commissionRequest : Bool := false
  /-- Art. 2(1)(c): the request is for the application of Union harmonisation legislation. -/
  forHarmonisationLegislation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1) and (2): the classification of a document. -/
inductive Kind where
  /-- Art. 2(1)(a). -/
  | internationalStandard
  /-- Art. 2(1)(b), not harmonised. -/
  | europeanStandard
  /-- Art. 2(1)(c). -/
  | harmonisedStandard
  /-- Art. 2(1)(d). -/
  | nationalStandard
  /-- Art. 2(2): European standardisation deliverable. -/
  | europeanDeliverable
  /-- Art. 2(4): a technical specification that is none of the above. -/
  | otherSpecification
  /-- Not a technical specification within Art. 2(4). -/
  | notASpecification
  deriving DecidableEq, Repr

/-- Art. 2(1), (2): the kind of a technical specification that is for repeated use and not
    compulsory, by the body that adopted it. -/
def Body.kindOf (b : Body) (asEuropeanStandard harmonised : Bool) : Kind :=
  match b with
  | .international _ => .internationalStandard
  | .national true => .nationalStandard
  | .national false => .otherSpecification
  | .other _ => .otherSpecification
  | .eso _ =>
    if !asEuropeanStandard then .europeanDeliverable
    else if harmonised then .harmonisedStandard else .europeanStandard

/-- Art. 2(1), (2), (4): the classification of a document. -/
def Document.kind (d : Document) : Kind :=
  if !d.content.isTechnicalSpecification then .notASpecification
  else if !d.repeatedUse || d.compulsory then .otherSpecification
  else d.adoptedBy.kindOf d.asEuropeanStandard (d.commissionRequest && d.forHarmonisationLegislation)

/-- Art. 2(1): the document is a standard (of any of the four kinds). -/
def Kind.isStandard : Kind → Bool
  | .internationalStandard | .europeanStandard | .harmonisedStandard | .nationalStandard => true
  | _ => false

/-- Art. 2(1)(b), (c): a harmonised standard is a European standard. -/
def Kind.isEuropeanStandard : Kind → Bool
  | .europeanStandard | .harmonisedStandard => true
  | _ => false

/-- Art. 2(5): an ICT technical specification. -/
def Document.isICTTechnicalSpecification (d : Document) : Bool :=
  d.content.isTechnicalSpecification && d.ict

/-- Helper for Art. 2(1): the kind given by the adopting body is never "not a specification". -/
theorem kindOf_ne_notASpecification (b : Body) (s h : Bool) :
    b.kindOf s h ≠ .notASpecification := by
  cases b with
  | eso e => unfold Body.kindOf; cases s <;> cases h <;> simp
  | international i => simp [Body.kindOf]
  | national n => cases n <;> simp [Body.kindOf]
  | other n => simp [Body.kindOf]

/-- Helper for Art. 2(1): only an ESO gives a European or harmonised standard. -/
theorem kindOf_european_eso (b : Body) (s h : Bool) (hk : (b.kindOf s h).isEuropeanStandard = true) :
    ∃ e, b = .eso e := by
  cases b with
  | eso e => exact ⟨e, rfl⟩
  | international i => simp [Body.kindOf, Kind.isEuropeanStandard] at hk
  | national n => cases n <;> simp [Body.kindOf, Kind.isEuropeanStandard] at hk
  | other n => simp [Body.kindOf, Kind.isEuropeanStandard] at hk

/-- Art. 2(1): a document with which compliance is compulsory is not a standard. -/
theorem compulsory_not_standard (d : Document) (h : d.compulsory = true) :
    d.kind.isStandard = false := by
  unfold Document.kind
  cases d.content.isTechnicalSpecification <;> simp [h, Kind.isStandard]

/-- Art. 2(1)(b), (c), (8): a harmonised standard is a European standard adopted by one of the
    three ESOs. -/
theorem harmonised_is_european (d : Document) (h : d.kind = .harmonisedStandard) :
    d.kind.isEuropeanStandard = true ∧ ∃ e, d.adoptedBy = .eso e := by
  refine ⟨by rw [h]; rfl, ?_⟩
  unfold Document.kind at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · exact kindOf_european_eso _ _ _ (by rw [h]; rfl)

/-- Art. 2(1)(c): without a Commission request there is no harmonised standard. -/
theorem no_request_not_harmonised (d : Document) (h : d.commissionRequest = false) :
    d.kind ≠ .harmonisedStandard := by
  unfold Document.kind
  split
  · simp
  · split
    · simp
    · cases hb : d.adoptedBy with
      | eso e => simp [Body.kindOf, h]; cases d.asEuropeanStandard <;> simp
      | international i => simp [Body.kindOf]
      | national n => cases n <;> simp [Body.kindOf]
      | other n => simp [Body.kindOf]

/-! ## Transparency (Arts. 3 and 4) -/

/-- Art. 3(1): an item belongs in the work programme unless it is an identical or equivalent
    transposition of an international or European standard. -/
def inWorkProgramme (identicalTransposition : Bool) : Bool := !identicalTransposition

/-- Art. 3(4): the existence of the work programme is notified no later than its publication. -/
def workProgrammeNotifiedInTime (notification publication : Date) : Bool :=
  decide (notification.toDays ≤ publication.toDays)

/-- Art. 3(6): a national standard a national standardisation body would publish. -/
structure NationalStandardProject where
  /-- Art. 3(6): a harmonised standard in the field is being prepared or has been approved. -/
  harmonisationUnderway : Bool
  /-- Art. 3(6): a harmonised standard exists in the field. -/
  existingHarmonised : Bool := false
  /-- Art. 3(6): the national standard is completely in line with the existing harmonised
      standard. -/
  completelyInLine : Bool := true
  /-- Art. 3(6): the publication could otherwise prejudice the harmonisation intended. -/
  prejudicesHarmonisation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(6) first sentence: whether the national standardisation body may publish the
    national standard. -/
def NationalStandardProject.mayPublish (p : NationalStandardProject) : Bool :=
  !p.harmonisationUnderway ||
    (!p.prejudicesHarmonisation && (!p.existingHarmonised || p.completelyInLine))

/-- Art. 3(6) second sentence: after publication of a new harmonised standard, a conflicting
    national standard must be withdrawn; `reasonableDeadlineElapsed` says the reasonable
    deadline has passed. -/
def mustBeWithdrawn (newHarmonisedPublished conflicting reasonableDeadlineElapsed : Bool) :
    Bool :=
  newHarmonisedPublished && conflicting && reasonableDeadlineElapsed

/-- Art. 3(6): a national standard not in line with an existing harmonised standard may not be
    published while the standstill runs. -/
theorem standstill_blocks_divergent (p : NationalStandardProject) (hu : p.harmonisationUnderway = true)
    (he : p.existingHarmonised = true) (hl : p.completelyInLine = false) : p.mayPublish = false := by
  simp [NationalStandardProject.mayPublish, hu, he, hl]

/-- Art. 3(6): outside a harmonisation in progress or approved, the standstill does not apply. -/
theorem no_standstill_without_harmonisation (p : NationalStandardProject)
    (hu : p.harmonisationUnderway = false) : p.mayPublish = true := by
  simp [NationalStandardProject.mayPublish, hu]

/-- Art. 4(2): the deadline (day number) to reply to comments on a draft, three months after
    their receipt. -/
def commentReplyDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 3)

/-- Art. 4(3): a national standardisation body must consult the ESOs and the Commission before
    adopting a draft on which it received comments indicating a negative impact on the internal
    market. -/
def mustConsultBeforeAdoption (negativeImpactComments : Bool) : Bool := negativeImpactComments

/-! ## Stakeholder participation (Art. 5, Annex III) -/

/-- Art. 5(1)(a) to (e): the stages of development at which ESOs facilitate stakeholder
    participation. -/
inductive Stage where
  /-- Art. 5(1)(a): proposal and acceptance of new work items. -/
  | newWorkItems
  /-- Art. 5(1)(b): technical discussion on proposals. -/
  | technicalDiscussion
  /-- Art. 5(1)(c): comments on drafts. -/
  | comments
  /-- Art. 5(1)(d): revision of existing deliverables. -/
  | revision
  /-- Art. 5(1)(e): dissemination and awareness-building. -/
  | dissemination
  deriving DecidableEq, Repr

/-- Art. 5(1): all five stages. -/
def Stage.all : List Stage :=
  [.newWorkItems, .technicalDiscussion, .comments, .revision, .dissemination]

/-- Art. 5(1): the list of stages is complete. -/
theorem stage_mem_all (s : Stage) : s ∈ Stage.all := by
  cases s <;> decide

/-- Annex III points 1 to 4 (and Art. 5(1)): the four categories of European stakeholder
    organisation eligible for Union financing. -/
inductive StakeholderCategory where
  /-- Annex III point 1: SMEs. -/
  | sme
  /-- Annex III point 2: consumers. -/
  | consumers
  /-- Annex III point 3: environmental interests. -/
  | environment
  /-- Annex III point 4: social interests. -/
  | social
  deriving DecidableEq, Repr

/-- Annex III: a European stakeholder organisation. -/
structure StakeholderOrg where
  /-- Annex III: which interests it represents. -/
  category : StakeholderCategory
  /-- Annex III points 1(a) to 4(a): non-governmental. -/
  nonGovernmental : Bool := true
  /-- Annex III points 1(a) to 4(a): non-profit-making. -/
  nonProfit : Bool := true
  /-- Annex III points 2(a) to 4(a): independent of industry, commercial and business or other
      conflicting interests (not required for SME organisations, point 1(a)). -/
  independent : Bool := true
  /-- Annex III points 1(b) to 4(b): statutory objectives and activities of representation at
      European level. -/
  statutoryObjectives : Bool := true
  /-- Annex III points 1(c) to 4(c): number of Member States in which national non-profit
      organisations have mandated it. -/
  mandatingMemberStates : Nat
  deriving DecidableEq, Repr

/-- Annex III points 1(c) to 4(c): mandated in at least two thirds of the Member States. -/
def twoThirds (memberStates mandating : Nat) : Bool := decide (2 * memberStates ≤ 3 * mandating)

/-- Annex III: the organisation meets the criteria (Arts. 16 and 17(1)(c)). -/
def StakeholderOrg.eligible (o : StakeholderOrg) (memberStates : Nat := 27) : Bool :=
  o.nonGovernmental && o.nonProfit && (o.category == .sme || o.independent) &&
    o.statutoryObjectives && twoThirds memberStates o.mandatingMemberStates

/-- Annex III: with 27 Member States, two thirds means at least 18. -/
theorem twoThirds_27 : twoThirds 27 18 = true ∧ twoThirds 27 17 = false := by decide

/-- Annex III: more mandating Member States never make an eligible organisation ineligible. -/
theorem eligible_mono (o : StakeholderOrg) (ms k : Nat) (hk : o.mandatingMemberStates ≤ k)
    (h : o.eligible ms = true) : { o with mandatingMemberStates := k }.eligible ms = true := by
  simp only [StakeholderOrg.eligible, twoThirds, Bool.and_eq_true, decide_eq_true_eq] at *
  refine ⟨h.1, ?_⟩
  omega

/-- Annex III point 1(a): an SME organisation need not be independent of business interests,
    unlike the other three categories (counterexample to a uniform independence criterion). -/
theorem sme_independence_not_required :
    ({ category := .sme, independent := false, mandatingMemberStates := 20 } : StakeholderOrg).eligible
      = true ∧
    ({ category := .consumers, independent := false, mandatingMemberStates := 20 } :
      StakeholderOrg).eligible = false := by decide

/-! ## Standardisation requests (Arts. 8 and 10) -/

/-- Art. 8(1), (2): a request must have been indicated in the annual Union work programme,
    except in cases of urgency. -/
def requestProgrammed (indicatedInProgramme urgent : Bool) : Bool := indicatedInProgramme || urgent

/-- Regulation (EU) 2022/2480, Art. 2: publication in the Official Journal (OJ L 323,
    19.12.2022). -/
def amend2480Published : Date := ⟨2022, 12, 19⟩

/-- Regulation (EU) 2022/2480, Art. 2: Art. 10(1) proviso and Art. 10(2a) apply from
    9 July 2023. -/
def art2aAppliesFrom : Date := ⟨2023, 7, 9⟩

/-- Regulation (EU) 2022/2480, Art. 2: entry into force on the twentieth day following
    publication, 8 January 2023. -/
theorem amend2480_inForce :
    Institutions.OfficialJournal.entryIntoForce amend2480Published none = ⟨2023, 1, 8⟩ := by
  decide

/-- Art. 10(2a)(a) to (c): who takes each of the three reserved decisions in an ESO. -/
structure Governance where
  /-- Art. 10(2a)(a): acceptance and refusal of standardisation requests are decided only by
      representatives of the national standardisation bodies. -/
  requestsByNSBs : Bool := true
  /-- Art. 10(2a)(b): acceptance of new work items needed to fulfil the request. -/
  workItemsByNSBs : Bool := true
  /-- Art. 10(2a)(c): adoption, revision and withdrawal of European standards and
      deliverables. -/
  adoptionByNSBs : Bool := true
  deriving DecidableEq, Repr

/-- Art. 10(2a): all three reserved decisions are taken exclusively by representatives of the
    national standardisation bodies. -/
def Governance.compliant (g : Governance) : Bool :=
  g.requestsByNSBs && g.workItemsByNSBs && g.adoptionByNSBs

/-- Art. 10(1), as amended by Regulation 2022/2480: the Commission may address a request to an
    ESO on `asOf` only if the ESO complies with Art. 10(2a), from 9 July 2023. -/
def mayRequest (asOf : Date) (g : Governance) : Bool :=
  decide (asOf.toDays < art2aAppliesFrom.toDays) || g.compliant

/-- Art. 10(1), (2a): from 9 July 2023, an ESO in which members other than national
    standardisation bodies take part in any reserved decision cannot receive requests. -/
theorem noncompliant_no_request (asOf : Date) (g : Governance)
    (hd : art2aAppliesFrom.toDays ≤ asOf.toDays) (hg : g.compliant = false) :
    mayRequest asOf g = false := by
  have : ¬ asOf.toDays < art2aAppliesFrom.toDays := by omega
  simp [mayRequest, hg, this]

/-- Art. 10(3): the deadline (day number) for the ESO to indicate whether it accepts the
    request, one month following its receipt (counted with Regulation 1182/71). -/
def acceptanceDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 1)

/-- Art. 10(3): the ESO indicated acceptance in time. -/
def acceptedInTime (hol : List Date) (receipt answer : Date) : Bool :=
  decide (answer.toDays ≤ acceptanceDeadline hol receipt)

/-- Art. 10(4): where funding is requested, the deadline (day number) for the Commission to
    inform the ESO of a grant, two months following receipt of the acceptance. -/
def grantInformationDeadline (hol : List Date) (acceptanceReceived : Date) : Nat :=
  periodEnd hol acceptanceReceived (.months 2)

/-- Helper for Art. 10(3) and (4): a period of two days or more ends at least two days after the
    event (Regulation 1182/71, Art. 3(5)). -/
theorem two_le_periodEnd (hol : List Date) (e : Date) (p : Period)
    (hp : p.twoDaysOrMore = true) : e.toDays + 2 ≤ periodEnd hol e p := by
  unfold periodEnd secondWorkingDay
  simp only [hp, ite_true]
  have h1 := le_nextWorkingDay hol (e.toDays + 1)
  have h2 := le_nextWorkingDay hol (nextWorkingDay hol (e.toDays + 1) + 1)
  have h3 := Nat.le_max_right (nextWorkingDay hol (p.lastDay e))
    (nextWorkingDay hol (nextWorkingDay hol (e.toDays + 1) + 1))
  omega

/-- Art. 10(3): the one-month deadline ends after the day of receipt. -/
theorem acceptanceDeadline_after_receipt (hol : List Date) (r : Date) :
    r.toDays + 2 ≤ acceptanceDeadline hol r :=
  two_le_periodEnd hol r (.months 1) rfl

/-- Art. 10(3): the one-month deadline is at least one calendar month after receipt. -/
theorem acceptanceDeadline_ge_month (hol : List Date) (r : Date) :
    (r.addMonths 1).toDays ≤ acceptanceDeadline hol r :=
  lastDay_le_periodEnd hol r (.months 1)

/-- Art. 10(3), Regulation 1182/71 Art. 3(4): the one-month deadline falls on a working day. -/
theorem acceptanceDeadline_working (hol : List Date) (r : Date) :
    isWorkingDay hol (acceptanceDeadline hol r) = true :=
  periodEnd_isWorking hol r (.months 1)

/-- Art. 10(3): a later receipt never gives an earlier deadline. -/
theorem acceptanceDeadline_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b)
    (hol : List Date) : acceptanceDeadline hol a ≤ acceptanceDeadline hol b :=
  periodEnd_mono ha hb h hol (.months 1)

/-- Art. 10(3): an answer on the day of receipt is always in time. -/
theorem same_day_acceptance_in_time (hol : List Date) (r : Date) :
    acceptedInTime hol r r = true := by
  have := acceptanceDeadline_after_receipt hol r
  simp [acceptedInTime]
  omega

/-- Art. 10(3), (4): the grant information deadline ends after the acceptance is received, so
    the deadlines come in order. -/
theorem grantDeadline_after_acceptance (hol : List Date) (acc : Date) :
    acc.toDays + 2 ≤ grantInformationDeadline hol acc :=
  two_le_periodEnd hol acc (.months 2) rfl

/-- Art. 10(6), (7): the basis on which the Commission publishes a reference. -/
inductive PublicationBasis where
  /-- Art. 10(6): a harmonised standard under Union harmonisation legislation. -/
  | harmonised
  /-- Art. 10(7): a European standard drafted in support of the GPSR (Regulation 2023/988). -/
  | gpsr
  deriving DecidableEq, Repr

/-- Regulation (EU) 2023/988, Art. 52: date of application of the GPSR and of its amendments to
    Arts. 10(7) and 11. -/
def gpsrAppliesFrom : Date := ⟨2024, 12, 13⟩

/-- Art. 10(6), (7): the Commission must publish the reference without delay if the standard
    satisfies the requirements it aims to cover (for the GPSR: the general safety requirement of
    its Art. 5 and the specific requirements of its Art. 7(2)), Art. 10(7) applying from
    13 December 2024. -/
def mustPublishReference (b : PublicationBasis) (asOf : Date) (satisfiesRequirements : Bool) :
    Bool :=
  satisfiesRequirements &&
    match b with
    | .harmonised => true
    | .gpsr => decide (gpsrAppliesFrom.toDays ≤ asOf.toDays)

/-- Art. 10(6): a harmonised standard that does not satisfy the requirements is not published
    under Art. 10(6). -/
theorem unsatisfactory_not_published (b : PublicationBasis) (d : Date) :
    mustPublishReference b d false = false := rfl

/-! ## Committee procedures (Art. 22) -/

/-- Art. 22(2) and (3): the committee procedure of Regulation (EU) No 182/2011. -/
inductive CommitteeProcedure where
  /-- Art. 22(2): advisory procedure, Art. 4 of Regulation 182/2011. -/
  | advisory
  /-- Art. 22(3): examination procedure, Art. 5 of Regulation 182/2011. -/
  | examination
  deriving DecidableEq, Repr

/-- Art. 22(2), (3): what the Commission may do after the committee vote (and, in the
    examination procedure, the appeal committee vote, if any), by Regulation 182/2011. -/
def CommitteeProcedure.outcome (p : CommitteeProcedure) (ctx : Institutions.Comitology.Context)
    (committee : Institutions.Ballot) (appeal : Option Institutions.Ballot) :
    Institutions.Comitology.Outcome :=
  match p with
  | .advisory => Institutions.Comitology.advisoryOutcome committee
  | .examination => Institutions.Comitology.finalOutcome ctx committee appeal

/-- Art. 10(2): standardisation requests are adopted by the examination procedure of
    Art. 22(3). -/
def requestProcedure : CommitteeProcedure := .examination

/-! ## Formal objections (Art. 11, Art. 28) -/

/-- Art. 11(1): who formally objects. -/
inductive Objector where
  /-- Art. 11(1): a Member State. -/
  | memberState
  /-- Art. 11(1): the European Parliament. -/
  | europeanParliament
  /-- Anyone else (an undertaking, an ESO, a stakeholder organisation). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 11(1): only a Member State or the European Parliament may raise a formal objection. -/
def Objector.mayObject : Objector → Bool
  | .memberState | .europeanParliament => true
  | .other => false

/-- Art. 11(1) and Art. 28 second paragraph: the formal objection procedure applies to the
    standard: a harmonised standard, or (from 13 December 2024) a European standard drafted in
    support of the GPSR, unless the Union act provides its own objection procedure. -/
def art11Applies (b : PublicationBasis) (asOf : Date) (actHasOwnProcedure : Bool) : Bool :=
  !actHasOwnProcedure &&
    match b with
    | .harmonised => true
    | .gpsr => decide (gpsrAppliesFrom.toDays ≤ asOf.toDays)

/-- Art. 11(1): the formal objection is admissible. -/
def objectionAdmissible (o : Objector) (b : PublicationBasis) (asOf : Date)
    (actHasOwnProcedure : Bool) : Bool :=
  o.mayObject && art11Applies b asOf actHasOwnProcedure

/-- Art. 11(1)(a), (b): the state of the reference in the Official Journal. -/
inductive ReferenceState where
  /-- Not published. -/
  | notPublished
  /-- Published. -/
  | published
  /-- Published with restriction. -/
  | publishedWithRestriction
  deriving DecidableEq, Repr

/-- Art. 11(1): the Commission's finding after consulting the committee or sectoral experts. -/
inductive Finding where
  /-- The standard entirely satisfies the requirements it aims to cover. -/
  | satisfies
  /-- It fails to satisfy them on a part that can be severed by a restriction. -/
  | partlyDeficient
  /-- It fails to satisfy them as a whole. -/
  | deficient
  deriving DecidableEq, Repr

/-- Art. 11(1)(a) and (b): the six decisions. -/
inductive Art11Decision where
  /-- Art. 11(1)(a): publish. -/
  | publish
  /-- Art. 11(1)(a): not publish. -/
  | notPublish
  /-- Art. 11(1)(a): publish with restriction. -/
  | publishWithRestriction
  /-- Art. 11(1)(b): maintain. -/
  | maintain
  /-- Art. 11(1)(b): maintain with restriction. -/
  | maintainWithRestriction
  /-- Art. 11(1)(b): withdraw. -/
  | withdraw
  deriving DecidableEq, Repr

/-- Art. 11(1): the point under which a decision falls. -/
inductive Art11Point where
  /-- Art. 11(1)(a). -/
  | a
  /-- Art. 11(1)(b). -/
  | b
  deriving DecidableEq, Repr

/-- Art. 11(1): the point of each decision. -/
def Art11Decision.point : Art11Decision → Art11Point
  | .publish | .notPublish | .publishWithRestriction => .a
  | .maintain | .maintainWithRestriction | .withdraw => .b

/-- Art. 11(4), (5): point (a) decisions by the advisory procedure (Art. 22(2)), point (b)
    decisions by the examination procedure (Art. 22(3)). -/
def Art11Decision.procedure (d : Art11Decision) : CommitteeProcedure :=
  match d.point with
  | .a => .advisory
  | .b => .examination

/-- Art. 11(1): the decision that follows the Commission's finding (see Assumptions). -/
def art11Decision (s : ReferenceState) (f : Finding) : Art11Decision :=
  match s, f with
  | .notPublished, .satisfies => .publish
  | .notPublished, .partlyDeficient => .publishWithRestriction
  | .notPublished, .deficient => .notPublish
  | _, .satisfies => .maintain
  | _, .partlyDeficient => .maintainWithRestriction
  | _, .deficient => .withdraw

/-- Art. 11(1): the state of the reference after the decision. -/
def Art11Decision.resultingState : Art11Decision → ReferenceState
  | .publish | .maintain => .published
  | .publishWithRestriction | .maintainWithRestriction => .publishedWithRestriction
  | .notPublish | .withdraw => .notPublished

/-- Art. 11(1)(a): the three possible outcomes for a reference not yet published. -/
theorem art11a_outcomes (f : Finding) :
    art11Decision .notPublished f ∈ [.publish, .notPublish, .publishWithRestriction] := by
  cases f <;> decide

/-- Art. 11(1)(b): the three possible outcomes for a published reference. -/
theorem art11b_outcomes (s : ReferenceState) (hs : s ≠ .notPublished) (f : Finding) :
    art11Decision s f ∈ [.maintain, .maintainWithRestriction, .withdraw] := by
  cases s <;> cases f <;> simp_all [art11Decision]

/-- Art. 11(1): point (a) for unpublished references, point (b) for published ones. -/
theorem art11_point (s : ReferenceState) (f : Finding) :
    (art11Decision s f).point = if s = .notPublished then .a else .b := by
  cases s <;> cases f <;> rfl

/-- Art. 11(1): a standard that fails as a whole ends up with no reference in the Official
    Journal, whatever its state before. -/
theorem deficient_not_in_OJ (s : ReferenceState) :
    (art11Decision s .deficient).resultingState = .notPublished := by
  cases s <;> rfl

/-- Art. 11(1): a standard that entirely satisfies the requirements ends up published. -/
theorem satisfies_published (s : ReferenceState) :
    (art11Decision s .satisfies).resultingState = .published := by
  cases s <;> rfl

/-- Art. 11(1): counterexample to "a successful formal objection removes the reference": a
    partly deficient standard stays in the Official Journal with a restriction. -/
theorem restriction_keeps_reference (s : ReferenceState) :
    (art11Decision s .partlyDeficient).resultingState = .publishedWithRestriction := by
  cases s <;> rfl

/-- Art. 11(4) with Art. 22(2) and Art. 4(2) of Regulation 182/2011: the committee cannot
    block a point (a) decision; the Commission may always adopt it. -/
theorem art11a_not_blocked (d : Art11Decision) (hd : d.point = .a)
    (ctx : Institutions.Comitology.Context) (b : Institutions.Ballot)
    (appeal : Option Institutions.Ballot) : d.procedure.outcome ctx b appeal = .mayAdopt := by
  simp [Art11Decision.procedure, hd, CommitteeProcedure.outcome,
    Institutions.Comitology.advisoryOutcome]

/-- Art. 11(1), Art. 28: an objection by anyone other than a Member State or the European
    Parliament is inadmissible. -/
theorem other_objector_inadmissible (b : PublicationBasis) (d : Date) (own : Bool) :
    objectionAdmissible .other b d own = false := rfl

/-! ## Harmonised standards as part of EU law (case law) -/

/-- James Elliott Construction (C-613/14), operative part point 1, and Public.Resource.Org
    (C-588/21 P), paras. 70 and 80: a harmonised standard whose reference is published in the
    Official Journal forms part of EU law (and the Court may interpret it). -/
def ReferenceState.formsPartOfEULaw : ReferenceState → Bool
  | .notPublished => false
  | .published | .publishedWithRestriction => true

/-- Public.Resource.Org (C-588/21 P), paras. 85 and 89: a request for access under Regulation
    1049/2001 to a harmonised standard held by the Commission, whose disclosure is said to harm
    the ESO's commercial interests (copyright); the overriding public interest exists when the
    standard forms part of EU law. -/
def standardAccessRequest (s : ReferenceState) : Institutions.AccessToDocuments.Document :=
  { parts := [{ harms := [.commercialInterests], overridingPublicInterest := s.formsPartOfEULaw }]
    ageYears := 5
    origin := .thirdParty false }

/-- Public.Resource.Org (C-588/21 P), paras. 85 and 89: access to a harmonised standard whose
    reference is published must be granted in full. -/
theorem published_standard_accessible :
    Institutions.AccessToDocuments.decision (standardAccessRequest .published) = .fullAccess := by
  decide

/-- Public.Resource.Org (C-588/21 P): the reasoning rests on publication of the reference; for an
    unpublished standard, absent another overriding interest, commercial interests bar access
    (counterexample to "every European standard must be disclosed"). -/
theorem unpublished_standard_refused :
    Institutions.AccessToDocuments.decision (standardAccessRequest .notPublished) = .refusal := by
  decide

/-! ## ICT technical specifications (Arts. 13 and 14, Annex II) -/

/-- Annex II: the requirements for the identification of an ICT technical specification. -/
structure AnnexII where
  /-- Annex II point 1: market acceptance, implementations not hampering interoperability with
      existing European or international standards. -/
  marketAcceptance : Bool := true
  /-- Annex II point 2: coherence, no conflict with European standards. -/
  coherent : Bool := true
  /-- Annex II point 3(a): openness. -/
  openness : Bool := true
  /-- Annex II point 3(b): consensus. -/
  consensus : Bool := true
  /-- Annex II point 3(c)(i) to (iv): transparency (archiving, announcement, balance, response
      to comments). -/
  transparency : Bool := true
  /-- Annex II point 4(a): maintenance. -/
  maintenance : Bool := true
  /-- Annex II point 4(b): availability on reasonable terms. -/
  availability : Bool := true
  /-- Annex II point 4(c): essential intellectual property licensed on (F)RAND terms. -/
  frand : Bool := true
  /-- Annex II point 4(d): relevance. -/
  relevance : Bool := true
  /-- Annex II point 4(e): neutrality and stability. -/
  neutrality : Bool := true
  /-- Annex II point 4(f): quality. -/
  quality : Bool := true
  deriving DecidableEq, Repr

/-- Annex II points 1, 2, 3(a) to (c) and 4(a) to (f): all requirements are met. -/
def AnnexII.met (a : AnnexII) : Bool :=
  a.marketAcceptance && a.coherent && a.openness && a.consensus && a.transparency &&
    a.maintenance && a.availability && a.frand && a.relevance && a.neutrality && a.quality

/-- Annex II point 3: the developer is a non-profit organisation that is not an ESO, a national
    or an international standardisation body. -/
def Body.eligibleICTDeveloper : Body → Bool
  | .other nonProfit => nonProfit
  | _ => false

/-- Art. 13(1): the Commission may identify the ICT technical specification: it is an ICT
    technical specification, it is not a national, European or international standard, and it
    meets Annex II. -/
def mayIdentify (d : Document) (a : AnnexII) : Bool :=
  d.isICTTechnicalSpecification && !d.kind.isStandard && d.adoptedBy.eligibleICTDeveloper &&
    a.met

/-- Art. 13(1), Annex II point 3: a specification of an ESO (for example an ETSI deliverable)
    can never be identified. -/
theorem eso_spec_not_identifiable (d : Document) (a : AnnexII) (e : ESO)
    (h : d.adoptedBy = .eso e) : mayIdentify d a = false := by
  simp [mayIdentify, h, Body.eligibleICTDeveloper]

/-- Art. 13(1): an identified specification meets every Annex II requirement. -/
theorem identified_meets_annexII (d : Document) (a : AnnexII) (h : mayIdentify d a = true) :
    a.met = true := by
  simp only [mayIdentify, Bool.and_eq_true] at h
  exact h.2

/-- Art. 13(2): what happens to an identified specification. -/
inductive Art13Change where
  /-- The specification is modified and still meets Annex II. -/
  | modified
  /-- The specification is withdrawn by its developer. -/
  | withdrawn
  /-- It no longer meets the requirements of Annex II. -/
  | noLongerMeets
  deriving DecidableEq, Repr

/-- Art. 13(2): the Commission's possible decisions. -/
inductive Art13Decision where
  /-- Identify the modified specification. -/
  | identifyModified
  /-- Withdraw the identification. -/
  | withdrawIdentification
  deriving DecidableEq, Repr

/-- Art. 13(2): a decision open to the Commission after the change; the modified version may be
    identified only if it was modified (and still meets Annex II). -/
def art13Permitted : Art13Change → Art13Decision → Bool
  | .modified, _ => true
  | _, .withdrawIdentification => true
  | _, .identifyModified => false

/-- Art. 14: an identified ICT technical specification constitutes a common technical
    specification in public procurement (Directives 2004/17/EC, 2004/18/EC, 2009/81/EC and
    Regulation 2342/2002, see Assumptions). -/
def commonTechnicalSpecification (identified : Bool) : Bool := identified

/-! ## Financing (Arts. 15 to 17) -/

/-- Art. 15(1)(a) to (g): standardisation activities that may be financed. -/
inductive Activity where
  /-- Art. 15(1)(a): development and revision of European standards or deliverables. -/
  | developRevise
  /-- Art. 15(1)(b): verification of quality and conformity. -/
  | verifyQuality
  /-- Art. 15(1)(c): preliminary or ancillary work. -/
  | preliminaryWork
  /-- Art. 15(1)(d): central secretariats. -/
  | centralSecretariat
  /-- Art. 15(1)(e): translation. -/
  | translation
  /-- Art. 15(1)(f): explanatory information. -/
  | explanatoryInfo
  /-- Art. 15(1)(g): technical assistance and promotion. -/
  | technicalAssistance
  deriving DecidableEq, Repr

/-- Art. 16(a) to (d): activities of Annex III stakeholder organisations that may be financed. -/
inductive StakeholderActivity where
  /-- Art. 16(a): functioning and standardisation activities. -/
  | functioning
  /-- Art. 16(b): legal and technical expertise, training. -/
  | expertise
  /-- Art. 16(c): participation in the technical work. -/
  | technicalWork
  /-- Art. 16(d): promotion and information, including for SMEs and consumers. -/
  | promotion
  deriving DecidableEq, Repr

/-- Arts. 15 to 17: a possible recipient of Union financing. -/
inductive Recipient where
  /-- Art. 15(1): a European standardisation organisation. -/
  | eso
  /-- Art. 15(2)(a): a national standardisation body; `jointWithESO`: the activity is jointly
      undertaken with the ESOs. -/
  | nsb (jointWithESO : Bool)
  /-- Art. 17(1)(a)(ii): a body identified by a basic act, in collaboration with the ESOs. -/
  | basicActBody
  /-- Art. 15(2)(b): another body; `entrusted`: entrusted with contributing to activities of
      Art. 15(1)(a); `inCooperation`: working in cooperation with the ESOs. -/
  | otherBody (entrusted inCooperation : Bool)
  /-- Art. 16: a European stakeholder organisation; `annexIII`: it meets Annex III. -/
  | stakeholderOrg (annexIII : Bool)
  deriving DecidableEq, Repr

/-- Art. 15(1), (2) and 17(1)(a)(ii): the recipient may be financed for the activity. -/
def Recipient.eligibleFor : Recipient → Activity → Bool
  | .eso, _ => true
  | .nsb joint, _ => joint
  | .basicActBody, a => a == .preliminaryWork
  | .otherBody entrusted coop, a =>
    coop && ((a == .developRevise && entrusted) || a == .preliminaryWork ||
      a == .technicalAssistance)
  | .stakeholderOrg _, _ => false

/-- Art. 16: the recipient may be financed for the stakeholder activity. -/
def Recipient.eligibleForStakeholder : Recipient → StakeholderActivity → Bool
  | .stakeholderOrg annexIII, _ => annexIII
  | _, _ => false

/-- Art. 17(1): forms of financing. -/
inductive Form where
  /-- A grant without a call for proposals. -/
  | grantWithoutCall
  /-- A grant after a call for proposals. -/
  | grantAfterCall
  /-- A contract after a public procurement procedure. -/
  | procurementContract
  deriving DecidableEq, Repr

/-- Art. 17(1)(a) to (c): the forms available to each recipient. -/
def Recipient.formAllowed : Recipient → Form → Bool
  | .eso, f | .nsb _, f | .basicActBody, f => f != .grantAfterCall
  | .otherBody _ _, f => f != .grantWithoutCall
  | .stakeholderOrg annexIII, f => annexIII && f == .grantAfterCall

/-- Art. 15(2)(b): another body is never financed for central secretariats or translation. -/
theorem otherBody_not_secretariat (e c : Bool) :
    (Recipient.otherBody e c).eligibleFor .centralSecretariat = false ∧
    (Recipient.otherBody e c).eligibleFor .translation = false := by
  cases e <;> cases c <;> decide

/-- Art. 17(1)(c): stakeholder organisations receive grants only after a call for proposals. -/
theorem stakeholder_only_after_call (a : Bool) (f : Form) (h : (Recipient.stakeholderOrg a).formAllowed f = true) :
    f = .grantAfterCall := by
  cases a <;> cases f <;> simp_all [Recipient.formAllowed]

/-- Art. 17(4): grants for activities of Art. 15(1)(a) and (b) take the form of lump sums,
    except in duly justified cases. -/
def lumpSumRequired (a : Activity) (dulyJustified : Bool) : Bool :=
  !dulyJustified && (a == .developRevise || a == .verifyQuality)

/-- Art. 17(4)(a): the requested document was adopted or revised within the period specified in
    the request (`none`: not adopted). -/
def adoptedInTime (adoptedOn : Option Date) (deadline : Date) : Bool :=
  match adoptedOn with
  | some d => decide (d.toDays ≤ deadline.toDays)
  | none => false

/-- Art. 17(4): a lump sum for an activity of Art. 15(1)(a) is paid only when the document is
    adopted in time (point (a)) and the Art. 5(1) stakeholders were appropriately represented
    (point (b)); other lump sums are not subject to those conditions. -/
def lumpSumPayable (a : Activity) (adoptedOn : Option Date) (deadline : Date)
    (stakeholdersRepresented : Bool) : Bool :=
  if a == .developRevise then adoptedInTime adoptedOn deadline && stakeholdersRepresented
  else true

/-- Art. 17(4)(a): adoption after the deadline set in the request bars payment. -/
theorem late_adoption_not_paid (adoptedOn deadline : Date)
    (h : deadline.toDays < adoptedOn.toDays) (r : Bool) :
    lumpSumPayable .developRevise (some adoptedOn) deadline r = false := by
  have : ¬ adoptedOn.toDays ≤ deadline.toDays := by omega
  simp [lumpSumPayable, adoptedInTime, this]

/-- Art. 17(4)(b): without appropriate stakeholder representation there is no payment. -/
theorem no_representation_not_paid (adoptedOn : Option Date) (deadline : Date) :
    lumpSumPayable .developRevise adoptedOn deadline false = false := by
  simp [lumpSumPayable]

/-- Art. 17(4)(a): earlier adoption keeps the payment due (monotonicity). -/
theorem earlier_adoption_paid (d d' deadline : Date) (h : d'.toDays ≤ d.toDays) (r : Bool)
    (hp : lumpSumPayable .developRevise (some d) deadline r = true) :
    lumpSumPayable .developRevise (some d') deadline r = true := by
  simp only [lumpSumPayable, adoptedInTime, ite_true, Bool.and_eq_true, decide_eq_true_eq,
    beq_self_eq_true] at *
  exact ⟨by omega, hp.2⟩

/-! ## Delegation, reports, entry into force (Arts. 21, 24, 30) -/

/-- Art. 21(2): index of the five-year delegation period containing `d` (0: 2013 to 2017),
    assuming tacit extension each time. -/
def delegationPeriod (d : Date) : Nat := (d.year - 2013) / 5

/-- Art. 21(2): last year of the delegation period containing `d`. -/
def delegationPeriodLastYear (d : Date) : Nat := 2013 + 5 * (delegationPeriod d + 1) - 1

/-- Art. 21(5): deadline (day number) for the European Parliament or the Council to object to a
    delegated act, two months after notification, or four months if extended. -/
def objectionPeriodEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  periodEnd hol notified (.months (if extended then 4 else 2))

/-- Art. 24(3): the `k`-th Commission report is due by 31 December 2015 + 5k. -/
def commissionReportDue (k : Nat) : Date := ⟨2015 + 5 * k, 12, 31⟩

/-- Art. 30: publication in the Official Journal (OJ L 316, 14.11.2012). -/
def published : Date := ⟨2012, 11, 14⟩

/-- Art. 30 second paragraph: the Regulation applies from 1 January 2013. -/
def appliesFrom : Date := ⟨2013, 1, 1⟩

/-- Art. 30 first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 30: entry into force on 4 December 2012, before the date of application. -/
theorem inForce_date : inForce = ⟨2012, 12, 4⟩ ∧ inForce < appliesFrom := by decide

/-- Art. 12(a) to (e): the occasions on which stakeholders are notified. -/
inductive NotifiedStep where
  /-- Art. 12(a): the annual Union work programme. -/
  | workProgramme
  /-- Art. 12(b): standardisation requests. -/
  | request
  /-- Art. 12(c): decisions on formal objections. -/
  | formalObjection
  /-- Art. 12(d): identification of ICT technical specifications. -/
  | ictIdentification
  /-- Art. 12(e): delegated acts. -/
  | delegatedAct
  deriving DecidableEq, Repr

/-! ## Non-vacuity -/

/-- Art. 2(1)(c): a witness that the definitions can be met, a harmonised standard of CEN
    adopted on a Commission request under Union harmonisation legislation. -/
def witnessHarmonised : Document :=
  { content := { productCharacteristics := true }, adoptedBy := .eso .cen,
    commissionRequest := true, forHarmonisationLegislation := true }

/-- Art. 2(5), Art. 13(1): a witness ICT technical specification of a non-profit consortium. -/
def witnessConsortiumSpec : Document :=
  { content := { productCharacteristics := true }, ict := true, adoptedBy := .other true }

/-- Art. 2(1)(c), Art. 13(1): non-vacuity: the witness is a harmonised standard, and an ICT
    specification of a non-profit consortium meeting Annex II may be identified. -/
theorem nonvacuous :
    witnessHarmonised.kind = .harmonisedStandard ∧ mayIdentify witnessConsortiumSpec {} = true := by
  decide

/-! ### Art. 29 of 32012R1025: repeal -/

/-- Art. 29 of 32012R1025: Decision No 1673/2006/EC and Decision 87/95/EEC are repealed. -/
def art29Repealed : String := "Decision No 1673/2006/EC and Decision 87/95/EEC"

/-- Art. 29 of 32012R1025: references to the repealed act are read as references to this act, in
    accordance with the correlation table in Annex IV. -/
def art29CorrelationAnnex : String := "Annex IV"

end EuLaw.InternalMarket.Standardisation
