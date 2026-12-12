import EuLawLean.Procurement.Thresholds
import EuLawLean.Procurement.Value
import EuLawLean.Procurement.TimeLimits
import EuLawLean.Procurement.Remedies
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2009/81/EC: defence and security procurement

Source: Directive 2009/81/EC of the European Parliament and of the Council of 13 July 2009 on the
coordination of procedures for the award of certain works contracts, supply contracts and service
contracts by contracting authorities or entities in the fields of defence and security, and
amending Directives 2004/17/EC and 2004/18/EC (OJ L 216, 20.8.2009, p. 76),
ELI http://data.europa.eu/eli/dir/2009/81/oj, consolidated version 02009L0081-20260101 retrieved
from CELLAR on 11 December 2026. That version includes M1 to M11; the last, Commission Delegated
Regulation (EU) 2025/2487 of 2 December 2025 (read on CELLAR), replaced in Art. 8 EUR 443 000 by
EUR 432 000 (point (a)) and EUR 5 538 000 by EUR 5 404 000 (point (b)), applicable from
1 January 2026.

## Two texts: the consolidated text and Directive (EU) 2026/2383

Directive (EU) 2026/2383 of 21 October 2026 (OJ L, 2026/2383, 3.11.2026, read on CELLAR; not
yet in the consolidated version) simplifies defence procurement. It enters into force on
23 November 2026 (twentieth day after publication, `inForce2383_eq`); Member States must adopt
their measures by 24 November 2027 and apply them from 24 February 2028 (its Art. 3). Its
amendments modelled here:
* Art. 8: EUR 432 000 becomes EUR 2 000 000 (supplies and services), EUR 5 404 000 becomes
  EUR 10 000 000 (works); Art. 68 (biennial alignment of the thresholds) is deleted, so the
  thresholds are no longer revised by Commission act.
* Art. 9(5): small lots EUR 80 000 becomes EUR 360 000 and EUR 1 000 000 becomes EUR 1 800 000.
* Art. 13(c): a cooperative programme may also cover an upgrade leading to substantial changes;
  a Member State joining after the R&D phase is covered; an R&D project managed by Union
  institutions and funded from the Union budget counts as conducted by two Member States.
  Art. 13(d): forces "deployed or in training" outside the Union.
* Art. 25: the open procedure joins the procedures of free choice; the innovation partnership
  (new Art. 27a) is added.
* Art. 28(1): the open procedure and the innovation partnership added as prior procedures;
  Art. 28(4)(b): repetition of similar works or services within seven years (was five).
* Art. 29(2) and Art. 52(6): framework agreements up to 10 years (was seven).
* Art. 33(2) and (7): open procedure, 35 days for tenders, 15 (10 if the notice is sent
  electronically) in urgency; innovation partnership requests within the 37-day rule.
* Art. 58(c): the standstill derogation for call-offs extends to dynamic purchasing systems.
Not modelled (new articles, outside the article list of the consolidated version): Arts. 10,
10a, 10b (central and joint cross-border procurement), 27a (innovation partnership beyond its
availability and request time limit), 29a (dynamic purchasing system), 42(7), 49a (modification
of contracts), 65.

The text to apply is an explicit input `Version`: which text governs an award depends on the
national transposition measures, which may also set transitional rules for procedures already
launched (Directive 2026/2383 has none).

## Checked figures and rules

* Art. 1(6), (7): military equipment (designed or adapted for military purposes and intended for
  use as an arm, munitions or war material); sensitive equipment, works and services (security
  purposes and involving classified information). Art. 1(23): presumption of dominant influence.
* Art. 2: the four categories of contracts (points (a) to (d)), subject to Arts. 36, 51, 52, 62
  and 346 TFEU (then Arts. 30, 45, 46, 55 and 296 EC).
* Art. 3: mixed contracts. Paragraph 1: a single contract partly under Directive 2004/17 or
  2004/18 (now 2014/25 and 2014/24) is awarded under this Directive; paragraph 2: if the other
  part is under neither, it is not subject to this Directive; both only if a single contract is
  objectively justified and (paragraph 3) not chosen to escape the Directives. *Mara*, C-769/23
  (judgment of 18 December 2025, read on CELLAR), grounds paragraphs 40 and 41: Art. 3 lays down,
  in principle, an obligation to apply this Directive to such mixed contracts (the operative part
  concerns only Art. 67(2) of Directive 2014/24).
* Art. 8: thresholds EUR 432 000 (supplies and services) and EUR 5 404 000 (works), "no less
  than": the test is `≥`. The earlier values EUR 443 000 and EUR 5 538 000 (2024 and 2025) are
  those replaced by Delegated Regulation 2025/2487.
* Art. 9(2): the value is assessed when the contract notice is sent. Art. 9(5): lots; per-lot
  ceilings EUR 80 000 (services and supplies) and EUR 1 000 000 (works), exempt lots up to 20 %
  of the aggregate (reusing `EuLaw.Procurement.Value.aggregate` and `exemptValue`).
* Art. 11: no exclusion may be used to circumvent the Directive.
* Art. 12 (a) to (c) and Art. 13 (a) to (j): the excluded contracts.
* Arts. 21 and 50 to 54: subcontracting; the required share is a range whose maximum may not
  exceed 30 % of the contract value (Art. 21(4)); rejection of a subcontractor only on the
  selection criteria of the main contract, with written justification (Art. 21(5)); groups and
  related undertakings are not third parties (Art. 50(2)); Title III binds a prime which is not a
  contracting authority only where the authority imposed it under Art. 21(3) or (4) (Art. 50(1);
  otherwise the prime chooses freely, Art. 21(1)); then a subcontract notice at or above the
  Art. 8 thresholds unless Art. 28 conditions are met (Art. 52(1), (4)); Treaty principles below
  (Art. 52(7)); subcontracting frameworks up to seven years (Art. 52(6)); the tenderer may decline
  to subcontract if no participant meets the criteria (Art. 53); a successful tenderer which is
  a contracting authority applies Titles I and II (Art. 54).
* Art. 22: where classified information is involved the contract documentation specifies the
  security measures; particulars (a) to (d); recognition of equivalent security clearances.
  Art. 23: security of supply requirements and particulars (a) to (h); no tenderer may be
  required to obtain a Member State commitment prejudicing its export licensing freedom.
* Art. 25: restricted and negotiated procedure with notice as of right; competitive dialogue
  under Art. 27; negotiated procedure without notice only under Art. 28.
* Art. 27(1): competitive dialogue if the Member State provides for it, the contract is
  particularly complex and the authority considers the restricted or negotiated procedure will
  not allow the award.
* Art. 28: the grounds for the negotiated procedure without notice, by contract type; five-year
  limits in points (3)(a) and (4)(b); 50 % aggregate cap in point (4)(a).
* Art. 29(2) fourth subparagraph: framework agreements up to seven years save exceptional
  circumstances; Art. 29(4): at least three operators where enough qualify.
* Art. 33: requests 37 days (30 with electronic notices, para. 4); restricted tenders 40 days
  (35 with full electronic access, para. 5; with a prior information notice sent between 52 days
  and 12 months before the notice, 36 as a rule and never less than 22, para. 3); urgency
  (para. 7, restricted and negotiated with notice only): requests 15 days (10 if electronic),
  restricted tenders 10 days.
* Art. 39: mandatory exclusion for final convictions (para. 1, points (a) to (e)) of which the
  authority is aware, unless the Member State derogates for overriding requirements in the
  general interest; optional grounds (para. 2, points (a) to (h)), including the defence-specific
  points (c) (for example export offences), (d) (breach of security of information or supply) and
  (e) (lack of reliability, on any evidence including protected data sources); evidence
  (para. 3).
* Art. 49: abnormally low tenders. *Veridos* (C-669/20, judgment of 15 September 2022,
  read on CELLAR), operative part 1: under Arts. 38 and 49, where there is
  suspicion that a tender is abnormally low, the authority must verify it, whatever the number
  of tenders and even if national criteria cannot be applied.
* Art. 57(2): standstill of 10 calendar days from the day after sending by fax or electronic
  means, otherwise 15 days from sending or 10 days from receipt; reuses
  `EuLaw.Procurement.Remedies` (Art. 2a(2) of Directive 89/665 is worded identically).
  Art. 58: derogations (a) no prior notice required, (b) sole concerned tenderer and no concerned
  candidates, (c) call-offs under a framework agreement.

## Assumptions

* Amounts are whole euros net of VAT (not cents), so that the `Thresholds` table of Directive
  2014/24 can be reused with the same figure for central, sub-central and "social" (this Directive
  has no light regime and does not distinguish central authorities).
* Art. 33 time limits are counted under Regulation 1182/71 (`TimeLimits.earliestDeadline`); the
  Directive does not say so.
* Art. 33(3): the 22-day floor is a hard minimum; the five days of Art. 33(5) are not deducted from
  the shortened PIN limit (Art. 33(5) refers only to the 40-day limit). Art. 33(3) applies to the
  restricted procedure only (it runs from the invitation to tender).
* Directive 2026/2383: the five days of Art. 33(5) also apply to the open procedure (Art. 33(5)
  refers to the second subparagraph of Art. 33(2), which now contains it).
* Innovation partnership requests: the amended Art. 33(2) says 37 days (30 with electronic
  notices under Art. 33(4)); the new Art. 27a(1) says 30 days. The stricter Art. 33 reading is
  modelled; with electronic notices both give 30 (`innovation_requests_electronic`).
* Art. 13(c) before Directive 2026/2383: a Member State joining after the R&D phase and Union
  managed projects are treated as not covered, following the literal consolidated wording.
  Recital 20 of Directive 2026/2383 says it is "necessary to lay down provisions" on late joiners,
  "building on" the 2019 Commission notice on cooperative procurement, but also that it would
  "clarify" their position: a reading under which the old text already covered them is arguable.
* Art. 28(4)(b) and the year limits: a period of n years runs to the same calendar date n years
  later (Art. 3(2)(c) of Regulation 1182/71); comparing date keys also gives the end of February
  for an event on 29 February.
* Art. 21(4): a share above the range fulfils the requirement (the third subparagraph allows
  tenderers to propose more).
* Art. 39(1) third subparagraph: where the Member State derogates, the Directive no longer
  requires exclusion and the outcome is left to national law (`noObligation`).
* Qualitative conditions (objective reasons, operational needs, extreme urgency, classified
  information, security risk) are Boolean inputs.

## Not modelled

Arts. 4 to 7 (principles, confidentiality), 10, 14 to 20 (reserved contracts, Annex I and II
services, technical specifications, variants, performance conditions), 24, 26, 30 to 32 and 34 to
38 (notices, communication, reports, selection), 40 to 48 (selection criteria, award criteria,
electronic auctions), 55, 56 and 59 to 64 (other remedies), 65 to 75 (final provisions).
The Annexes are not modelled.
-/

namespace EuLaw.Procurement.DefenceProcurement

open EuLaw.Time EuLaw.Procurement

/-! ## The text applied -/

/-- The text of the Directive applied to an award: the consolidated version 02009L0081-20260101
    (Art. 8 as amended by Delegated Regulation 2025/2487), or the text as amended by Directive
    (EU) 2026/2383 (applied by national measures from 24 February 2028, its Art. 3(1)). -/
inductive Version where
  | consolidated
  | amended2026
  deriving DecidableEq, Repr

/-- Directive 2026/2383, Art. 2: whether the version includes its amendments. -/
def Version.amended : Version → Bool
  | .consolidated => false
  | .amended2026 => true

/-- Directive 2026/2383, Art. 4: publication in the Official Journal (OJ L, 2026/2383,
    3.11.2026), from which entry into force is counted. -/
def published2383 : Date := ⟨2026, 11, 3⟩

/-- Directive 2026/2383, Art. 4: entry into force on the twentieth day following publication. -/
def inForce2383 : Date := ⟨2026, 11, 23⟩

/-- Directive 2026/2383, Art. 4: the date follows from Art. 297(1) TFEU style counting in
    `EuLaw.Institutions.OfficialJournal.entryIntoForce`. -/
theorem inForce2383_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published2383 none = inForce2383 := by
  decide

/-- Directive 2026/2383, Art. 3(1) first subparagraph: transposition deadline. -/
def transposition2383 : Date := ⟨2027, 11, 24⟩

/-- Directive 2026/2383, Art. 3(1) second subparagraph: national measures apply from this date. -/
def application2383 : Date := ⟨2028, 2, 24⟩

/-- Directive 2026/2383, Arts. 3 and 4: entry into force, transposition and application are in
    order. -/
theorem dates2383_ordered :
    published2383 < inForce2383 ∧ inForce2383 < transposition2383 ∧
      transposition2383 < application2383 := by
  decide

/-! ## Definitions (Art. 1) -/

/-- Art. 1(6): military equipment is equipment specifically designed or adapted for military
    purposes and intended for use as an arm, munitions or war material. -/
def isMilitaryEquipment (designedOrAdapted intendedAsArmsMunitionsWarMaterial : Bool) : Bool :=
  designedOrAdapted && intendedAsArmsMunitionsWarMaterial

/-- Art. 1(7): sensitive equipment, works and services are those for security purposes
    involving, requiring and/or containing classified information. -/
def isSensitive (securityPurposes classifiedInformation : Bool) : Bool :=
  securityPurposes && classifiedInformation

/-- Art. 1(23): dominant influence is presumed from a majority of the subscribed capital, a
    majority of the votes or the right to appoint more than half of the boards. -/
def dominantInfluencePresumed (majorityCapital majorityVotes appointsMajorityOfBoard : Bool) :
    Bool :=
  majorityCapital || majorityVotes || appointsMajorityOfBoard

/-! ## Scope (Art. 2) -/

/-- Art. 2: the subject matter of a contract awarded in the fields of defence and security. -/
inductive Subject where
  /-- Art. 2(a): supply of military equipment, with parts, components and subassemblies. -/
  | militaryEquipment
  /-- Art. 2(b): supply of sensitive equipment, with parts, components and subassemblies. -/
  | sensitiveEquipment
  /-- Art. 2(c): works, supplies and services directly related to that equipment, for any element
      of its life cycle (Art. 1(26)). -/
  | lifeCycle
  /-- Art. 2(d): works and services for specifically military purposes. -/
  | militaryPurposes
  /-- Art. 2(d): sensitive works and sensitive services. -/
  | sensitiveWorksServices
  /-- Anything else (the general Directives 2014/24 and 2014/25 apply instead). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2: the subject falls within points (a) to (d). -/
def Subject.inArt2 : Subject → Bool
  | .other => false
  | _ => true

/-! ## Thresholds (Art. 8) -/

/-- Art. 8: a threshold table in the format of Directive 2014/24 (`EuLaw.Procurement.Thresholds`),
    with the same supplies and services figure for every kind of authority. -/
def mkThresholds (suppliesServices works : Nat) : Thresholds :=
  { works := works, central := suppliesServices, subCentral := suppliesServices,
    social := suppliesServices }

/-- Art. 8 as in force in 2024 and 2025 (Delegated Regulation 2023/2510): the figures replaced by
    Delegated Regulation 2025/2487, EUR 443 000 and EUR 5 538 000. -/
def thresholds2024 : Thresholds := mkThresholds 443000 5538000

/-- Art. 8 as amended by Delegated Regulation 2025/2487, applicable from 1 January 2026:
    EUR 432 000 (supplies and services) and EUR 5 404 000 (works). -/
def thresholds2026 : Thresholds := mkThresholds 432000 5404000

/-- Art. 8 as amended by Directive 2026/2383, Art. 2(2): EUR 2 000 000 and EUR 10 000 000. -/
def thresholds2383 : Thresholds := mkThresholds 2000000 10000000

/-- Art. 8: the thresholds of each version. -/
def thresholdsOf : Version → Thresholds
  | .consolidated => thresholds2026
  | .amended2026 => thresholds2383

/-- Art. 8: the procurement record used to look up the threshold (only the contract type
    matters). -/
def procurementOf (type : ContractType) : Procurement :=
  { type := type, authority := .central }

/-- Art. 8: the contract value (net of VAT, Art. 9(1)) is at or above the threshold. -/
def aboveThreshold (v : Version) (type : ContractType) (value : Nat) : Bool :=
  (thresholdsOf v).covered (procurementOf type) value

/-! ## Lots (Art. 9(5)) -/

/-- Art. 9(5)(a) and (b): per-lot ceiling of the small lots exemption; Directive 2026/2383,
    Art. 2(3)(b): EUR 360 000 and EUR 1 800 000. -/
def smallLotCeiling : Version → ContractType → Nat
  | .consolidated, .works => 1000000
  | .consolidated, _ => 80000
  | .amended2026, .works => 1800000
  | .amended2026, _ => 360000

/-- Art. 9(5): exempt lots are each below the ceiling and together not above 20 % of the
    aggregate value of all lots. -/
def smallLotsOk (v : Version) (type : ContractType) (lots : List Value.Lot) : Bool :=
  lots.all (fun l => !l.exempt || decide (l.value < smallLotCeiling v type)) &&
  decide (100 * Value.exemptValue lots ≤ 20 * Value.aggregate lots)

/-- Art. 9(5): each lot is subject to the Directive when the aggregate reaches the Art. 8
    threshold, unless validly exempted. -/
def lotCovered (v : Version) (type : ContractType) (lots : List Value.Lot) (l : Value.Lot) :
    Bool :=
  aboveThreshold v type (Value.aggregate lots) && !(l.exempt && smallLotsOk v type lots)

/-! ## Excluded contracts (Arts. 11 to 13) -/

/-- Art. 13(c): a cooperative programme based on research and development. -/
structure CoopProgramme where
  /-- Number of Member States conducting the programme jointly. -/
  memberStates : Nat
  /-- The programme is based on research and development. -/
  researchBased : Bool := true
  /-- It is for the development of a new product. -/
  newProduct : Bool := true
  /-- Directive 2026/2383: an upgrade leading to substantial changes or improvements of an
      existing product. -/
  substantialUpgrade : Bool := false
  /-- Directive 2026/2383: the awarding Member State joined as a full member after the R&D
      phase, for the later phases of the life cycle. -/
  joinedAfterRnD : Bool := false
  /-- Directive 2026/2383: an R&D project managed by Union institutions or bodies, implemented
      under Union rules and funded from the Union budget. -/
  unionManaged : Bool := false
  deriving DecidableEq, Repr

/-- Art. 13(c), in both versions. -/
def CoopProgramme.excluded (v : Version) (p : CoopProgramme) : Bool :=
  p.researchBased &&
  (decide (2 ≤ p.memberStates) || (v.amended && p.unionManaged)) &&
  (p.newProduct || (v.amended && p.substantialUpgrade)) &&
  (!p.joinedAfterRnD || v.amended)

/-- Arts. 12 and 13: the grounds of exclusion. -/
inductive Exclusion where
  /-- Art. 12(a): specific procedural rules of an international agreement with third countries. -/
  | thirdCountryAgreement
  /-- Art. 12(b): an agreement relating to the stationing of troops. -/
  | stationingOfTroops
  /-- Art. 12(c): rules of an international organisation purchasing for its purposes. -/
  | internationalOrganisation
  /-- Art. 13(a): disclosure contrary to the essential interests of a Member State's security. -/
  | essentialSecurityInterests
  /-- Art. 13(b): intelligence activities. -/
  | intelligence
  /-- Art. 13(c): cooperative programme based on research and development. -/
  | cooperative (p : CoopProgramme)
  /-- Art. 13(d): contracts awarded in a third country when forces are deployed (or, after
      Directive 2026/2383, in training) outside the Union, where operational needs require local
      economic operators. -/
  | deployment (deployed inTraining operationalNeeds localOperator : Bool)
  /-- Art. 13(e): land, existing buildings or other immovable property. -/
  | immovableProperty
  /-- Art. 13(f): contracts awarded by a government to another government. -/
  | governmentToGovernment (bothGovernments : Bool)
  /-- Art. 13(g): arbitration and conciliation services. -/
  | arbitration
  /-- Art. 13(h): financial services, except insurance services. -/
  | financial (insurance : Bool)
  /-- Art. 13(i): employment contracts. -/
  | employment
  /-- Art. 13(j): R&D services, unless the benefits accrue exclusively to the authority for its
      own affairs and it pays for the service in full. -/
  | researchServices (exclusiveBenefit whollyRemunerated : Bool)
  deriving Repr

/-- Arts. 12 and 13: whether the ground applies on its facts. -/
def Exclusion.applies (v : Version) : Exclusion → Bool
  | .cooperative p => p.excluded v
  | .deployment dep tr ops loc => (dep || (v.amended && tr)) && ops && loc
  | .governmentToGovernment g => g
  | .financial ins => !ins
  | .researchServices ex wr => !(ex && wr)
  | _ => true

/-- Art. 2: a contract awarded in the fields of defence and security. -/
structure Contract where
  subject : Subject
  type : ContractType
  /-- Estimated value net of VAT (Art. 9), when the contract notice is sent (Art. 9(2)). -/
  value : Nat
  /-- Arts. 36, 51, 52, 62 or 346 TFEU are validly invoked (Art. 2 opening words). -/
  treatyDerogation : Bool := false
  /-- The exclusions relied on (Arts. 12 and 13). -/
  exclusions : List Exclusion := []
  /-- Art. 11: the exclusion is used to circumvent the Directive. -/
  circumvention : Bool := false
  deriving Repr

/-- Arts. 11 to 13: the contract is excluded (never where the exclusion circumvents). -/
def excluded (v : Version) (c : Contract) : Bool :=
  !c.circumvention && c.exclusions.any (·.applies v)

/-- Arts. 2, 8 and 11 to 13: the Directive applies to the contract. -/
def applies (v : Version) (c : Contract) : Bool :=
  c.subject.inArt2 && !c.treatyDerogation && aboveThreshold v c.type c.value && !excluded v c

/-! ## Mixed contracts (Art. 3) -/

/-- Art. 3: the regime of the other part of a mixed contract. -/
inductive OtherPart where
  /-- Art. 3(1): Directive 2004/17 or 2004/18 (now 2014/25 or 2014/24). -/
  | generalDirectives
  /-- Art. 3(2): subject to none of them. -/
  | unregulated
  deriving DecidableEq, Repr

/-- Art. 3: the outcome for a single mixed contract. -/
inductive MixedOutcome where
  /-- Art. 3(1): the whole contract is awarded under this Directive. -/
  | thisDirective
  /-- Art. 3(2): the whole contract is not subject to this Directive. -/
  | notThisDirective
  /-- Art. 3(1) to (3): no single award; each part follows its own regime. -/
  | separateAwards
  deriving DecidableEq, Repr

/-- Art. 3(1) to (3). -/
def mixedOutcome (other : OtherPart) (singleJustified purposeToExclude : Bool) : MixedOutcome :=
  if singleJustified && !purposeToExclude then
    match other with
    | .generalDirectives => .thisDirective
    | .unregulated => .notThisDirective
  else .separateAwards

/-! ## Procedures (Arts. 25, 27 and 28) -/

/-- Art. 25: the award procedures (the open procedure and the innovation partnership exist only
    after Directive 2026/2383). -/
inductive Procedure where
  | openProcedure
  | restricted
  | negotiatedWithNotice
  | competitiveDialogue
  | innovationPartnership
  | negotiatedWithoutNotice
  deriving DecidableEq, Repr

/-- Helper for Art. 28: services (the Annex classification of Directive 2014/24 is irrelevant). -/
def isServices : ContractType → Bool
  | .services | .socialServices => true
  | _ => false

/-- Art. 28: the grounds for the negotiated procedure without publication of a contract
    notice. -/
inductive NegotiatedGround where
  /-- Art. 28(1)(a): no (suitable) tenders or applications. -/
  | noSuitableTenders
  /-- Art. 28(1)(b): irregular or unacceptable tenders. -/
  | irregularTenders
  /-- Art. 28(1)(c): time limits incompatible with the urgency resulting from a crisis. -/
  | crisisUrgency
  /-- Art. 28(1)(d): extreme urgency, unforeseeable, not attributable to the authority. -/
  | extremeUrgency (attributable : Bool)
  /-- Art. 28(1)(e): technical reasons or exclusive rights. -/
  | exclusiveRights
  /-- Art. 28(2)(a): research and development services other than those of Art. 13. -/
  | researchServices
  /-- Art. 28(2)(b): products manufactured purely for research and development. -/
  | researchProducts
  /-- Art. 28(3)(a): additional deliveries by the original supplier; length in years and whether
      exceptional circumstances justify more than five years. -/
  | additionalDeliveries (termYears : Nat) (exceptional : Bool)
  /-- Art. 28(3)(b): supplies quoted and purchased on a commodity market. -/
  | commodityMarket
  /-- Art. 28(3)(c): particularly advantageous terms from a supplier winding up or insolvent. -/
  | advantageousTerms
  /-- Art. 28(4)(a): additional works or services through unforeseen circumstances: value of the
      original contract and aggregate value of all additional contracts. -/
  | additionalWorks (original aggregateAdditional : Nat)
  /-- Art. 28(4)(b): repetition of similar works or services: conclusion of the original
      contract, award of the new one, disclosure at the first call, exceptional circumstances. -/
  | repetition (originalConcluded award : Date) (disclosed exceptional : Bool)
  /-- Art. 28(5): air and maritime transport for forces deployed abroad. -/
  | transportForces
  deriving Repr

/-- Art. 28(4)(b): the number of years for repetition; Directive 2026/2383, Art. 2(10)(b): seven. -/
def repetitionYears : Version → Nat
  | .consolidated => 5
  | .amended2026 => 7

/-- Helper for Arts. 28(4)(b): the date `d` falls within `n` years from `start`, the period
    ending on the same calendar date (date keys `year * 10000 + month * 100 + day`). -/
def withinYears (start d : Date) (n : Nat) : Bool :=
  decide (d.key ≤ start.key + n * 10000)

/-- Art. 28: whether a ground allows the negotiated procedure without notice for a contract of
    the given type. -/
def NegotiatedGround.allowed (v : Version) (t : ContractType) : NegotiatedGround → Bool
  | .noSuitableTenders | .irregularTenders | .crisisUrgency | .exclusiveRights => true
  | .extremeUrgency a => !a
  | .researchServices | .researchProducts => t != .works
  | .additionalDeliveries y e => t == .supplies && (decide (y ≤ 5) || e)
  | .commodityMarket | .advantageousTerms => t == .supplies
  | .additionalWorks o a => (t == .works || isServices t) && decide (2 * a ≤ o)
  | .repetition s d disc ex =>
    (t == .works || isServices t) && disc && (withinYears s d (repetitionYears v) || ex)
  | .transportForces => isServices t

/-- Art. 27(1): the conditions of the competitive dialogue; Art. 27a(1) (Directive 2026/2383):
    the need for an innovation partnership; Art. 28: the ground relied on. -/
structure Circumstances where
  type : ContractType
  /-- Art. 27(1): the Member State provides for the competitive dialogue. -/
  dialogueProvided : Bool := false
  /-- Art. 27(1), Art. 1(21): a particularly complex contract. -/
  particularlyComplex : Bool := false
  /-- Art. 27(1): the authority considers the other procedures will not allow the award. -/
  otherProceduresFail : Bool := false
  /-- Art. 27a(1): a need for an innovative product, service or works not available on the
      market. -/
  innovationNeed : Bool := false
  /-- Art. 28: the ground invoked for the negotiated procedure without notice. -/
  ground : Option NegotiatedGround := none
  deriving Repr

/-- Art. 25: whether a procedure is available. -/
def available (v : Version) (c : Circumstances) : Procedure → Bool
  | .restricted | .negotiatedWithNotice => true
  | .openProcedure => v.amended
  | .competitiveDialogue => c.dialogueProvided && c.particularlyComplex && c.otherProceduresFail
  | .innovationPartnership => v.amended && c.innovationNeed
  | .negotiatedWithoutNotice =>
    match c.ground with
    | some g => g.allowed v c.type
    | none => false

/-! ## Framework agreements (Arts. 29 and 52(6)) -/

/-- Art. 29(2) fourth subparagraph and Art. 52(6) third subparagraph: maximum term in years;
    Directive 2026/2383, Art. 2(11) and (20): 10 years. -/
def frameworkMaxYears : Version → Nat
  | .consolidated => 7
  | .amended2026 => 10

/-- Arts. 29(2) and 52(6): the term is lawful if within the maximum, or exceptional
    circumstances justify it. -/
def frameworkTermOk (v : Version) (years : Nat) (exceptional : Bool) : Bool :=
  decide (years ≤ frameworkMaxYears v) || exceptional

/-- Art. 29(4) first subparagraph: a framework with several operators has at least three, where
    enough operators satisfy the criteria. -/
def multiFrameworkOk (operators : Nat) (enoughQualified : Bool) : Bool :=
  decide (3 ≤ operators) || (!enoughQualified && decide (2 ≤ operators))

/-! ## Time limits (Art. 33) -/

/-- Art. 33: the facts that shorten time limits. -/
structure TLOptions where
  /-- Art. 33(3): a prior information notice meeting the conditions was published. -/
  pin : Bool := false
  /-- Art. 33(4), 33(7): notices drawn up and sent by electronic means (Annex VI, point 3). -/
  electronicNotice : Bool := false
  /-- Art. 33(5): unrestricted and full direct electronic access to the documents. -/
  electronicAccess : Bool := false
  /-- Art. 33(7): urgency renders the normal minimum time limits impracticable. -/
  urgency : Bool := false
  deriving Repr

/-- Art. 33(3) third subparagraph: the prior information notice was sent between 52 days and
    12 months before the contract notice. -/
def pinValid (pinSent noticeSent : Date) : Bool :=
  decide (pinSent.toDays + 52 ≤ noticeSent.toDays) &&
  decide (noticeSent.toDays ≤ (pinSent.addMonths 12).toDays)

/-- Art. 33(2) first subparagraph and 33(4): requests to participate, 37 days, or 30 with
    electronic notices. -/
def requestsDays (o : TLOptions) : Nat := if o.electronicNotice then 30 else 37

/-- Art. 33(7): requests in urgency, 15 days, or 10 with electronic notices (also the open
    procedure tenders in urgency after Directive 2026/2383). -/
def urgentDays (o : TLOptions) : Nat := if o.electronicNotice then 10 else 15

/-- Art. 33(2) second subparagraph, 33(3) and 33(5): restricted procedure tenders. -/
def restrictedTendersDays (o : TLOptions) : Nat :=
  if o.urgency then 10
  else if o.pin then 22
  else if o.electronicAccess then 35
  else 40

/-- Art. 33(2) second subparagraph and 33(7)(c) as amended by Directive 2026/2383: open procedure
    tenders, 35 days, 30 with electronic access (Art. 33(5)), 15 or 10 in urgency. -/
def openTendersDays (o : TLOptions) : Nat :=
  if o.urgency then urgentDays o
  else if o.electronicAccess then 30
  else 35

/-- Art. 33: the minimum time limit in days from the sending of the notice or invitation, or
    `none` where the Directive sets none (negotiated tenders, dialogue tenders, a procedure that
    does not exist in the version). -/
def minDays (v : Version) (p : Procedure) (s : TimeLimits.Stage) (o : TLOptions) :
    Option Nat :=
  match p, s with
  | .restricted, .requests | .negotiatedWithNotice, .requests =>
    some (if o.urgency then urgentDays o else requestsDays o)
  | .competitiveDialogue, .requests => some (requestsDays o)
  | .innovationPartnership, .requests => if v.amended then some (requestsDays o) else none
  | .restricted, .tenders => some (restrictedTendersDays o)
  | .openProcedure, .tenders => if v.amended then some (openTendersDays o) else none
  | _, _ => none

/-- Art. 33: a deadline fixed by the authority respects the minimum, counted from the day of
    sending under Regulation 1182/71 (see the Assumptions). -/
def compliant (hol : List Date) (v : Version) (p : Procedure) (s : TimeLimits.Stage)
    (o : TLOptions) (sent deadline : Date) : Bool :=
  match minDays v p s o with
  | none => true
  | some d => decide (TimeLimits.earliestDeadline hol sent d ≤ deadline.toDays)

/-! ## Subcontracting (Arts. 21 and 50 to 54) -/

/-- Art. 21(4): a required subcontracting share, as a range in basis points of the contract
    value. -/
structure SubcontractingRange where
  minBp : Nat
  maxBp : Nat
  deriving DecidableEq, Repr

/-- Art. 21(4) first subparagraph: the range is well formed and its maximum does not exceed 30 %
    of the value of the contract. -/
def SubcontractingRange.valid (r : SubcontractingRange) : Bool :=
  decide (r.minBp ≤ r.maxBp) && decide (r.maxBp ≤ 3000)

/-- Art. 21(4) second and third subparagraphs: a proposed share fulfils the requirement if it is
    within the range or above it. -/
def SubcontractingRange.fulfils (r : SubcontractingRange) (shareBp : Nat) : Bool :=
  decide (r.minBp ≤ shareBp)

/-- Art. 21(5): rejecting a subcontractor is lawful only on the criteria applied to select the
    tenderers for the main contract, with a written justification. -/
def rejectionLawful (basedOnMainSelectionCriteria writtenJustification : Bool) : Bool :=
  basedOnMainSelectionCriteria && writtenJustification

/-- Art. 50(2): groups formed to obtain the contract and related undertakings (Art. 1(23)) are not
    third parties. -/
def isThirdParty (groupMember related : Bool) : Bool := !groupMember && !related

/-- Arts. 52 and 54: the rules that govern the award of a subcontract. -/
inductive SubcontractRegime where
  /-- Art. 54: a successful tenderer which is a contracting authority applies Titles I and II. -/
  | mainContractRules
  /-- Art. 52(1): a subcontract notice is required. -/
  | noticeRequired
  /-- Art. 52(4): no notice where the conditions of Art. 28 are met. -/
  | noNoticeArt28
  /-- Art. 52(7): below the thresholds, the Treaty principles of transparency and competition. -/
  | treatyPrinciples
  /-- Art. 21(1): Title III was not imposed under Art. 21(3) or (4) (Art. 50(1)); the prime
      selects its subcontractors freely, without discrimination on grounds of nationality. -/
  | freeChoice
  /-- Art. 50(2): not a subcontract to a third party; Title III does not apply. -/
  | notThirdParty
  deriving DecidableEq, Repr

/-- Arts. 21(1), 50, 52 and 54: the regime of a subcontract (value estimated under Art. 9,
    Art. 52(8)); `titleIIIImposed` records that the authority applied Title III to it under
    Art. 21(3) or (4). -/
def subcontractRegime (v : Version) (tendererIsAuthority titleIIIImposed thirdParty art28 : Bool)
    (type : ContractType) (value : Nat) : SubcontractRegime :=
  if tendererIsAuthority then .mainContractRules
  else if !titleIIIImposed then .freeChoice
  else if !thirdParty then .notThirdParty
  else if !aboveThreshold v type value then .treatyPrinciples
  else if art28 then .noNoticeArt28
  else .noticeRequired

/-- Art. 53 second paragraph: the successful tenderer need not subcontract if it proves to the
    authority that no participant or bid meets the criteria in the subcontract notice. -/
def mayDeclineToSubcontract (noneMeetsCriteria provenToAuthority : Bool) : Bool :=
  noneMeetsCriteria && provenToAuthority

/-! ## Security of information and of supply (Arts. 22 and 23) -/

/-- Art. 22 second paragraph: particulars the authority may require in the tender. -/
inductive InfoParticular where
  /-- (a) commitment of the tenderer and identified subcontractors to safeguard confidentiality. -/
  | confidentialityCommitment
  /-- (b) commitment to obtain the same from later subcontractors. -/
  | flowDownCommitment
  /-- (c) information on identified subcontractors' capabilities. -/
  | subcontractorInformation
  /-- (d) commitment to provide (c) for any new subcontractor before awarding. -/
  | newSubcontractorInformation
  deriving DecidableEq, Repr

/-- Art. 23 second paragraph: particulars the authority may require in the tender. -/
inductive SupplyParticular where
  /-- (a) ability to honour export, transfer and transit obligations. -/
  | exportTransferTransit
  /-- (b) restrictions on disclosure, transfer or use from export control or security
      arrangements. -/
  | useRestrictions
  /-- (c) organisation and location of the supply chain. -/
  | supplyChain
  /-- (d) capacity for additional needs resulting from a crisis. -/
  | crisisCapacity
  /-- (e) national authorities' documentation on additional needs in a crisis. -/
  | nationalCrisisSupport
  /-- (f) maintenance, modernisation or adaptation of the supplies. -/
  | maintenance
  /-- (g) information on changes in organisation, supply chain or industrial strategy. -/
  | changeInformation
  /-- (h) means to produce spare parts, components and testing equipment if it can no longer
      supply them. -/
  | productionMeans
  deriving DecidableEq, Repr

/-- Arts. 22 and 23: the security clauses of a procurement. -/
structure SecurityClauses where
  /-- Art. 22: the contract involves, requires or contains classified information. -/
  classified : Bool := false
  /-- Art. 22 first paragraph: the measures are specified in the contract documentation. -/
  infoMeasuresSpecified : Bool := false
  infoParticulars : List InfoParticular := []
  /-- Art. 23: the authority has security of supply requirements. -/
  supplyRequirements : Bool := false
  /-- Art. 23 first paragraph: they are specified in the contract documentation. -/
  supplyRequirementsSpecified : Bool := false
  supplyParticulars : List SupplyParticular := []
  /-- Art. 23 last paragraph: the tenderer must obtain a Member State commitment that would
      prejudice that State's freedom to apply its licensing criteria. -/
  requiresLicensingCommitment : Bool := false
  deriving Repr

/-- Art. 22 first paragraph: the security of information measures are specified where needed. -/
def SecurityClauses.art22Ok (s : SecurityClauses) : Bool :=
  !s.classified || s.infoMeasuresSpecified

/-- Art. 23: the security of supply requirements are specified and do not require a licensing
    commitment from a Member State. -/
def SecurityClauses.art23Ok (s : SecurityClauses) : Bool :=
  (!s.supplyRequirements || s.supplyRequirementsSpecified) && !s.requiresLicensingCommitment

/-- Art. 22 third paragraph: a Member State recognises a foreign security clearance it considers
    equivalent (it may still carry out its own investigations). -/
def clearanceRecognised (consideredEquivalent : Bool) : Bool := consideredEquivalent

/-! ## Exclusion of candidates (Art. 39) -/

/-- Art. 39(1) and (2): the grounds. -/
inductive Ground where
  /-- Art. 39(1)(a). -/
  | criminalOrganisation
  /-- Art. 39(1)(b). -/
  | corruption
  /-- Art. 39(1)(c). -/
  | fraud
  /-- Art. 39(1)(d). -/
  | terrorism
  /-- Art. 39(1)(e). -/
  | moneyLaundering
  /-- Art. 39(2)(a): bankrupt, wound up, arrangement with creditors. -/
  | bankruptcy
  /-- Art. 39(2)(b): subject of insolvency proceedings. -/
  | insolvencyProceedings
  /-- Art. 39(2)(c): conviction (res judicata) of an offence concerning professional conduct,
      for example on the export of defence or security equipment. -/
  | professionalOffence
  /-- Art. 39(2)(d): grave professional misconduct, such as a breach of security of information
      or of supply in a previous contract. -/
  | graveMisconduct
  /-- Art. 39(2)(e): lack of the reliability necessary to exclude risks to the security of the
      Member State, on any evidence including protected data sources. -/
  | securityRisk
  /-- Art. 39(2)(f): social security contributions. -/
  | socialSecurity
  /-- Art. 39(2)(g): taxes. -/
  | taxes
  /-- Art. 39(2)(h): serious misrepresentation or failure to supply information. -/
  | misrepresentation
  deriving DecidableEq, Repr

/-- Art. 39(1): the mandatory grounds. -/
def Ground.mandatory : Ground → Bool
  | .criminalOrganisation | .corruption | .fraud | .terrorism | .moneyLaundering => true
  | _ => false

/-- Art. 39(3): the evidence the authority must accept as sufficient. -/
inductive Evidence where
  /-- Art. 39(3)(a): extract from the judicial record or equivalent document. -/
  | judicialRecord
  /-- Art. 39(3)(b): certificate of the competent authority. -/
  | certificate
  /-- No specific evidence rule (Art. 39(2)(d), (e), (h)). -/
  | noSpecificRule
  deriving DecidableEq, Repr

/-- Art. 39(3): the evidence rule for each ground. -/
def Ground.evidence : Ground → Evidence
  | .socialSecurity | .taxes => .certificate
  | .graveMisconduct | .securityRisk | .misrepresentation => .noSpecificRule
  | _ => .judicialRecord

/-- Art. 39: the facts of a case. -/
structure ExclusionCase where
  ground : Ground
  /-- Art. 39(1): a conviction by final judgment; for Art. 39(2) grounds: the facts are
      established as the point requires. -/
  established : Bool
  /-- Art. 39(1): the authority is aware of the conviction. -/
  authorityAware : Bool := true
  /-- Art. 39(1) third subparagraph: national derogation for overriding requirements in the
      general interest. -/
  generalInterestDerogation : Bool := false
  deriving Repr

/-- Art. 39: the outcome. -/
inductive ExclusionOutcome where
  | mustExclude
  | mayExclude
  | noObligation
  deriving DecidableEq, Repr

/-- Art. 39(1) and (2). -/
def exclusionOutcome (c : ExclusionCase) : ExclusionOutcome :=
  if c.ground.mandatory then
    if c.established && c.authorityAware && !c.generalInterestDerogation then .mustExclude
    else .noObligation
  else if c.established then .mayExclude
  else .noObligation

/-! ## Abnormally low tenders (Art. 49) -/

/-- Art. 49(1) and (2), C-669/20 operative part 1: where a tender is suspected of being
    abnormally low the authority must verify it; neither the number of tenders nor the
    impossibility of applying national criteria matters. -/
def mustVerifyAbnormallyLow (suspicion : Bool) (_tenders : Nat)
    (_nationalCriteriaApplicable : Bool) : Bool :=
  suspicion

/-- Art. 49(1) to (3): an abnormally low tender may be rejected only after details were requested
    in writing and verified with the tenderer; where the cause is State aid, only if the tenderer
    cannot prove within the time limit that the aid was lawful. -/
def mayRejectAbnormallyLow (detailsRequested verifiedWithTenderer stateAid aidProvedLawful : Bool) :
    Bool :=
  detailsRequested && verifiedWithTenderer && (!stateAid || !aidProvedLawful)

/-! ## Standstill (Arts. 57 and 58) -/

/-- Art. 58: the facts relevant to the derogations from the standstill period. -/
structure AwardFacts where
  /-- Art. 58(a): the Directive requires prior publication of a contract notice. -/
  noticeRequired : Bool := true
  /-- Art. 58(b): the only concerned tenderer is the awardee and there are no concerned
      candidates. -/
  soleTenderer : Bool := false
  /-- Art. 58(c): a contract based on a framework agreement (Art. 29). -/
  frameworkCallOff : Bool := false
  /-- Art. 58(c) as amended by Directive 2026/2383: a contract based on a dynamic purchasing
      system. -/
  dpsCallOff : Bool := false
  deriving Repr

/-- Art. 58: a derogation adopted by the Member State (the choices recorded in
    `Remedies.Transposition`) applies. -/
def derogates (v : Version) (m : Remedies.Transposition) (a : AwardFacts) : Bool :=
  (m.derogationNoNotice && !a.noticeRequired) ||
  (m.derogationSoleTenderer && a.soleTenderer) ||
  (m.derogationCallOff && (a.frameworkCallOff || (v.amended && a.dpsCallOff)))

/-- Art. 57(2): the contract may be concluded: a derogation applies, or the standstill period
    (computed as for Art. 2a(2) of Directive 89/665 by `Remedies.standstillEnd`) has expired. -/
def mayConclude (v : Version) (m : Remedies.Transposition) (a : AwardFacts)
    (c : Remedies.Communication) (concluded : Date) : Bool :=
  derogates v m a || Remedies.afterStandstill m c concluded

/-! ## Theorems -/

/-- Art. 8: coverage is monotone in the value. -/
theorem aboveThreshold_mono (v : Version) (t : ContractType) {a b : Nat} (h : a ≤ b)
    (ha : aboveThreshold v t a = true) : aboveThreshold v t b = true :=
  covered_mono _ _ h ha

/-- Art. 8 and Directive 2026/2383: the amended thresholds are higher, so any contract above
    them was above the consolidated ones. -/
theorem threshold_2383_ge (t : ContractType) :
    (thresholdsOf .consolidated).threshold (procurementOf t) ≤
      (thresholdsOf .amended2026).threshold (procurementOf t) := by
  cases t <;> decide

/-- Art. 8: covered after Directive 2026/2383 implies covered before. -/
theorem above_2383_imp_consolidated (t : ContractType) (x : Nat)
    (h : aboveThreshold .amended2026 t x = true) : aboveThreshold .consolidated t x = true := by
  have := threshold_2383_ge t
  unfold aboveThreshold Thresholds.covered at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Art. 8: the converse fails: a EUR 1 000 000 supply contract was covered and no longer is. -/
theorem above_consolidated_not_2383 :
    aboveThreshold .consolidated .supplies 1000000 = true ∧
      aboveThreshold .amended2026 .supplies 1000000 = false := by
  decide

/-- Art. 8: the 2026 revision lowered the thresholds of 2024 and 2025 (Delegated Regulation
    2025/2487). -/
theorem threshold_2026_le_2024 (t : ContractType) :
    thresholds2026.threshold (procurementOf t) ≤ thresholds2024.threshold (procurementOf t) := by
  cases t <;> decide

/-- Art. 8: the supplies and services threshold is the same for every kind of authority. -/
theorem threshold_authority_free (v : Version) (t : ContractType) (a b : AuthorityKind) :
    (thresholdsOf v).threshold ⟨t, a, false, true⟩ = (thresholdsOf v).threshold ⟨t, b, false, true⟩ := by
  cases v <;> cases t <;> cases a <;> cases b <;> decide

/-- Art. 13(c): every cooperative programme excluded under the consolidated text remains
    excluded after Directive 2026/2383. -/
theorem coop_consolidated_imp_amended (p : CoopProgramme)
    (h : p.excluded .consolidated = true) : p.excluded .amended2026 = true := by
  simp [CoopProgramme.excluded, Version.amended] at *
  exact ⟨⟨h.1.1.1, Or.inl h.1.1.2⟩, Or.inl h.1.2⟩

/-- Arts. 12 and 13: no exclusion is narrowed by Directive 2026/2383. -/
theorem exclusion_consolidated_imp_amended (e : Exclusion)
    (h : e.applies .consolidated = true) : e.applies .amended2026 = true := by
  cases e with
  | cooperative p => exact coop_consolidated_imp_amended p h
  | deployment dep tr ops loc =>
    simp [Exclusion.applies, Version.amended] at *
    exact ⟨⟨Or.inl h.1.1, h.1.2⟩, h.2⟩
  | _ => exact h

/-- Helper for Arts. 11 to 13: exclusion under the consolidated text implies exclusion after
    Directive 2026/2383. -/
theorem excluded_consolidated_imp_amended (c : Contract)
    (h : excluded .consolidated c = true) : excluded .amended2026 c = true := by
  simp only [excluded, Bool.and_eq_true, List.any_eq_true] at *
  obtain ⟨hc, e, he, ha⟩ := h
  exact ⟨hc, e, he, exclusion_consolidated_imp_amended e ha⟩

/-- Arts. 2, 8, 11 to 13: Directive 2026/2383 only narrows the scope: a contract subject to the
    amended Directive was subject to the consolidated one. -/
theorem applies_amended_imp_consolidated (c : Contract) (h : applies .amended2026 c = true) :
    applies .consolidated c = true := by
  simp only [applies, Bool.and_eq_true, Bool.not_eq_true'] at *
  obtain ⟨⟨⟨hs, ht⟩, ha⟩, he⟩ := h
  refine ⟨⟨⟨hs, ht⟩, above_2383_imp_consolidated _ _ ha⟩, ?_⟩
  cases hx : excluded .consolidated c
  · rfl
  · have := excluded_consolidated_imp_amended c hx
    rw [this] at he
    exact absurd he (by decide)

/-- Art. 11: an exclusion used to circumvent the Directive is ineffective. -/
theorem circumvention_not_excluded (v : Version) (c : Contract) (h : c.circumvention = true) :
    excluded v c = false := by
  simp [excluded, h]

/-- Arts. 2 and 8: coverage is monotone in the value (the exclusions do not depend on it). -/
theorem applies_mono_value (v : Version) (c : Contract) (w : Nat) (hw : c.value ≤ w)
    (h : applies v c = true) : applies v { c with value := w } = true := by
  simp only [applies, excluded, Bool.and_eq_true] at *
  obtain ⟨⟨⟨hs, ht⟩, ha⟩, he⟩ := h
  exact ⟨⟨⟨hs, ht⟩, aboveThreshold_mono v c.type hw ha⟩, he⟩

/-- Art. 2: a contract outside points (a) to (d) is never subject to the Directive. -/
theorem other_not_applies (v : Version) (c : Contract) (h : c.subject = .other) :
    applies v c = false := by
  simp [applies, h, Subject.inArt2]

/-- Art. 13(f): a government-to-government sale is excluded whatever its value. -/
theorem g2g_excluded (v : Version) (c : Contract) (hc : c.circumvention = false)
    (h : Exclusion.governmentToGovernment true ∈ c.exclusions) : applies v c = false := by
  have : excluded v c = true := by
    simp only [excluded, hc, Bool.not_false, Bool.true_and, List.any_eq_true]
    exact ⟨_, h, rfl⟩
  simp [applies, this]

/-- Art. 3(3): a single award chosen to escape the Directives never yields a single regime. -/
theorem mixed_purpose_separate (o : OtherPart) (j : Bool) :
    mixedOutcome o j true = .separateAwards := by
  cases j <;> rfl

/-- Art. 9(5): the per-lot ceilings rise with Directive 2026/2383. -/
theorem smallLotCeiling_mono (t : ContractType) :
    smallLotCeiling .consolidated t ≤ smallLotCeiling .amended2026 t := by
  cases t <;> decide

/-- Art. 9(5): a valid exemption leaves at least 80 % of the aggregate under the Directive. -/
theorem smallLots_eighty (v : Version) (t : ContractType) (lots : List Value.Lot)
    (h : smallLotsOk v t lots = true) :
    80 * Value.aggregate lots ≤ 100 * (Value.aggregate lots - Value.exemptValue lots) := by
  simp only [smallLotsOk, Bool.and_eq_true, decide_eq_true_eq] at h
  have := Value.exemptValue_le_aggregate lots
  have h2 := h.2
  rw [Nat.mul_sub]
  omega

/-- Art. 25: the restricted procedure and the negotiated procedure with notice are always
    available, in both versions. -/
theorem restricted_always (v : Version) (c : Circumstances) :
    available v c .restricted = true ∧ available v c .negotiatedWithNotice = true := by
  cases v <;> exact ⟨rfl, rfl⟩

/-- Art. 25: the open procedure and the innovation partnership do not exist before Directive
    2026/2383. -/
theorem no_open_before_2383 (c : Circumstances) :
    available .consolidated c .openProcedure = false ∧
      available .consolidated c .innovationPartnership = false := ⟨rfl, rfl⟩

/-- Art. 25 fourth paragraph: without an Art. 28 ground there is no negotiated procedure without
    notice. -/
theorem without_notice_needs_ground (v : Version) (c : Circumstances) (h : c.ground = none) :
    available v c .negotiatedWithoutNotice = false := by
  simp [available, h]

/-- Art. 28(1)(d): extreme urgency attributable to the authority never justifies it. -/
theorem attributable_urgency (v : Version) (t : ContractType) :
    (NegotiatedGround.extremeUrgency true).allowed v t = false := rfl

/-- Helper for Art. 28(4)(b): the window grows with the number of years. -/
theorem withinYears_mono (s d : Date) {m n : Nat} (h : m ≤ n) (hm : withinYears s d m = true) :
    withinYears s d n = true := by
  unfold withinYears at *
  simp only [decide_eq_true_eq] at *
  exact Nat.le_trans hm (Nat.add_le_add_left (Nat.mul_le_mul_right _ h) _)

/-- Art. 28: every ground available under the consolidated text remains available after
    Directive 2026/2383 (seven years instead of five in point (4)(b)). -/
theorem ground_consolidated_imp_amended (t : ContractType) (g : NegotiatedGround)
    (h : g.allowed .consolidated t = true) : g.allowed .amended2026 t = true := by
  cases g with
  | repetition s d disc ex =>
    simp only [NegotiatedGround.allowed, Bool.and_eq_true, Bool.or_eq_true] at *
    obtain ⟨⟨ht, hd⟩, hw⟩ := h
    refine ⟨⟨ht, hd⟩, ?_⟩
    cases hw with
    | inl hw => exact Or.inl (withinYears_mono s d (by decide) hw)
    | inr hw => exact Or.inr hw
  | _ => exact h

/-- Art. 28(4)(a): the 50 % cap is on the aggregate of all additional contracts: two additions of
    30 % each are not allowed together (contrast Art. 72(1) of Directive 2014/24, where the cap
    applies to each modification). -/
theorem additional_cap_aggregate :
    (NegotiatedGround.additionalWorks 1000000 300000).allowed .consolidated .works = true ∧
      (NegotiatedGround.additionalWorks 1000000 600000).allowed .consolidated .works = false := by
  decide

/-- Art. 28(4)(b): a repetition six years after the original contract: too late under the
    consolidated text, in time after Directive 2026/2383. -/
theorem repetition_six_years :
    (NegotiatedGround.repetition ⟨2020, 3, 1⟩ ⟨2026, 3, 1⟩ true false).allowed .consolidated
        .services = false ∧
      (NegotiatedGround.repetition ⟨2020, 3, 1⟩ ⟨2026, 3, 1⟩ true false).allowed .amended2026
        .services = true := by
  decide

/-- Arts. 29(2) and 52(6): the framework maximum grows from seven to 10 years. -/
theorem frameworkTerm_mono (y : Nat) (e : Bool) (h : frameworkTermOk .consolidated y e = true) :
    frameworkTermOk .amended2026 y e = true := by
  cases e
  · have h' : (decide (y ≤ 7) || false) = true := h
    simp only [Bool.or_false] at h'
    have h1 : y ≤ 7 := of_decide_eq_true h'
    show (decide (y ≤ 10) || false) = true
    simp only [Bool.or_false]
    exact decide_eq_true (by omega)
  · simp [frameworkTermOk]

/-- Art. 33: every minimum time limit is at least 10 days. -/
theorem minDays_ge_10 (v : Version) (p : Procedure) (s : TimeLimits.Stage) (o : TLOptions)
    (d : Nat) (h : minDays v p s o = some d) : 10 ≤ d := by
  cases p <;> cases s <;> cases v <;>
    simp [minDays, Version.amended, requestsDays, urgentDays, restrictedTendersDays,
      openTendersDays] at h <;>
    (try subst h) <;>
    (try split) <;> (try split) <;> (try split) <;> omega

/-- Art. 33(2) and (7): urgency never lengthens the restricted procedure time limits. -/
theorem urgency_shortens (v : Version) (s : TimeLimits.Stage) (o : TLOptions) (d e : Nat)
    (hd : minDays v .restricted s { o with urgency := true } = some d)
    (he : minDays v .restricted s { o with urgency := false } = some e) : d ≤ e := by
  cases s <;> simp [minDays, requestsDays, urgentDays, restrictedTendersDays] at hd he <;>
    subst hd <;> subst he <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- Art. 33(3): a prior information notice never brings the restricted tender limit below
    22 days, except in urgency (Art. 33(7)). -/
theorem pin_floor (o : TLOptions) (h : o.urgency = false) : 22 ≤ restrictedTendersDays o := by
  unfold restrictedTendersDays
  cases o.pin <;> cases o.electronicAccess <;> simp [h]

/-- Art. 33: the restricted procedure time limits are not changed by Directive 2026/2383. -/
theorem restricted_unchanged (s : TimeLimits.Stage) (o : TLOptions) :
    minDays .consolidated .restricted s o = minDays .amended2026 .restricted s o := by
  cases s <;> rfl

/-- Art. 33(2) and (4) as amended, and Art. 27a(1): with electronic notices the two rules on
    innovation partnership requests agree on 30 days. -/
theorem innovation_requests_electronic (o : TLOptions) (h : o.electronicNotice = true) :
    minDays .amended2026 .innovationPartnership .requests o = some 30 := by
  simp [minDays, Version.amended, requestsDays, h]

/-- Art. 33: a compliant deadline is at least the minimum number of days after sending. -/
theorem compliant_ge (hol : List Date) (v : Version) (p : Procedure) (s : TimeLimits.Stage)
    (o : TLOptions) (sent deadline : Date) (d : Nat) (hd : minDays v p s o = some d)
    (h : compliant hol v p s o sent deadline = true) : sent.toDays + d ≤ deadline.toDays := by
  simp only [compliant, hd, decide_eq_true_eq] at h
  exact Nat.le_trans (Reg1182_71.days_le_periodEnd hol sent d) h

/-- Art. 21(4): a valid range never requires more than 30 % of the contract value. -/
theorem range_min_le_30 (r : SubcontractingRange) (h : r.valid = true) : r.minBp ≤ 3000 := by
  simp only [SubcontractingRange.valid, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 21(4): a share fulfilling the requirement stays fulfilling when increased. -/
theorem fulfils_mono (r : SubcontractingRange) {a b : Nat} (hab : a ≤ b)
    (h : r.fulfils a = true) : r.fulfils b = true := by
  simp only [SubcontractingRange.fulfils, decide_eq_true_eq] at *
  omega

/-- Art. 52(7): below the Art. 8 thresholds no subcontract notice is required. -/
theorem below_threshold_no_notice (v : Version) (imp tp : Bool) (a : Bool) (t : ContractType)
    (x : Nat) (h : aboveThreshold v t x = false) :
    subcontractRegime v false imp tp a t x ≠ .noticeRequired := by
  unfold subcontractRegime
  cases imp <;> cases tp <;> cases a <;> simp [h]

/-- Arts. 21(1) and 50(1): without Title III imposed, no subcontract notice is ever required. -/
theorem free_choice_no_notice (v : Version) (tp a : Bool) (t : ContractType) (x : Nat) :
    subcontractRegime v false false tp a t x = .freeChoice := rfl

/-- Art. 39(1): a mandatory ground, established, known and not derogated, always excludes. -/
theorem mandatory_excludes (c : ExclusionCase) (hm : c.ground.mandatory = true)
    (he : c.established = true) (ha : c.authorityAware = true)
    (hd : c.generalInterestDerogation = false) : exclusionOutcome c = .mustExclude := by
  simp [exclusionOutcome, hm, he, ha, hd]

/-- Art. 39(2): the optional grounds, including the security grounds, never oblige exclusion. -/
theorem optional_not_must (c : ExclusionCase) (hm : c.ground.mandatory = false) :
    exclusionOutcome c ≠ .mustExclude := by
  unfold exclusionOutcome
  rw [hm]
  cases c.established <;> simp

/-- C-669/20: the verification duty does not depend on the number of tenders or on national
    criteria. -/
theorem verify_independent (s : Bool) (m n : Nat) (a b : Bool) :
    mustVerifyAbnormallyLow s m a = mustVerifyAbnormallyLow s n b := rfl

/-- Art. 49(1): no rejection without a prior written request for details. -/
theorem no_rejection_without_request (v sa lp : Bool) :
    mayRejectAbnormallyLow false v sa lp = false := rfl

/-- Art. 57(2): without a derogation, a contract may be concluded only more than 10 days after
    the award decision was sent. -/
theorem conclude_after_10 (v : Version) (m : Remedies.Transposition) (a : AwardFacts)
    (c : Remedies.Communication) (d : Date) (hr : c.sent.toDays ≤ c.received.toDays)
    (hd : derogates v m a = false) (h : mayConclude v m a c d = true) :
    c.sent.toDays + 10 < d.toDays := by
  simp only [mayConclude, hd, Bool.false_or] at h
  exact Remedies.afterStandstill_gt_10 m c d hr h

/-- Art. 58(c): the dynamic purchasing system derogation exists only after Directive
    2026/2383. -/
theorem dps_derogation_new (m : Remedies.Transposition) (hm : m.derogationCallOff = true) :
    derogates .consolidated m { dpsCallOff := true, soleTenderer := false } = false ∧
      derogates .amended2026 m { dpsCallOff := true } = true := by
  simp [derogates, Version.amended, hm]

/-- Arts. 2 and 8, non-vacuity: a EUR 3 000 000 contract for armoured vehicles is subject to the Directive in
    both versions. -/
theorem nonvacuous :
    applies .consolidated ⟨.militaryEquipment, .supplies, 3000000, false, [], false⟩ = true ∧
      applies .amended2026 ⟨.militaryEquipment, .supplies, 3000000, false, [], false⟩ = true := by
  decide

/-! ### Art. 74 of 32009L0081: entry into force -/

/-- Art. 74 of 32009L0081: publication in the Official Journal on 20 August 2009. -/
def art74Publication : EuLaw.Time.Date := ⟨2009, 8, 20⟩

/-- Art. 74 of 32009L0081: entry into force on the day following its publication, that is 21 August 2009. -/
def art74EntryIntoForce : EuLaw.Time.Date := ⟨2009, 8, 21⟩

/-- Art. 75 of 32009L0081: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art75Addressees : List String := ["Member States"]

end EuLaw.Procurement.DefenceProcurement
