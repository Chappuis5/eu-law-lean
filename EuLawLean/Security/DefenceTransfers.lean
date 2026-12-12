import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2009/43/EC: intra-EU transfers of defence-related products

Source: Directive 2009/43/EC of the European Parliament and of the Council of 6 May 2009
simplifying terms and conditions of transfers of defence-related products within the Community,
OJ L 146, 10.6.2009, p. 1, ELI <http://data.europa.eu/eli/dir/2009/43/oj>. Text retrieved from
CELLAR on 11 December 2026: consolidated version 02009L0043-20260605, which includes the
Annex updates M1 to M15 (the last one Commission Delegated Directive (EU) 2026/325, OJ L,
18.2.2026) and Regulation (EU) 2019/1243 (M10: Arts. 13a and 13b inserted, Art. 14 deleted).

Two later amending acts, not yet in the consolidated text, were read on CELLAR in this run:

* Commission Delegated Directive (EU) 2026/2325 of 10 July 2026 (OJ L, 19.10.2026) replaces the
  Annex with the Common Military List of 23 February 2026; national measures by 31 January 2027,
  applicable from 5 February 2027 (its Art. 2). The Annex still has the 22 categories ML1 to ML22.
* Directive (EU) 2026/2383 of 21 October 2026 (OJ L, 3.11.2026, ELI
  <http://data.europa.eu/eli/dir/2026/2383/oj>) amends Arts. 3, 4(2) to (4), 5, 8, 9 and 17 and
  inserts Arts. 5a and 5b (its Art. 1). In force on the twentieth day after publication (its
  Art. 4), i.e. 23 November 2026; Member States adopt the measures by 24 November 2027 and apply
  them by 24 February 2028 (its Art. 3(1)). Both versions are modelled (`Version`).

Pending proposals were not checked against their text; none is modelled. No judgment of the
Court of Justice is linked to the Directive by CELLAR; none is cited.

## Checked figures and rules

* Art. 2 and Art. 3(1): scope is the products listed in the Annex (categories ML1 to ML22).
* Art. 3(2), (7): a transfer goes from a supplier to a recipient in another Member State; passage
  through other Member States. Art. 3(8), (9) as amended: crisis, structured intra-EU industrial
  partnership (two or more entities in different Member States).
* Art. 4(1): prior authorisation by the Member State of origin only; no further authorisation for
  passage through or entrance into the State of the recipient.
* Art. 4(2): optional exemptions, five grounds (a) to (e) in the original text, twelve after
  Directive 2026/2383 (adds (aa), (ba), (ca), (cb), (cc), (cd), (da)). Art. 4(3): delegated acts
  may add cases, three in the original text, four after 2026/2383 (adds intra-EU cooperation).
* Art. 4(4) as amended: no pre-conditions unconnected to the supplier's transfer and export
  control capacity. Art. 4(8): no export limitations on non-sensitive components covered by a
  declaration of use. Art. 4(9): withdrawal, suspension or limitation on three grounds.
* Art. 5(2): general transfer licences must be published at least for (a) armed forces and
  defence contracting authorities, (b) certified recipients, (c) demonstration, evaluation or
  exhibition, (d) maintenance and repair where the recipient is the originating supplier; after
  2026/2383 also (ba) certified supplier and certified recipient, (e) Art. 5a, (f) Art. 5b, and
  the (ba) licence covers at least the products of the (b) licence. Art. 5(2a): national law must
  allow other general licences. Art. 5(3): intergovernmental programmes. Art. 5(4) registration.
* Art. 5a(3) (inserted by 2026/2383): no additional end-use commitment where the funding
  agreement contains a non-sharing commitment. Art. 5b(2): non-tangible transfers included.
* Art. 6(2): a global transfer licence is granted for three years, renewable.
* Art. 7: individual licence in four cases (single transfer requested, essential security interests
  or public policy, international obligations, serious doubts on the supplier).
* Art. 8(3): six items in the records. Art. 8(4): records kept for the national period and in any
  event at least three years from the end of the calendar year of the transfer.
* Art. 9(2): six reliability criteria ((f)(vii) transaction screening added by 2026/2383).
  Art. 9(3): certificate validity at most five years. Art. 9(5): monitoring at least every three
  years. Art. 9(6): mutual recognition. Art. 9(1) as amended: certification of suppliers too.
* Art. 10: declaration of compliance with export limitations when applying for an export licence.
* Art. 11(1): proof of the export licence at customs. Art. 11(2): suspension of export for at most
  30 working days on two grounds. Art. 11(3): designated customs offices.
* Art. 13a(2): delegation for five years from 26 July 2019, tacitly extended, report nine months
  and opposition three months before the end of each period. Art. 13a(6): objection period three
  months, extended by two. Art. 13b: urgency procedure.
* Art. 15: safeguard measures, verification request first, then provisional suspension.
* Art. 16: penalties, in particular for false or incomplete information under Art. 8(1) or Art. 10.
* Art. 17: reports by 30 June 2012 and 30 June 2016; after 2026/2383, review by 1 January 2031.
* Art. 18: transposition by 30 June 2011, application from 30 June 2012.
* Art. 19: entry into force on the twentieth day after publication (10 June 2009), 30 June 2009.

## Assumptions

* Whether a product is listed in the Annex, and the qualitative facts (governmental body,
  certification, crisis, sensitivity of components) are inputs. The ML categories are modelled,
  not the technical entries of the Common Military List.
* Art. 4(2) "may exempt": an exemption applies only if the ground exists in the version in force
  and the Member State of origin has opted for it (`NationalLaw.exempted`).
* Version in force: national measures transposing 2026/2383 are applied from a date that is an
  input; "apply those measures by 24 February 2028" is read as a latest start date.
* Arts. 6 and 7 are read as complementary: a request is answered with an individual licence in the
  four Art. 7 cases and with a global licence otherwise.
* Art. 6(2): the period is exactly three years from grant, counted in calendar months
  (`Date.addMonths 36`); the text does not fix the renewal period, which is read as another three
  years.
* Art. 8(4): the national retention period is an input counted in years from the end of the
  calendar year of the transfer; the record must be kept until 31 December of the year of the
  transfer plus the longer of that period and three years.
* Art. 11(2): the 30 working days are counted from the day of suspension with Regulation 1182/71
  through `AccessToDocuments.addWorkingDays`, the holidays of the Member State being a parameter.
* Art. 4(2)(a) and Art. 5(2)(a) use different terms; whether a defence contracting authority is
  also a "governmental body" is a separate input.
* Art. 4(9) is read as exhaustive: withdrawal, suspension or limitation on the three listed grounds
  only.
* Where the original text is silent (pre-conditions on the use of licences, Art. 4(4); additional
  end-use commitments for Union programme projects, Art. 5a(3)), the model places no restriction
  under the original version.
* Art. 9(2): Directive 2026/2383 rewrote points (a) and (b) (experience in transfers and export
  activities; the system integration capacity dropped) and added (f)(vii). One `Criteria` value
  records the assessment under the version concerned; the only structural difference modelled is
  the extra item (f)(vii).
* Art. 9(7): the measures "may include" revocation; `afterReview` models the case in which the
  authority chooses revocation.
* Art. 13a(6): entry into force of a delegated act is a condition (no objection within the
  period, or early clearance by both institutions), not a fixed date; the model gives the earliest
  date on which the condition can be met.
-/

namespace EuLaw.Security.DefenceTransfers

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays)
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Versions (Directive 2026/2383) -/

/-- Version of Arts. 3, 4, 5, 8, 9 and 17: the text of the consolidated version
    02009L0043-20260605, or the text as amended by Directive (EU) 2026/2383, Art. 1. -/
inductive Version where
  | original
  | amended2026
  deriving DecidableEq, Repr

/-- Directive 2026/2383, Art. 4: its publication in the OJ (3 November 2026) starts the entry-into-force period. -/
def amendingPublished : Date := ⟨2026, 11, 3⟩

/-- Directive 2026/2383, Art. 4: entry into force on the twentieth day after publication. -/
def amendingInForce : Date := entryIntoForce amendingPublished none

/-- Directive 2026/2383, Art. 3(1), first subparagraph: transposition deadline. -/
def amendingTransposition : Date := ⟨2027, 11, 24⟩

/-- Directive 2026/2383, Art. 3(1), second subparagraph: measures applied by 24 February 2028. -/
def amendingApplication : Date := ⟨2028, 2, 24⟩

/-- Version applicable in a Member State on day `d`, given the date `applied` from which it applies
    its measures transposing Directive 2026/2383 (Art. 3(1) of that Directive). -/
def versionAt (applied d : Date) : Version :=
  if applied ≤ d then .amended2026 else .original

/-- Directive 2026/2383, Art. 3(1): a Member State that applies its measures by the deadline
    applies the amended Arts. 4, 5 and 9 from 24 February 2028 at the latest. -/
theorem amended_from_deadline {applied d : Date} (hc : applied ≤ amendingApplication)
    (hd : amendingApplication ≤ d) : versionAt applied d = .amended2026 := by
  have h : applied ≤ d := Nat.le_trans hc hd
  simp only [versionAt, h, ite_true]

/-- Directive 2026/2383, Art. 4: it entered into force on 23 November 2026. -/
theorem amendingInForce_eq : amendingInForce = ⟨2026, 11, 23⟩ := by decide

/-! ## Scope and definitions (Arts. 2 and 3, Annex) -/

/-- Annex (Common Military List of the EU), categories ML1 to ML22; Art. 3(1) defines a
    defence-related product as any product listed in the Annex. -/
inductive MLCategory where
  | ml1 | ml2 | ml3 | ml4 | ml5 | ml6 | ml7 | ml8 | ml9 | ml10 | ml11
  | ml12 | ml13 | ml14 | ml15 | ml16 | ml17 | ml18 | ml19 | ml20 | ml21 | ml22
  deriving DecidableEq, Repr

/-- Annex: the 22 categories, in order. -/
def allCategories : List MLCategory :=
  [.ml1, .ml2, .ml3, .ml4, .ml5, .ml6, .ml7, .ml8, .ml9, .ml10, .ml11,
   .ml12, .ml13, .ml14, .ml15, .ml16, .ml17, .ml18, .ml19, .ml20, .ml21, .ml22]

/-- Annex: every category is listed, and there are 22. -/
theorem allCategories_complete (c : MLCategory) : c ∈ allCategories ∧ allCategories.length = 22 := by
  cases c <;> decide

/-- Art. 3(2) and (7): role of a Member State in a movement of defence-related products. -/
inductive StateRole where
  /-- The Member State from whose territory the supplier transfers. -/
  | origin
  /-- A Member State passed through (Art. 3(7)). -/
  | passage
  /-- The Member State where the recipient is located. -/
  | destination
  deriving DecidableEq, Repr

/-- Art. 3(2): a transfer is a movement from a supplier to a recipient in another Member State
    (Member States as numeric codes). -/
def isTransfer (supplierState recipientState : Nat) : Bool := supplierState != recipientState

/-- Art. 3(9), inserted by Directive 2026/2383: a structured intra-EU industrial partnership is a
    stable and lasting arrangement between two or more entities established in different Member
    States, forming part of a common corporate group, consortium, joint venture or similar entity,
    and engaged in joint design, development, production, assembly, supply, marketing or life
    cycle support of a defence-related product. -/
def isStructuredPartnership (entityStates : List Nat) (stable commonStructure jointActivity : Bool) :
    Bool :=
  stable && commonStructure && jointActivity &&
    entityStates.any (fun s => entityStates.any (fun t => s != t))

/-- Art. 3(9): entities established in a single Member State never form a partnership. -/
theorem partnership_needs_two_states (s : Nat) (n : Nat) (a b c : Bool) :
    isStructuredPartnership (List.replicate n s) a b c = false := by
  simp [isStructuredPartnership]

/-! ## Prior authorisation and exemptions (Art. 4) -/

/-- Art. 4(2): grounds on which Member States may exempt a transfer from prior authorisation.
    Points marked "2026" were inserted by Directive 2026/2383, Art. 1(2). -/
inductive ExemptionGround where
  /-- (a) the supplier or the recipient is a governmental body or part of the armed forces. -/
  | governmentOrArmedForces
  /-- (aa) 2026: the recipient is a Union institution or body, or the European Defence Agency. -/
  | unionBodyOrEDA
  /-- (b) supplies made by the Union, NATO, IAEA or other intergovernmental organisations. -/
  | intergovernmentalOrganisation
  /-- (ba) 2026: the recipient and the supplier are certified under Art. 9. -/
  | certifiedSupplierAndRecipient
  /-- (c) cooperative armament programme between Member States (PESCO, SEAPs, EDPCIs). -/
  | cooperativeProgramme
  /-- (ca) 2026: project funded under a Union defence industrial programme. -/
  | unionProgrammeProject
  /-- (cb) 2026: structured intra-EU industrial partnership. -/
  | industrialPartnership
  /-- (cc) 2026: urgency resulting from a crisis. -/
  | crisisUrgency
  /-- (cd) 2026: aid and assistance under Art. 42(7) TEU. -/
  | mutualAssistance
  /-- (d) humanitarian aid in the case of disaster, or donation in an emergency. -/
  | humanitarian
  /-- (da) 2026: military and defence assistance under Art. 28 TEU, Council unanimity. -/
  | unionMilitaryAssistance
  /-- (e) necessary for or after repair, maintenance, exhibition or demonstration. -/
  | repairMaintenanceExhibitionDemonstration
  deriving DecidableEq, Repr

/-- Art. 4(2): whether a ground exists in the given version. -/
def groundAvailable : Version → ExemptionGround → Bool
  | .amended2026, _ => true
  | .original, .governmentOrArmedForces => true
  | .original, .intergovernmentalOrganisation => true
  | .original, .cooperativeProgramme => true
  | .original, .humanitarian => true
  | .original, .repairMaintenanceExhibitionDemonstration => true
  | .original, _ => false

/-- Art. 4(2): Directive 2026/2383 only adds grounds. -/
theorem groundAvailable_mono (g : ExemptionGround) (h : groundAvailable .original g = true) :
    groundAvailable .amended2026 g = true := by
  cases g <;> simp_all [groundAvailable]

/-- Art. 4(2): the amendment is strict (point (aa) is new). -/
theorem groundAvailable_strict :
    groundAvailable .original .unionBodyOrEDA = false ∧
      groundAvailable .amended2026 .unionBodyOrEDA = true := by decide

/-- Art. 4(3): cases the Commission may add to Art. 4(2) by delegated act. -/
inductive DelegatedCase where
  /-- (a) conditions not affecting public policy or public security. -/
  | noPublicPolicyEffect
  /-- (b) authorisation incompatible with later international commitments. -/
  | internationalCommitments
  /-- (c) intergovernmental cooperation under Art. 1(4). -/
  | intergovernmentalCooperation
  /-- (d) 2026: intra-EU cooperation. -/
  | intraEUCooperation
  deriving DecidableEq, Repr

/-- Art. 4(3): cases open to a delegated act in each version. -/
def delegatedCases : Version → List DelegatedCase
  | .original => [.noPublicPolicyEffect, .internationalCommitments, .intergovernmentalCooperation]
  | .amended2026 =>
    [.noPublicPolicyEffect, .internationalCommitments, .intergovernmentalCooperation,
     .intraEUCooperation]

/-- Art. 4(2): grounds the Member State of origin has chosen to apply ("may exempt"). -/
structure NationalLaw where
  /-- Grounds of Art. 4(2) transposed as exemptions. -/
  exempted : List ExemptionGround
  /-- Art. 5(2a): national general licences beyond Art. 5(2) published for the transfer. -/
  otherGeneralLicence : Bool := false

/-- Purpose of a transfer, relevant to Art. 4(2)(e) and Art. 5(2)(c), (d). -/
inductive Purpose where
  | demonstration | evaluation | exhibition | maintenanceRepair | other
  deriving DecidableEq, Repr

/-- Arts. 3 to 5: facts of a proposed transfer. -/
structure TransferFacts where
  /-- Art. 2, Art. 3(1): the product is listed in the Annex. -/
  listed : Bool := true
  /-- Art. 3(2): Member State of the supplier. -/
  supplierState : Nat
  /-- Art. 3(2): Member State of the recipient. -/
  recipientState : Nat
  /-- Art. 4(2)(a): the supplier is a governmental body or part of the armed forces. -/
  supplierGovernmental : Bool := false
  /-- Art. 4(2)(a): the recipient is a governmental body. -/
  recipientGovernmental : Bool := false
  /-- Arts. 4(2)(a) and 5(2)(a): the recipient is part of the armed forces of a Member State. -/
  recipientArmedForces : Bool := false
  /-- Art. 5(2)(a): a defence contracting authority purchasing for the exclusive use of the armed
      forces of a Member State. -/
  recipientDefenceBuyer : Bool := false
  /-- Art. 4(2)(aa): the recipient is a Union institution or body, or the EDA. -/
  recipientUnionBody : Bool := false
  /-- Art. 4(2)(b): supply by the Union, NATO, IAEA or another intergovernmental organisation. -/
  byOrganisation : Bool := false
  /-- Art. 9: the supplier holds a certificate. -/
  supplierCertified : Bool := false
  /-- Art. 9: the recipient holds a certificate. -/
  recipientCertified : Bool := false
  /-- Art. 4(2)(c): necessary for a cooperative armament programme. -/
  cooperativeProgramme : Bool := false
  /-- Art. 4(2)(ca), Art. 5a: necessary for a project funded under a Union programme. -/
  unionProgrammeProject : Bool := false
  /-- Art. 4(2)(cb), Art. 5b: within a structured intra-EU industrial partnership. -/
  industrialPartnership : Bool := false
  /-- Art. 4(2)(cc): urgency resulting from a crisis. -/
  crisisUrgency : Bool := false
  /-- Art. 4(2)(cd): aid and assistance under Art. 42(7) TEU. -/
  mutualAssistance : Bool := false
  /-- Art. 4(2)(d): humanitarian aid or emergency donation. -/
  humanitarian : Bool := false
  /-- Art. 4(2)(da): Union military assistance under Art. 28 TEU. -/
  unionMilitaryAssistance : Bool := false
  /-- Arts. 4(2)(e), 5(2)(c), (d): purpose. -/
  purpose : Purpose := .other
  /-- Art. 5(2)(d): the recipient is the originating supplier of the products. -/
  recipientIsOriginator : Bool := false
  deriving Repr

/-- Art. 4(2): grounds factually met by a transfer. -/
def groundsMet (f : TransferFacts) : List ExemptionGround :=
  let c (b : Bool) (g : ExemptionGround) : List ExemptionGround := if b then [g] else []
  c (f.supplierGovernmental || f.recipientGovernmental || f.recipientArmedForces)
      .governmentOrArmedForces ++
  c f.recipientUnionBody .unionBodyOrEDA ++
  c f.byOrganisation .intergovernmentalOrganisation ++
  c (f.supplierCertified && f.recipientCertified) .certifiedSupplierAndRecipient ++
  c f.cooperativeProgramme .cooperativeProgramme ++
  c f.unionProgrammeProject .unionProgrammeProject ++
  c f.industrialPartnership .industrialPartnership ++
  c f.crisisUrgency .crisisUrgency ++
  c f.mutualAssistance .mutualAssistance ++
  c f.humanitarian .humanitarian ++
  c f.unionMilitaryAssistance .unionMilitaryAssistance ++
  c (f.purpose == .maintenanceRepair || f.purpose == .exhibition || f.purpose == .demonstration)
      .repairMaintenanceExhibitionDemonstration

/-- Art. 4(2): the transfer is exempt if one ground met exists in the version and was chosen by
    the Member State of origin. -/
def exempt (v : Version) (law : NationalLaw) (f : TransferFacts) : Bool :=
  (groundsMet f).any (fun g => groundAvailable v g && law.exempted.contains g)

/-- Art. 4(1): a transfer of a listed product to another Member State needs prior authorisation
    unless exempt under Art. 4(2). -/
def requiresPriorAuthorisation (v : Version) (law : NationalLaw) (f : TransferFacts) : Bool :=
  f.listed && isTransfer f.supplierState f.recipientState && !exempt v law f

/-- Art. 4(2): an exemption under the original text remains one after Directive 2026/2383. -/
theorem exempt_mono (law : NationalLaw) (f : TransferFacts) (h : exempt .original law f = true) :
    exempt .amended2026 law f = true := by
  unfold exempt at *
  rw [List.any_eq_true] at *
  obtain ⟨g, hg, hb⟩ := h
  refine ⟨g, hg, ?_⟩
  rw [Bool.and_eq_true] at *
  exact ⟨groundAvailable_mono g hb.1, hb.2⟩

/-- Art. 4(2) "may exempt": without a national choice there is no exemption. -/
theorem no_exemption_without_choice (v : Version) (f : TransferFacts) :
    exempt v { exempted := [] } f = false := by
  simp [exempt]

/-- Art. 2: products outside the Annex never need a transfer licence under this Directive. -/
theorem unlisted_free (v : Version) (law : NationalLaw) (f : TransferFacts) (h : f.listed = false) :
    requiresPriorAuthorisation v law f = false := by
  simp [requiresPriorAuthorisation, h]

/-- Art. 4(1), second sentence: only the Member State of origin requires authorisation; none
    is required for passage through or entrance into the State of the recipient (public security
    measures such as transport safety are not authorisations). -/
def authorisationRequiredBy : StateRole → Bool
  | .origin => true
  | .passage => false
  | .destination => false

/-- Art. 4(1): one authorisation is enough for the whole route. -/
theorem single_authorisation (r : StateRole) (h : r ≠ .origin) : authorisationRequiredBy r = false := by
  cases r <;> simp_all [authorisationRequiredBy]

/-- Art. 4(4), second sentence, inserted by Directive 2026/2383: a pre-condition on the use of
    licences is allowed only if connected to the supplier's capacity to perform its transfer and
    export control obligations (the original text is silent: no restriction). -/
def preconditionAllowed : Version → (connectedToCapacity : Bool) → Bool
  | .original, _ => true
  | .amended2026, c => c

/-- Art. 4(8): Member States may impose export limitations on components only if the transfer is
    sensitive (Art. 4(7)) or the recipient gave no declaration of use (integration into its own
    products, no later transfer or export as such except for maintenance or repair). -/
def mayLimitComponentExport (sensitive declarationOfUse : Bool) : Bool :=
  sensitive || !declarationOfUse

/-- Art. 4(8): a declaration of use protects non-sensitive components from export limitations. -/
theorem declaration_bars_limits : mayLimitComponentExport false true = false := rfl

/-- Art. 4(9): grounds for withdrawing, suspending or limiting a licence. -/
inductive WithdrawalGround where
  | essentialSecurity | publicPolicyOrSecurity | nonCompliance | other
  deriving DecidableEq, Repr

/-- Art. 4(9): a Member State may withdraw, suspend or limit its licences at any time on the
    three grounds listed, and on no other. -/
def mayWithdraw (g : WithdrawalGround) : Bool := g != .other

/-! ## General transfer licences (Arts. 5, 5a, 5b) -/

/-- Art. 5(2): cases in which a general transfer licence must at least be published. -/
inductive GeneralCase where
  /-- (a) armed forces, or a defence contracting authority purchasing for them. -/
  | armedForces
  /-- (b) recipient certified under Art. 9. -/
  | certifiedRecipient
  /-- (ba) 2026: certified supplier and certified recipient. -/
  | certifiedSupplierAndRecipient
  /-- (c) demonstration, evaluation or exhibition. -/
  | demonstrationEvaluationExhibition
  /-- (d) maintenance and repair, the recipient being the originating supplier. -/
  | repairToOriginator
  /-- (e) 2026: Art. 5a, projects under a Union defence industrial programme. -/
  | unionProgrammeProject
  /-- (f) 2026: Art. 5b, structured intra-EU industrial partnership. -/
  | industrialPartnership
  deriving DecidableEq, Repr

/-- Art. 5(2): cases in each version. -/
def generalCases : Version → List GeneralCase
  | .original =>
    [.armedForces, .certifiedRecipient, .demonstrationEvaluationExhibition, .repairToOriginator]
  | .amended2026 =>
    [.armedForces, .certifiedRecipient, .certifiedSupplierAndRecipient,
     .demonstrationEvaluationExhibition, .repairToOriginator, .unionProgrammeProject,
     .industrialPartnership]

/-- Art. 5(2): whether the facts fall in a case. -/
def caseMet (f : TransferFacts) : GeneralCase → Bool
  | .armedForces => f.recipientArmedForces || f.recipientDefenceBuyer
  | .certifiedRecipient => f.recipientCertified
  | .certifiedSupplierAndRecipient => f.supplierCertified && f.recipientCertified
  | .demonstrationEvaluationExhibition =>
    f.purpose == .demonstration || f.purpose == .evaluation || f.purpose == .exhibition
  | .repairToOriginator => f.purpose == .maintenanceRepair && f.recipientIsOriginator
  | .unionProgrammeProject => f.unionProgrammeProject
  | .industrialPartnership => f.industrialPartnership

/-- Art. 5(2): mandatory general licences covering the transfer. -/
def mandatoryGeneral (v : Version) (f : TransferFacts) : List GeneralCase :=
  (generalCases v).filter (caseMet f)

/-- Arts. 4(4) and 5: a general transfer licence is available, either mandatory under Art. 5(2)
    or national (Art. 5(2a)). -/
def generalAvailable (v : Version) (law : NationalLaw) (f : TransferFacts) : Bool :=
  !(mandatoryGeneral v f).isEmpty || law.otherGeneralLicence

/-- Art. 5(2): the mandatory cases only grow with Directive 2026/2383. -/
theorem generalCases_mono (c : GeneralCase) (h : c ∈ generalCases .original) :
    c ∈ generalCases .amended2026 := by
  cases c <;> simp_all [generalCases]

/-- Arts. 4(2)(e) and 5(2)(d), counterexample: a repair transfer to a third-party workshop meets
    exemption ground (e) but falls under no mandatory general licence (only the originating
    supplier qualifies). -/
theorem repair_ground_without_general_licence :
    (groundsMet { supplierState := 2, recipientState := 3, purpose := .maintenanceRepair }).contains
        .repairMaintenanceExhibitionDemonstration = true ∧
      mandatoryGeneral .original
        { supplierState := 2, recipientState := 3, purpose := .maintenanceRepair } = [] := by
  decide

/-- Arts. 4(2)(e) and 5(2)(c), counterexample: evaluation is covered by a mandatory general
    licence but is not an exemption ground (Art. 4(2)(e) names demonstration and exhibition). -/
theorem evaluation_general_without_ground :
    (groundsMet { supplierState := 4, recipientState := 1, purpose := .evaluation }) = [] ∧
      mandatoryGeneral .original { supplierState := 4, recipientState := 1, purpose := .evaluation } =
        [.demonstrationEvaluationExhibition] := by
  decide

/-- Art. 5(2a), inserted by Directive 2026/2383: national law must allow other general licences. -/
def mustAllowOtherGeneralLicences : Version → Bool
  | .original => false
  | .amended2026 => true

/-- Art. 5(2), last subparagraph (2026): the (ba) licence covers at least the products of the (b)
    licence. -/
def baCoversB (bProducts baProducts : List MLCategory) : Bool :=
  bProducts.all (fun c => baProducts.contains c)

/-- Art. 5(3): a general licence for an intergovernmental programme may cover only transfers to
    participating Member States necessary for the programme. -/
def programmeLicencePermitted (recipientStateParticipates necessary : Bool) : Bool :=
  recipientStateParticipates && necessary

/-- Art. 5a(3), inserted by Directive 2026/2383: a Member State may require additional end-use
    commitments or export limitations only where the funding agreement or contract lacks a
    commitment against sharing without authorisation (no such bar in the original text). -/
def mayRequireAdditionalCommitment : Version → (nonSharingCommitment : Bool) → Bool
  | .original, _ => true
  | .amended2026, c => !c

/-- Art. 5b(2), inserted by Directive 2026/2383: partnership licences also cover non-tangible
    transfers of software and technology. Under the original text no Art. 5b licence exists, hence
    `false`; this says nothing about intangible transfers under other licences (ML21, ML22). -/
def partnershipCoversIntangible : Version → Bool
  | .original => false
  | .amended2026 => true

/-! ## Global and individual licences (Arts. 6 and 7) -/

/-- Art. 7: the facts relevant to the choice between a global and an individual licence. -/
structure LicenceRequest where
  /-- Art. 7(a): the request is limited to one transfer. -/
  singleTransfer : Bool
  /-- Art. 7(b): necessary for essential security interests or on grounds of public policy. -/
  essentialSecurity : Bool := false
  /-- Art. 7(c): necessary for international obligations and commitments. -/
  internationalObligations : Bool := false
  /-- Art. 7(d): serious reason to believe the supplier cannot comply with global terms. -/
  supplierDoubtful : Bool := false
  deriving Repr

/-- Arts. 6 and 7: kinds of transfer licence on request. -/
inductive RequestedLicence where
  | global | individual
  deriving DecidableEq, Repr

/-- Art. 7: the four cases calling for an individual licence. -/
def individualCase (r : LicenceRequest) : Bool :=
  r.singleTransfer || r.essentialSecurity || r.internationalObligations || r.supplierDoubtful

/-- Arts. 6(1) and 7: the licence granted on request (see Assumptions). -/
def licenceGranted (r : LicenceRequest) : RequestedLicence :=
  if individualCase r then .individual else .global

/-- Art. 7(d): a doubtful supplier never gets a global licence. -/
theorem doubtful_individual (r : LicenceRequest) (h : r.supplierDoubtful = true) :
    licenceGranted r = .individual := by
  simp [licenceGranted, individualCase, h]

/-- Arts. 6 and 7: a global licence is granted exactly outside the four Art. 7 cases. -/
theorem global_iff (r : LicenceRequest) : licenceGranted r = .global ↔ individualCase r = false := by
  unfold licenceGranted
  by_cases h : individualCase r = true <;> simp [h]

/-- Art. 6(2), second subparagraph: a global licence is granted for three years (36 months). -/
def globalPeriodMonths : Nat := 36

/-- Art. 6(2): expiry of a global licence granted on `granted`. -/
def globalExpiry (granted : Date) : Date := granted.addMonths globalPeriodMonths

/-- Art. 6(2): expiry after renewal (read as another three years, see Assumptions). -/
def globalRenewedExpiry (expiry : Date) : Date := expiry.addMonths globalPeriodMonths

/-- Art. 6(2): the licence does not expire before it is granted. -/
theorem granted_le_globalExpiry {d : Date} (hd : d.Valid) : d ≤ globalExpiry d :=
  Date.toDays_le_addMonths hd _

/-- Art. 6(2): renewal extends the licence. -/
theorem renewal_extends {d : Date} (hd : d.Valid) :
    globalExpiry d ≤ globalRenewedExpiry (globalExpiry d) :=
  Date.toDays_le_addMonths (Date.addMonths_valid hd _) _

/-! ## Information and records (Art. 8) -/

/-- Art. 8(3): the commercial documents kept by the supplier. -/
structure TransferRecord where
  /-- (a) description of the product and its Annex reference. -/
  description : Bool
  /-- (b) quantity and value. -/
  quantityAndValue : Bool
  /-- (c) dates of transfer. -/
  dates : Bool
  /-- (d) name and address of supplier and recipient. -/
  parties : Bool
  /-- (e) end-use and end-user, where known. -/
  endUseKnown : Bool
  /-- (e) the end-use and end-user are recorded. -/
  endUseRecorded : Bool
  /-- (f) proof that export limitation information was transmitted to the recipient. -/
  limitationProof : Bool
  deriving Repr

/-- Art. 8(3): the records are complete (end-use only where known). -/
def recordComplete (r : TransferRecord) : Bool :=
  r.description && r.quantityAndValue && r.dates && r.parties &&
    (!r.endUseKnown || r.endUseRecorded) && r.limitationProof

/-- Art. 8(4): minimum retention, three years from the end of the calendar year of the transfer. -/
def minRetentionYears : Nat := 3

/-- Art. 8(4): last day of retention: 31 December of the year of the transfer plus the longer of
    the national period (in years) and three years. -/
def retentionEnd (transfer : Date) (nationalYears : Nat) : Date :=
  ⟨transfer.year + max minRetentionYears nationalYears, 12, 31⟩

/-- Art. 8(4): at least three full calendar years after the year of the transfer. -/
theorem retention_at_least_three (d : Date) (n : Nat) :
    d.year + 3 ≤ (retentionEnd d n).year := by
  simp only [retentionEnd, minRetentionYears]
  omega

/-- Art. 8(4): a longer national period never shortens retention. -/
theorem retention_mono (d : Date) {m n : Nat} (h : m ≤ n) :
    (retentionEnd d m).year ≤ (retentionEnd d n).year := by
  simp only [retentionEnd, minRetentionYears]
  omega

/-- Art. 8(2): suppliers must inform the authority of the first use of a general licence within a
    reasonable time; Art. 5(4) allows a prior registration requirement. Both are inputs. -/
def firstUseCompliant (firstUse informed registrationRequired registered : Bool) : Bool :=
  (!firstUse || informed) && (!registrationRequired || registered)

/-- Art. 8(3a), inserted by Directive 2026/2383: for non-tangible transfers of software and
    technology, reporting on quantity and value (Art. 8(3)(b)) and dates (Art. 8(3)(c)) must be
    proportionate; modelled as the points subject to proportionality in each version. -/
def proportionalityPoints : Version → List Char
  | .original => []
  | .amended2026 => ['b', 'c']

/-! ## Certification (Art. 9) -/

/-- Art. 9(1): role of the certified undertaking. -/
inductive CertifiedRole where
  | recipient | supplier
  deriving DecidableEq, Repr

/-- Art. 9(1): the original text certifies recipients; Directive 2026/2383 adds suppliers. -/
def certifiable : Version → CertifiedRole → Bool
  | .original, .recipient => true
  | .original, .supplier => false
  | .amended2026, _ => true

/-- Art. 9(2): reliability criteria, as inputs. -/
structure Criteria where
  /-- (a) proven experience in defence (transfers and export activities after 2026). -/
  experience : Bool
  /-- (b) relevant industrial activity within the Union. -/
  industrialActivity : Bool
  /-- (c) a senior executive appointed as dedicated officer. -/
  seniorExecutive : Bool
  /-- (d) written commitment on end-use and export conditions. -/
  endUseCommitment : Bool
  /-- (e) written commitment to provide information on end-users and end-use. -/
  informationCommitment : Bool
  /-- (f) description of the internal compliance programme, items (i) to (vi). -/
  complianceProgramme : Bool
  /-- (f)(vii), added by Directive 2026/2383: transaction screening process and procedures. -/
  transactionScreening : Bool := false
  deriving Repr

/-- Art. 9(2): the undertaking is reliable when it meets every criterion of the version. -/
def reliable (v : Version) (c : Criteria) : Bool :=
  c.experience && c.industrialActivity && c.seniorExecutive && c.endUseCommitment &&
    c.informationCommitment && c.complianceProgramme &&
    (v == .original || c.transactionScreening)

/-- Art. 9(2): on the same assessment of points (a) to (f)(vi), the amended version additionally
    requires (f)(vii) (see Assumptions on the rewritten points (a) and (b)). -/
theorem reliable_amended_stricter (c : Criteria) (h : reliable .amended2026 c = true) :
    reliable .original c = true := by
  simp_all [reliable]

/-- Art. 9(3), last subparagraph: certificate validity at most five years (60 months). -/
def maxCertificateMonths : Nat := 60

/-- Art. 9(3)(d): a certificate with its dates and revocation status. -/
structure Certificate where
  /-- Art. 9(3)(d): date of issue. -/
  issued : Date
  /-- Art. 9(3)(d): end of the period of validity. -/
  validUntil : Date
  /-- Art. 9(4)(b), (7): revoked or suspended. -/
  revoked : Bool := false
  deriving Repr

/-- Art. 9(3): the period of validity does not exceed five years. -/
def validityLawful (c : Certificate) : Bool :=
  c.issued ≤ c.validUntil && c.validUntil ≤ c.issued.addMonths maxCertificateMonths

/-- Art. 9(5): monitoring at least every three years (36 months). -/
def monitoringMonths : Nat := 36

/-- Art. 9(5): latest date of the next compliance check after `lastCheck`. -/
def nextCheckDue (lastCheck : Date) : Date := lastCheck.addMonths monitoringMonths

/-- Art. 9(6): a certificate issued in any Member State is recognised on day `d` while valid and
    not revoked; the issuing State is irrelevant. -/
def recognised (c : Certificate) (d : Date) : Bool :=
  validityLawful c && c.issued ≤ d && d ≤ c.validUntil && !c.revoked

/-- Art. 9(7): a holder no longer meeting the criteria may have its certificate revoked. -/
def afterReview (v : Version) (c : Certificate) (crit : Criteria) : Certificate :=
  if reliable v crit then c else { c with revoked := true }

/-- Art. 9(7): a revoked certificate is no longer recognised. -/
theorem revoked_not_recognised (c : Certificate) (d : Date) (h : c.revoked = true) :
    recognised c d = false := by
  simp [recognised, h]

/-! ## Export after transfer (Arts. 10 and 11) -/

/-- Art. 10: when applying for an export licence, a recipient of products with export
    limitations attached must declare compliance, including consent of the originating State
    where needed. -/
def exportApplicationCompliant (limitsAttached declared consentNeeded consentObtained : Bool) :
    Bool :=
  !limitsAttached || (declared && (!consentNeeded || consentObtained))

/-- Art. 11(1): at customs, the exporter must prove that any necessary export licence was
    obtained. -/
def customsClearance (licenceNeeded proofFurnished : Bool) : Bool :=
  !licenceNeeded || proofFurnished

/-- Art. 11(2): maximum suspension of export, 30 working days. -/
def maxSuspensionWorkingDays : Nat := 30

/-- Art. 11(2): facts for a suspension of export. -/
structure SuspensionFacts where
  /-- Received from another Member State under a transfer licence. -/
  receivedUnderLicence : Bool
  /-- Incorporated in another defence-related product. -/
  incorporated : Bool
  /-- (a) relevant information not taken into account when the export licence was granted. -/
  informationIgnored : Bool
  /-- (b) circumstances materially changed since the grant. -/
  materialChange : Bool
  deriving Repr

/-- Art. 11(2): grounds for suspension. -/
def maySuspend (s : SuspensionFacts) : Bool :=
  s.receivedUnderLicence && s.incorporated && (s.informationIgnored || s.materialChange)

/-- Art. 11(2): last day (day number) of a suspension starting on `start`, counted in working days
    of the Member State (Regulation 1182/71). -/
def suspensionLimit (hol : List Date) (start : Date) : Nat :=
  addWorkingDays hol start.toDays maxSuspensionWorkingDays

/-- Art. 11(2): a suspension ending on day `endDay` is lawful if grounds exist and it stays within
    the 30 working days. -/
def suspensionLawful (hol : List Date) (s : SuspensionFacts) (start : Date) (endDay : Nat) : Bool :=
  maySuspend s && decide (endDay ≤ suspensionLimit hol start)

/-- Art. 11(2): the limit is at least 30 calendar days after the start. -/
theorem suspensionLimit_ge (hol : List Date) (start : Date) :
    start.toDays + 30 ≤ suspensionLimit hol start :=
  EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol _ _

/-- Art. 11(3): if the Member State designated customs offices, export formalities may be
    completed only there. -/
def officeAllowed (designated : Option (List Nat)) (office : Nat) : Bool :=
  match designated with
  | none => true
  | some l => l.contains office

/-! ## Delegated acts (Arts. 13, 13a, 13b) -/

/-- Art. 13a(2): start of the k-th five-year delegation period (the first from 26 July 2019). -/
def delegationStart (k : Nat) : Date := ⟨2019 + 5 * k, 7, 26⟩

/-- Art. 13a(2): report on the delegation nine months before the end of period k. -/
def delegationReportDue (k : Nat) : Date := ⟨2019 + 5 * k + 4, 10, 26⟩

/-- Art. 13a(2): latest opposition to the tacit extension, three months before the end of period
    k. -/
def extensionOppositionDue (k : Nat) : Date := ⟨2019 + 5 * (k + 1), 4, 26⟩

/-- Art. 13a(2): report, then opposition, then end of the period, in order. -/
theorem delegation_order (k : Nat) :
    (delegationReportDue k).key < (extensionOppositionDue k).key ∧
      (extensionOppositionDue k).key < (delegationStart (k + 1)).key := by
  simp only [delegationReportDue, extensionOppositionDue, delegationStart, Date.key]
  omega

/-- Art. 13a(6): objection period of three months, extended by two at the initiative of the
    Parliament or the Council. -/
def objectionPeriodMonths (extended : Bool) : Nat := if extended then 5 else 3

/-- Art. 13a(6): end of the objection period of a delegated act under Arts. 4(3) or 13. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (objectionPeriodMonths extended)

/-- Art. 13a(6): earliest date from which the entry-into-force condition is met: none if an
    objection was expressed; the day both institutions informed the Commission that they will not
    object (`clearedOn`, within the period); otherwise the end of the objection period. The actual
    date of entry into force is the one stated in the act once published (see Assumptions). -/
def delegatedActCleared (notified : Date) (extended objected : Bool) (clearedOn : Option Date) :
    Option Date :=
  if objected then none
  else match clearedOn with
    | some c => some c
    | none => some (objectionPeriodEnd notified extended)

/-- Art. 13b(1): an urgent act enters into force without delay and applies until an objection
    under Art. 13b(2), after which the Commission repeals it. -/
def urgentActApplies (objectionNotified : Bool) : Bool := !objectionNotified

/-- Art. 13: delegated acts amend the Annex only so that it strictly corresponds to the Common
    Military List; modelled as the categories coinciding. -/
def annexMatchesCML (annex cml : List MLCategory) : Bool :=
  annex.all (fun c => cml.contains c) && cml.all (fun c => annex.contains c)

/-! ## Safeguards and penalties (Arts. 15 and 16) -/

/-- Art. 15(2): a licensing Member State may provisionally suspend its general licence for a
    certified recipient only after informing the other State and requesting verification
    (Art. 15(1)) and while its doubts persist. -/
def safeguardSuspensionAllowed (verificationRequested doubtsPersist : Bool) : Bool :=
  verificationRequested && doubtsPersist

/-- Art. 15: no suspension without a prior verification request. -/
theorem no_suspension_without_request (d : Bool) : safeguardSuspensionAllowed false d = false := rfl

/-- Art. 16: infringements for which penalties must be laid down, the two named cases being
    false or incomplete information under Art. 8(1) or Art. 10. -/
inductive Infringement where
  | falseInfoArt8_1 | falseInfoArt10 | otherProvision
  deriving DecidableEq, Repr

/-- Art. 16: every infringement of the national provisions must carry effective, proportionate
    and dissuasive penalties (the qualitative standard is not modelled). -/
def penaltyRequired (_ : Infringement) : Bool := true

/-! ## Dates (Arts. 17 to 19) -/

/-- Art. 19 with the publication date (OJ L 146, 10.6.2009). -/
def published : Date := ⟨2009, 6, 10⟩

/-- Art. 19: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published none

/-- Art. 19: in force on 30 June 2009. -/
theorem inForce_eq : inForce = ⟨2009, 6, 30⟩ := by decide

/-- Art. 18(1): transposition deadline. -/
def transposition : Date := ⟨2011, 6, 30⟩

/-- Art. 18(1): application of the national measures from 30 June 2012. -/
def application : Date := ⟨2012, 6, 30⟩

/-- Art. 17: review and reporting deadlines in each version (original Art. 17(1) and (2);
    Art. 17 as replaced by Directive 2026/2383). -/
def reviewDeadlines : Version → List Date
  | .original => [⟨2012, 6, 30⟩, ⟨2016, 6, 30⟩]
  | .amended2026 => [⟨2031, 1, 1⟩]

/-- Arts. 17 to 19: entry into force, transposition and application in order. -/
theorem timeline_order : inForce < transposition ∧ transposition < application ∧
    application < amendingInForce ∧ amendingInForce < amendingTransposition ∧
    amendingTransposition < amendingApplication := by decide

/-- Art. 20 of 32009L0043: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art20Addressees : List String := ["Member States"]

end EuLaw.Security.DefenceTransfers
