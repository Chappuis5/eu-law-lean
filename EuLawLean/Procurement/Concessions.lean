import EuLawLean.Procurement.Thresholds
import EuLawLean.Procurement.Value
import EuLawLean.Procurement.TimeLimits
import EuLawLean.Procurement.Modification
import EuLawLean.Procurement.InHouse

/-!
# Directive 2014/23/EU on the award of concession contracts

Source: Directive 2014/23/EU of the European Parliament and of the Council of 26 February 2014
on the award of concession contracts (OJ L 94, 28.3.2014, p. 1),
ELI http://data.europa.eu/eli/dir/2014/23/oj, consolidated version 02014L0023-20260101 retrieved
from CELLAR on 11 December 2026. The only amendments are the biennial revisions of the threshold
of Art. 8(1) by Commission Delegated Regulations adopted under Art. 9(4) (M1 2015/2172,
M2 2017/2366, M3 2019/1827, M4 2021/1951, M5 2023/2497, M6 2025/2151), plus two corrigenda
(OJ L 114, 5.5.2015 and OJ L 82, 26.3.2018).

Current threshold: Commission Delegated Regulation (EU) 2025/2151 of 22 October 2025
(OJ L, 23.10.2025, read on CELLAR) replaced in Art. 8(1) "EUR 5 538 000" by "EUR 5 404 000" with
effect from 1 January 2026. It is the same figure as the works threshold of Directive 2014/24/EU
(Delegated Regulation 2025/2152, `EuLaw.Procurement.thresholds2026`), which is checked below.

## What is modelled

* Scope and dates: Art. 1(1) and (2) (concessions at or above the threshold, awarded by
  contracting authorities, Art. 6, or by contracting entities for an Annex II activity, Art. 7),
  Art. 1(4) (transfers of powers without remuneration), Art. 51 (transposition by
  18 April 2016), Art. 54 (entry into force on 17 April 2014; concessions tendered or awarded
  before that date are outside the Directive).
* Definition of a concession and operating risk, Art. 5(1): works and services concessions, the
  right to exploit as consideration, transfer of an operating risk (demand or supply risk) where
  recoupment is not guaranteed under normal operating conditions and the potential loss is not
  merely nominal or negligible. Case law: *WAZV Gotha*, C-206/08, judgment of 10 September 2009
  (a concession exists where the operator assumes all or a significant share of the operating
  risk, even if that risk is very limited from the outset by public-law rules); *Promoimpresa*,
  joined cases C-458/14 and C-67/15, judgment of 14 July 2016 (an authorisation to exercise an
  economic activity on State-owned land, which does not procure specific works or services, is
  not a services concession).
* Threshold and value, Arts. 8 and 9: EUR 5 404 000 in 2026-2027 (EUR 5 538 000 in 2024-2025);
  the value is the total turnover over the duration net of VAT with the items of Art. 8(3);
  the award value replaces the estimate when it is more than 20 % higher (Art. 8(2) third
  subparagraph); no subdivision to escape the Directive (Art. 3(1), Art. 8(4)); lots are
  aggregated (Art. 8(5), (6)); revision every two years from 1 January, rounded down to the
  nearest thousand euros (Art. 9(1)).
* Exclusions, Arts. 10 to 17: exclusive rights (Art. 10(1)), air and public passenger transport
  (Art. 10(3)), international rules (Art. 10(4)), defence and security (Art. 10(5) to (7)), the
  service exclusions of Art. 10(8)(a) to (h), lotteries (Art. 10(9)), third-country activities
  of contracting entities (Art. 10(10)), electronic communications (Art. 11), water
  (Art. 12, including the more than 20 % drinking-water test of Art. 12(2)(a)), affiliated
  undertakings (Art. 13, at least 80 % of turnover), joint ventures (Art. 14), activities
  exposed to competition (Art. 16), public-public cooperation (Art. 17, reusing
  `EuLaw.Procurement.InHouse`, whose Art. 12 of Directive 2014/24 has the same wording).
* Duration, Art. 18; social and other specific services, Art. 19; reserved concessions, Art. 24;
  research and development services, Art. 25.
* Notices: Art. 31 (concession notice, prior information notice for Annex IV services, the
  exceptions of Art. 31(4) and (5)), Art. 32(1) (award notice within 48 days), Art. 33(2)
  (publication within five days), Art. 34(2) and (3), Art. 40(1) (15 days on request).
* Procedural guarantees and award: Art. 37(1) (minimum requirements, conditions for
  participation, no exclusion), Art. 37(6) (negotiations do not change the subject matter,
  criteria or minimum requirements), Art. 38(4), (5), (7), (9), (10) (exclusion, by awarder),
  Art. 41 (objective criteria linked to the subject matter, listed in descending order of
  importance; reordering for an innovative solution with a new invitation or notice).
* Time limits, Art. 39: 30 days for applications (whether or not including tenders) from the
  sending of the concession notice, 22 days for initial tenders in a procedure in successive
  stages, five days less for tenders where electronic submission is accepted (Art. 39(5)),
  longer than the minimum where a site visit is needed (Art. 39(2)).
* Performance: subcontracting (Art. 42(3) and (4)(b)), modification during the term (Art. 43),
  termination (Art. 44).
* Remedies, by reference: Art. 46 (Directive 89/665/EEC for concessions of contracting
  authorities) and Art. 47 (Directive 92/13/EEC for contracting entities), with the standstill
  period of 10 or 15 days.

## Not modelled

Mixed contracts (Arts. 20 to 23), notification by contracting entities (Art. 15), the principles
of Arts. 26 to 30 and 35, technical and functional requirements (Art. 36), selection criteria
(Art. 38(1) to (3)), the content of notices (Annexes V to XI), monitoring (Art. 45), the
delegation and committee rules (Arts. 48 to 50).

## Pending reform (not modelled)

The Commission proposal for a Regulation on public contracts and concessions, COM(2026) 590 of
9 September 2026, would repeal Directives 2014/23, 2014/24 and 2014/25. It is in first reading;
nothing here models it.

## Assumptions

* Amounts are natural numbers of euros net of VAT; percentages are compared by
  cross-multiplication, exactly ("more than 20 %" is `100 * a > 120 * e` for the award value).
* The qualitative conditions (operating risk, exposure not negligible, objective reasons for a
  subdivision, the exclusion facts, control, unforeseeability, the Art. 43(4) presumptions) are
  findings, given as inputs.
* Art. 39(5) reduces "the time limit for receipt of tenders". It is read as applying to the
  22 days of Art. 39(4) and to the 30 days of Art. 39(3) where the applications include tenders
  (single-stage procedure), not to applications without tenders.
* Art. 34(2) ("the time limit for the receipt of tenders shall be prolonged") sets no number; it
  is read, like Art. 39(2), as requiring a deadline later than the minimum.
* Regulation (EEC, Euratom) No 1182/71 is used to compute periods, as for Directive 2014/24
  (whose recital 106 says so); Directive 2014/23 has no such recital.
* Art. 41(3): importance is given as a weight per criterion; equal weights are allowed in a
  "descending" list.
* Art. 14: "at least the same period" is read as the period for which the joint venture is set
  up (itself at least three years), so the members' commitment must be at least that long. The
  other reading (at least three years) is shown in `jointVenture_readings`.
* Art. 8(4) and (5): where the subdivision into separate concessions is justified by objective
  reasons (a finding), each concession is assessed on its own value and the lots are not
  aggregated; without such reasons the aggregate of all lots counts (`lotCovered`). The text
  does not say expressly how Art. 8(4) and Art. 8(5) interact; this is an interpretation.
* Art. 43(3), without an indexation clause: the updated value is the initial value increased by
  the average inflation since the award (given in basis points), rounded down to the euro.
-/

namespace EuLaw.Procurement.Concessions

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Procurement

/-! ## Scope, awarders and dates (Arts. 1, 6, 7, 51, 54) -/

/-- The kind of concession (Art. 5(1)(a) and (b)). -/
inductive Kind where
  /-- Works concession, Art. 5(1)(a). -/
  | works
  /-- Services concession, Art. 5(1)(b). -/
  | services
  deriving DecidableEq, Repr

/-- Who awards the concession (Arts. 6 and 7). -/
inductive Awarder where
  /-- Contracting authority, Art. 6 (not pursuing an Annex II activity with this concession). -/
  | contractingAuthority
  /-- Contracting entity of Art. 7(1)(a): State, regional or local authority, body governed by
      public law or association of them, pursuing an Annex II activity. -/
  | publicEntity
  /-- Public undertaking, Art. 7(1)(b) and 7(4). -/
  | publicUndertaking
  /-- Entity operating on the basis of special or exclusive rights, Art. 7(1)(c). -/
  | specialRightsHolder
  deriving DecidableEq, Repr

/-- Art. 7(1): the awarder is a contracting entity. -/
def Awarder.isEntity : Awarder → Bool
  | .contractingAuthority => false
  | _ => true

/-- Contracting authorities and the contracting entities of Art. 7(1)(a), the awarders to which
    Art. 17 and the mandatory exclusions of Art. 38(4) and (5) refer. -/
def Awarder.publicSector : Awarder → Bool
  | .contractingAuthority | .publicEntity => true
  | _ => false

/-- Art. 7(4) second subparagraph: dominant influence of the contracting authorities over an
    undertaking is presumed where they hold the majority of the subscribed capital, control the
    majority of the votes, or can appoint more than half of the board. Inputs in basis points
    of capital and votes and in board seats. -/
def dominantInfluencePresumed (capitalBp votesBp appointed boardSize : Nat) : Bool :=
  decide (5000 < capitalBp) || decide (5000 < votesBp) || decide (boardSize < 2 * appointed)

/-- Art. 54: entry into force on the twentieth day following publication in OJ L 94 of
    28 March 2014, that is 17 April 2014. -/
def entryIntoForce : Date := ⟨2014, 4, 17⟩

/-- Art. 51(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2016, 4, 18⟩

/-- Art. 54 second paragraph: the Directive does not apply to concessions tendered or awarded
    before 17 April 2014. `d` is the date of the tender or award, whichever is earlier. -/
def appliesFrom (d : Date) : Bool := decide (entryIntoForce ≤ d)

/-- Art. 1(2): the awards the Directive governs: by contracting authorities, or by contracting
    entities where the works or services are intended for an Annex II activity. -/
def awardGoverned (a : Awarder) (forAnnexIIActivity : Bool) : Bool :=
  !a.isEntity || forAnnexIIActivity

/-- Art. 1(4): a transfer of powers and responsibilities for public tasks between authorities or
    entities, without remuneration for contractual performance, is internal organisation and not
    affected by the Directive. -/
def internalOrganisation (transferOfPowers remuneration : Bool) : Bool :=
  transferOfPowers && !remuneration

/-! ## Definition of a concession (Art. 5(1)) -/

/-- An arrangement to be classified under Art. 5(1). The default values describe a genuine
    concession with demand risk. -/
structure Arrangement where
  kind : Kind
  /-- Art. 5(1)(a), (b): a contract for pecuniary interest. -/
  pecuniaryInterest : Bool := true
  /-- Art. 5(1)(a), (b) with Art. 5(6): concluded in writing. -/
  inWriting : Bool := true
  /-- The authority entrusts the execution of works or the provision and management of services
      (not a mere authorisation to use public property: *Promoimpresa*, C-458/14). -/
  entrustsWorksOrServices : Bool := true
  /-- Art. 5(1): the consideration is the right to exploit, alone or with a payment. -/
  rightToExploit : Bool := true
  /-- Art. 5(1) second subparagraph: demand risk transferred. -/
  demandRisk : Bool := true
  /-- Art. 5(1) second subparagraph: supply risk transferred. -/
  supplyRisk : Bool := false
  /-- Under normal operating conditions the operator is guaranteed to recoup its investments
      and costs (for instance by a minimum revenue guarantee). -/
  recoupGuaranteed : Bool := false
  /-- The potential estimated loss is merely nominal or negligible. -/
  lossNegligible : Bool := false
  /-- The risk is limited from the outset by public-law rules (regulated tariffs, compulsory
      connection). Irrelevant to the classification (*WAZV Gotha*, C-206/08). -/
  riskLimitedFromOutset : Bool := false
  deriving Repr

/-- Art. 5(1) second subparagraph: transfer of an operating risk. -/
def operatingRisk (a : Arrangement) : Bool :=
  (a.demandRisk || a.supplyRisk) && !a.recoupGuaranteed && !a.lossNegligible

/-- Outcome of the classification under Art. 5(1). -/
inductive Classification where
  /-- A works or services concession within Art. 5(1). -/
  | concession (k : Kind)
  /-- A public contract (Directive 2014/24/EU or 2014/25/EU), not a concession: no right to
      exploit or no operating risk transferred. -/
  | publicContract
  /-- Neither: no written contract for pecuniary interest procuring works or services. -/
  | outside
  deriving DecidableEq, Repr

/-- Art. 5(1): classification of an arrangement. -/
def classify (a : Arrangement) : Classification :=
  if a.pecuniaryInterest && a.inWriting && a.entrustsWorksOrServices then
    if a.rightToExploit && operatingRisk a then .concession a.kind else .publicContract
  else .outside

/-- Art. 5(1): a guarantee of recoupment under normal operating conditions excludes a
    concession. -/
theorem guaranteed_not_concession (a : Arrangement) (h : a.recoupGuaranteed = true) (k : Kind) :
    classify a ≠ .concession k := by
  unfold classify operatingRisk
  rw [h]
  split <;> simp

/-- Art. 5(1): a merely nominal or negligible potential loss excludes a concession. -/
theorem negligible_not_concession (a : Arrangement) (h : a.lossNegligible = true) (k : Kind) :
    classify a ≠ .concession k := by
  unfold classify operatingRisk
  rw [h]
  split <;> simp

/-- Art. 5(1): without any demand or supply risk there is no concession. -/
theorem no_risk_not_concession (a : Arrangement) (hd : a.demandRisk = false)
    (hs : a.supplyRisk = false) (k : Kind) : classify a ≠ .concession k := by
  unfold classify operatingRisk
  rw [hd, hs]
  split <;> simp

/-- *WAZV Gotha*, C-206/08: a risk that is very limited from the outset by public-law rules does
    not change the classification under Art. 5(1). -/
theorem limited_risk_irrelevant (a : Arrangement) (b : Bool) :
    classify { a with riskLimitedFromOutset := b } = classify a := rfl

/-- *Promoimpresa*, C-458/14 and C-67/15 (recital 15 of the Directive): an authorisation to
    exercise an activity on public land that procures no works or services is not a concession
    within Art. 5(1). -/
theorem authorisation_outside (a : Arrangement) (h : a.entrustsWorksOrServices = false) :
    classify a = .outside := by
  simp [classify, h]

/-- Art. 5(1): non-vacuity witness: a toll motorway with demand risk is a works concession. -/
theorem toll_motorway_concession : classify { kind := .works } = .concession .works := by decide

/-! ## Threshold and value (Arts. 8 and 9) -/

/-- Art. 8(1) as amended by Delegated Regulation (EU) 2023/2497, applicable in 2024 and 2025. -/
def threshold2024 : Nat := 5538000

/-- Art. 8(1) as amended by Delegated Regulation (EU) 2025/2151, applicable in 2026 and 2027. -/
def threshold2026 : Nat := 5404000

/-- Art. 9(1): the threshold applicable on a date (revised every two years with effect from
    1 January). `none` outside 2024 to 2027. -/
def thresholdAt (d : Date) : Option Nat :=
  if d.year = 2024 ∨ d.year = 2025 then some threshold2024
  else if d.year = 2026 ∨ d.year = 2027 then some threshold2026
  else none

/-- Art. 8(1) and Art. 4(a) of Directive 2014/24/EU: the concessions threshold equals the
    works threshold of Directive 2014/24/EU in both bienniums. -/
theorem threshold_eq_works :
    threshold2026 = thresholds2026.works ∧ threshold2024 = thresholds2024.works := by decide

/-- Art. 9(1): the revised threshold is rounded down to the nearest thousand euros. -/
def roundDownThousand (x : Nat) : Nat := x / 1000 * 1000

/-- Art. 9(1): both thresholds are whole thousands of euros. -/
theorem thresholds_rounded :
    roundDownThousand threshold2026 = threshold2026 ∧
    roundDownThousand threshold2024 = threshold2024 := by decide

/-- Art. 1(1) and Art. 8(1): the Directive applies to a concession whose value is "equal to or
    greater than" the threshold `t`. -/
def inScope (t v : Nat) : Bool := decide (t ≤ v)

/-- Art. 8(1): a concession below the threshold is outside the Directive. -/
theorem below_threshold_out (t v : Nat) (h : v < t) : inScope t v = false := by
  simp [inScope]; omega

/-- Art. 8(1): a concession exactly at the threshold is inside the Directive. -/
theorem at_threshold_in (t : Nat) : inScope t t = true := by simp [inScope]

/-- The elements of the estimated value under Art. 8(2) and (3), in euros net of VAT, over the
    whole duration. -/
structure Estimate where
  /-- Art. 8(2): turnover in consideration for the works and services and incidental supplies,
      not listed below. -/
  turnover : Nat := 0
  /-- Art. 8(3)(a): any option and any extension of the duration. -/
  options : List Nat := []
  /-- Art. 8(3)(b): fees and fines paid by users (other than those collected on behalf of the
      awarder). -/
  userFees : Nat := 0
  /-- Art. 8(3)(c): payments or financial advantages from public authorities, including public
      service compensation and investment subsidies. -/
  publicPayments : Nat := 0
  /-- Art. 8(3)(d): grants and other financial advantages from third parties. -/
  thirdPartyGrants : Nat := 0
  /-- Art. 8(3)(e): sales of assets which are part of the concession. -/
  assetSales : Nat := 0
  /-- Art. 8(3)(f): supplies and services made available by the awarder. -/
  suppliedByAwarder : Nat := 0
  /-- Art. 8(3)(g): prizes or payments to candidates or tenderers. -/
  prizes : Nat := 0
  deriving Repr

/-- Art. 8(2) and (3): the estimated value of the concession. -/
def Estimate.value (e : Estimate) : Nat :=
  e.turnover + Value.total e.options + e.userFees + e.publicPayments + e.thirdPartyGrants +
    e.assetSales + e.suppliedByAwarder + e.prizes

/-- Art. 8(3)(a): adding an option or an extension never lowers the estimate. -/
theorem value_le_addOption (e : Estimate) (o : Nat) :
    e.value ≤ { e with options := o :: e.options }.value := by
  simp [Estimate.value, Value.total]

/-- Art. 8(2) third subparagraph: where the value at the time of award is more than 20 % higher
    than the estimate, the valid estimate is the value at award. -/
def validValue (estimated atAward : Nat) : Nat :=
  if 120 * estimated < 100 * atAward then atAward else estimated

/-- Art. 8(1) and (2): the concession is covered, on the valid estimate. -/
def covered (t estimated atAward : Nat) : Bool := inScope t (validValue estimated atAward)

/-- Art. 8(2): the valid estimate is never below the estimate made when the notice was sent. -/
theorem estimate_le_validValue (e a : Nat) : e ≤ validValue e a := by
  unfold validValue; split <;> omega

/-- Art. 8(2): a concession estimated above the threshold stays covered whatever its value at
    award. -/
theorem covered_of_estimate (t e a : Nat) (h : t ≤ e) : covered t e a = true := by
  have := estimate_le_validValue e a
  simp [covered, inScope]; omega

/-- Art. 8(2): an underestimate does not escape the Directive when the award value is more than
    20 % higher and reaches the threshold. -/
theorem covered_of_overrun (t e a : Nat) (h1 : 120 * e < 100 * a) (h2 : t ≤ a) :
    covered t e a = true := by
  simp [covered, inScope, validValue, h1, h2]

/-- Art. 8(2): an overrun of 20 % or less keeps the original estimate (exactly 20 % is not
    "more than 20 % higher"): a EUR 5 000 000 estimate awarded at EUR 6 000 000 stays outside
    the 2026 threshold, at EUR 6 000 001 it is inside. -/
theorem overrun_boundary :
    covered threshold2026 5000000 6000000 = false ∧
    covered threshold2026 5000000 6000001 = true := by decide

/-! ### Lots and no splitting (Art. 3(1), Art. 8(4) to (6)) -/

/-- Art. 8(5): the total estimated value of all lots. -/
def aggregate (lots : List Nat) : Nat := Value.total lots

/-- Art. 8(4) to (6): a lot is covered when the aggregate of all lots of the proposed work or
    service reaches the threshold. Only where the subdivision into separate concessions is
    justified by objective reasons (Art. 8(4)) is each concession assessed on its own value. -/
def lotCovered (t : Nat) (lots : List Nat) (objectiveReasons : Bool) (lot : Nat) : Bool :=
  if objectiveReasons then inScope t lot else inScope t (aggregate lots)

/-- Art. 8(4) and (6), no splitting: without objective reasons, every lot of a project whose
    aggregate value reaches the threshold is covered, however small the lot. -/
theorem no_splitting (t : Nat) (lots : List Nat) (lot : Nat) (h : t ≤ aggregate lots) :
    lotCovered t lots false lot = true := by
  simp [lotCovered, inScope, h]

/-- Art. 8(4) to (6): witness: three lots of EUR 2 000 000 are each below the 2026 threshold but
    together above it, so each is covered; with objective reasons for separate concessions none
    is. -/
theorem three_lots :
    inScope threshold2026 2000000 = false ∧
    lotCovered threshold2026 [2000000, 2000000, 2000000] false 2000000 = true ∧
    lotCovered threshold2026 [2000000, 2000000, 2000000] true 2000000 = false := by decide

/-! ## Exclusions (Arts. 10 to 17 and 25) -/

/-- The service exclusions of Art. 10(8)(a) to (h). -/
inductive ServiceExclusion where
  /-- Art. 10(8)(a): acquisition or rental of land, buildings or other immovable property. -/
  | land
  /-- Art. 10(8)(b): programme material and broadcasting time. -/
  | media
  /-- Art. 10(8)(c): arbitration and conciliation services. -/
  | arbitration
  /-- Art. 10(8)(d): the legal services listed in points (i) to (v). -/
  | legal
  /-- Art. 10(8)(e): financial services on securities, central bank services, EFSF and ESM. -/
  | financial
  /-- Art. 10(8)(f): loans. -/
  | loans
  /-- Art. 10(8)(g): civil defence, civil protection and danger prevention by non-profit
      organisations (listed CPV codes, except patient transport ambulance services). -/
  | civilDefence
  /-- Art. 10(8)(h): political campaign services awarded by a political party. -/
  | politicalCampaign
  deriving DecidableEq, Repr

/-- The water subject matters of Art. 12. -/
inductive WaterSubject where
  /-- Art. 12(1)(a): providing or operating fixed drinking-water networks. -/
  | network
  /-- Art. 12(1)(b): supplying drinking water to such networks. -/
  | supply
  /-- Art. 12(2)(a): hydraulic engineering, irrigation or land drainage connected with an
      Art. 12(1) activity, with the volume of drinking water and the total volume. -/
  | hydraulic (drinking total : Nat)
  /-- Art. 12(2)(b): disposal or treatment of sewage connected with an Art. 12(1) activity. -/
  | sewage
  deriving DecidableEq, Repr

/-- Art. 14: a joint venture formed by contracting entities. -/
structure JointVenture where
  /-- Formed exclusively by contracting entities for an Annex II activity. -/
  exclusivelyEntities : Bool
  /-- Years for which the joint venture is set up to carry out the activity. -/
  activityYears : Nat
  /-- Years for which the founding instrument binds the members to stay. -/
  membershipYears : Nat
  deriving Repr

/-- Art. 14: the conditions: the joint venture is set up for at least three years and its
    members are bound for at least the same period (read as the period for which it is set up;
    see the Assumptions). -/
def JointVenture.ok (j : JointVenture) : Bool :=
  j.exclusivelyEntities && decide (3 ≤ j.activityYears) &&
    decide (j.activityYears ≤ j.membershipYears)

/-- Art. 14, the other reading: members bound for at least three years only. It accepts a
    joint venture set up for ten years whose members are bound for three, which the reading of
    `JointVenture.ok` rejects. -/
theorem jointVenture_readings :
    JointVenture.ok ⟨true, 10, 3⟩ = false ∧
    (true && decide (3 ≤ 10) && decide (3 ≤ 3)) = true := by decide

/-- The public-public situations of Art. 17. -/
inductive PublicPublic where
  /-- Art. 17(1) and (3): in-house award to a controlled person (sole or joint control), with
      the yearly activities and the private capital. -/
  | inHouse (c : InHouse.Control) (ys : List InHouse.YearActivity) (pc : InHouse.PrivateCapital)
  /-- Art. 17(2): award by the controlled person to its controller or to a sister person, with
      the private capital of the awardee. -/
  | reverse (pc : InHouse.PrivateCapital)
  /-- Art. 17(4): cooperation between authorities or entities, with the yearly activities on the
      open market and in total. -/
  | cooperation (commonObjectives publicInterestOnly : Bool) (market total : List Nat)
  deriving Repr

/-- Art. 17(1) to (5): the conditions are met. Art. 17 has the same wording as Art. 12 of
    Directive 2014/24/EU ("more than 80 %", "less than 20 %", three-year average). -/
def PublicPublic.ok : PublicPublic → Bool
  | .inHouse c ys pc => InHouse.inHouse c ys pc
  | .reverse pc => pc != .other
  | .cooperation co pi m t => InHouse.cooperation co pi m t

/-- Art. 13(4) and (5): at least 80 % of the average total turnover of the affiliated
    undertaking over the preceding three years derives from services (or works) for the
    contracting entity and its affiliates. -/
def affiliatedTest (ys : List InHouse.YearActivity) : Bool :=
  decide (80 * InHouse.sumTotal ys ≤ 100 * InHouse.sumFor ys)

/-- The facts relevant to the exclusions of Arts. 10 to 17. All default to "not applicable". -/
structure Facts where
  kind : Kind
  awarder : Awarder
  /-- Art. 10(1) first subparagraph: services concession awarded to a contracting authority or
      an Art. 7(1)(a) entity (or association) on the basis of an exclusive right. -/
  exclusiveRightPublic : Bool := false
  /-- Art. 10(1) second subparagraph: services concession awarded on the basis of an exclusive
      right granted under Union sectoral law for an Annex II activity. -/
  exclusiveRightSectoral : Bool := false
  /-- Art. 10(3): air transport under an operating licence, or public passenger transport within
      Regulation 1370/2007. -/
  transport : Bool := false
  /-- Art. 10(4): procedures of an international agreement or organisation, or full financing by
      an international organisation or financing institution. -/
  internationalRules : Bool := false
  /-- Art. 10(5) to (7): defence and security exclusions. -/
  defenceSecurity : Bool := false
  /-- Art. 10(8): the service exclusion invoked, if any. -/
  serviceExclusion : Option ServiceExclusion := none
  /-- Art. 10(9): lottery services awarded on the basis of an exclusive right. -/
  lottery : Bool := false
  /-- Art. 10(10): activity of a contracting entity in a third country without physical use of
      a network or area within the Union. -/
  thirdCountry : Bool := false
  /-- Art. 11: principal purpose of providing public communications networks or services. -/
  electronicCommunications : Bool := false
  /-- Art. 12: water subject matter, if any. -/
  water : Option WaterSubject := none
  /-- Art. 13: award to an affiliated undertaking, with its yearly turnover. -/
  affiliated : Option (List InHouse.YearActivity) := none
  /-- Art. 14: award by or to a joint venture of contracting entities. -/
  jointVenture : Option JointVenture := none
  /-- Art. 16: the activity is directly exposed to competition (Art. 35 of Directive
      2014/25/EU). -/
  exposedToCompetition : Bool := false
  /-- Art. 17: public-public situation, if any. -/
  publicPublic : Option PublicPublic := none
  deriving Repr

/-- The articles under which a concession may be excluded (Arts. 10 to 14, 16 and 17). -/
inductive Ground where
  /-- Art. 10. -/
  | art10
  /-- Art. 11. -/
  | art11
  /-- Art. 12. -/
  | art12
  /-- Art. 13. -/
  | art13
  /-- Art. 14. -/
  | art14
  /-- Art. 16. -/
  | art16
  /-- Art. 17. -/
  | art17
  deriving DecidableEq, Repr

/-- Art. 10: one of its exclusions applies. Art. 10(1), (8) and (9) concern services concessions
    only; Art. 10(10) concessions of contracting entities only. -/
def art10Applies (f : Facts) : Bool :=
  (f.kind == .services && (f.exclusiveRightPublic || f.exclusiveRightSectoral)) ||
  f.transport || f.internationalRules || f.defenceSecurity ||
  (f.kind == .services && (f.serviceExclusion.isSome || f.lottery)) ||
  (f.awarder.isEntity && f.thirdCountry)

/-- Art. 12(1) and (2): the water exclusion applies; for Art. 12(2)(a) the drinking water must be
    more than 20 % of the total volume. -/
def WaterSubject.excluded : WaterSubject → Bool
  | .network | .supply | .sewage => true
  | .hydraulic d t => decide (20 * t < 100 * d)

/-- Arts. 10 to 17: the exclusions that apply. Arts. 13, 14 and 16 concern contracting entities
    only; Art. 17 contracting authorities and Art. 7(1)(a) entities only. -/
def grounds (f : Facts) : List Ground :=
  (if art10Applies f then [.art10] else []) ++
  (if f.electronicCommunications then [.art11] else []) ++
  (if (f.water.map WaterSubject.excluded).getD false then [.art12] else []) ++
  (if f.awarder.isEntity && (f.affiliated.map affiliatedTest).getD false then [.art13] else []) ++
  (if f.awarder.isEntity && (f.jointVenture.map JointVenture.ok).getD false then [.art14]
    else []) ++
  (if f.awarder.isEntity && f.exposedToCompetition then [.art16] else []) ++
  (if f.awarder.publicSector && (f.publicPublic.map PublicPublic.ok).getD false then [.art17]
    else [])

/-- Arts. 10 to 17: the concession is excluded from the Directive. -/
def excluded (f : Facts) : Bool := !(grounds f).isEmpty

/-- Art. 13(3): a contracting authority can never rely on the affiliated-undertaking
    exclusion, whatever the turnover. -/
theorem art13_entities_only (f : Facts) (h : f.awarder = .contractingAuthority) :
    Ground.art13 ∉ grounds f := by
  simp [grounds, h, Awarder.isEntity]

/-- Art. 10(8): the service exclusions never exclude a works concession by themselves. -/
theorem art10_8_services_only (f : Facts) (h : f.kind = .works)
    (hr : f.transport = false ∧ f.internationalRules = false ∧ f.defenceSecurity = false)
    (ht : f.thirdCountry = false) : art10Applies f = false := by
  simp [art10Applies, h, hr.1, hr.2.1, hr.2.2, ht]

/-- Art. 12(2)(a): exactly 20 % of drinking water is not "more than 20 %". -/
theorem hydraulic_exactly_20 (t : Nat) : (WaterSubject.hydraulic (20 * t) (100 * t)).excluded =
    false := by
  simp [WaterSubject.excluded]; omega

/-- Arts. 13 and 17 contrasted: an undertaking with exactly 80 % of its activity for the
    controlling contracting entity passes the affiliated test of Art. 13(4) ("at least 80 %") but
    fails the in-house test of Art. 17(1)(b) ("more than 80 %"). -/
theorem exactly_80_art13_not_art17 :
    affiliatedTest [⟨80, 100⟩, ⟨80, 100⟩, ⟨80, 100⟩] = true ∧
    InHouse.activityTest [⟨80, 100⟩, ⟨80, 100⟩, ⟨80, 100⟩] = false := by decide

/-- Art. 25: the Directive applies to research and development service concessions only for the
    listed CPV codes, where the benefits accrue exclusively to the awarder for its own affairs
    and the service is wholly remunerated by it. -/
def rdCovered (cpvListed exclusiveBenefit whollyRemunerated : Bool) : Bool :=
  cpvListed && exclusiveBenefit && whollyRemunerated

/-! ## Remedies by reference (Arts. 46 and 47) -/

/-- The remedies directive applicable to a concession. -/
inductive Remedies where
  /-- Directive 89/665/EEC, as amended by Art. 46 (concessions of contracting authorities). -/
  | dir89_665
  /-- Directive 92/13/EEC, as amended by Art. 47 (concessions of contracting entities). -/
  | dir92_13
  deriving DecidableEq, Repr

/-- Arts. 46(1) and 47(1): Directive 89/665/EEC applies to concessions of contracting authorities
    unless excluded under Arts. 10, 11, 12, 17 and 25; Directive 92/13/EEC applies to concessions
    of contracting entities unless excluded under Arts. 10, 12, 13, 14, 16, 17 and 25. `rdOut` is
    an exclusion under Art. 25. `none` for a concession outside both. -/
def remedies (f : Facts) (rdOut : Bool) : Option Remedies :=
  let gs := grounds f
  if f.awarder.isEntity then
    if rdOut || gs.any (fun g => g != .art11) then none else some .dir92_13
  else
    if rdOut || gs.any (fun g => g == .art10 || g == .art11 || g == .art12 || g == .art17) then
      none
    else some .dir89_665

/-- Art. 46(2) and Art. 47(2) (Art. 2a(2) of Directives 89/665 and 92/13): minimum standstill in
    calendar days after the award decision is sent: 10 days by fax or electronic means, 15 days
    by other means (or 10 days from receipt). -/
def standstillDays (electronic : Bool) : Nat := if electronic then 10 else 15

/-- Arts. 46 and 47: a concession of a contracting authority that no exclusion covers is subject
    to Directive 89/665/EEC. -/
theorem remedies_authority (f : Facts) (h : f.awarder = .contractingAuthority)
    (hg : grounds f = []) : remedies f false = some .dir89_665 := by
  simp [remedies, h, hg, Awarder.isEntity]

/-! ## Duration (Art. 18) -/

/-- Art. 18: the duration of a concession, in months (`none` for an unlimited duration), and the
    time, in months, a concessionaire could reasonably be expected to take to recoup the initial
    and later investments together with a return on invested capital. -/
structure Duration where
  months : Option Nat
  recoupMonths : Nat
  deriving Repr

/-- Art. 18(1) and (2): the duration is limited, and above five years does not exceed the
    recoupment time. -/
def Duration.ok (d : Duration) : Bool :=
  match d.months with
  | none => false
  | some m => decide (m ≤ 60) || decide (m ≤ d.recoupMonths)

/-- Art. 18(1): an unlimited concession is never lawful. -/
theorem unlimited_never (r : Nat) : (Duration.mk none r).ok = false := rfl

/-- Art. 18(2): a concession of five years or less needs no recoupment justification. -/
theorem five_years_ok (m r : Nat) (h : m ≤ 60) : (Duration.mk (some m) r).ok = true := by
  simp [Duration.ok, h]

/-- Art. 18(2): a concession lasting more than five years is lawful only if its duration does not
    exceed the recoupment time. -/
theorem long_requires_recoup (m r : Nat) (h60 : 60 < m) (h : (Duration.mk (some m) r).ok = true) :
    m ≤ r := by
  simp [Duration.ok] at h; omega

/-- Art. 18(2) (recital 52): any duration not exceeding the recoupment time is lawful; shorter
    concessions are always possible. -/
theorem within_recoup_ok (m r : Nat) (h : m ≤ r) : (Duration.mk (some m) r).ok = true := by
  simp [Duration.ok, h]

/-- Art. 18(2): witness: a 30-year motorway concession is lawful with a 32-year recoupment time
    and unlawful with a 28-year one. -/
theorem motorway_duration :
    (Duration.mk (some 360) 384).ok = true ∧ (Duration.mk (some 360) 336).ok = false := by decide

/-! ## Social services, reserved concessions and notices (Arts. 19, 24, 31 to 34, 40) -/

/-- Art. 19: concessions for the social and other specific services of Annex IV are subject only
    to Art. 31(3) and Arts. 32, 46 and 47: in particular no concession notice and no minimum time
    limits of Art. 39. -/
def fullRegime (annexIV : Bool) : Bool := !annexIV

/-- Art. 24: reserved concessions: at least 30 % of the employees of the workshop, operator or
    programme are disabled or disadvantaged workers. -/
def reservedEligible (disadvantaged employees : Nat) : Bool :=
  decide (30 * employees ≤ 100 * disadvantaged)

/-- Art. 31(4)(a) to (d): reasons why only one operator can perform the concession. -/
inductive SoleOperator where
  /-- Art. 31(4)(a): unique work of art or artistic performance. -/
  | art
  /-- Art. 31(4)(b): absence of competition for technical reasons. -/
  | technical
  /-- Art. 31(4)(c): an exclusive right. -/
  | exclusiveRight
  /-- Art. 31(4)(d): intellectual property rights and other exclusive rights. -/
  | ipRights
  deriving DecidableEq, Repr

/-- The notice by which the intention to award is made known (Art. 31). -/
inductive Notice where
  /-- Art. 31(1): concession notice. -/
  | concessionNotice
  /-- Art. 31(3): prior information notice for Annex IV services. -/
  | priorInformation
  /-- Art. 31(4) and (5): no notice required. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 31(1), (3) to (5): the notice required. For points (b) to (d) of Art. 31(4), no
    reasonable alternative may exist and the absence of competition may not be artificial
    (`noAlternative`). `priorFailed`: Art. 31(5), no (suitable) applications or tenders in a prior
    procedure, initial conditions not substantially altered. -/
def noticeRequired (annexIV : Bool) (sole : Option SoleOperator) (noAlternative priorFailed : Bool) :
    Notice :=
  if annexIV then .priorInformation
  else
    let soleOk := match sole with
      | some .art => true
      | some _ => noAlternative
      | none => false
    if soleOk || priorFailed then .none else .concessionNotice

/-- Art. 31(4) second subparagraph: technical reasons do not dispense with the notice where a
    reasonable alternative exists. -/
theorem technical_needs_no_alternative :
    noticeRequired false (some .technical) false false = .concessionNotice := by decide

/-- Art. 32(1): the award notice is sent not later than 48 days after the award (as a day
    number, under Regulation 1182/71). -/
def awardNoticeDeadline (hol : List Date) (award : Date) : Nat :=
  periodEnd hol award (.days 48)

/-- Art. 33(2): notices are published not later than five days after they are sent. -/
def publicationDeadline (hol : List Date) (sent : Date) : Nat :=
  periodEnd hol sent (.days 5)

/-- Art. 40(1) second subparagraph: on written request, a tenderer with an admissible tender is
    informed of the characteristics and relative advantages of the selected tender within
    15 days of receipt. -/
def debriefDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.days 15)

/-- Art. 34(3): additional information requested in good time is supplied not later than six
    days before the deadline for tenders (day number). -/
def lastInfoDay (deadline : Date) : Nat := deadline.toDays - 6

/-! ## Time limits (Art. 39) -/

/-- The stages with a minimum time limit under Art. 39. -/
inductive Stage where
  /-- Art. 39(3): applications, `withTenders` if they include tenders; from the sending of the
      concession notice. -/
  | applications (withTenders : Bool)
  /-- Art. 39(4): initial tenders in a procedure in successive stages; from the sending of the
      invitation to tender. -/
  | initialTenders
  deriving DecidableEq, Repr

/-- The stage concerns tenders (for Art. 34(2) and Art. 39(5)). -/
def Stage.tenders : Stage → Bool
  | .applications w => w
  | .initialTenders => true

/-- Art. 39(3) to (5): minimum time limit in days; `electronic` if the awarder accepts electronic
    submission of tenders under Art. 29. -/
def minDays (s : Stage) (electronic : Bool) : Nat :=
  let base := match s with
    | .applications _ => 30
    | .initialTenders => 22
  if electronic && s.tenders then base - 5 else base

/-- Facts that shorten or lengthen the time limit (Art. 39(2), (5) and Art. 34(2)). -/
structure Options where
  /-- Art. 39(5): electronic submission of tenders accepted. -/
  electronic : Bool := false
  /-- Art. 39(2): a site visit or on-the-spot inspection of documents is needed. -/
  siteVisit : Bool := false
  /-- Art. 34(2): some concession documents are not available electronically. -/
  documentsNotElectronic : Bool := false
  deriving Repr

/-- Art. 39 with Art. 34(2): the deadline fixed complies with the minimum time limit counted
    under Regulation 1182/71 from the day the notice or invitation was sent. Where Art. 39(2) or
    Art. 34(2) applies, the deadline must be later than the minimum. -/
def compliant (hol : List Date) (s : Stage) (o : Options) (sent deadline : Date) : Bool :=
  let e := TimeLimits.earliestDeadline hol sent (minDays s o.electronic)
  if o.siteVisit || (o.documentsNotElectronic && s.tenders) then decide (e < deadline.toDays)
  else decide (e ≤ deadline.toDays)

/-- Art. 39(3) to (5): no minimum time limit is below 17 days. -/
theorem minDays_ge_17 (s : Stage) (e : Bool) : 17 ≤ minDays s e := by
  cases s with
  | applications w => cases w <;> cases e <;> decide
  | initialTenders => cases e <;> decide

/-- Art. 39(3): applications without tenders always have 30 days, whatever the means of
    submission. -/
theorem applications_30 (e : Bool) : minDays (.applications false) e = 30 := by
  cases e <;> rfl

/-- Art. 39(3) and (5): the time limit counted from the concession notice is never below
    25 days. -/
theorem applications_ge_25 (w e : Bool) : 25 ≤ minDays (.applications w) e := by
  cases w <;> cases e <;> decide

/-- Art. 39(3) to (5): the standard limits and the electronic reduction of five days. -/
theorem standard_limits :
    minDays (.applications true) false = 30 ∧ minDays .initialTenders false = 22 ∧
    minDays (.applications true) true = 25 ∧ minDays .initialTenders true = 17 := by decide

/-- Art. 39(5): electronic submission never lengthens a time limit. -/
theorem electronic_le (s : Stage) : minDays s true ≤ minDays s false := by
  cases s with
  | applications w => cases w <;> decide
  | initialTenders => decide

/-- Art. 39: a compliant deadline leaves at least the minimum number of days after the sending of
    the notice or invitation. -/
theorem compliant_ge (hol : List Date) (s : Stage) (o : Options) (sent deadline : Date)
    (h : compliant hol s o sent deadline = true) :
    sent.toDays + minDays s o.electronic ≤ deadline.toDays := by
  have hp := days_le_periodEnd hol sent (minDays s o.electronic)
  unfold compliant TimeLimits.earliestDeadline at h
  split at h <;> simp at h <;> omega

/-- Art. 39(2): with a site visit, a compliant deadline is strictly later than the earliest
    deadline the minimum time limit would allow. -/
theorem siteVisit_strict (hol : List Date) (s : Stage) (o : Options) (sent deadline : Date)
    (hs : o.siteVisit = true) (h : compliant hol s o sent deadline = true) :
    TimeLimits.earliestDeadline hol sent (minDays s o.electronic) < deadline.toDays := by
  simpa [compliant, hs] using h

/-! ## Procedural guarantees and award (Arts. 37, 38 and 41) -/

/-- An award criterion (Art. 41). -/
structure Criterion where
  /-- Art. 41(3): importance, as a weight. -/
  weight : Nat
  /-- Art. 41(1): objective, complying with the principles of Art. 3. -/
  objective : Bool := true
  /-- Art. 41(2): linked to the subject matter, not conferring unrestricted freedom of choice. -/
  linked : Bool := true
  /-- Art. 41(2) second subparagraph: accompanied by requirements allowing verification. -/
  verifiable : Bool := true
  deriving Repr

/-- Art. 41(3): a list of weights in descending order (Helper). -/
def descending : List Nat → Bool
  | a :: b :: rest => decide (b ≤ a) && descending (b :: rest)
  | _ => true

/-- Art. 41(1) to (3): the award criteria are valid: objective, linked, verifiable and listed in
    descending order of importance. -/
def criteriaValid (cs : List Criterion) : Bool :=
  cs.all (fun c => c.objective && c.linked && c.verifiable) && descending (cs.map (·.weight))

/-- Art. 41(3) second subparagraph: after reordering the criteria for an innovative solution, a
    new concession notice (time limit of Art. 39(3)) is needed where the criteria were published
    with the notice, otherwise a new invitation to tender (Art. 39(4)). -/
def reorderStage (publishedInNotice : Bool) : Stage :=
  if publishedInNotice then .applications true else .initialTenders

/-- A tender, with its assessment under Arts. 37(1) and 41. -/
structure Tender where
  name : String
  /-- Art. 37(1)(a): the tender meets the minimum requirements. -/
  meetsMinimum : Bool := true
  /-- Art. 37(1)(b) and Art. 38(1): the tenderer meets the conditions for participation. -/
  meetsConditions : Bool := true
  /-- Art. 37(1)(c): the tenderer is excluded under Art. 38(4) to (7), subject to Art. 38(9). -/
  excluded : Bool := false
  /-- Art. 41(1): score for the overall economic advantage under the published criteria. -/
  score : Nat
  deriving Repr

/-- Art. 37(1)(a) to (c): the tender may be awarded the concession. -/
def Tender.eligible (t : Tender) : Bool := t.meetsMinimum && t.meetsConditions && !t.excluded

/-- Art. 41(1): the tender with the highest score (the earliest on a tie). Helper for
    `winner`. -/
def best : List Tender → Option Tender
  | [] => none
  | t :: ts =>
    match best ts with
    | none => some t
    | some b => some (if t.score < b.score then b else t)

/-- Art. 37(1) and Art. 41(1): the concession goes to the eligible tender with the highest score
    for the overall economic advantage. -/
def winner (ts : List Tender) : Option Tender := best (ts.filter Tender.eligible)

/-- Helper for Art. 37(1): the best tender is one of the tenders. -/
theorem best_mem : ∀ (l : List Tender) (w : Tender), best l = some w → w ∈ l
  | [], _, h => by simp [best] at h
  | t :: ts, w, h => by
    simp only [best] at h
    split at h
    · simp at h; simp [h]
    · rename_i b hb
      simp at h
      split at h
      · exact List.mem_cons_of_mem _ (h ▸ best_mem ts b hb)
      · simp [h]

/-- Helper for Art. 41(1): the best tender scores at least as much as every tender. -/
theorem best_max : ∀ (l : List Tender) (w : Tender), best l = some w → ∀ t ∈ l, t.score ≤ w.score
  | [], _, h => by simp [best] at h
  | t :: ts, w, h => by
    simp only [best] at h
    intro u hu
    split at h
    · rename_i hn
      simp at h; subst h
      rcases List.mem_cons.1 hu with rfl | hu
      · exact Nat.le_refl _
      · cases ts with
        | nil => simp at hu
        | cons x xs =>
          exfalso
          simp only [best] at hn
          split at hn <;> simp at hn
    · rename_i b hb
      have ih := best_max ts b hb
      simp at h
      rcases List.mem_cons.1 hu with rfl | hu
      · split at h <;> (subst h; omega)
      · have := ih u hu
        split at h <;> (subst h; omega)

/-- Art. 37(1): the concession is never awarded to an ineligible tender (one that fails the
    minimum requirements or the conditions for participation, or an excluded tenderer). -/
theorem winner_eligible (ts : List Tender) (w : Tender) (h : winner ts = some w) :
    w.eligible = true := by
  have := best_mem _ w h
  simp [List.mem_filter] at this
  simpa [Tender.eligible] using this.2

/-- Art. 41(1): the winner has the highest score among the eligible tenders. -/
theorem winner_max (ts : List Tender) (w : Tender) (h : winner ts = some w) (t : Tender)
    (ht : t ∈ ts) (he : t.eligible = true) : t.score ≤ w.score :=
  best_max _ w h t (List.mem_filter.2 ⟨ht, he⟩)

/-- Art. 37(6): the elements that may not change during negotiations. -/
structure Terms where
  /-- Subject matter of the concession (as an identifier). -/
  subjectMatter : Nat
  /-- Award criteria, as their weights in order. -/
  criteria : List Nat
  /-- Minimum requirements (as identifiers). -/
  minimumRequirements : List Nat
  deriving DecidableEq, Repr

/-- Art. 37(6): negotiations are lawful only if the subject matter, the award criteria and the
    minimum requirements are unchanged. -/
def negotiationLawful (before after : Terms) : Bool := before == after

/-- Grounds for exclusion of an economic operator (Art. 38). -/
inductive ExclusionGround where
  /-- Art. 38(4): conviction by final judgment (criminal organisation, corruption, fraud,
      terrorism, money laundering, child labour and trafficking). -/
  | conviction
  /-- Art. 38(5) first subparagraph: breach of tax or social security obligations established by
      a final and binding decision. -/
  | taxEstablished
  /-- Art. 38(5) second subparagraph: breach demonstrated by other means. -/
  | taxDemonstrated
  /-- Art. 38(7)(a) to (i): discretionary grounds. -/
  | discretionary
  deriving DecidableEq, Repr

/-- Art. 38(4), (5), (6) and (9): the awarder must exclude the operator. Mandatory exclusion binds
    only contracting authorities and Art. 7(1)(a) entities; self-cleaning (Art. 38(9)) does not
    cover tax breaches, which end on payment or a binding arrangement (Art. 38(5) third
    subparagraph); Member States may derogate for overriding public-interest reasons
    (Art. 38(6)). -/
def mustExclude (aw : Awarder) (g : ExclusionGround)
    (selfCleaning taxRegularised publicInterestDerogation : Bool) : Bool :=
  match g with
  | .conviction => aw.publicSector && !selfCleaning && !publicInterestDerogation
  | .taxEstablished => aw.publicSector && !taxRegularised && !publicInterestDerogation
  | .taxDemonstrated | .discretionary => false

/-- Art. 38(10): maximum period of exclusion where no final judgment sets it and no
    self-cleaning: five years from the conviction (Art. 38(4)), three years from the event
    (Art. 38(7)). -/
def maxExclusionYears : ExclusionGround → Option Nat
  | .conviction => some 5
  | .discretionary => some 3
  | _ => none

/-- Art. 38(4) third subparagraph: contracting entities other than Art. 7(1)(a) entities may, but
    need not, exclude. -/
theorem private_entity_never_must (aw : Awarder) (h : aw.publicSector = false)
    (g : ExclusionGround) (s r d : Bool) : mustExclude aw g s r d = false := by
  cases g <;> simp [mustExclude, h]

/-- Art. 38(9): self-cleaning does not lift the mandatory exclusion for an established tax
    breach. -/
theorem selfCleaning_not_tax :
    mustExclude .contractingAuthority .taxEstablished true false false = true := by decide

/-! ## Subcontracting (Art. 42) -/

/-- Art. 42(3): the awarder must require the concessionaire to name its subcontractors for works
    concessions and for services provided at a facility under its oversight; not for suppliers
    (Member States may extend the obligation, not modelled). -/
def subcontractorInfoRequired (k : Kind) (atFacility supplier : Bool) : Bool :=
  !supplier && (k == .works || atFacility)

/-- Art. 42(4)(b): where the awarder verifies the subcontractors, it must require the replacement
    of one in a compulsory ground for exclusion (Art. 38(4), (5) first subparagraph). -/
def mustReplaceSubcontractor (verified : Bool) (g : ExclusionGround) : Bool :=
  verified && (g == .conviction || g == .taxEstablished)

/-! ## Modification during the term (Art. 43) -/

/-- The concession being modified (Art. 43). -/
structure Concession where
  kind : Kind
  awarder : Awarder
  /-- Value of the initial concession. -/
  initialValue : Nat
  /-- Art. 43(3): updated value under an indexation clause, if any. -/
  indexedValue : Option Nat := none
  /-- Art. 43(3) second sentence: average inflation in the Member State since the award, in
      basis points, used where there is no indexation clause. -/
  inflationBp : Nat := 0
  deriving Repr

/-- Art. 43(3): the reference value: the indexed value, or the initial value updated for average
    inflation (rounded down to the euro). -/
def Concession.reference (c : Concession) : Nat :=
  match c.indexedValue with
  | some v => v
  | none => c.initialValue * (10000 + c.inflationBp) / 10000

/-- Art. 43(3): without an indexation clause the reference value is never below the initial
    value. -/
theorem reference_ge_initial (c : Concession) (h : c.indexedValue = none) :
    c.initialValue ≤ c.reference := by
  simp only [Concession.reference, h]
  apply (Nat.le_div_iff_mul_le (by decide)).2
  exact Nat.mul_le_mul_left _ (Nat.le_add_right _ _)

/-- Art. 43(1)(b) and (c): the 50 % cap applies only to concessions awarded by a contracting
    authority for an activity other than those of Annex II (an awarder pursuing an Annex II
    activity is a contracting entity, Art. 6(1) and 7(1)). -/
def capApplies (c : Concession) : Bool := c.awarder == .contractingAuthority

/-- Art. 43(1)(b) and (c): the increase is within 50 % of the reference value, where the cap
    applies; the cap is assessed per modification. -/
def withinHalf (c : Concession) (increase : Nat) : Bool :=
  !capApplies c || decide (100 * increase ≤ 50 * c.reference)

/-- Art. 43(2): de minimis: the net cumulative value of the successive modifications is below
    both the Art. 8 threshold `t` and 10 % of the value of the initial concession (updated under
    Art. 43(3)), and the overall nature is not altered. Unlike Art. 72(2) of Directive
    2014/24/EU, the percentage is 10 % for works as well. -/
def deMinimis (t : Nat) (c : Concession) (mods : List Int) (altersNature : Bool) : Bool :=
  !altersNature && decide (Modification.netValue mods < t) &&
  decide (100 * Modification.netValue mods < 10 * c.reference)

/-- Art. 43(1) and (2): the modification is allowed without a new award procedure. The grounds
    are those of `Modification.Ground`, whose points (a) to (e) have the same structure in
    Art. 43(1). -/
def allowed (t : Nat) (c : Concession) : Modification.Ground → Bool
  | .reviewClause clear alters => clear && !alters
  | .additional cannot inconv inc => cannot && inconv && withinHalf c inc
  | .unforeseen unf alters inc => unf && !alters && withinHalf c inc
  | .replacement ok => ok
  | .notSubstantial md a b sc nc => !(md || a || b || sc || nc)
  | .deMinimis mods alters => deMinimis t c mods alters

/-- Art. 43(5): a new concession award procedure is required. -/
def needsNewProcedure (t : Nat) (c : Concession) (g : Modification.Ground) : Bool :=
  !allowed t c g

/-- Art. 43(2): a modification within the de minimis limits never needs a new procedure, without
    checking the conditions of Art. 43(4). -/
theorem deMinimis_no_new_procedure (t : Nat) (c : Concession) (mods : List Int)
    (h1 : Modification.netValue mods < t) (h2 : 100 * Modification.netValue mods < 10 * c.reference) :
    needsNewProcedure t c (.deMinimis mods false) = false := by
  simp [needsNewProcedure, allowed, deMinimis, h1, h2]

/-- Art. 43(2): the de minimis safe harbour stays below the threshold and below 10 % of the
    reference value. -/
theorem deMinimis_bounds (t : Nat) (c : Concession) (mods : List Int) (a : Bool)
    (h : deMinimis t c mods a = true) :
    Modification.netValue mods < t ∧ 100 * Modification.netValue mods < 10 * c.reference := by
  simp [deMinimis] at h
  exact ⟨h.1.2, h.2⟩

/-- Art. 43(1)(b) and (c): under the cap, each increase is at most half the reference value. -/
theorem allowed_half (t : Nat) (c : Concession) (hc : capApplies c = true) (x y : Bool)
    (inc : Nat)
    (h : allowed t c (.additional x y inc) = true ∨ allowed t c (.unforeseen x y inc) = true) :
    2 * inc ≤ c.reference := by
  rcases h with h | h <;> simp [allowed, withinHalf, hc] at h <;> omega

/-- Art. 43(1)(b) and (c): concessions of contracting entities have no 50 % cap: any additional
    works or services meeting conditions (i) and (ii) are allowed, whatever their value. -/
theorem entity_no_cap (t : Nat) (c : Concession) (hc : c.awarder ≠ .contractingAuthority)
    (inc : Nat) : allowed t c (.additional true true inc) = true := by
  simp [allowed, withinHalf, capApplies, hc]

/-- Art. 43(1)(b) and (c), counterexample: the 50 % cap applies to each modification, not to
    their sum. Three successive modifications of 40 % are each allowed, yet together they add
    120 % of the initial value (the Directive forbids such a sequence only where it aims at
    circumvention, which is a finding). -/
theorem half_per_modification :
    let c : Concession := { kind := .works, awarder := .contractingAuthority,
                            initialValue := 10000000 }
    allowed threshold2026 c (.additional true true 4000000) = true ∧
    allowed threshold2026 c (.unforeseen true false 4000000) = true ∧
    c.reference < 4000000 + 4000000 + 4000000 := by decide

/-- Art. 43(2), by contrast, is cumulative: two modifications that are each de minimis are not
    de minimis together. -/
theorem deMinimis_cumulative :
    let c : Concession := { kind := .services, awarder := .contractingAuthority,
                            initialValue := 8000000 }
    deMinimis threshold2026 c [500000] false = true ∧
    deMinimis threshold2026 c [500000, 500000] false = false := by decide

/-- Art. 43(2) compared with Art. 72(2) of Directive 2014/24/EU: for a EUR 20 000 000 works
    contract, a EUR 2 900 000 modification is de minimis under 2014/24 (15 %) but not under
    2014/23 (10 %). -/
theorem deMinimis_stricter_than_2014_24 :
    let c : Concession := { kind := .works, awarder := .contractingAuthority,
                            initialValue := 20000000 }
    Modification.allowed thresholds2026 Modification.roadContract
      (.deMinimis [2900000] false) = true ∧
    allowed threshold2026 c (.deMinimis [2900000] false) = false := by decide

/-- Art. 43(4): a modification meeting one of the four presumptions is never allowed as
    non-substantial. -/
theorem presumption_substantial (t : Nat) (c : Concession) (md a b sc nc : Bool)
    (h : a = true ∨ b = true ∨ sc = true ∨ nc = true) :
    allowed t c (.notSubstantial md a b sc nc) = false := by
  rcases h with h | h | h | h <;> simp [allowed, h]

/-! ## Termination (Art. 44) -/

/-- The facts relevant to termination under Art. 44. -/
structure TerminationFacts where
  /-- Art. 44(a): a modification took place that required a new procedure under Art. 43. -/
  unlawfulModification : Bool := false
  /-- Art. 44(b): the ground for exclusion in which the concessionaire was at the time of
      award, if any. -/
  groundAtAward : Option ExclusionGround := none
  /-- Art. 44(c): the Court of Justice found an infringement under Art. 258 TFEU in the award. -/
  infringementFound : Bool := false
  deriving Repr

/-- Art. 44(a) to (c): the awarder must have the possibility to terminate the concession. Point
    (b) covers only the convictions of Art. 38(4). -/
def mayTerminate (f : TerminationFacts) : Bool :=
  f.unlawfulModification || f.groundAtAward == some .conviction || f.infringementFound

/-- Art. 44(a) with Art. 43(5): a modification that needed a new procedure is a ground for
    termination. -/
theorem modification_termination (t : Nat) (c : Concession) (g : Modification.Ground)
    (h : allowed t c g = false) :
    mayTerminate { unlawfulModification := needsNewProcedure t c g } = true := by
  simp [mayTerminate, needsNewProcedure, h]

/-- Art. 44(b): a tax breach at the time of award (Art. 38(5)) is not by itself a ground for
    termination. -/
theorem tax_not_termination :
    mayTerminate { groundAtAward := some .taxEstablished } = false := by decide

/-- Art. 55 of 32014L0023: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art55Addressees : List String := ["Member States"]

end EuLaw.Procurement.Concessions
