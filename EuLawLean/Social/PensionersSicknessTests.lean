import EuLawLean.Social.PensionersSickness

/-!
# Tests: sickness benefits of pension claimants and pensioners (Regulation (EC) No 883/2004)

Arts. 22 to 30. Concrete cases checked at build time. Whether a person is entitled to benefits
in kind under a legislation, and whether that legislation is residence based, are assumptions
of each case, not statements about the national law of the States named. Periods are in
months; `lastSubject` is a year. Contribution amounts are illustrative monthly amounts in euros.
-/

namespace EuLaw.Social.PensionersSicknessTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.PensionersSickness

def dec2026 : Date := ⟨2026, 12, 12⟩
def oct2026 : Date := ⟨2026, 10, 15⟩
def nov2028 : Date := ⟨2028, 11, 2⟩

/-! ## Art. 23: pensions from France and Spain, residence in Spain -/

-- 35 years in France, 5 in Spain; entitled under the legislation of Spain, where the person
-- lives. Spain bears the cost although the French period is far longer.
def frES : PensionSource :=
  { state := .FR, entitledInKind := true, months := 420, lastSubject := 2015 }
def esES : PensionSource :=
  { state := .ES, entitledInKind := true, months := 60, lastSubject := 2020 }
def inSpain : Pensioner :=
  { residence := .ES, pensions := [frES, esES], entitledInResidence := true,
    residenceBasedScheme := false }

#guard outcome inSpain == .art23 .ES
#guard costBearer inSpain == some .ES
#guard cashBenefitsState inSpain == some .ES

-- A single pension from the State of residence: a national situation, same outcome.
#guard outcome { inSpain with pensions := [esES] } == .art23 .ES

/-! ## Art. 24: no right in the State of residence -/

-- Residence in Italy, assumed here to give no right to this person; pensions from France
-- (20 years, until 2010) and Belgium (20 years, until 2018), entitled under both.
def fr20 : PensionSource :=
  { state := .FR, entitledInKind := true, months := 240, lastSubject := 2010 }
def be20 : PensionSource :=
  { state := .BE, entitledInKind := true, months := 240, lastSubject := 2018 }
def inItaly : Pensioner :=
  { residence := .IT, pensions := [fr20, be20], entitledInResidence := false,
    residenceBasedScheme := false }

-- Art. 24(2)(b): same period, Belgium was the last legislation.
#guard outcome inItaly == .art24 .BE
-- The longest period prevails over the last legislation: 25 years in France.
#guard outcome { inItaly with pensions := [{ fr20 with months := 300 }, be20] } == .art24 .FR
-- Art. 24(2)(a): only France would grant benefits in kind.
#guard outcome { inItaly with pensions := [fr20, { be20 with entitledInKind := false }] }
  == .art24 .FR
-- Art. 24(1): no pension State would grant benefits in kind.
#guard outcome { inItaly with
    pensions := [{ fr20 with entitledInKind := false }, { be20 with entitledInKind := false }] }
  == .noRight
#guard costBearer { inItaly with
    pensions := [{ fr20 with entitledInKind := false }, { be20 with entitledInKind := false }] }
  == none
-- An Italian pension without a right in Italy: Art. 24, Italy is not a candidate.
def it10 : PensionSource :=
  { state := .IT, entitledInKind := true, months := 120, lastSubject := 2024 }
#guard outcome { inItaly with pensions := [it10, fr20] } == .art24 .FR

/-! ## Art. 25: residence-based scheme, pension from Germany only, residence in Portugal -/

def de40 : PensionSource :=
  { state := .DE, entitledInKind := true, months := 480, lastSubject := 2024 }
def inPortugal : Pensioner :=
  { residence := .PT, pensions := [de40], entitledInResidence := true,
    residenceBasedScheme := true }

#guard outcome inPortugal == .art25 .DE
#guard inKind inPortugal .PT == some (.PT, .DE)
-- Art. 26: the spouse lives in Austria; Austria provides, Germany pays.
#guard inKind inPortugal .AT == some (.AT, .DE)
-- No pension State would grant benefits in kind: Portugal keeps the cost (assumption).
#guard outcome { inPortugal with pensions := [{ de40 with entitledInKind := false }] }
  == .residual .PT
-- Entitled under an insurance-based scheme of residence without a pension from it.
#guard outcome { inPortugal with residenceBasedScheme := false } == .otherBasis
-- Art. 31: a pensioner who works is outside Arts. 23 to 30.
#guard outcome { inPortugal with activity := true } == .activity

/-! ## Art. 22: pension claimant -/

-- On claiming the German pension the person ceases to be insured in Germany and lives in
-- Portugal: Germany, which will bear the cost once the pension is awarded, is charged.
def claimant : Claimant :=
  { awarded := inPortugal, ceasesEntitlement := true, satisfiesInsuranceConditions := true }
#guard claimantCharge claimant == some .DE
#guard claimantCharge { claimant with satisfiesInsuranceConditions := false } == none
#guard claimantCharge { claimant with ceasesEntitlement := false } == none

/-! ## Art. 27: stays and planned treatment -/

-- The pensioner of Portugal, cost borne by Germany (Annex IV), stays in Germany: full right;
-- in France: necessary benefits only.
#guard stayRight inPortugal dec2026 .PT .DE == .full
#guard stayRight inPortugal dec2026 .PT .FR == .necessary
#guard stayRight inPortugal dec2026 .PT .PT == .outside
-- Art. 23 case: Spain bears the cost, stays elsewhere give the necessary benefits only.
#guard stayRight inSpain dec2026 .ES .FR == .necessary

-- A pensioner residing in France whose cost is borne by Portugal: Portugal entered Annex IV
-- on 1 November 2026.
def pt30 : PensionSource :=
  { state := .PT, entitledInKind := true, months := 360, lastSubject := 2022 }
def inFrance : Pensioner :=
  { residence := .FR, pensions := [pt30], entitledInResidence := true,
    residenceBasedScheme := true }
#guard outcome inFrance == .art25 .PT
#guard stayRight inFrance oct2026 .FR .PT == .necessary
#guard stayRight inFrance dec2026 .FR .PT == .full

-- Art. 19(1): a long-term care need during a stay in France counts from 2 November 2028.
#guard !coveredDuringStay inPortugal dec2026 .PT .FR false true
#guard coveredDuringStay inPortugal nov2028 .PT .FR false true
#guard coveredDuringStay inPortugal dec2026 .PT .FR true false
-- Full right in Germany: covered whatever the reason.
#guard coveredDuringStay inPortugal dec2026 .PT .DE false false

-- Art. 20(1): travelling to France for long-term care in kind needs authorisation until
-- 1 November 2028, not afterwards; medical care always does; never in Germany (Art. 27(2)).
#guard authorisationNeeded inPortugal dec2026 .PT .FR true
#guard !authorisationNeeded inPortugal nov2028 .PT .FR true
#guard authorisationNeeded inPortugal nov2028 .PT .FR false
#guard !authorisationNeeded inPortugal dec2026 .PT .DE false
-- Art. 20(2): treatment covered in Portugal but not available in time there.
#guard authorisationMandatory true false
#guard !authorisationMandatory true true

-- Art. 27(4) and (5): planned treatment of a person residing in a State reimbursed on fixed
-- amounts is borne by that State; an unplanned stay remains with Germany.
#guard stayCostBearer inPortugal .plannedTreatment .PT true == some .PT
#guard stayCostBearer inPortugal .plannedTreatment .PT false == some .DE
#guard stayCostBearer inPortugal .stay .PT true == some .DE

/-! ## Art. 28: retired frontier workers -/

-- Worked in Belgium as a frontier worker for 36 of the last 60 months before the pension,
-- lives in France, cost borne by France (Art. 23). Belgium and France are both in Annex V.
def frBE : PensionSource :=
  { state := .FR, entitledInKind := true, months := 300, lastSubject := 2015 }
def beFR : PensionSource :=
  { state := .BE, entitledInKind := true, months := 120, lastSubject := 2025 }
def frontierFR : Pensioner :=
  { residence := .FR, pensions := [frBE, beFR], entitledInResidence := true,
    residenceBasedScheme := false }
def worker : FormerFrontierWorker :=
  { lastActivityState := .BE, frontierState := .BE, frontierMonths := 36 }

#guard costBearer frontierFR == some .FR
#guard annexVRight frontierFR worker true
-- 23 months only; or active again; or a family member without an Art. 18(2) right.
#guard !annexVRight frontierFR { worker with frontierMonths := 23 } true
#guard !annexVRight frontierFR { worker with activeAgain := true } true
#guard !annexVRight frontierFR worker false
-- Frontier work in the Netherlands, not in Annex V.
#guard !annexVRight frontierFR { worker with frontierState := .NL } true
-- Cost borne by the Netherlands (Art. 23, residence there): Annex V not satisfied.
def frontierNL : Pensioner :=
  { frontierFR with residence := .NL, pensions := [{ frBE with state := .NL }, beFR] }
#guard costBearer frontierNL == some .NL
#guard !annexVRight frontierNL worker true

-- Art. 28(1): continuation of treatment; family members of a worker who last worked in
-- Denmark are excluded (Annex III), in Sweden only until 31 October 2026.
#guard continuationOfTreatment dec2026 worker false true
#guard !continuationOfTreatment dec2026 { worker with lastActivityState := .DK } true true
#guard !continuationOfTreatment oct2026 { worker with lastActivityState := .SE } true true
#guard continuationOfTreatment dec2026 { worker with lastActivityState := .SE } true true
#guard !continuationOfTreatment dec2026 worker false false

/-! ## Art. 30: contributions by pensioners -/

-- Deductions calculated under each legislation on the pensions it pays (illustrative).
def computed : MemberState → Nat
  | .DE => 110
  | .PT => 35
  | _ => 0

-- Art. 25 case: Germany bears the cost and deducts; Portugal deducts nothing, and the
-- contribution of 50 due there by virtue of residence is not payable (Art. 30(2)).
#guard allowedDeductionOn dec2026 .sickness inPortugal computed .DE == 110
#guard allowedDeductionOn dec2026 .sickness inPortugal computed .PT == 0
#guard residenceContribution .current .asSickness .sickness inPortugal 50 == 0
-- Art. 23 case: the State of residence keeps its residence contribution.
#guard residenceContribution .current .asSickness .sickness inSpain 50 == 50

-- The pensioner of France with a Portuguese pension: Portugal bears the cost and may deduct;
-- France may not.
def computedFR : MemberState → Nat
  | .PT => 35
  | .FR => 60
  | _ => 0
#guard allowedDeductionOn dec2026 .sickness inFrance computedFR .PT == 35
#guard allowedDeductionOn dec2026 .sickness inFrance computedFR .FR == 0

-- Long-term care contributions: the same under both versions with the default reading; under
-- the literal reading of the current version, Art. 30 does not restrict them.
#guard allowedDeductionOn dec2026 .longTermCare inFrance computedFR .FR == 0
#guard allowedDeductionOn nov2028 .longTermCare inFrance computedFR .FR == 0
#guard allowedDeduction .current .literal .longTermCare inFrance computedFR .FR == 60

-- Art. 31: Art. 30 does not apply to a pensioner who works.
#guard allowedDeductionOn dec2026 .sickness { inFrance with activity := true } computedFR .FR
  == 60

-- No right anywhere (Art. 24(1)): no State may deduct.
#guard allowedDeductionOn dec2026 .sickness { inItaly with
    pensions := [{ fr20 with entitledInKind := false }] } (fun _ => 80) .FR == 0

/-! ## Annexes -/

#guard annexIV oct2026 == annexIVBefore
#guard annexIV dec2026 == annexIVFrom2026
#guard annexIVFrom2026.length == 23
#guard annexIII dec2026 == [.DK, .IE]

end EuLaw.Social.PensionersSicknessTests
