import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.IMI
import EuLawLean.GDPR.LawfulBasis

/-!
# Regulation (EU) 2018/1724 establishing a single digital gateway (SDG Regulation)

Source: OJ L 295, 21.11.2018, p. 1, ELI <http://data.europa.eu/eli/reg/2018/1724/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32018R1724>. Version used: the
consolidated text `02018R1724-20260520` retrieved from CELLAR on 11 December 2026. It
incorporates Regulation (EU) 2022/868 (M1, Data Governance Act, Art. 36), Regulation (EU)
2024/1028 (M2, short-term rentals, Art. 17), Regulation (EU) 2024/1252 (M3, critical raw
materials, Art. 42), Regulation (EU) 2024/1735 (M4, net-zero industry, Art. 48) and
Regulation (EU) 2024/3228 (M5, repeal of the ODR Regulation, Art. 4: Annex III point 7).

Also read on CELLAR in this run, for the dates from which each amendment applies:
* Regulation 2022/868, Arts. 36 and 38: the business row of Annex II is replaced (data
  intermediation and data altruism added); the Regulation applies from 24 September 2023.
* Regulation 2024/1028, Arts. 17 and 19: Annex I row N point 4 and the hosts' registration
  procedure in Annex II; the Regulation applies from 20 May 2026.
* Regulation 2024/1252 (OJ L, 2024/1252, 3.5.2024), Art. 42 and the entry-into-force article:
  twentieth day after publication; only Arts. 40 and 41 are deferred, not Art. 42.
* Regulation 2024/1735 (OJ L, 2024/1735, 28.6.2024): entry into force on the day following
  publication, application from 29 June 2024.
* Regulation 2024/3228 (OJ L, 2024/3228, 30.12.2024), Art. 4 and the entry-into-force article
  (twentieth day after publication).
* Directive (EU) 2025/2205 on driving licences (OJ L, 2025/2205, 5.11.2025), Arts. 28 to 31.
  Its Art. 28 adds "Acquiring and renewing a driving licence" (output: "Issuance, exchange and
  replacement of Union driving licences") to the row "Moving" of Annex II. It is NOT in the
  consolidated version of 20 May 2026; see the Assumptions.

The implementing acts under Arts. 14(9), 18(5), 24(4) and 25(5) were not read and are not
modelled. Pending proposals were not checked against their text; none is modelled. No judgment
of the Court of Justice is linked to the Regulation by CELLAR; none is cited.

## Corrections to the brief

* Annex II originally lists 21 procedures (Birth 1, Residence 1, Studying 3, Working 4, Moving
  4, Retiring 2, Starting, running and closing a business 6). The consolidated version of
  20 May 2026 lists 26: two added by 2022/868, one each by 2024/1028, 2024/1252 and 2024/1735
  (`annexII_count_original`, `annexII_count_consolidated`). Directive 2025/2205 adds a 27th.
* Annex II does not cover business registration: the business row expressly excludes "the
  initial registration of a business activity with the business register" and the constitution
  of companies (`initialBusinessRegistration_not_listed`). The birth procedure is "requesting
  proof of registration of birth" (output: proof of registration or birth certificate); the
  residence procedures are "requesting proof of residence" and "registering a change of address".
* Art. 39, fourth paragraph, says "municipal authorities", not "local authorities": only they
  get until 12 December 2022 for the information of Arts. 2, 9, 10 and 11; regional authorities
  are bound from 12 December 2020.
* Art. 39 also leaves Arts. 14(9), 14(11), 18(5), 24(4), 25(5) and all articles not listed in its
  second and third paragraphs (Arts. 1, 3, 5, 21 to 23, 28 to 38) applicable from entry into
  force, 11 December 2018. Art. 15 (verification through IMI) belongs to the 2023 group.
* Art. 14(4) permits use of the technical system at the user's "explicit request"; the duty of
  the requesting authority under Art. 14(7) arises on an "explicit, freely given, specific,
  informed and unambiguous" request. Both are modelled, and the duty implies the permission
  (`duty_implies_permitted`).

## Checked figures and rules

* Art. 1: subject matter; Art. 1(1)(b): the once-only principle concerns the Annex II procedures
  and those of Directives 2005/36/EC, 2006/123/EC, 2014/24/EU and 2014/25/EU (`Scope`).
* Art. 2(1): the gateway, its common user interface integrated into Your Europe; Art. 2(2)(a)
  to (c): information (Annex I areas), procedures (Annex II), assistance (Annex III); Art. 2(3):
  the interface in all official languages (24, reused from `OfficialJournal`).
* Art. 3(1): user (Union citizen, natural person residing in a Member State, legal person with
  its registered office in a Member State); Art. 3(2): cross-border user.
* Art. 4(1) and (2): national information on national webpages, Union information on Your
  Europe. Art. 5(1): links to information outside Annex I must meet Art. 9.
* Art. 6(1) to (4): the Annex II procedures fully online where established; the four elements of
  Art. 6(2); the exception of Art. 6(3) (public security, public health, fight against fraud),
  limited to what is strictly necessary and non-discriminatory; notification of Art. 6(4);
  Art. 6(5): other channels remain allowed.
* Art. 7(3): conditions for links to private or semi-private assistance services.
* Arts. 8 and 9(1)(a) to (i), Art. 10(1)(a) to (i), Art. 11(1)(a) to (e), Art. 16(a) to (c):
  quality requirements as checklists. Art. 12(3) and (4): the translation language.
* Art. 13(1) and (2)(a) to (e), Art. 13(3): cross-border access to national online procedures.
* Art. 14(1) to (8) and (10): the once-only technical system (below).
* Art. 15: verification through IMI where the technical system is not used; IMI is used for
  Art. 6(4) and Art. 15 (Art. 35(1)), as listed in point 12 of the Annex to Regulation
  1024/2012 (reused from `InternalMarket.IMI`).
* Art. 17(2): the four measures in case of deterioration.
* Art. 22(1): name "Your Europe", logo by 12 June 2019; Art. 22(2): quality label only for
  pages in the repository for links (Art. 19).
* Art. 25(1), (2) and (4): the feedback tool and the exemption for an equivalent own tool.
* Art. 36: review by 12 December 2022 and every two years thereafter.
* Art. 39: entry into force on the twentieth day after publication (11 December 2018);
  12 December 2020; 12 December 2023; municipal authorities by 12 December 2022.
* Annex I: areas A to Q (17 in the original), R (net-zero technology manufacturing projects,
  2024/1735) and AJ (critical raw materials projects, 2024/1252, lettered "AJ" as printed); row N
  point 4 from 2024/1028. Annex II: 21 + 5 procedures. Annex III: 9 services.

## The once-only rule (Art. 14)

An `Exchange` records the facts: the procedure, the requesting and issuing Member States, the
user's request, whether Union or national law provides otherwise (Art. 14(4)), whether law
allows the exchange without preview (Art. 14(5)), whether the user previewed and chose to
proceed (Art. 14(3)(f)) and whether evidence was in fact transmitted. `verdict` classifies it as
not governed (dates before 12 December 2023, procedure outside Art. 14(1), Union procedure with
its own mechanism under Art. 14(10), or a purely domestic exchange), lawful or unlawful.
`no_exchange_without_request` proves that a lawful transmission had an explicit request unless
law provides otherwise; `no_exchange_without_preview` that the user previewed and agreed unless
law waives the preview.

## Assumptions

* Directive 2025/2205, Art. 28, is a direct amendment of a regulation and needs no
  transposition; it is taken to apply from the Directive's entry into force, 25 November 2025
  (`drivingLicenceRowFrom`). The Directive gives Art. 28 no separate date; the consolidated
  version of 20 May 2026 does not include it. The other reading (26 November 2029, the date of
  Art. 29(1)) changes only that one constant.
* The 2024/1028 hosts' declaration, added as a "new row" in the business row of Annex II, is
  counted as a separate procedure.
* Art. 39 is modelled per article and paragraph; for Arts. 14, 18, 24 and 25 a query without a
  paragraph (paragraph 0) takes the date of their main paragraphs.
* Art. 3(2): a situation is described by the places it touches; it is cross-border when it
  touches at least two different places (a Member State or a place outside the Union).
* Art. 6(3): the step in person replaces one element of Art. 6(2)(a), modelled as
  identification; every other element must stay online.
* Art. 14: Art. 14(4) ("unless otherwise provided under Union or national law") waives the
  request; Art. 14(5) waives only the preview; neither waives the other. Exchanges between
  authorities of the same Member State are outside Art. 14 ("in different Member States").
* The quality requirements (Arts. 8 to 13, 16 and 25) are qualitative; they are Boolean inputs.
-/

namespace EuLaw.Digital.SingleDigitalGateway

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule Language
  officialLanguages)

/-- Member States (reused from the GDPR module), for Arts. 3(2) and 14(1). -/
abbrev MemberState := EuLaw.GDPR.LawfulBasis.MemberState

/-! ## Timeline (Arts. 14(9), 22(1), 36, 39) -/

/-- Art. 39: publication in OJ L 295 of 21 November 2018. -/
def published : Date := ⟨2018, 11, 21⟩

/-- Art. 39, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published none

/-- Art. 39, first paragraph: the Regulation entered into force on 11 December 2018. -/
theorem inForce_eq : inForce = ⟨2018, 12, 11⟩ := by decide

/-- Art. 39, second paragraph: information and assistance provisions apply from 12 December
    2020. -/
def informationDate : Date := ⟨2020, 12, 12⟩

/-- Art. 39, third paragraph: Arts. 6, 13, 14(1) to (8) and (10) and 15 apply from
    12 December 2023. -/
def proceduresDate : Date := ⟨2023, 12, 12⟩

/-- Art. 39, fourth paragraph: municipal authorities make the information of Arts. 2, 9, 10
    and 11 available by 12 December 2022 at the latest. -/
def municipalDeadline : Date := ⟨2022, 12, 12⟩

/-- Art. 22(1): the logo is decided by 12 June 2019 at the latest. -/
def logoDeadline : Date := ⟨2019, 6, 12⟩

/-- Art. 14(9): implementing acts on the technical system by 12 June 2021. -/
def technicalSystemActsDeadline : Date := ⟨2021, 6, 12⟩

/-- Art. 36: the n-th assessment report (n = 0 for the first), by 12 December 2022 and every
    two years thereafter. -/
def reviewDue (n : Nat) : Date := ⟨2022 + 2 * n, 12, 12⟩

/-- Art. 39: the three application phases. -/
inductive Phase where
  /-- Art. 39, first paragraph: from entry into force (11 December 2018). -/
  | entryIntoForce
  /-- Art. 39, second paragraph: from 12 December 2020. -/
  | information
  /-- Art. 39, third paragraph: from 12 December 2023. -/
  | procedures
  deriving DecidableEq, Repr

/-- Art. 39: the first day of each phase. -/
def Phase.date : Phase → Date
  | .entryIntoForce => inForce
  | .information => informationDate
  | .procedures => proceduresDate

/-- Art. 39, second paragraph: the articles applying from 12 December 2020 as a whole. -/
def informationArticles : List Nat := [2, 4, 7, 8, 9, 10, 11, 12, 16, 17, 19, 20, 26, 27]

/-- Art. 39, third paragraph: the articles applying from 12 December 2023 as a whole. -/
def proceduresArticles : List Nat := [6, 13, 15]

/-- Art. 39: the phase of an article and paragraph (paragraph 0 for the whole article). Arts.
    14(9), 14(11), 18(5), 24(4) and 25(5) apply from entry into force. -/
def phase : Nat → Nat → Phase
  | 14, p => if p = 9 ∨ p = 11 then .entryIntoForce else .procedures
  | 18, p => if p = 5 then .entryIntoForce else .information
  | 24, p => if p = 4 then .entryIntoForce else .information
  | 25, p => if p = 5 then .entryIntoForce else .information
  | a, _ =>
    if informationArticles.contains a then .information
    else if proceduresArticles.contains a then .procedures
    else .entryIntoForce

/-- Art. 39: the date from which an article (and paragraph) applies. -/
def appliesFrom (art para : Nat) : Date := (phase art para).date

/-- Art. 39: whether an article (and paragraph) applies on a date. -/
def applies (art para : Nat) (d : Date) : Bool := decide (appliesFrom art para ≤ d)

/-- Art. 39: the phases are in order: entry into force, information, municipal deadline,
    procedures. -/
theorem dates_in_order :
    inForce < informationDate ∧ informationDate < municipalDeadline ∧
    municipalDeadline < proceduresDate := by decide

/-- Art. 39: no provision applies before entry into force. -/
theorem inForce_le_appliesFrom (art para : Nat) : inForce ≤ appliesFrom art para := by
  unfold appliesFrom
  cases phase art para <;> decide

/-- Art. 39: application is monotone in time. -/
theorem applies_mono {art para : Nat} {d e : Date} (h : d ≤ e)
    (ha : applies art para d = true) : applies art para e = true := by
  unfold applies at *
  have h1 : appliesFrom art para ≤ d := of_decide_eq_true ha
  exact decide_eq_true (Nat.le_trans h1 h)

/-- Art. 39, third paragraph: Art. 14(1) to (8) and (10) apply from 12 December 2023. -/
theorem art14_procedures (p : Nat) (h9 : p ≠ 9) (h11 : p ≠ 11) :
    appliesFrom 14 p = proceduresDate := by
  simp [appliesFrom, phase, h9, h11, Phase.date]

/-- Art. 39 levels of authority, for the municipal deadline. -/
inductive AuthorityLevel where
  /-- The Commission (Union level). -/
  | union
  /-- A national authority. -/
  | national
  /-- A regional authority. -/
  | regional
  /-- A municipal authority (Art. 39, fourth paragraph). -/
  | municipal
  deriving DecidableEq, Repr

/-- Art. 39, second and fourth paragraphs: the date by which the information of Arts. 2, 9, 10
    and 11 must be available, by level of authority. -/
def informationDeadline : AuthorityLevel → Date
  | .municipal => municipalDeadline
  | _ => informationDate

/-- Art. 39, fourth paragraph: municipal authorities have two more years, but must be ready
    before the procedures apply. -/
theorem municipal_later (l : AuthorityLevel) :
    informationDeadline l ≤ municipalDeadline ∧ municipalDeadline < proceduresDate := by
  cases l <;> decide

/-! ## Users (Art. 3) -/

/-- Art. 3(1): the facts that make a person a user. -/
structure Person where
  /-- A citizen of the Union. -/
  unionCitizen : Bool := false
  /-- A natural person residing in a Member State. -/
  residentInMemberState : Bool := false
  /-- A legal person having its registered office in a Member State. -/
  registeredOfficeInMemberState : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1): who may be a user of the gateway. -/
def Person.eligibleUser (p : Person) : Bool :=
  p.unionCitizen || p.residentInMemberState || p.registeredOfficeInMemberState

/-- Art. 3(2): a place touched by the user's situation. -/
inductive Place where
  /-- A Member State. -/
  | memberState (m : MemberState)
  /-- A place outside the Union. -/
  | outsideUnion
  deriving DecidableEq, Repr

/-- Art. 3(2): a situation not confined in all respects within a single Member State, i.e.
    touching at least two different places. -/
def isCrossBorder : List Place → Bool
  | [] => false
  | p :: rest => rest.any (· != p)

/-! ## The gateway (Arts. 2, 4) -/

/-- Art. 2(3): the common user interface is accessible in all official languages (24). -/
def interfaceLanguages : List Language := officialLanguages

/-- Art. 2(3): 24 languages. -/
theorem interfaceLanguages_length : interfaceLanguages.length = 24 := rfl

/-- Art. 2(2): the three services the gateway gives access to. -/
inductive Service where
  /-- Art. 2(2)(a): information on rights, obligations and rules (Annex I areas). -/
  | information
  /-- Art. 2(2)(b): information on procedures and links to online procedures (Annex II). -/
  | procedures
  /-- Art. 2(2)(c): assistance and problem-solving services (Annex III, Art. 7). -/
  | assistance
  deriving DecidableEq, Repr

/-- Art. 4: whether the information derives from Union or national law (or level). -/
inductive Origin where
  /-- Union law, Union-level procedures or services. -/
  | union
  /-- National law, national procedures or services. -/
  | national
  deriving DecidableEq, Repr

/-- Art. 4: who must provide online access to the information. -/
inductive Provider where
  /-- Art. 4(1): the Member States, on their national webpages. -/
  | memberStateWebpages
  /-- Art. 4(2): the Commission, on the Your Europe portal. -/
  | yourEuropePortal
  deriving DecidableEq, Repr

/-- Art. 4(1) and (2): national information on national webpages, Union information on the
    Your Europe portal. -/
def provider : Origin → Provider
  | .national => .memberStateWebpages
  | .union => .yourEuropePortal

/-! ## Annex I: areas of information -/

/-- An act inserting rows into Annexes I, II or III. -/
inductive Amendment where
  /-- The original text of Regulation 2018/1724. -/
  | original
  /-- Regulation (EU) 2022/868 (Data Governance Act), Art. 36. -/
  | dga
  /-- Regulation (EU) 2024/1028 (short-term rentals), Art. 17. -/
  | shortTermRentals
  /-- Regulation (EU) 2024/1252 (critical raw materials), Art. 42. -/
  | criticalRawMaterials
  /-- Regulation (EU) 2024/1735 (net-zero industry), Art. 48. -/
  | netZeroIndustry
  /-- Regulation (EU) 2024/3228 (repeal of the ODR Regulation), Art. 4. -/
  | odrRepeal
  /-- Directive (EU) 2025/2205 (driving licences), Art. 28. -/
  | drivingLicences
  deriving DecidableEq, Repr

/-- Directive 2025/2205, Art. 28 (Annex II driving licence row): taken to apply from the
    Directive's entry into force, twentieth day after publication on 5 November 2025 (see the
    Assumptions). -/
def drivingLicenceRowFrom : Date := entryIntoForce ⟨2025, 11, 5⟩ none

/-- The date from which each amendment to the Annexes applies (Art. 38 of 2022/868, Art. 19
    of 2024/1028, entry into force of 2024/1252, 2024/1735, 2024/3228 and 2025/2205). -/
def Amendment.fromDate : Amendment → Date
  | .original => inForce
  | .dga => ⟨2023, 9, 24⟩
  | .shortTermRentals => ⟨2026, 5, 20⟩
  | .criticalRawMaterials => entryIntoForce ⟨2024, 5, 3⟩ none
  | .netZeroIndustry => entryIntoForce ⟨2024, 6, 28⟩ (some .dayFollowing)
  | .odrRepeal => entryIntoForce ⟨2024, 12, 30⟩ none
  | .drivingLicences => drivingLicenceRowFrom

/-- The entry-into-force dates of the amending acts, computed with `entryIntoForce`
    (helper for Annexes I to III). -/
theorem amendment_dates :
    Amendment.criticalRawMaterials.fromDate = ⟨2024, 5, 23⟩ ∧
    Amendment.netZeroIndustry.fromDate = ⟨2024, 6, 29⟩ ∧
    Amendment.odrRepeal.fromDate = ⟨2025, 1, 19⟩ ∧
    drivingLicenceRowFrom = ⟨2025, 11, 25⟩ := by decide

/-- Annex I: the areas of information (A to I for citizens, J to Q for businesses, then R and
    AJ). -/
inductive Area where
  /-- A. Travel within the Union. -/
  | travel
  /-- B. Work and retirement within the Union. -/
  | workAndRetirement
  /-- C. Vehicles in the Union. -/
  | vehicles
  /-- D. Residence in another Member State. -/
  | residence
  /-- E. Education or traineeship in another Member State. -/
  | education
  /-- F. Healthcare. -/
  | healthcare
  /-- G. Citizens' and family rights. -/
  | familyRights
  /-- H. Consumer rights. -/
  | consumerRights
  /-- I. Protection of personal data. -/
  | personalData
  /-- J. Starting, running and closing a business. -/
  | business
  /-- K. Employees. -/
  | employees
  /-- L. Taxes. -/
  | taxes
  /-- M. Goods. -/
  | goods
  /-- N. Services. -/
  | services
  /-- O. Funding a business. -/
  | funding
  /-- P. Public contracts. -/
  | publicContracts
  /-- Q. Health and safety at work. -/
  | healthAndSafety
  /-- R. Net-zero technology manufacturing projects (2024/1735). -/
  | netZeroProjects
  /-- AJ. Critical raw materials projects (2024/1252). -/
  | criticalRawMaterialsProjects
  deriving DecidableEq, Repr

/-- Annex I: all areas in the order printed. -/
def Area.all : List Area :=
  [.travel, .workAndRetirement, .vehicles, .residence, .education, .healthcare, .familyRights,
   .consumerRights, .personalData, .business, .employees, .taxes, .goods, .services, .funding,
   .publicContracts, .healthAndSafety, .netZeroProjects, .criticalRawMaterialsProjects]

/-- Annex I: the letter of each area as printed. -/
def Area.letter : Area → String
  | .travel => "A" | .workAndRetirement => "B" | .vehicles => "C" | .residence => "D"
  | .education => "E" | .healthcare => "F" | .familyRights => "G" | .consumerRights => "H"
  | .personalData => "I" | .business => "J" | .employees => "K" | .taxes => "L"
  | .goods => "M" | .services => "N" | .funding => "O" | .publicContracts => "P"
  | .healthAndSafety => "Q" | .netZeroProjects => "R" | .criticalRawMaterialsProjects => "AJ"

/-- Annex I: whether the area is listed among "areas related to citizens" (A to I). -/
def Area.forCitizens : Area → Bool
  | .travel | .workAndRetirement | .vehicles | .residence | .education | .healthcare
  | .familyRights | .consumerRights | .personalData => true
  | _ => false

/-- Annex I: the act that inserted the area. -/
def Area.insertedBy : Area → Amendment
  | .netZeroProjects => .netZeroIndustry
  | .criticalRawMaterialsProjects => .criticalRawMaterials
  | _ => .original

/-- Annex I: the number of numbered points of each area on a date (row N gains point 4 from
    20 May 2026, Regulation 2024/1028). -/
def Area.points (d : Date) : Area → Nat
  | .travel => 5 | .workAndRetirement => 9 | .vehicles => 5 | .residence => 6
  | .education => 4 | .healthcare => 6 | .familyRights => 5 | .consumerRights => 7
  | .personalData => 1 | .business => 11 | .employees => 5 | .taxes => 5 | .goods => 9
  | .services => if Amendment.shortTermRentals.fromDate ≤ d then 4 else 3
  | .funding => 3 | .publicContracts => 3 | .healthAndSafety => 1 | .netZeroProjects => 4
  | .criticalRawMaterialsProjects => 5

/-- Annex I: the areas listed on a date. -/
def areasOn (d : Date) : List Area :=
  Area.all.filter fun a => decide (a.insertedBy.fromDate ≤ d)

/-- Annex I: 17 areas in the original text (9 for citizens, 8 for businesses), 19 since
    29 June 2024. -/
theorem annexI_counts :
    (areasOn inForce).length = 17 ∧
    ((areasOn inForce).filter Area.forCitizens).length = 9 ∧
    (areasOn ⟨2024, 6, 29⟩).length = 19 := by decide

/-! ## Annex II: procedures to be offered fully online (Art. 6) -/

/-- Annex II: the life events (first column). -/
inductive LifeEvent where
  /-- Birth. -/
  | birth
  /-- Residence. -/
  | residence
  /-- Studying. -/
  | studying
  /-- Working. -/
  | working
  /-- Moving. -/
  | moving
  /-- Retiring. -/
  | retiring
  /-- Starting, running and closing a business. -/
  | business
  /-- Critical raw materials projects (2024/1252). -/
  | criticalRawMaterials
  /-- Net-zero technology manufacturing projects (2024/1735). -/
  | netZero
  deriving DecidableEq, Repr

/-- Annex II: the procedures (second column). -/
inductive Procedure where
  /-- Birth: requesting proof of registration of birth. -/
  | birthProof
  /-- Residence: requesting proof of residence. -/
  | residenceProof
  /-- Studying: applying for tertiary education study financing from a public body. -/
  | studyFinance
  /-- Studying: initial application for admission to public tertiary education. -/
  | tertiaryAdmission
  /-- Studying: requesting academic recognition of diplomas, certificates or other proof. -/
  | academicRecognition
  /-- Working: determination of applicable legislation under Title II of Reg. 883/2004. -/
  | applicableLegislation
  /-- Working: notifying changes relevant for social security benefits. -/
  | benefitChanges
  /-- Working: application for a European Health Insurance Card. -/
  | ehic
  /-- Working: submitting an income tax declaration. -/
  | incomeTax
  /-- Moving: registering a change of address. -/
  | changeOfAddress
  /-- Moving: registering a motor vehicle from or registered in a Member State. -/
  | vehicleRegistration
  /-- Moving: obtaining vignette or toll stickers issued by a public body. -/
  | roadCharges
  /-- Moving: obtaining emission stickers issued by a public body. -/
  | emissionStickers
  /-- Moving: acquiring and renewing a driving licence (Directive 2025/2205, Art. 28). -/
  | drivingLicence
  /-- Retiring: claiming pension and pre-retirement benefits from compulsory schemes. -/
  | pensionClaim
  /-- Retiring: requesting information on pension data from compulsory schemes. -/
  | pensionInformation
  /-- Business: notification, permission, changes and termination of a business activity
      (excluding initial registration with the business register). -/
  | businessActivity
  /-- Business: registration of an employer (natural person) with compulsory schemes. -/
  | employerRegistration
  /-- Business: registration of employees with compulsory schemes. -/
  | employeeRegistration
  /-- Business: submitting a corporate tax declaration. -/
  | corporateTax
  /-- Business: notifying the end of contract with an employee. -/
  | endOfContract
  /-- Business: payment of social contributions for employees. -/
  | socialContributions
  /-- Business: notification of a data intermediation services provider (2022/868). -/
  | dataIntermediation
  /-- Business: registration as a recognised data altruism organisation (2022/868). -/
  | dataAltruism
  /-- Business: hosts' declarations for short-term rental registration (2024/1028). -/
  | shortTermRentalRegistration
  /-- Critical raw materials projects: permit-granting procedure (2024/1252). -/
  | criticalRawMaterialsPermits
  /-- Net-zero technology manufacturing projects: permit procedures (2024/1735). -/
  | netZeroPermits
  deriving DecidableEq, Repr

/-- Annex II: all procedures in the order printed (driving licences at the end of "Moving"). -/
def Procedure.all : List Procedure :=
  [.birthProof, .residenceProof, .studyFinance, .tertiaryAdmission, .academicRecognition,
   .applicableLegislation, .benefitChanges, .ehic, .incomeTax, .changeOfAddress,
   .vehicleRegistration, .roadCharges, .emissionStickers, .drivingLicence, .pensionClaim,
   .pensionInformation, .businessActivity, .employerRegistration, .employeeRegistration,
   .corporateTax, .endOfContract, .socialContributions, .dataIntermediation, .dataAltruism,
   .shortTermRentalRegistration, .criticalRawMaterialsPermits, .netZeroPermits]

/-- Annex II: the life event of each procedure. -/
def Procedure.lifeEvent : Procedure → LifeEvent
  | .birthProof => .birth
  | .residenceProof => .residence
  | .studyFinance | .tertiaryAdmission | .academicRecognition => .studying
  | .applicableLegislation | .benefitChanges | .ehic | .incomeTax => .working
  | .changeOfAddress | .vehicleRegistration | .roadCharges | .emissionStickers
  | .drivingLicence => .moving
  | .pensionClaim | .pensionInformation => .retiring
  | .criticalRawMaterialsPermits => .criticalRawMaterials
  | .netZeroPermits => .netZero
  | _ => .business

/-- Annex II: the act that inserted the procedure. -/
def Procedure.insertedBy : Procedure → Amendment
  | .dataIntermediation | .dataAltruism => .dga
  | .shortTermRentalRegistration => .shortTermRentals
  | .criticalRawMaterialsPermits => .criticalRawMaterials
  | .netZeroPermits => .netZeroIndustry
  | .drivingLicence => .drivingLicences
  | _ => .original

/-- Annex II, third column: the expected output (abridged). -/
def Procedure.output : Procedure → String
  | .birthProof => "Proof of registration of birth or birth certificate"
  | .residenceProof => "Confirmation of registration at the current address"
  | .studyFinance => "Decision on the application for financing or acknowledgement of receipt"
  | .tertiaryAdmission => "Confirmation of the receipt of application"
  | .academicRecognition => "Decision on the request for recognition"
  | .applicableLegislation => "Decision on applicable legislation"
  | .benefitChanges => "Confirmation of receipt of notification of such changes"
  | .ehic => "European Health Insurance Card (EHIC)"
  | .incomeTax => "Confirmation of the receipt of the declaration"
  | .changeOfAddress => "Confirmation of deregistration at the previous address and of the registration of the new address"
  | .vehicleRegistration => "Proof of registration of a motor vehicle"
  | .roadCharges => "Receipt of toll sticker or vignette or other proof of payment"
  | .emissionStickers => "Receipt of emission sticker or other proof of payment"
  | .drivingLicence => "Issuance, exchange and replacement of Union driving licences"
  | .pensionClaim => "Confirmation of the receipt of the claim or decision regarding the claim"
  | .pensionInformation => "Statement of personal pension data"
  | .businessActivity => "Confirmation of the receipt of notification or change, or of the request for permission"
  | .employerRegistration => "Confirmation of registration or social security registration number"
  | .employeeRegistration => "Confirmation of registration or social security registration number"
  | .corporateTax => "Confirmation of the receipt of the declaration"
  | .endOfContract => "Confirmation of the receipt of the notification"
  | .socialContributions => "Receipt or other form of confirmation of payment of social contributions"
  | .dataIntermediation => "Confirmation of the receipt of notification"
  | .dataAltruism => "Confirmation of the registration"
  | .shortTermRentalRegistration => "Issuance of a registration number"
  | .criticalRawMaterialsPermits => "All outputs from the acknowledgment of completeness to the comprehensive decision"
  | .netZeroPermits => "All outputs from the acknowledgement of completeness to the comprehensive decision"

/-- Annex II: the procedures listed on a date. -/
def annexIIOn (d : Date) : List Procedure :=
  Procedure.all.filter fun p => decide (p.insertedBy.fromDate ≤ d)

/-- Annex II: the original list has 21 procedures. -/
theorem annexII_count_original : (annexIIOn inForce).length = 21 := by decide

/-- Annex II: 26 procedures in the consolidated version of 20 May 2026, i.e. without the
    Directive 2025/2205 row (counted by inserting act, independently of its date). -/
theorem annexII_count_consolidated :
    (Procedure.all.filter fun p => p.insertedBy != .drivingLicences).length = 26 := by decide

/-- Annex II: 27 procedures listed on 11 December 2026 under the reading that Directive
    2025/2205 applies from its entry into force. -/
theorem annexII_count_2026 : (annexIIOn ⟨2026, 12, 11⟩).length = 27 := by decide

/-- Annex II: a procedure, once listed, stays listed (no amendment removed one). -/
theorem annexII_mono {d e : Date} (h : d ≤ e) {p : Procedure} (hp : p ∈ annexIIOn d) :
    p ∈ annexIIOn e := by
  unfold annexIIOn at *
  rw [List.mem_filter] at *
  refine ⟨hp.1, ?_⟩
  have h1 : p.insertedBy.fromDate ≤ d := of_decide_eq_true hp.2
  exact decide_eq_true (Nat.le_trans h1 h)

/-- Annex II: what a user may want to do, for the business row exclusions. -/
inductive BusinessStep where
  /-- Notification, permission, change or termination of a business activity. -/
  | activityNotification
  /-- Initial registration of a business activity with the business register (excluded). -/
  | initialBusinessRegisterRegistration
  /-- Constitution of, or filing by, a company within Art. 54 TFEU (excluded). -/
  | companyFiling
  /-- Termination involving insolvency or liquidation (excluded). -/
  | insolvencyTermination
  deriving DecidableEq, Repr

/-- Annex II, business row: only the activity notification is covered by `businessActivity`. -/
def BusinessStep.procedure : BusinessStep → Option Procedure
  | .activityNotification => some .businessActivity
  | _ => none

/-- Annex II, business row: initial registration with the business register is not an
    Annex II procedure. -/
theorem initialBusinessRegistration_not_listed :
    BusinessStep.initialBusinessRegisterRegistration.procedure = none := rfl

/-! ## Art. 6: procedures fully online -/

/-- Art. 6(3): the overriding reasons of public interest that may justify presence in
    person. -/
inductive PresenceGround where
  /-- Public security. -/
  | publicSecurity
  /-- Public health. -/
  | publicHealth
  /-- The fight against fraud. -/
  | fraud
  deriving DecidableEq, Repr

/-- Art. 6(2) and (3): how a Member State offers a procedure. -/
structure Implementation where
  /-- Art. 6(2)(a): identification of users can be carried out electronically at a distance. -/
  electronicIdentification : Bool := true
  /-- Art. 6(2)(a): provision of information and supporting evidence electronically. -/
  electronicEvidence : Bool := true
  /-- Art. 6(2)(a): signature electronically. -/
  electronicSignature : Bool := true
  /-- Art. 6(2)(a): final submission electronically. -/
  electronicSubmission : Bool := true
  /-- Art. 6(2)(a): through a user-friendly and structured service channel. -/
  userFriendlyChannel : Bool := true
  /-- Art. 6(2)(b): automatic acknowledgement of receipt. -/
  automaticAcknowledgement : Bool := true
  /-- Art. 6(2)(b): the output is delivered immediately. -/
  outputImmediate : Bool := false
  /-- Art. 6(2)(c): the output is delivered electronically. -/
  outputElectronic : Bool := true
  /-- Art. 6(2)(c): physical delivery is necessary to comply with Union or national law. -/
  physicalDeliveryRequiredByLaw : Bool := false
  /-- Art. 6(2)(d): electronic notification of completion. -/
  completionNotification : Bool := true
  /-- Art. 6(3): a step in person, with its ground (replacing electronic identification). -/
  inPersonStep : Option PresenceGround := none
  /-- Art. 6(3): presence limited to what is strictly necessary and objectively justified. -/
  presenceStrictlyNecessary : Bool := false
  /-- Art. 6(3): presence does not discriminate against cross-border users. -/
  presenceNonDiscriminatory : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(2)(a), except identification. -/
def Implementation.restOfA (i : Implementation) : Bool :=
  i.electronicEvidence && i.electronicSignature && i.electronicSubmission &&
    i.userFriendlyChannel

/-- Art. 6(2)(b): acknowledgement, unless the output is delivered immediately. -/
def Implementation.pointB (i : Implementation) : Bool :=
  i.automaticAcknowledgement || i.outputImmediate

/-- Art. 6(2)(c): electronic output, or physical delivery where required by law. -/
def Implementation.pointC (i : Implementation) : Bool :=
  i.outputElectronic || i.physicalDeliveryRequiredByLaw

/-- Art. 6(2): the procedure is fully online (no step in person). -/
def Implementation.fullyOnline (i : Implementation) : Bool :=
  i.inPersonStep.isNone && i.electronicIdentification && i.restOfA && i.pointB && i.pointC &&
    i.completionNotification

/-- Art. 6(1) and (3): compliant: fully online, or with a step in person justified by one of the
    grounds, strictly necessary and non-discriminatory, every other step online. -/
def Implementation.compliant (i : Implementation) : Bool :=
  match i.inPersonStep with
  | none => i.fullyOnline
  | some _ => i.presenceStrictlyNecessary && i.presenceNonDiscriminatory && i.restOfA &&
      i.pointB && i.pointC && i.completionNotification

/-- Art. 6(4): the Member State must notify the grounds for presence in person or physical
    delivery in the common repository. -/
def Implementation.notificationRequired (i : Implementation) : Bool :=
  i.inPersonStep.isSome || (!i.outputElectronic && i.physicalDeliveryRequiredByLaw)

/-- Art. 6(1): the duty applies from 12 December 2023 to Annex II procedures established in
    the Member State. -/
def art6Duty (d : Date) (p : Procedure) (established : Bool) : Bool :=
  applies 6 0 d && (annexIIOn d).contains p && established

/-- Art. 6: compliance on a date (no duty, or a compliant implementation). -/
def compliesArt6 (d : Date) (p : Procedure) (established : Bool) (i : Implementation) : Bool :=
  !art6Duty d p established || i.compliant

/-- Art. 6(2): a fully online implementation is compliant. -/
theorem fullyOnline_compliant (i : Implementation) (h : i.fullyOnline = true) :
    i.compliant = true := by
  unfold Implementation.fullyOnline at h
  unfold Implementation.compliant
  cases hp : i.inPersonStep with
  | none => simp only [hp] at h ⊢; unfold Implementation.fullyOnline; simp only [hp]; exact h
  | some g => simp [hp] at h

/-- Art. 6(3): a step in person that is not strictly necessary is never compliant. -/
theorem presence_not_necessary (i : Implementation) (g : PresenceGround)
    (hp : i.inPersonStep = some g) (hn : i.presenceStrictlyNecessary = false) :
    i.compliant = false := by
  simp [Implementation.compliant, hp, hn]

/-- Art. 6(2)(c): paper output without a legal requirement is never compliant. -/
theorem paper_output_not_compliant (i : Implementation) (he : i.outputElectronic = false)
    (hl : i.physicalDeliveryRequiredByLaw = false) : i.compliant = false := by
  unfold Implementation.compliant Implementation.fullyOnline Implementation.pointC
  cases i.inPersonStep <;> simp [he, hl]

/-- Art. 6(2)(b): no acknowledgement is needed when the output is delivered immediately. -/
theorem immediate_output_no_ack (i : Implementation) (h : i.outputImmediate = true) :
    i.pointB = true := by
  simp [Implementation.pointB, h]

/-- Art. 39: the Art. 6 duty arises only from 12 December 2023. -/
theorem art6_not_before (d : Date) (p : Procedure) (e : Bool)
    (h : art6Duty d p e = true) : proceduresDate ≤ d := by
  unfold art6Duty applies at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1

/-- Art. 6(1): no duty for a procedure not established in the Member State. -/
theorem not_established_no_duty (d : Date) (p : Procedure) (i : Implementation) :
    compliesArt6 d p false i = true := by
  simp [compliesArt6, art6Duty]

/-! ## Art. 13: cross-border access to national online procedures -/

/-- Art. 13(2)(a) to (e): what cross-border users can do in a national online procedure. -/
structure CrossBorderAccess where
  /-- Art. 13(2)(a): instructions in a broadly understood official language (Art. 12). -/
  instructionsInBroadLanguage : Bool := true
  /-- Art. 13(2)(b): submit information whose structure differs from the national one. -/
  foreignStructuredInformation : Bool := true
  /-- Art. 13(2)(c): identify, authenticate, sign or seal under Regulation 910/2014. -/
  eidasIdentification : Bool := true
  /-- Art. 13(2)(d): provide evidence and receive the outcome electronically. -/
  electronicEvidenceAndOutcome : Bool := true
  /-- Art. 13(2)(e): pay fees online through widely available cross-border payment services. -/
  crossBorderPayment : Bool := true
  deriving DecidableEq, Repr

/-- Art. 13(1) and (2): where a national procedure is online for non-cross-border users, the
    cross-border user must have the access of Art. 13(2) (from 12 December 2023). -/
def compliesArt13 (d : Date) (onlineForDomestic : Bool) (a : CrossBorderAccess) : Bool :=
  !(applies 13 0 d && onlineForDomestic) ||
    (a.instructionsInBroadLanguage && a.foreignStructuredInformation && a.eidasIdentification &&
      a.electronicEvidenceAndOutcome && a.crossBorderPayment)

/-- Art. 13(3): digitalised copies of identity documents must be accepted from cross-border
    users where no electronic identification is required and they are accepted from domestic
    users. -/
def mustAcceptDigitalisedCopy (eidRequired acceptedFromDomestic : Bool) : Bool :=
  !eidRequired && acceptedFromDomestic

/-! ## Art. 14: the once-only technical system -/

/-- Art. 1(1)(b) and Art. 14(1): the procedures for which the technical system exchanges
    evidence. -/
inductive Scope where
  /-- An online procedure listed in Annex II. -/
  | annexII (p : Procedure)
  /-- A procedure under Directive 2005/36/EC (professional qualifications). -/
  | professionalQualifications
  /-- A procedure under Directive 2006/123/EC (services). -/
  | services
  /-- A procedure under Directive 2014/24/EU (public procurement). -/
  | publicProcurement
  /-- A procedure under Directive 2014/25/EU (utilities procurement). -/
  | utilitiesProcurement
  /-- Any other procedure. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 14(1): whether the procedure is within the technical system on a date. -/
def Scope.covered (d : Date) : Scope → Bool
  | .annexII p => (annexIIOn d).contains p
  | .other => false
  | _ => true

/-- Art. 14(4) and (7): the user's request to use the technical system. -/
structure UserRequest where
  /-- Art. 14(4): explicit. -/
  explicit : Bool := true
  /-- Art. 14(7): freely given. -/
  freelyGiven : Bool := true
  /-- Art. 14(7): specific. -/
  specific : Bool := true
  /-- Art. 14(7): informed. -/
  informed : Bool := true
  /-- Art. 14(7): unambiguous. -/
  unambiguous : Bool := true
  deriving DecidableEq, Repr

/-- Art. 14(7): the request that obliges the authority to use the system. -/
def UserRequest.qualifying (r : UserRequest) : Bool :=
  r.explicit && r.freelyGiven && r.specific && r.informed && r.unambiguous

/-- Art. 14(4): no request at all. -/
def noRequest : UserRequest := ⟨false, false, false, false, false⟩

/-- Art. 14: the facts of one exchange of evidence through the technical system. -/
structure Exchange where
  /-- When the exchange takes place. -/
  date : Date
  /-- Art. 14(1): the procedure for which the evidence is exchanged. -/
  scope : Scope
  /-- Art. 14(1): the Member State of the requesting competent authority. -/
  requestingState : MemberState
  /-- Art. 14(1) and (7): the Member State of the issuing competent authority. -/
  issuingState : MemberState
  /-- Art. 14(10): a Union-level procedure with a different mechanism for evidence, into which
      the technical system is not integrated. -/
  unionOwnMechanism : Bool := false
  /-- Art. 14(4) and (7): the user's request. -/
  request : UserRequest := {}
  /-- Art. 14(4): Union or national law provides otherwise (no request needed). -/
  lawProvidesOtherwise : Bool := false
  /-- Art. 14(5): Union or national law allows the exchange without preview. -/
  previewWaivedByLaw : Bool := false
  /-- Art. 14(3)(f): the user previewed the evidence. -/
  previewed : Bool := true
  /-- Art. 14(3)(f): the user chose to proceed after the preview. -/
  userProceeded : Bool := true
  /-- The fact: evidence was transmitted to the requesting authority. -/
  transmitted : Bool := true
  deriving DecidableEq, Repr

/-- Art. 14(1), (10) and Art. 39: whether paragraphs 1 to 8 govern the exchange. -/
def Exchange.governed (e : Exchange) : Bool :=
  applies 14 1 e.date && e.scope.covered e.date && !e.unionOwnMechanism &&
    e.requestingState != e.issuingState

/-- Art. 14(4): use of the system is permitted only at the explicit request of the user, unless
    Union or national law provides otherwise. -/
def Exchange.usePermitted (e : Exchange) : Bool :=
  e.request.explicit || e.lawProvidesOtherwise

/-- Art. 14(3)(f) and (5): the user previewed and chose to proceed, unless law allows the
    exchange without preview. -/
def Exchange.previewSatisfied (e : Exchange) : Bool :=
  e.previewWaivedByLaw || (e.previewed && e.userProceeded)

/-- Art. 14: the legal assessment of an exchange. -/
inductive Verdict where
  /-- Art. 14(1) to (8) do not apply (date, scope, Art. 14(10), or same Member State). -/
  | notGoverned
  /-- The exchange (or the absence of one) complies with Art. 14. -/
  | lawful
  /-- Evidence was transmitted in breach of Art. 14(3)(f), (4) or (5). -/
  | unlawful
  deriving DecidableEq, Repr

/-- Art. 14(3)(f), (4), (5) and (10): the verdict on an exchange. -/
def verdict (e : Exchange) : Verdict :=
  if !e.governed then .notGoverned
  else if !e.transmitted then .lawful
  else if e.usePermitted && e.previewSatisfied then .lawful
  else .unlawful

/-- Art. 14(7): the requesting authority must request the evidence through the system. -/
def Exchange.authorityMustRequest (e : Exchange) : Bool :=
  e.governed && e.request.qualifying

/-- Art. 14(4): no evidence is lawfully exchanged without the explicit request of the user,
    unless Union or national law provides otherwise. -/
theorem no_exchange_without_request (e : Exchange) (hv : verdict e = .lawful)
    (ht : e.transmitted = true) :
    e.request.explicit = true ∨ e.lawProvidesOtherwise = true := by
  unfold verdict at hv
  by_cases hg : e.governed = true
  · simp only [hg, ht, Bool.not_true, Bool.false_eq_true, ite_false] at hv
    by_cases hp : (e.usePermitted && e.previewSatisfied) = true
    · simp only [Bool.and_eq_true] at hp
      have := hp.1
      unfold Exchange.usePermitted at this
      simpa [Bool.or_eq_true] using this
    · simp [hp] at hv
  · simp [hg] at hv

/-- Art. 14(3)(f) and (5): no evidence is lawfully exchanged unless the user previewed it and
    chose to proceed, or law allows the exchange without preview. -/
theorem no_exchange_without_preview (e : Exchange) (hv : verdict e = .lawful)
    (ht : e.transmitted = true) :
    e.previewWaivedByLaw = true ∨ (e.previewed = true ∧ e.userProceeded = true) := by
  unfold verdict at hv
  by_cases hg : e.governed = true
  · simp only [hg, ht, Bool.not_true, Bool.false_eq_true, ite_false] at hv
    by_cases hp : (e.usePermitted && e.previewSatisfied) = true
    · simp only [Bool.and_eq_true] at hp
      have := hp.2
      unfold Exchange.previewSatisfied at this
      simpa [Bool.or_eq_true, Bool.and_eq_true] using this
    · simp [hp] at hv
  · simp [hg] at hv

/-- Art. 14(4): a governed transmission without request and without legal basis is unlawful. -/
theorem no_request_unlawful (e : Exchange) (hg : e.governed = true) (ht : e.transmitted = true)
    (hr : e.request.explicit = false) (hl : e.lawProvidesOtherwise = false) :
    verdict e = .unlawful := by
  simp [verdict, hg, ht, Exchange.usePermitted, hr, hl]

/-- Art. 14(3)(f): a governed transmission after the user declined at the preview is
    unlawful, unless law waives the preview. -/
theorem declined_preview_unlawful (e : Exchange) (hg : e.governed = true)
    (ht : e.transmitted = true) (hw : e.previewWaivedByLaw = false)
    (hd : e.userProceeded = false) : verdict e = .unlawful := by
  simp [verdict, hg, ht, Exchange.previewSatisfied, hw, hd]

/-- Art. 14(7) and (4): the duty to request through the system implies that its use is
    permitted. -/
theorem duty_implies_permitted (e : Exchange) (h : e.authorityMustRequest = true) :
    e.usePermitted = true := by
  unfold Exchange.authorityMustRequest UserRequest.qualifying at h
  simp only [Bool.and_eq_true] at h
  simp [Exchange.usePermitted, h.2.1.1.1.1]

/-- Art. 39 and Art. 14(10): before 12 December 2023 Art. 14(1) to (8) govern no exchange. -/
theorem not_governed_before (e : Exchange) (h : e.date < proceduresDate) :
    verdict e = .notGoverned := by
  have hg : e.governed = false := by
    unfold Exchange.governed applies
    have : ¬ (appliesFrom 14 1 ≤ e.date) := by
      rw [art14_procedures 1 (by decide) (by decide)]
      exact Nat.not_le_of_lt h
    simp [this]
  simp [verdict, hg]

/-- Art. 14(10): a Union procedure with its own mechanism is outside Art. 14(1) to (8). -/
theorem unionMechanism_not_governed (e : Exchange) (h : e.unionOwnMechanism = true) :
    verdict e = .notGoverned := by
  simp [verdict, Exchange.governed, h]

/-- Art. 14(2): the issuing authority must make evidence available to requesting authorities
    of other Member States only where it lawfully issues it, in its own Member State, in an
    electronic format allowing automated exchange, and the evidence is relevant. -/
def issuerMustMakeAvailable (d : Date) (lawfullyIssued automatedFormat relevant : Bool) :
    Bool :=
  applies 14 2 d && lawfullyIssued && automatedFormat && relevant

/-- Art. 14(2): no duty to make available evidence not issued in an automated-exchange
    format. -/
theorem no_issuer_duty_without_format (d : Date) (l r : Bool) :
    issuerMustMakeAvailable d l false r = false := by
  simp [issuerMustMakeAvailable]

/-- Art. 14(4), second sentence: the user may always submit evidence directly to the
    requesting authority, by means other than the technical system. -/
def directSubmissionAllowed (_e : Exchange) : Bool := true

/-- Art. 14(8): the evidence made available is limited to what was requested. -/
def madeAvailable (requested issued : List String) : List String :=
  issued.filter fun x => requested.contains x

/-- Art. 14(8): nothing beyond the request is made available. -/
theorem madeAvailable_requested {requested issued : List String} {x : String}
    (h : x ∈ madeAvailable requested issued) : x ∈ requested := by
  unfold madeAvailable at h
  rw [List.mem_filter] at h
  simpa using h.2

/-- Art. 14(8): the evidence may be used only for the procedure for which it was exchanged. -/
def useAllowed (exchangedFor usedFor : Scope) : Bool := exchangedFor == usedFor

/-- Art. 14(8), second sentence: evidence lawfully exchanged through the system is deemed
    authentic for the requesting authority. -/
def deemedAuthentic (e : Exchange) : Bool := e.transmitted && verdict e == .lawful

/-! ## Art. 15: verification through IMI -/

/-- Art. 15: authorities cooperate through IMI to verify the authenticity of evidence
    submitted electronically, where the technical system or other systems are unavailable or
    not applicable or the user did not request the technical system, and verification is
    necessary (from 12 December 2023). -/
def imiVerification (d : Date) (systemAvailable systemApplicable userRequestedSystem
    submittedElectronically necessary : Bool) : Bool :=
  applies 15 0 d && (!systemAvailable || !systemApplicable || !userRequestedSystem) &&
    submittedElectronically && necessary

/-- Art. 35(1) with point 12 of the Annex to Regulation 1024/2012: the IMI legal basis for
    Art. 15. -/
def art15ImiBasis : EuLaw.InternalMarket.IMI.Basis :=
  .annex .singleDigitalGateway "Art. 15"

/-- Art. 15: no IMI verification where the user requested the system and it was available and
    applicable. -/
theorem no_imi_when_system_used (d : Date) (s n : Bool) :
    imiVerification d true true true s n = false := by
  simp [imiVerification]

/-! ## Arts. 7, 9 to 12, 16, 17, 22, 25: quality, translation, feedback -/

/-- Art. 7(3): a private or semi-private assistance service may be linked where it is within
    the areas and complementary (a), free or affordable (b) and complies with Arts. 8, 11 and
    16 (c). -/
def privateLinkEligible (withinAreasComplementary affordable meetsArts8_11_16 : Bool) : Bool :=
  withinAreasComplementary && affordable && meetsArts8_11_16

/-- Art. 9(1)(a) to (i): the quality requirements for information on rights, obligations and
    rules (each a qualitative input). -/
structure InformationQuality where
  /-- (a) user-friendly. -/
  userFriendly : Bool := true
  /-- (b) accurate and sufficiently comprehensive. -/
  accurate : Bool := true
  /-- (c) references and links to legal acts, where relevant. -/
  references : Bool := true
  /-- (d) name of the responsible authority. -/
  responsibleAuthority : Bool := true
  /-- (e) contact details of assistance services. -/
  contactDetails : Bool := true
  /-- (f) date of last update or of publication. -/
  dated : Bool := true
  /-- (g) well-structured. -/
  wellStructured : Bool := true
  /-- (h) kept up to date. -/
  upToDate : Bool := true
  /-- (i) clear and plain language. -/
  plainLanguage : Bool := true
  deriving DecidableEq, Repr

/-- Art. 9(1): all nine requirements are met. Art. 5(1): also the condition for links to
    information outside Annex I. -/
def InformationQuality.compliant (q : InformationQuality) : Bool :=
  q.userFriendly && q.accurate && q.references && q.responsibleAuthority && q.contactDetails &&
    q.dated && q.wellStructured && q.upToDate && q.plainLanguage

/-- Art. 10(1)(a) to (i): the elements of the explanation of a procedure. -/
inductive ProcedureElement where
  /-- (a) steps, including any Art. 6(3) exception. -/
  | steps
  /-- (b) the competent authority and its contact details. -/
  | authority
  /-- (c) accepted means of authentication, identification and signature. -/
  | authentication
  /-- (d) type and format of evidence. -/
  | evidence
  /-- (e) means of redress or appeal. -/
  | redress
  /-- (f) fees and online payment methods. -/
  | fees
  /-- (g) deadlines or, if none, the indicative time. -/
  | deadlines
  /-- (h) rules on lack of reply (tacit approval, administrative silence). -/
  | silence
  /-- (i) additional languages. -/
  | languages
  deriving DecidableEq, Repr

/-- Art. 10(1): the nine elements. -/
def ProcedureElement.all : List ProcedureElement :=
  [.steps, .authority, .authentication, .evidence, .redress, .fees, .deadlines, .silence,
   .languages]

/-- Art. 10(1): the elements missing from an explanation, among those applicable. -/
def missingElements (applicable provided : List ProcedureElement) : List ProcedureElement :=
  applicable.filter fun x => !provided.contains x

/-- Art. 11(1)(a) to (e): the explanation of an assistance service covers its five
    elements (type, contacts, fees, deadlines, languages), given as the number covered. -/
def art11Compliant (elementsCovered : Nat) : Bool := elementsCovered ≥ 5

/-- Art. 16(a) to (c): quality of assistance and problem-solving services. -/
def art16Compliant (reasonableTime extensionAnnounced nonDiscriminatoryPayment : Bool) : Bool :=
  reasonableTime && extensionAnnounced && nonDiscriminatoryPayment

/-- Art. 12(3): the translation language is the official language most widely studied as a
    foreign language; by way of exception, the first language of the users of one other
    Member State of predominant interest. -/
def translationLanguageAllowed (requested mostStudied : Language)
    (predominantFirstLanguage : Option Language) : Bool :=
  requested == mostStudied || predominantFirstLanguage == some requested

/-- Art. 12(4): reasons are required for any other language than the most studied. -/
def translationReasonsRequired (requested mostStudied : Language) : Bool :=
  requested != mostStudied

/-- Art. 17(2): the Commission's measures in case of deterioration of quality. -/
inductive QualityMeasure where
  /-- (a) inform the national coordinator and ask for remedial action. -/
  | askRemedialAction
  /-- (b) recommended actions discussed in the coordination group. -/
  | coordinationGroup
  /-- (c) letter with recommendations to the Member State. -/
  | recommendationLetter
  /-- (d) temporary disconnection from the gateway. -/
  | temporaryDisconnection
  deriving DecidableEq, Repr

/-- Art. 8 and Art. 18(4)(d): the web accessibility principles for the Commission's pages and
    the common user interface. -/
def accessibilityPrinciples : List String :=
  ["perceivable", "operable", "understandable", "robust"]

/-- Art. 22(2): the logo may be used as a quality label only by pages in the repository for
    links (Art. 19). -/
def mayUseQualityLabel (inRepository : Bool) : Bool := inRepository

/-- Art. 25(1), (2) and (4): a competent authority must give access to the gateway feedback
    tool on its gateway pages unless it already has its own tool with similar
    functionalities. -/
def feedbackToolRequired (partOfGateway ownSimilarTool : Bool) : Bool :=
  partOfGateway && !ownSimilarTool

/-- Art. 25(4): an authority relying on its own tool must share the feedback it receives. -/
def mustShareOwnFeedback (ownSimilarTool : Bool) : Bool := ownSimilarTool

/-- Art. 25(4): every gateway page either offers the gateway tool or shares feedback from its
    own tool. -/
theorem feedback_always_collected (own : Bool) :
    feedbackToolRequired true own = true ∨ mustShareOwnFeedback own = true := by
  cases own <;> simp [feedbackToolRequired, mustShareOwnFeedback]

/-! ## Annex III: assistance and problem-solving services -/

/-- Annex III: the assistance and problem-solving services. -/
inductive AssistanceService where
  /-- (1) Points of single contact (Directive 2006/123/EC). -/
  | pointsOfSingleContact
  /-- (2) Product Contact Points (Regulation 764/2008). -/
  | productContactPoints
  /-- (3) Product Contact Points for Construction (Regulation 305/2011). -/
  | constructionContactPoints
  /-- (4) National assistance centres for professional qualifications (Directive 2005/36). -/
  | qualificationCentres
  /-- (5) National contact points for cross-border healthcare (Directive 2011/24). -/
  | healthcareContactPoints
  /-- (6) EURES (Regulation 2016/589). -/
  | eures
  /-- (7) The list of ADR entities under Art. 20(4) of Directive 2013/11 (2024/3228). -/
  | adrEntitiesList
  /-- (8) Net-zero single points of contact (Regulation 2024/1735). -/
  | netZeroContactPoints
  /-- (9) Critical raw materials single point of contact (Regulation 2024/1252, Art. 9). -/
  | criticalRawMaterialsContactPoint
  deriving DecidableEq, Repr

/-- Annex III: the point number of each service. -/
def AssistanceService.point : AssistanceService → Nat
  | .pointsOfSingleContact => 1 | .productContactPoints => 2
  | .constructionContactPoints => 3 | .qualificationCentres => 4
  | .healthcareContactPoints => 5 | .eures => 6 | .adrEntitiesList => 7
  | .netZeroContactPoints => 8 | .criticalRawMaterialsContactPoint => 9

/-- Annex III: the act that inserted (point 7: replaced) the point. -/
def AssistanceService.insertedBy : AssistanceService → Amendment
  | .adrEntitiesList => .odrRepeal
  | .netZeroContactPoints => .netZeroIndustry
  | .criticalRawMaterialsContactPoint => .criticalRawMaterials
  | _ => .original

/-! ### Art. 37 of 32018R1724: committee procedure -/

/-- Art. 37(1) of 32018R1724: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art37Committee : String := "a committee"

/-- Art. 37(2) of 32018R1724: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art37ExaminationProcedure : Bool := true

/-- Art. 37(2) of 32018R1724: no provision that a missing opinion bars adoption. -/
def art37NoOpinionBars : Bool := false

end EuLaw.Digital.SingleDigitalGateway
