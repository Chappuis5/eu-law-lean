import EuLawLean.Social.PensionSpecialSchemes

/-!
# Tests: special schemes, calculation bases and civil servants (Regulation (EC) No 883/2004)

Arts. 51, 56(1)(c), (d) and (2), and 60.

Concrete cases checked at build time. Amounts are illustrative amounts in euros, not actual
national figures; periods are in months. The minimum periods stand for conditions of national
law and are not taken from any legislation.
-/

namespace EuLaw.Social.PensionSpecialSchemesTests

open EuLaw.Social.SocialSecurity EuLaw.Social.PensionSpecialSchemes

/-! ## Art. 51(1): a miners' scheme requiring 15 years (180 months) in the mines -/

-- 10 years in the mines of the Member State concerned, 6 years under the miners' scheme of
-- another Member State, 4 years as a miner in a Member State without such a scheme, 5 years as
-- an office worker elsewhere.
def otherMinersScheme : ForeignPeriod :=
  { months := 72, underCorrespondingScheme := true, correspondingSchemeExists := true }
def minerNoScheme : ForeignPeriod := { months := 48, sameOccupation := true }
def officeWork : ForeignPeriod := { months := 60 }

#guard countsFor .specialScheme otherMinersScheme
#guard countsFor .specialScheme minerNoScheme
#guard !countsFor .specialScheme officeWork
-- A miner's period completed outside the corresponding scheme that exists there does not count.
#guard !countsFor .specialScheme
  { months := 48, sameOccupation := true, correspondingSchemeExists := true }
-- A condition of a specific activity: only the same activity counts.
#guard countsFor .specificActivity { months := 36, sameActivity := true }
#guard !countsFor .specificActivity otherMinersScheme

def miner : SpecialSchemeClaim :=
  { requirement := .specialScheme, ownSpecial := 120, ownGeneral := 24,
    foreign := [otherMinersScheme, minerNoScheme, officeWork], affiliatedGeneral := true }

#guard qualifyingForeign miner == 120
#guard allForeign miner == 180
-- 120 + 72 + 48 = 240 months for the miners' scheme; every period for the general scheme.
#guard specialPeriods miner == 240
#guard generalPeriods miner == 324
#guard schemeOutcome 180 120 miner == .special

-- Without the two foreign mining periods the special scheme is not reached (120 < 180): the
-- periods go to the general scheme, to which the person had been affiliated.
def shortMiner : SpecialSchemeClaim := { miner with foreign := [officeWork] }
#guard specialPeriods shortMiner == 120
#guard generalPeriods shortMiner == 204
#guard schemeOutcome 180 120 shortMiner == .general
-- Never affiliated to the general scheme: no fallback.
#guard schemeOutcome 180 120 { shortMiner with ownGeneral := 0, affiliatedGeneral := false }
  == .noBenefit
#guard generalPeriods { shortMiner with ownGeneral := 0, affiliatedGeneral := false } == 0

/-! ## Art. 51(3): insured when the risk materialises -/

-- Formerly insured in the Member State concerned, insured in another one when the risk
-- materialises: the condition is regarded as satisfied.
#guard insuredConditionMet
  { insuredHere := false, previouslyInsured := true, insuredElsewhere := true,
    benefitDueElsewhere := false }
-- No longer insured anywhere, but a benefit is due elsewhere for the same risk.
#guard insuredConditionMet
  { insuredHere := false, previouslyInsured := true, insuredElsewhere := false,
    benefitDueElsewhere := true }
-- Neither: not satisfied, unless the case is one of Art. 57.
#guard !insuredConditionMet
  { insuredHere := false, previouslyInsured := true, insuredElsewhere := false,
    benefitDueElsewhere := false }
#guard insuredConditionMet
  { insuredHere := false, previouslyInsured := true, insuredElsewhere := false,
    benefitDueElsewhere := false, art57Case := true }
-- Never insured under the legislation concerned.
#guard !insuredConditionMet
  { insuredHere := false, previouslyInsured := false, insuredElsewhere := true,
    benefitDueElsewhere := true }

/-! ## Art. 56(1)(c) and (2): 20 years here on 480 000 of earnings, 15 years elsewhere -/

def elements : CalculationElements :=
  { ownBasis := 480000, ownPeriods := 240, foreignBasis := 630000, foreignPeriods := 180 }

-- The average of 2000 a month comes from the national periods alone; the higher earnings of the
-- periods completed elsewhere (3500 a month) are left out.
#guard basisPerPeriod elements == 2000
#guard basisPerPeriod { elements with foreignBasis := 0 } == 2000
-- The same average is used for the 180 months completed elsewhere.
#guard basisAllPeriods elements == 840000
-- Para. 2: a revalorisation coefficient of 1.10 applies to the elements of all the periods.
#guard revalorised 2000 11000 == 2200
#guard revalorisedBasisAllPeriods elements 11000 == 924000
#guard revalorisedBasisAllPeriods elements 10000 == basisAllPeriods elements

-- A benefit of 3 a month of insurance: theoretical amount 3 * 420 = 1260, pro rata
-- 1260 * 240 / 420 = 720, which is 3 * 240, the amount of the national periods.
#guard proportionalBenefit 3 420 == 1260
#guard proRata (proportionalBenefit 3 420) 240 420 == 720
#guard proportionalBenefit 3 240 == 720

/-! ## Art. 56(1)(d): a capital of 96 000 accrued over 240 months, 120 months elsewhere -/

#guard capitalPerUnit 96000 240 == 400
#guard theoreticalCapital 96000 240 120 == 144000
-- The pro rata share of the theoretical capital is the capital actually accrued.
#guard proRata (theoreticalCapital 96000 240 120) 240 360 == 96000
#guard theoreticalCapital 96000 240 0 == 96000

/-! ## Art. 60: a special scheme for civil servants requiring 15 years (180 months) -/

#guard appliesToCivilServants .art6
#guard appliesToCivilServants .art50
#guard appliesToCivilServants .art51_3
#guard appliesToCivilServants .arts52to59
#guard !appliesToCivilServants .art51_1_2

-- 10 years as a civil servant here, 8 years of insurance in another Member State.
def openScheme : CivilServantClaim :=
  { ownSchemeRequired := false, recognised := 120, ownGeneral := 0, foreign := 96 }
def closedScheme : CivilServantClaim := { openScheme with ownSchemeRequired := true }

-- A scheme that aggregates: 216 months, the special scheme is reached.
#guard civilServantPeriods openScheme == 216
#guard civilServantOutcome 180 120 openScheme == .special
-- A scheme that requires all periods to be completed under it: 120 months only; the periods go
-- to the general scheme (216 months), without any condition of affiliation.
#guard civilServantPeriods closedScheme == 120
#guard civilServantGeneralPeriods closedScheme == 216
#guard civilServantOutcome 180 120 closedScheme == .general
-- 16 years of civil service under the closed scheme: the special scheme.
#guard civilServantOutcome 180 120 { closedScheme with recognised := 192 } == .special
-- An open scheme that is not reached has no fallback under Art. 60(2).
#guard civilServantOutcome 300 120 openScheme == .noBenefit

-- Para. 3: last three annual salaries, the middle one earned while subject to the legislation
-- of another Member State: only the two national salaries count.
def lastSalaries : List (MemberState × Nat) := [(.FR, 42000), (.BE, 60000), (.FR, 44000)]
#guard referenceSalaries .FR lastSalaries == [42000, 44000]
#guard averageReferenceSalary .FR lastSalaries == 43000
#guard referenceSalaries .BE lastSalaries == [60000]

end EuLaw.Social.PensionSpecialSchemesTests
