import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.Population2026

/-!
# Investment, reform-support and euro-protection programmes (Treaty chapter 10)

Seven acts, each in its own namespace:

* `InvestEU`: Regulation (EU) 2021/523 establishing the InvestEU Programme, OJ L 107,
  26.3.2021, p. 30, as amended by Regulations (EU) 2024/795 (STEP, in force 1 March 2024),
  2025/2088 (reporting, OJ L 21.10.2025) and 2025/2005 (the "InvestEU Omnibus", OJ L
  23.12.2025, in force 24 December 2025). Latest consolidated version 02021R0523-20251224.
* `EFSI`: Regulation (EU) 2015/1017 (European Fund for Strategic Investments), as amended by
  Regulations (EU) 2017/2396 ("EFSI 2.0"), 2021/523 (Art. 36, new Art. 11a) and 2025/2005
  (Art. 2). Latest consolidated version 02015R1017-20251224.
* `TSI`: Regulation (EU) 2021/240 establishing a Technical Support Instrument, OJ L 57,
  18.2.2021, p. 1. Never amended.
* `SRSP`: Regulation (EU) 2017/825 on the Structural Reform Support Programme for 2017 to 2020,
  OJ L 129, 19.5.2017, p. 1, as amended by Regulation (EU) 2018/1671 (consolidated
  02017R0825-20181113).
* `PSLF`: Regulation (EU) 2021/1229 on the public sector loan facility under the Just Transition
  Mechanism, OJ L 274, 30.7.2021, p. 1. Never amended.
* `WBFacility`: Regulation (EU) 2024/1449 on establishing the Reform and Growth Facility for the
  Western Balkans, OJ L, 2024/1449, 24.5.2024. Never amended.
* `Pericles`: Council Regulation (EU) 2021/1696 extending to the non-participating Member States
  the application of Regulation (EU) 2021/840 (Pericles IV), OJ L 336, 23.9.2021, p. 1.

All texts were retrieved from CELLAR on 10 December 2026 (original and consolidated versions,
SPARQL for the amendment links).

## Legal status on 10 December 2026

* 2021/523 InvestEU: in force. The Omnibus 2025/2005 raised the EU guarantee for the EU
  compartment from EUR 26 152 310 073 to EUR 29 052 310 073 (the MFF part of Art. 4(2) from
  EUR 11 327 310 073 to EUR 14 227 310 073; the NextGenerationEU part stays EUR 14 825 000 000),
  the Chapters VI and VII envelope from EUR 430 million to EUR 470 million, the EIB Group
  advisory allocation from EUR 300 million to EUR 330 million, the EIB Group portion of Art. 13(4)
  and Annex I, and introduced the "InvestEU financial instrument" (Arts. 10a, 16, 19(2a)) and the
  combination of legacy portfolios (Art. 7(4) to (7)). STEP 2024/795 did not change the guarantee
  amount (it added Art. 3(1)(h), the non pro rata attribution of Art. 7(3) and the 31 August 2026
  contract deadline of Art. 13(7)).
  Correction to the brief: "EU guarantee EUR 26,2 bn" is the pre-Omnibus figure; since
  24 December 2025 it is EUR 29,05 bn. The 40 % provisioning rate is unchanged.
* 2015/1017 EFSI: in force (no repeal; CELLAR end of validity 9999-12-31). The investment period
  ended on 31 December 2020 (approvals) and contracts had to be signed by 31 December 2022
  (Art. 9(3)); the legacy guarantee portfolio still runs and the Omnibus 2025/2005 amended
  Arts. 11a, 16 and 22 so that released EFSI guarantee can back InvestEU operations. Not spent.
* 2021/240 TSI: in force, never amended; programme period 2021 to 2027.
* 2017/825 SRSP: spent. Its programme period ran from 20 May 2017 to 31 December 2020 (Art. 1);
  it was not formally repealed (Regulation 2021/240 contains no repeal article), but its
  successor, the TSI, provides in Art. 19(1) that actions initiated on or before 31 December 2020
  continue to be governed by Regulation 2017/825 until completion. The ex post evaluation was due
  by 31 December 2021. CELLAR still flags it in force.
* 2021/1229 PSLF: in force, never amended. CELLAR links the Commission proposal COM(2024) 100
  (amending 2021/522, 2021/1057, 2021/1060, 2021/1139, 2021/1229 and 2021/1755 as regards the
  amounts of funds); CELLAR records no amending act of 2021/1229.
* 2024/1449 Western Balkans Facility: in force, never amended; period 2024 to 2027.
* 2021/1696: in force, applies from 1 January 2021 (retroactively); it is a two-article Council
  act under Art. 352 TFEU and is not itself an investment act (it extends the euro anti-counterfeiting
  programme Pericles IV, Regulation 2021/840, to the Member States without the euro).
* Pending, not modelled: the MFF 2028-2034 package of July 2025, in particular the proposal for a
  European Competitiveness Fund (procedure 2025/0555(COD)), which would take over InvestEU-type
  budgetary guarantees from 2028; still in negotiation in 2026.

## Arithmetic and assumptions

* Amounts are natural numbers of euros. Percentages are applied exactly without division where
  possible (`100 * a ≤ p * x`); otherwise rounded down, which is documented at each place.
* Dates are `EuLaw.Time.Date`; month periods use `Date.addMonths` (Reg. 1182/71 Art. 3(2)(c)
  without the Art. 3(4) extension, which concerns acts of parties, not these programme deadlines).
* Whether an operation meets the qualitative conditions (market failure, additionality, Union
  policy objective, consistency with investment guidelines, ...) is an input.
-/

namespace EuLaw.Programmes.Investment

open EuLaw.Time

/-- At least `p` % of `x`, exactly. -/
def atLeastPct (a x p : Nat) : Bool := 100 * a ≥ p * x

/-- At most `p` % of `x`, exactly. -/
def atMostPct (a x p : Nat) : Bool := 100 * a ≤ p * x

/-- Whether `d` lies in the closed interval `[a, b]`. -/
def within (a b d : Date) : Bool := decide (a ≤ d) && decide (d ≤ b)

/-! ## InvestEU (Regulation (EU) 2021/523 as amended) -/

namespace InvestEU

/-- Art. 3(2) and Art. 8(1): the four specific objectives, one per policy window. -/
inductive Objective where
  /-- Art. 3(2)(a), Art. 8(1)(a): sustainable infrastructure. -/
  | infrastructure
  /-- Art. 3(2)(b), Art. 8(1)(b): research, innovation and digitisation. -/
  | research
  /-- Art. 3(2)(c), Art. 8(1)(c): SMEs (and small mid-caps). -/
  | sme
  /-- Art. 3(2)(d), Art. 8(1)(d): social investment and skills. -/
  | social
  deriving DecidableEq, Repr

/-- All objectives / policy windows. -/
def objectives : List Objective := [.infrastructure, .research, .sme, .social]

/-- The successive texts of the amounts of Arts. 4, 11 and 13 and Annex I. -/
inductive Version where
  /-- Original text, applicable from 1 January 2021. -/
  | original
  /-- As amended by STEP Regulation 2024/795 (in force 1 March 2024): amounts unchanged. -/
  | step2024
  /-- As amended by the Omnibus Regulation 2025/2005 (in force 24 December 2025). -/
  | omnibus2025
  deriving DecidableEq, Repr

/-- The version applicable on a given day (from 1 January 2021). -/
def versionAt (d : Date) : Version :=
  if d < ⟨2024, 3, 1⟩ then .original
  else if d < ⟨2025, 12, 24⟩ then .step2024
  else .omnibus2025

/-- Art. 37: entry into force on the day of publication (26 March 2021), application from
    1 January 2021. -/
def entryIntoForce : Date := ⟨2021, 3, 26⟩
/-- Art. 37: date of application. -/
def applicationDate : Date := ⟨2021, 1, 1⟩

/-- Art. 4(1), first subparagraph: the EU guarantee for the EU compartment, in euros. -/
def guarantee : Version → Nat
  | .original | .step2024 => 26152310073
  | .omnibus2025 => 29052310073

/-- Art. 4(2), first subparagraph: the part for NextGenerationEU measures (Regulation 2020/2094).
-/
def ngeuPart : Nat := 14825000000

/-- Art. 4(2), second subparagraph: the part for the Art. 3(2) objectives under the MFF. -/
def mffPart : Version → Nat
  | .original | .step2024 => 11327310073
  | .omnibus2025 => 14227310073

/-- Art. 4(2): the two parts add up exactly to the EU guarantee of Art. 4(1). -/
theorem guarantee_parts (v : Version) : ngeuPart + mffPart v = guarantee v := by
  cases v <;> decide

/-- The Omnibus increase: EUR 2 900 000 000, all on the MFF part ("EUR 2,9 billion" in its
    recitals). -/
theorem omnibus_increase :
    guarantee .omnibus2025 - guarantee .step2024 = 2900000000 ∧
    mffPart .omnibus2025 - mffPart .step2024 = 2900000000 := by decide

/-- Art. 4(1): the provisioning rate, in percent (40 %). -/
def provisioningRatePct : Nat := 40

/-- Art. 4(1): the provisioning, rounded down to the euro. -/
def provisioning (v : Version) : Nat := guarantee v * provisioningRatePct / 100

/-- The provisioning amounts: EUR 10 460 924 029 (original), EUR 11 620 924 029 (Omnibus), each
    rounded down from a fractional amount. -/
theorem provisioning_values :
    provisioning .original = 10460924029 ∧ provisioning .omnibus2025 = 11620924029 := by decide

/-- Art. 29(6): a delegated act may adjust the 40 % rate "by up to 15 %". Two readings: relative
    (40 % times 0,85 to 1,15, so 34 % to 46 %) or in percentage points (25 % to 55 %). Rates in
    basis points. -/
inductive AdjustReading where
  | relative
  | points
  deriving DecidableEq, Repr

/-- Art. 29(6): whether an adjusted rate (basis points) is within the delegation. -/
def adjustedRateOk : AdjustReading → Nat → Bool
  | .relative, r => 3400 ≤ r && r ≤ 4600
  | .points, r => 2500 ≤ r && r ≤ 5500

/-- The relative reading is the stricter one: every rate it allows is allowed by the other. -/
theorem relative_stricter (r : Nat) (h : adjustedRateOk .relative r = true) :
    adjustedRateOk .points r = true := by
  simp [adjustedRateOk] at *
  omega

/-- Annex I in the original text (unchanged by STEP), in euros. -/
def annexOriginal : Objective → Nat
  | .infrastructure => 9887682891
  | .research => 6575653460
  | .sme => 6906732440
  | .social => 2782241282

/-- Annex I: indicative distribution of the EU guarantee per objective ("up to"), in euros. -/
def annex : Version → Objective → Nat
  | .original, o => annexOriginal o
  | .step2024, o => annexOriginal o
  | .omnibus2025, .infrastructure => 10984116831
  | .omnibus2025, .research => 7304820214
  | .omnibus2025, .sme => 7672612166
  | .omnibus2025, .social => 3090760862

/-- Annex I adds up exactly to the EU guarantee in every version. -/
theorem annex_sum (v : Version) : (objectives.map (annex v)).sum = guarantee v := by
  cases v <;> decide

/-- Annex I: sustainable infrastructure has the largest indicative amount, social investment the
    smallest. -/
theorem annex_order (v : Version) (o : Objective) :
    annex v .social ≤ annex v o ∧ annex v o ≤ annex v .infrastructure := by
  cases v <;> cases o <;> decide

/-- Art. 4(2), fourth subparagraph: the Commission may depart from each Annex I amount by up to
    15 %. A distribution is lawful when each objective is within 85 % to 115 % of its Annex I
    amount and the total does not exceed the guarantee. -/
def distributionOk (v : Version) (alloc : Objective → Nat) : Bool :=
  (objectives.map alloc).sum ≤ guarantee v &&
  objectives.all (fun o => atLeastPct (alloc o) (annex v o) 85 && atMostPct (alloc o) (annex v o) 115)

/-- The indicative distribution itself is lawful. -/
theorem annex_distributionOk (v : Version) : distributionOk v (annex v) = true := by
  cases v <;> decide

/-- Since Annex I exhausts the guarantee, any upward departure for one objective must be offset
    by a downward departure elsewhere: no distribution can raise every objective. -/
theorem no_uniform_increase (v : Version) (alloc : Objective → Nat)
    (h : distributionOk v alloc = true) (hup : ∀ o, annex v o ≤ alloc o) :
    ∀ o, alloc o = annex v o := by
  have hs := annex_sum v
  simp only [distributionOk, Bool.and_eq_true, decide_eq_true_eq] at h
  have h1 := h.1
  have a1 := hup .infrastructure; have a2 := hup .research; have a3 := hup .sme
  have a4 := hup .social
  simp [objectives] at h1 hs
  intro o; cases o <;> omega

/-- Art. 13(4): the 75 % of the EU guarantee granted to the EIB Group, as stated in euros. -/
def eibPortion : Version → Nat
  | .original | .step2024 => 19614232554
  | .omnibus2025 => 21789232555

/-- Art. 13(4): the EIB Group's aggregate financial contribution, in euros. -/
def eibContribution : Version → Nat
  | .original | .step2024 => 4903558139
  | .omnibus2025 => 5447308139

/-- Art. 13(4): the stated EIB portion is 75 % of the guarantee, but rounded differently: down in
    the original text (EUR 19 614 232 554,75 written as ...554), up in the Omnibus text
    (EUR 21 789 232 554,75 written as ...555). -/
theorem eibPortion_rounding :
    eibPortion .original = 3 * guarantee .original / 4 ∧
    eibPortion .omnibus2025 = (3 * guarantee .omnibus2025 + 3) / 4 ∧
    eibPortion .omnibus2025 ≠ 3 * guarantee .omnibus2025 / 4 := by decide

/-- Art. 13(4): in both texts the EIB Group contribution is one quarter of its guarantee portion,
    rounded up (a 1:4 contribution-to-guarantee ratio). -/
theorem eibContribution_quarter (v : Version) :
    eibContribution v = (eibPortion v + 3) / 4 := by
  cases v <;> decide

/-- Art. 13(5): the remaining 25 % for other implementing partners. -/
def othersPortion (v : Version) : Nat := guarantee v - eibPortion v

/-- Art. 13(4) and (5): the two portions exhaust the guarantee, and the other partners' share is
    between 24,99 % and 25,01 % of it. -/
theorem portions_split (v : Version) :
    eibPortion v + othersPortion v = guarantee v ∧
    atLeastPct (othersPortion v) (guarantee v) 24 && atMostPct (othersPortion v) (guarantee v) 26 := by
  cases v <;> decide

/-- Art. 4(3): envelope for the Advisory Hub, the Portal and accompanying measures (Chapters VI
    and VII), in euros. -/
def advisoryEnvelope : Version → Nat
  | .original | .step2024 => 430000000
  | .omnibus2025 => 470000000

/-- Art. 11(1)(d)(i): the amount from that envelope allocated to the EIB Group for advisory
    initiatives and its operational tasks ("up to"). -/
def eibAdvisory : Version → Nat
  | .original | .step2024 => 300000000
  | .omnibus2025 => 330000000

/-- Art. 11(4) and (5): caps on EIB Group costs, in euros. -/
def eibPartnershipCostCap : Nat := 7000000
/-- Art. 11(5): cap for the EIB Group's advisory operational tasks. -/
def eibAdvisoryCostCap : Nat := 10000000

/-- Art. 11: the EIB Group's advisory allocation fits within the envelope and its operational
    costs fit within that allocation; the Omnibus increase of EUR 40 million goes for three
    quarters to the EIB Group. -/
theorem advisory_fits (v : Version) :
    eibAdvisory v ≤ advisoryEnvelope v ∧ eibAdvisoryCostCap ≤ eibAdvisory v := by
  cases v <;> decide

/-- Art. 8(8): implementing partners apply a target of at least 60 % of the investment under
    the sustainable infrastructure window contributing to climate and environment objectives. -/
def climateTargetMet (infraInvestment climateContribution : Nat) : Bool :=
  climateContribution ≤ infraInvestment && atLeastPct climateContribution infraInvestment 60

/-! ### Member State compartment (Arts. 10, 10a) -/

/-- Art. 10(2): default provisioning rate under the Member State compartment, adjustable up or
    down in each contribution agreement. -/
def msDefaultRatePct : Nat := 40

/-- Art. 10(5)(c): the Commission must inform the Member State when provisions fall below 20 %
    of the initial provisioning. -/
def mustInform (initial level : Nat) : Bool := 100 * level < 20 * initial

/-- Art. 10(5)(d): when provisions reach 10 % of the initial provisioning, the Member State
    provides, on request, up to 5 % of the initial provisioning. -/
def topUpTriggered (initial level : Nat) : Bool := 100 * level ≤ 10 * initial

/-- Art. 10(5)(d): the maximum top-up, rounded down. -/
def maxTopUp (initial : Nat) : Nat := initial * 5 / 100

/-- Art. 10(5): whenever the top-up is triggered, the Member State has already been informed. -/
theorem topUp_after_inform (initial level : Nat) (hpos : 0 < initial)
    (h : topUpTriggered initial level = true) : mustInform initial level = true := by
  simp [topUpTriggered, mustInform] at *
  omega

/-- Art. 10(5)(d): even after a top-up, provisions stay at most 15 % of the initial amount: the
    regulation caps the Member State's exposure rather than restoring the provisioning. -/
theorem topUp_bounded (initial level : Nat) (h : topUpTriggered initial level = true) :
    100 * (level + maxTopUp initial) ≤ 15 * initial := by
  simp [topUpTriggered, maxTopUp] at *
  omega

/-- Art. 10(4) and 10a(4): where no guarantee agreement is concluded within 12 months of the
    contribution agreement, the latter is terminated or prolonged by mutual agreement. -/
def terminationOrProlongationDue (contributionAgreement today : Date)
    (guaranteeAgreementConcluded : Bool) : Bool :=
  !guaranteeAgreementConcluded && decide (contributionAgreement.addMonths 12 < today)

/-! ### Time limits (Arts. 10a(5), 13(7), 29, 34) -/

/-- Art. 13(7) and 10a(5): end of the investment period. -/
def investmentPeriodEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 13(7), second subparagraph (as amended by STEP): deadline for signing contracts with
    final recipients or intermediaries; NextGenerationEU-funded operations (Art. 4(2), first
    subparagraph) by 31 August 2026, others by 31 December 2028. -/
def contractDeadline (ngeu : Bool) : Date :=
  if ngeu then ⟨2026, 8, 31⟩ else ⟨2028, 12, 31⟩

/-- Whether a contract signed on `d` meets the Art. 13(7) deadline. -/
def contractInTime (ngeu : Bool) (d : Date) : Bool := decide (d ≤ contractDeadline ngeu)

/-- Art. 13(7): the NGEU deadline is the earlier one; on 10 December 2026 it has passed. -/
theorem ngeu_deadline_passed :
    contractDeadline true < contractDeadline false ∧
    contractInTime true ⟨2026, 12, 10⟩ = false ∧ contractInTime false ⟨2026, 12, 10⟩ = true := by
  decide

/-- Art. 35(4): operations signed between 1 January 2021 and the guarantee agreement may be
    covered if indicated in the agreement, checked and approved by the Investment Committee. -/
def retroactiveCoverOk (signed : Date) (inAgreement policyCheckOrEib19 committeeApproved : Bool) :
    Bool :=
  decide (applicationDate ≤ signed) && inAgreement && policyCheckOrEib19 && committeeApproved

/-- Art. 29(2): interim evaluation deadline. -/
def interimEvaluation : Date := ⟨2024, 9, 30⟩
/-- Art. 29(3): final evaluation deadline. -/
def finalEvaluation : Date := ⟨2031, 12, 31⟩
/-- Art. 34(2): end of the delegation of power (tacitly extended unless opposed). -/
def delegationEnd : Date := ⟨2028, 12, 31⟩
/-- Art. 34(2): report on the delegation nine months before. -/
def delegationReport : Date := ⟨2028, 3, 31⟩

/-- Art. 34(2): the report date is nine months before the end of the delegation. -/
theorem delegationReport_nine_months : delegationReport.addMonths 9 = delegationEnd := by decide

/-! ### Definitions and thresholds (Arts. 2, 24, 28) -/

/-- An enterprise, by headcount and annual turnover in euros. -/
structure Firm where
  employees : Nat
  turnover : Nat
  deriving Repr

/-- Art. 2(21)(a) as replaced by the Omnibus: fewer than 250 employees and annual turnover not
    exceeding EUR 50 million. (Point (b), the Recommendation 2003/361 definition where State aid
    rules require it, is not modelled: it also admits a balance-sheet test.) -/
def isSME (f : Firm) : Bool := f.employees < 250 && f.turnover ≤ 50000000

/-- Art. 2(22): small mid-cap company: not an SME and up to 499 employees. -/
def isSmallMidCap (f : Firm) : Bool := !isSME f && f.employees ≤ 499

/-- Art. 2(21) and (22): the two categories are exclusive. -/
theorem sme_midcap_exclusive (f : Firm) : (isSME f && isSmallMidCap f) = false := by
  cases h : isSME f <;> simp [isSmallMidCap, h]

/-- A firm with 100 employees but EUR 60 million turnover is no SME under point (a), and is a
    small mid-cap: headcount alone does not decide. -/
theorem turnover_matters : isSME ⟨100, 60000000⟩ = false ∧ isSmallMidCap ⟨100, 60000000⟩ = true :=
  by decide

/-- Art. 24(6): the Investment Committee may not separately approve sub-projects below
    EUR 3 000 000. -/
def mayApproveSubprojectSeparately (size : Nat) : Bool := size ≥ 3000000

/-- Art. 28(1) (Omnibus): reduced KPI reporting for financing of final recipients not exceeding
    EUR 300 000. -/
def reducedReporting (amount : Nat) : Bool := amount ≤ 300000

/-! ### Eligibility (Arts. 5, 14) -/

/-- Art. 14(1): the four cumulative conditions on financing and investment operations. -/
structure Operation where
  /-- (a) Art. 209(2)(a) to (e) Financial Regulation: market failure, additionality, ... -/
  financialRegulationConditions : Bool
  /-- (b) Union policy objective and eligible area of the right window (Annex II). -/
  eligibleArea : Bool
  /-- (c) no excluded activity (Annex V, Section B). -/
  noExcludedActivity : Bool
  /-- (d) consistent with the investment guidelines. -/
  consistentWithGuidelines : Bool
  /-- Art. 8(5): not inconsistent with the climate objectives. -/
  climateConsistent : Bool
  deriving Repr

/-- Art. 14(1) with Art. 8(5): whether the InvestEU Fund may support the operation. -/
def Operation.eligible (o : Operation) : Bool :=
  o.financialRegulationConditions && o.eligibleArea && o.noExcludedActivity &&
  o.consistentWithGuidelines && o.climateConsistent

/-- Art. 14(3): where a final recipient (legal entity) is established. -/
inductive Establishment where
  /-- (a) a Member State or an overseas country or territory. -/
  | memberStateOrOCT
  /-- (b) a third country associated under Art. 5. -/
  | associated
  /-- (c) a third country to which a project of Art. 14(2)(a) extends. -/
  | projectExtension
  /-- (d) another third country. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 14(3): finance to the final recipient may be supported; for point (d) only where
    necessary to finance a project in a country of points (a) to (c). -/
def recipientOk (e : Establishment) (neededForEligibleProject : Bool) : Bool :=
  match e with
  | .other => neededForEligibleProject
  | _ => true

/-! ### EIF capital increase (Art. 33) and NGEU amounts (Art. 35(3)) -/

/-- Art. 33: up to 853 additional EIF shares of EUR 1 000 000 nominal value. -/
def eifShares : Nat := 853
/-- Art. 33: nominal value of an EIF share. -/
def eifShareNominal : Nat := 1000000
/-- Art. 33: maximum payment for the paid-in part and the share premium. -/
def eifMaxPayment : Nat := 375000000
/-- Art. 33: maximum subscribed but not paid-in part. -/
def eifMaxUnpaid : Nat := 682400000

/-- Art. 33: the unpaid part is exactly 80 % of the nominal value, so the paid-in part is 20 %
    (EUR 170,6 million) and at most EUR 204,4 million of the payment is share premium. -/
theorem eif_paid_in :
    eifMaxUnpaid * 100 = 80 * (eifShares * eifShareNominal) ∧
    eifShares * eifShareNominal - eifMaxUnpaid = 170600000 ∧
    eifMaxPayment - (eifShares * eifShareNominal - eifMaxUnpaid) = 204400000 := by decide

/-- Art. 35(3): NGEU amount of EUR 6 074 000 000 from Art. 2(2)(c) of Regulation 2020/2094. -/
def ngeuAmount : Nat := 6074000000
/-- Art. 35(3)(a): used for the provisioning of the EU guarantee. -/
def ngeuProvisioning : Nat := 5930000000
/-- Art. 35(3)(b): used for Chapters VI and VII measures. -/
def ngeuAdvisory : Nat := 142500000

/-- Art. 35(3): points (a) and (b) leave EUR 1 500 000 of the NGEU amount unassigned by this
    article. -/
theorem ngeu_residual : ngeuAmount - ngeuProvisioning - ngeuAdvisory = 1500000 := by decide

/-- The NGEU provisioning of EUR 5,93 billion is exactly 40 % of the NGEU part of the guarantee
    (EUR 14,825 billion). -/
theorem ngeu_provisioning_rate : ngeuProvisioning * 100 = provisioningRatePct * ngeuPart := by
  decide

end InvestEU

/-! ## EFSI (Regulation (EU) 2015/1017 as amended) -/

namespace EFSI

/-- Art. 11(1) (as amended by 2017/2396): the EU guarantee may not at any time exceed
    EUR 26 000 000 000. -/
def guaranteeCap : Nat := 26000000000

/-- Art. 11(1): aggregate net payments before 6 July 2018 capped at EUR 16 000 000 000. -/
def earlyPaymentCap : Nat := 16000000000

/-- Art. 11(1): date until which the lower cap applied. -/
def earlyCapEnd : Date := ⟨2018, 7, 6⟩

/-- Art. 11(1): whether aggregate net payments `paid` up to day `d` respect the caps. -/
def paymentsOk (d : Date) (paid : Nat) : Bool :=
  paid ≤ guaranteeCap && (decide (earlyCapEnd ≤ d) || paid ≤ earlyPaymentCap)

/-- Art. 11(3): full guarantee of EIB funding to the EIF: initial limit EUR 6,5 billion, which the
    Steering Board may raise up to EUR 9 billion; the EIB provides at least EUR 4 billion without
    coverage (no matching obligation above that). -/
def eifInitialLimit : Nat := 6500000000
/-- Art. 11(3): maximum adjusted limit. -/
def eifMaxLimit : Nat := 9000000000
/-- Art. 11(3): minimum uncovered EIB funding. -/
def eibUncoveredMin : Nat := 4000000000

/-- Art. 11(3): a limit fixed by the Steering Board is lawful. -/
def eifLimitOk (limit : Nat) : Bool := limit ≤ eifMaxLimit

/-- Art. 4(2)(a)(ii) (as amended): EIB contribution of no less than EUR 7,5 billion. -/
def eibContributionMin : Nat := 7500000000

/-- Art. 12(5): target amount of the guarantee fund: 35 % of total EU guarantee obligations,
    rounded down. -/
def targetAmount (obligations : Nat) : Nat := obligations * 35 / 100

/-- At the full EUR 26 billion, the target is EUR 9,1 billion. -/
theorem target_at_cap : targetAmount guaranteeCap = 9100000000 := by decide

/-- Art. 12(7): from 1 July 2018, if the fund falls below 50 % of the target amount, the
    Commission reports on exceptional measures. -/
def exceptionalReport (d : Date) (fund obligations : Nat) : Bool :=
  decide (⟨2018, 7, 1⟩ ≤ d) && 100 * fund < 50 * targetAmount obligations

/-- Art. 12(6)(b): a replenishment is paid in annual tranches over at most three years from
    year n+1. -/
def replenishmentYears (n : Nat) : List Nat := [n + 1, n + 2, n + 3]

/-- Art. 9(6): EIB may use the guarantee for unrecovered beneficiary expenses within 1 % of the
    total outstanding guarantee obligations. -/
def expensesOk (expenses outstanding : Nat) : Bool := atMostPct expenses outstanding 1

/-- Art. 9(2), last subparagraph: target of at least 40 % of EFSI financing under the
    infrastructure and innovation window for climate action (SME financing excluded). -/
def climateTargetMet (iiwFinancing climate : Nat) : Bool := atLeastPct climate iiwFinancing 40

/-- Art. 9(3)(a) and (b): end of the investment period (approvals). -/
def approvalEnd : Date := ⟨2020, 12, 31⟩
/-- Art. 9(3): contracts must be signed by this date. -/
def contractEnd : Date := ⟨2022, 12, 31⟩

/-- Art. 9(3): whether an EIB or EIF operation is covered by the EU guarantee in time. -/
def coveredInTime (approved contractSigned : Date) : Bool :=
  decide (approved ≤ approvalEnd) && decide (contractSigned ≤ contractEnd)

/-- On 10 December 2026 no new EFSI operation can be covered: the EFSI portfolio is legacy only
    (its released guarantee may be combined with InvestEU under Art. 11a). -/
theorem no_new_operations (contractSigned : Date) :
    coveredInTime ⟨2026, 12, 10⟩ contractSigned = false := by
  have : decide ((⟨2026, 12, 10⟩ : Date) ≤ approvalEnd) = false := by decide
  simp only [coveredInTime, this, Bool.false_and]

/-- Art. 11a (inserted by 2021/523, extended by 2025/2005): EFSI guarantee may cover operations
    combined under Art. 7(1) or 7(4) of Regulation 2021/523 from these dates. -/
def combinationFrom (omnibusCombination : Bool) : Date :=
  if omnibusCombination then ⟨2025, 12, 24⟩ else ⟨2021, 3, 26⟩

/-- EFSI's guarantee-fund target (35 %) is lower than InvestEU's provisioning rate (40 %). -/
theorem efsi_rate_below_investeu : 35 < InvestEU.provisioningRatePct := by decide

end EFSI

/-! ## Technical Support Instrument (Regulation (EU) 2021/240) -/

namespace TSI

/-- Art. 20: published 18 February 2021, in force the day after. -/
def entryIntoForce : Date := ⟨2021, 2, 19⟩

/-- Art. 1, Art. 6(1): the period covered by the budget. -/
def periodStart : Date := ⟨2021, 1, 1⟩
/-- Art. 6(1): end of the period. -/
def periodEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 6(1): financial envelope, current prices. Correction: EUR 864 000 000. -/
def envelope : Nat := 864000000

/-- Art. 9(1): requests are due by 31 October (unless a dedicated call says otherwise). -/
def requestDeadline (year : Nat) : Date := ⟨year, 10, 31⟩

/-- Art. 9(1) and 9(4): whether a request submitted on `d` is in time for that year's cycle;
    a dedicated call may set its own deadline. -/
def requestTimely (d : Date) (dedicatedCallDeadline : Option Date) : Bool :=
  match dedicatedCallDeadline with
  | some dl => decide (d ≤ dl)
  | none => decide (d ≤ requestDeadline d.year)

/-- Art. 9(3): the circumstances in which a request may be submitted. -/
inductive Circumstance where
  /-- (a) reforms on the Member State's own initiative. -/
  | ownInitiative
  /-- (b) economic governance, in particular country-specific recommendations. -/
  | economicGovernance
  /-- (c) economic adjustment programmes (Reg. 472/2013, Reg. 332/2002). -/
  | adjustmentProgramme
  /-- (d) recovery and resilience plans (Reg. 2021/241). -/
  | recoveryPlan
  deriving DecidableEq, Repr

/-- Art. 9(6): measures linked to recovery and resilience plans are identified separately in the
    cooperation and support plan. -/
def separatelyIdentified (c : Circumstance) : Bool := c == .recoveryPlan

/-- Art. 12(3): where a grant beneficiary may be established. -/
inductive Place where
  | memberState
  | eeaEfta
  | other
  deriving DecidableEq, Repr

/-- Art. 12(3): grants go to entities established in the Member States or EEA EFTA countries;
    the co-financing rate is up to 100 % of eligible costs. -/
def grantOk (p : Place) (grant eligibleCosts : Nat) : Bool :=
  p != .other && grant ≤ eligibleCosts

/-- Art. 12(7): special measures may take at most 30 % of the yearly allocation. -/
def specialMeasuresOk (yearlyAllocation special : Nat) : Bool :=
  atMostPct special yearlyAllocation 30

/-- Art. 12(7): a special measure ends within six months of its adoption. -/
def specialMeasureEnd (adopted : Date) : Date := adopted.addMonths 6

/-- Art. 10(2)(b): transmission of the cooperation and support plan to Parliament and Council
    no later than two months after implementation of the measures. -/
def transmissionDeadline (implemented : Date) : Date := implemented.addMonths 2

/-- Art. 16(1): mid-term evaluation. -/
def midTermEvaluation : Date := ⟨2025, 2, 20⟩
/-- Art. 16(2): ex post evaluation. -/
def expostEvaluation : Date := ⟨2030, 12, 31⟩

/-- Art. 19(1): technical support initiated on or before 31 December 2020 under Regulation
    2017/825 remains governed by it until completion. -/
def governedBySRSP (initiated : Date) : Bool := decide (initiated ≤ ⟨2020, 12, 31⟩)

/-- A special measure never exceeds the urgency reserve when the reserve is respected, and a
    measure of 30 % of the allocation is exactly at the limit. -/
theorem special_limit (y : Nat) : specialMeasuresOk y (y * 30 / 100) = true := by
  simp [specialMeasuresOk, atMostPct]
  omega

end TSI

/-! ## Structural Reform Support Programme (Regulation (EU) 2017/825), spent -/

namespace SRSP

/-- Art. 1: programme period. -/
def periodStart : Date := ⟨2017, 5, 20⟩
/-- Art. 1: end of the programme period. -/
def periodEnd : Date := ⟨2020, 12, 31⟩

/-- Art. 10(1), original text: EUR 142 800 000. -/
def envelopeOriginal : Nat := 142800000
/-- Art. 10(1) as amended by Regulation 2018/1671 (in force 13 November 2018). -/
def envelopeAmended : Nat := 222800000

/-- Art. 18 and 19 (amending Regulations 1303/2013 and 1305/2013): Commission technical assistance
    redeployed to the programme: up to EUR 112 233 000 from the ESI Funds and up to EUR 30 567 000
    from the EAFRD. -/
def esifTA : Nat := 112233000
/-- Art. 19: EAFRD technical assistance. -/
def eafrdTA : Nat := 30567000

/-- The original envelope was financed exactly by the two redeployments; Regulation 2018/1671
    added EUR 80 million. -/
theorem envelope_sources :
    esifTA + eafrdTA = envelopeOriginal ∧ envelopeAmended - envelopeOriginal = 80000000 := by
  decide

/-- Art. 7(1): requests by 31 October of a calendar year. -/
def requestDeadline (year : Nat) : Date := ⟨year, 10, 31⟩

/-- Art. 13(3): grants up to 100 % of eligible costs. -/
def grantOk (grant eligibleCosts : Nat) : Bool := grant ≤ eligibleCosts

/-- Art. 16(2): mid-term evaluation "by mid-2019", read as 30 June 2019. -/
def midTermEvaluation : Date := ⟨2019, 6, 30⟩
/-- Art. 16(2): ex post evaluation. -/
def expostEvaluation : Date := ⟨2020 + 1, 12, 31⟩

/-- Art. 17(2): the delegation ran from 20 May 2017 to 31 December 2020. -/
def delegationActive (d : Date) : Bool := within periodStart periodEnd d

/-- Status: whether new support could be programmed under the Regulation on day `d`. -/
def programmeOpen (d : Date) : Bool := within periodStart periodEnd d

/-- Status on 10 December 2026: spent. No new support, no delegation, all evaluation deadlines
    past; only actions initiated by 31 December 2020 remain governed by it (TSI Art. 19(1)). -/
theorem spent_2026 :
    programmeOpen ⟨2026, 12, 10⟩ = false ∧ delegationActive ⟨2026, 12, 10⟩ = false ∧
    expostEvaluation < ⟨2026, 12, 10⟩ ∧ TSI.governedBySRSP ⟨2020, 6, 1⟩ = true := by decide

end SRSP

/-! ## Public sector loan facility, Just Transition Mechanism (Regulation (EU) 2021/1229) -/

namespace PSLF

/-- Art. 23: in force on the twentieth day after publication (OJ L 274, 30.7.2021). -/
def entryIntoForce : Date := ⟨2021, 8, 19⟩

/-- Art. 23: the twentieth day following publication. -/
theorem entry_twentieth_day : (⟨2021, 7, 30⟩ : Date).addDays 20 = entryIntoForce := by decide

/-- Art. 5(1)(a): Union budget resources. -/
def unionBudget : Nat := 250000000
/-- Art. 5(2): maximum assigned revenue from repayments of legacy financial instruments
    (Annex I programmes). -/
def repaymentsMax : Nat := 275000000
/-- Art. 5(2): maximum assigned revenue from the surplus of the EFSI provisioning. -/
def efsiSurplusMax : Nat := 1000000000
/-- Art. 5(1)(b): maximum assigned revenue. -/
def assignedMax : Nat := 1275000000

/-- Art. 5(1) and (2): the two sources of assigned revenue add up to its maximum; the grant
    component can reach EUR 1 525 million (before contributions under Art. 5(3)). -/
theorem budget_sum :
    repaymentsMax + efsiSurplusMax = assignedMax ∧ unionBudget + assignedMax = 1525000000 := by
  decide

/-- The EFSI surplus earmarked here (EUR 1 billion) is less than 11 % of the EFSI guarantee fund
    target at the full guarantee (EUR 9,1 billion). -/
theorem efsi_surplus_share : 100 * efsiSurplusMax < 11 * EFSI.targetAmount EFSI.guaranteeCap := by
  decide

/-- Art. 5(5): technical and administrative assistance up to 2 % of the resources. -/
def taOk (resources ta : Nat) : Bool := atMostPct ta resources 2

/-- Art. 5(6): up to EUR 35 million for advisory support, of which at least EUR 10 million for
    the administrative capacity of beneficiaries. -/
def advisoryOk (advisory capacity : Nat) : Bool :=
  advisory ≤ 35000000 && capacity ≥ 10000000 && capacity ≤ advisory

/-- Art. 11(2): maximum grant rate relative to the finance partner's loan: 15 %, or 25 % for
    projects located in less developed regions. -/
def maxGrantPct (lessDeveloped : Bool) : Nat := if lessDeveloped then 25 else 15

/-- Art. 11(2): whether a grant respects the ceiling. -/
def grantOk (grant loan : Nat) (lessDeveloped : Bool) : Bool :=
  atMostPct grant loan (maxGrantPct lessDeveloped)

/-- Art. 11(2): a grant lawful outside less developed regions is lawful inside them. -/
theorem lessDeveloped_more_generous (g l : Nat) (h : grantOk g l false = true) :
    grantOk g l true = true := by
  simp [grantOk, atMostPct, maxGrantPct] at *
  omega

/-- Art. 11(2): the grant never exceeds a quarter of the loan, and no loan means no grant. -/
theorem grant_bounded (g l : Nat) (ld : Bool) (h : grantOk g l ld = true) :
    4 * g ≤ l ∧ (l = 0 → g = 0) := by
  cases ld <;> simp [grantOk, atMostPct, maxGrantPct] at h <;> omega

/-- Art. 7(2) and (3): the allocation rule for a call published on a given day. -/
inductive Allocation where
  /-- Calls published not later than 31 December 2025: national shares of Annex I to
      Regulation (EU) 2021/1056. -/
  | nationalShares
  /-- Calls published from 1 January 2026: Union-wide competition, no pre-allocation. -/
  | competitive
  deriving DecidableEq, Repr

/-- Art. 7(2) and (3). -/
def allocationFor (callPublished : Date) : Allocation :=
  if callPublished ≤ ⟨2025, 12, 31⟩ then .nationalShares else .competitive

/-- On 10 December 2026 new calls are competitive. -/
theorem competitive_2026 : allocationFor ⟨2026, 12, 10⟩ = .competitive := by decide

/-- Art. 9(1): a project and the facts deciding its eligibility. -/
structure Project where
  /-- (a) measurable impact on transition challenges, benefiting a territory of a territorial
      just transition plan (even if located elsewhere). -/
  measurableImpact : Bool
  /-- (b) support from another Union programme, other than advisory and technical assistance
      (Art. 9(2)). -/
  otherUnionSupport : Bool
  /-- (c) a loan from a finance partner under the Facility. -/
  financePartnerLoan : Bool
  /-- (d) revenue streams sufficient to cover the investment costs. -/
  sufficientRevenue : Bool
  /-- Art. 9(3): an activity excluded under Art. 9 of Regulation 2021/1056 (JTF). -/
  excludedActivity : Bool
  deriving Repr

/-- Art. 9: eligibility of a project. -/
def Project.eligible (p : Project) : Bool :=
  p.measurableImpact && !p.otherUnionSupport && p.financePartnerLoan && !p.sufficientRevenue &&
  !p.excludedActivity

/-- Art. 9(1)(d): a project that pays for itself is never eligible. -/
theorem revenue_excludes (p : Project) (h : p.sufficientRevenue = true) : p.eligible = false := by
  simp [Project.eligible, h]

/-- Art. 10: eligible applicants. -/
inductive Applicant where
  | publicLawBody
  | privateWithPublicServiceMission
  | privateOther
  deriving DecidableEq, Repr

/-- Art. 10: only public law bodies and private bodies entrusted with a public service mission,
    established in a Member State. -/
def applicantOk (a : Applicant) (inMemberState : Bool) : Bool := inMemberState && a != .privateOther

/-- Art. 12(1): the Commission may reduce or terminate the grant when the economically most
    significant contract envisaged has not been signed within two years of the grant agreement
    (not where the support is combined with loan schemes or no such contract is envisaged,
    Art. 12(2)). -/
def reductionPossible (grantSigned today : Date) (contractEnvisaged mainContractSigned : Bool) :
    Bool :=
  contractEnvisaged && !mainContractSigned && decide (grantSigned.addMonths 24 < today)

/-- Art. 16(3): annual implementation report due by 31 October, from 2022. -/
def annualReportDue (year : Nat) : Option Date :=
  if year ≥ 2022 then some ⟨year, 10, 31⟩ else none

/-- Art. 17(2): interim evaluation. -/
def interimEvaluation : Date := ⟨2025, 6, 30⟩
/-- Art. 17(3): final evaluation. -/
def finalEvaluation : Date := ⟨2031, 12, 31⟩
/-- Art. 19(2): end of the delegation. -/
def delegationEnd : Date := ⟨2028, 12, 31⟩

end PSLF

/-! ## Reform and Growth Facility for the Western Balkans (Regulation (EU) 2024/1449) -/

namespace WBFacility

/-- Art. 2(1): the six beneficiaries. -/
inductive Beneficiary where
  | albania
  | bosniaHerzegovina
  | kosovo
  | montenegro
  | northMacedonia
  | serbia
  deriving DecidableEq, Repr

/-- All beneficiaries. -/
def beneficiaries : List Beneficiary :=
  [.albania, .bosniaHerzegovina, .kosovo, .montenegro, .northMacedonia, .serbia]

/-- Art. 33: published 24 May 2024, in force the following day. -/
def entryIntoForce : Date := ⟨2024, 5, 25⟩

/-- Art. 6(1): overall cap on resources, 2024 to 2027. -/
def totalCap : Nat := 6000000000
/-- Art. 6(2): financial envelope (non-repayable). -/
def grantEnvelope : Nat := 2000000000
/-- Art. 6(3): loans available. -/
def loans : Nat := 4000000000

/-- Art. 6(2)(a) and (b): 98,5 % non-repayable support, 1,5 % technical assistance (basis
    points). -/
def grantSupport : Nat := grantEnvelope * 9850 / 10000
/-- Art. 6(2)(b). -/
def administrative : Nat := grantEnvelope * 150 / 10000

/-- Art. 6: grants and loans make up the overall cap; the split of the envelope is exact
    (EUR 1 970 million and EUR 30 million). -/
theorem budget_split :
    grantEnvelope + loans = totalCap ∧ grantSupport = 1970000000 ∧ administrative = 30000000 ∧
    grantSupport + administrative = grantEnvelope := by decide

/-- Art. 18(1): provisioning of the loans at 9 %, from the non-repayable envelope. -/
def provisioningPct : Nat := 9

/-- Art. 18(1): provisioning for the full loan amount (EUR 360 million). -/
def provisioning : Nat := loans * provisioningPct / 100

/-- Art. 6(5): at least 50 % of the overall amount through the WBIF. -/
def wbifMin : Nat := totalCap * 50 / 100

/-- Art. 6(5) and 18(1): with the loans fully made available, the WBIF must receive the whole net
    grant support (EUR 1 610 million) and at least EUR 1 390 million of loans. -/
theorem wbif_composition :
    provisioning = 360000000 ∧ grantSupport - provisioning = 1610000000 ∧
    wbifMin = 3000000000 ∧ wbifMin - (grantSupport - provisioning) = 1390000000 := by decide

/-- Art. 6(5): whether a WBIF channelling plan meets the 50 % floor and includes the entire net
    non-repayable support. -/
def wbifOk (grantsViaWbif loansViaWbif : Nat) : Bool :=
  grantsViaWbif == grantSupport - provisioning && grantsViaWbif + loansViaWbif ≥ wbifMin &&
  loansViaWbif ≤ loans

/-- Art. 6(5): a lawful plan channels at least EUR 1 390 million of loans through the WBIF. -/
theorem wbif_loans_floor (g l : Nat) (h : wbifOk g l = true) : l ≥ 1390000000 := by
  have hv : grantSupport - provisioning = 1610000000 := by decide
  have hw : wbifMin = 3000000000 := by decide
  simp only [wbifOk, hv, hw, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at h
  omega

/-- Art. 19(4): at least 37 % of the non-repayable support through the WBIF for climate. -/
def climateOk (wbifGrants climate : Nat) : Bool := atLeastPct climate wbifGrants 37

/-- Art. 20(1): pre-financing of up to 7 % of the total amount for the beneficiary. -/
def prefinancingOk (allocation requested : Nat) : Bool := atMostPct requested allocation 7

/-- Art. 17(3): loans have a maximum duration of 40 years from signature. -/
def loanMaturityOk (signed maturity : Date) : Bool := decide (maturity ≤ signed.addMonths (12 * 40))

/-- Art. 5(1): preconditions; (b) applies only to Serbia and Kosovo. -/
def preconditionsMet (b : Beneficiary) (democraticMechanisms normalisation : Bool) : Bool :=
  democraticMechanisms && (if b == .serbia || b == .kosovo then normalisation else true)

/-- Art. 5(1)(b): the normalisation condition is irrelevant for the other four. -/
theorem normalisation_only_serbia_kosovo (b : Beneficiary) (hb : b ≠ .serbia ∧ b ≠ .kosovo)
    (d : Bool) : preconditionsMet b d false = preconditionsMet b d true := by
  cases b <;> simp_all [preconditionsMet]

/-- Arts. 5, 12(3) and 21(2): a request is honoured only if preconditions and the general
    conditions (macro-financial stability, public financial management, budget transparency)
    are met, the payment conditions are fulfilled and earlier fulfilled steps are not reversed. -/
def releasable (preconditions generalConditions fulfilled notReversed : Bool) : Bool :=
  preconditions && generalConditions && fulfilled && notReversed

/-- Art. 5(4): failing preconditions blocks release irrespective of the payment conditions. -/
theorem precondition_blocks (g f n : Bool) : releasable false g f n = false := by
  simp [releasable]

/-- Art. 13(2)(e) (payment conditions planned by 31 August 2027) and Art. 21(6): amounts for
    conditions unfulfilled by 31 December 2028 are decommitted or cancelled. -/
def plannedBy : Date := ⟨2027, 8, 31⟩
/-- Art. 21(6). -/
def finalFulfilment : Date := ⟨2028, 12, 31⟩

/-- Art. 21(6): whether an amount remains due when the condition is fulfilled on `d`. -/
def stillDue (fulfilled : Date) : Bool := decide (fulfilled ≤ finalFulfilment)

/-- Art. 21(5): after an initial negative assessment, the beneficiary has 12 months (24 during
    the first year of implementation) to take the measures before a proportional reduction. -/
def reductionFrom (negative : Date) (firstYear : Bool) : Date :=
  negative.addMonths (if firstYear then 24 else 12)

/-- Art. 21(5): an example: a negative assessment on 15 March 2025 leads to a reduction from
    15 March 2026, or from 15 March 2027 in the first year of implementation. -/
theorem reduction_example :
    reductionFrom ⟨2025, 3, 15⟩ false = ⟨2026, 3, 15⟩ ∧
    reductionFrom ⟨2025, 3, 15⟩ true = ⟨2027, 3, 15⟩ := by decide

/-- Art. 21(5): the beneficiary may present observations within two months of the communication
    of the Commission's conclusion. -/
def observationsDeadline (communicated : Date) : Date := communicated.addMonths 2

/-- Art. 19(7): at most twelve disbursement requests per year from the WBIF joint fund managers,
    for all loan agreements combined. -/
def disbursementRequestsOk (requestsInYear : Nat) : Bool := requestsInYear ≤ 12

/-- Art. 22(1): publication of final recipients receiving more than EUR 50 000 cumulatively over
    four years. -/
def mustPublishRecipient (cumulativeFourYears : Nat) : Bool := cumulativeFourYears > 50000

/-- Art. 8(2): reciprocal access may be granted for a limited period of at least one year. -/
def reciprocalAccessOk (fromD toD : Date) : Bool := decide (fromD.addMonths 12 ≤ toD)

/-- Art. 10(1): unused appropriations are carried over to 31 December of the following year. -/
def carryOverUntil (year : Nat) : Date := ⟨year + 1, 12, 31⟩

/-- Art. 11(7): the Commission invites Reform Agendas within three months of entry into force. -/
def reformAgendaInvitation : Date := entryIntoForce.addMonths 3

/-- Art. 26(3): Scoreboard operational by 1 January 2025. -/
def scoreboardBy : Date := ⟨2025, 1, 1⟩

/-- Art. 27(1): ex post evaluation after 31 December 2027 and by 31 December 2031. -/
def expostWindowOk (d : Date) : Bool := within ⟨2028, 1, 1⟩ ⟨2031, 12, 31⟩ d

/-- Art. 30(2): delegation for five years from entry into force. -/
def delegationEnd : Date := entryIntoForce.addMonths 60

/-- Art. 30(6): objection period of one month, extendable by one month (shorter than the usual two
    months). -/
def objectionEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 2 else 1)

/-- Art. 18(2): the provisioning rate is reviewed at least every three years from 24 May 2024. -/
def provisioningReviewDue (k : Nat) : Date := (⟨2024, 5, 24⟩ : Date).addMonths (36 * k)

/-- The time limits derived from entry into force. -/
theorem derived_dates :
    reformAgendaInvitation = ⟨2024, 8, 25⟩ ∧ delegationEnd = ⟨2029, 5, 25⟩ ∧
    provisioningReviewDue 1 = ⟨2027, 5, 24⟩ := by decide

/-! ### Annex: allocation key -/

/-- Data of the reference year for one beneficiary: population and GDP per capita (any unit). -/
structure Data where
  population : Beneficiary → Nat
  gdpPerCapita : Beneficiary → Nat

/-- Scale for the inverse GDP per capita. -/
def invScale : Nat := 1000000000000000

/-- Annex, Step 2: the ratio of the regional average GDP per capita to the beneficiary's GDP per
    capita, divided by the sum of the six ratios. The regional average cancels out, so the key is
    proportional to the inverse of GDP per capita; computed as `invScale / gdp`, rounded down. -/
def inv (d : Data) (b : Beneficiary) : Nat := invScale / d.gdpPerCapita b

/-- Sum over the beneficiaries. -/
def total (f : Beneficiary → Nat) : Nat := (beneficiaries.map f).sum

/-- Annex, Steps 1 to 3: the allocation key in parts per million: 60 % population share plus
    40 % inverse-GDP share, each rounded down. -/
def key (d : Data) (b : Beneficiary) : Nat :=
  600000 * d.population b / total d.population + 400000 * inv d b / total (inv d)

/-- Annex, Step 2: with equal populations, the poorer beneficiary (lower GDP per capita) never
    gets a smaller key. -/
theorem key_poorer (d : Data) (a b : Beneficiary) (hp : d.population a = d.population b)
    (hg : d.gdpPerCapita b ≤ d.gdpPerCapita a) (hpos : 0 < d.gdpPerCapita b) :
    key d a ≤ key d b := by
  unfold key
  have h1 : inv d a ≤ inv d b := Nat.div_le_div_left hg hpos
  have h2 : 400000 * inv d a / total (inv d) ≤ 400000 * inv d b / total (inv d) :=
    Nat.div_le_div_right (Nat.mul_le_mul_left _ h1)
  rw [hp]
  omega

/-- Indicative amount for a beneficiary out of an amount (Art. 6(4)), rounded down. -/
def indicative (d : Data) (amount : Nat) (b : Beneficiary) : Nat := amount * key d b / 1000000

end WBFacility

/-! ## Pericles IV extension (Council Regulation (EU) 2021/1696) -/

namespace Pericles

open EuLaw.Institutions (MemberState allStates)
open EuLaw.Institutions.MemberState

/-- Art. 2: published 23 September 2021, in force the following day. -/
def entryIntoForce : Date := ⟨2021, 9, 24⟩
/-- Art. 2: applies retroactively from 1 January 2021 (start of Pericles IV, 2021 to 2027). -/
def applicationDate : Date := ⟨2021, 1, 1⟩

/-- Year from whose 1 January a Member State has the euro (Council decisions under Art. 140(2)
    TFEU); `none` for Member States with a derogation (or Denmark's opt-out) on
    10 December 2026. -/
def euroFrom : MemberState → Option Nat
  | belgium | germany | ireland | spain | france | italy | luxembourg | netherlands | austria
  | portugal | finland => some 1999
  | greece => some 2001
  | slovenia => some 2007
  | cyprus | malta => some 2008
  | slovakia => some 2009
  | estonia => some 2011
  | latvia => some 2014
  | lithuania => some 2015
  | croatia => some 2023
  | bulgaria => some 2026
  | czechia | denmark | hungary | poland | romania | sweden => none

/-- Art. 1 of Regulation 974/98: whether a Member State is "participating" on day `d`. -/
def participating (d : Date) (m : MemberState) : Bool :=
  match euroFrom m with
  | some y => y ≤ d.year
  | none => false

/-- Regulation 2021/840 alone: applies to the participating Member States (Art. 139 TFEU keeps
    euro measures away from Member States with a derogation). -/
def appliesUnder840 (d : Date) (m : MemberState) : Bool :=
  decide (applicationDate ≤ d) && participating d m

/-- With Regulation 2021/1696, Art. 1, first paragraph: Pericles IV applies to every Member
    State from 1 January 2021. -/
def applies (d : Date) (_m : MemberState) : Bool := decide (applicationDate ≤ d)

/-- Art. 1, second paragraph: entities of non-participating Member States are eligible for
    funding when they are competent authorities within Art. 9 of Regulation 2021/840. -/
def eligibleEntity (d : Date) (m : MemberState) (competentAuthority : Bool) : Bool :=
  applies d m && competentAuthority

/-- The Member States to which the extension matters on day `d`. -/
def extendedTo (d : Date) : List MemberState := allStates.filter (fun m => !participating d m)

/-- On 10 December 2026 the extension concerns six Member States (21 are in the euro area). -/
theorem extended_2026 :
    extendedTo ⟨2026, 12, 10⟩ = [poland, romania, czechia, sweden, hungary, denmark] ∧
    (allStates.filter (participating ⟨2026, 12, 10⟩)).length = 21 := by decide

/-- Bulgaria relied on the extension from 2021 to 2025, and on Regulation 2021/840 itself from
    1 January 2026. -/
theorem bulgaria_switch :
    appliesUnder840 ⟨2025, 12, 31⟩ bulgaria = false ∧ applies ⟨2025, 12, 31⟩ bulgaria = true ∧
    appliesUnder840 ⟨2026, 1, 1⟩ bulgaria = true := by decide

/-- Effect of the extension: from 1 January 2021 the programme applies uniformly; whether a
    Member State has the euro is irrelevant. -/
theorem uniform (d : Date) (m n : MemberState) : applies d m = applies d n := rfl

/-- The extension only adds: wherever Regulation 2021/840 applies by itself, Pericles applies. -/
theorem extends840 (d : Date) (m : MemberState) (h : appliesUnder840 d m = true) :
    applies d m = true := by
  simp [appliesUnder840, applies] at *
  exact h.1

end Pericles

/-! ### Art. 25 of 32015R1017: entry into force -/

/-- Art. 25 of 32015R1017: publication in the Official Journal on 1 July 2015. -/
def art25Publication : EuLaw.Time.Date := ⟨2015, 7, 1⟩

/-- Art. 25 of 32015R1017: entry into force on the third day following its publication, that is 4 July 2015. -/
def art25EntryIntoForce : EuLaw.Time.Date := ⟨2015, 7, 4⟩

end EuLaw.Programmes.Investment
