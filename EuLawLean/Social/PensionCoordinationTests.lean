import EuLawLean.Social.PensionCoordination

/-!
# Tests: old-age and survivors' pensions under Regulation (EC) No 883/2004 (Arts. 50 to 59)

Concrete cases checked at build time. Amounts are illustrative monthly amounts in euros, not
actual national figures; periods are in months. The ceilings used with `ceilingReduction` stand
for a national rule to prevent overlapping and are not taken from any legislation.
-/

namespace EuLaw.Social.PensionCoordinationTests

open EuLaw.Social.SocialSecurity EuLaw.Social.PensionCoordination

/-! ## Art. 50: 25 years in Germany, 12 years in France, French conditions not yet satisfied -/

def germany : Legislation := { state := .DE, conditionsSatisfied := true }
def france : Legislation := { state := .FR, conditionsSatisfied := false }
def franceDeferred : Legislation := { state := .FR, conditionsSatisfied := true, deferred := true }

#guard determinesEntitlement germany
#guard determinesEntitlement france
#guard !determinesEntitlement franceDeferred
#guard awardedNow germany
#guard !awardedNow france
#guard !awardedNow franceDeferred
#guard leftOut [germany, france] == [.FR]
#guard leftOut [germany, franceDeferred] == [.FR]
#guard leftOut [germany] == []

-- German calculation on all periods: 1500 * 300 / 444 = 1013; on German periods only:
-- 1050 * 300 / 300 = 1050. Art. 50(2): the French periods are left out (1050 > 1013).
def germanAll : ProRataBasis := { theoretical := 1500, own := 300, totalPeriods := 444 }
def germanAlone : ProRataBasis := { theoretical := 1050, own := 300, totalPeriods := 300 }

#guard germanAll.amount == 1013
#guard germanAlone.amount == 1050
#guard proRataArt50 germanAll germanAlone == 1050
#guard !othersCounted germanAll germanAlone
-- Art. 50(4): a new calculation follows when the French conditions are satisfied.
#guard newCalculation germanAll germanAlone

-- With a higher theoretical amount on all periods (1600 * 300 / 444 = 1081), the French periods
-- are taken into account at once and no new calculation follows.
def germanAllHigher : ProRataBasis := { theoretical := 1600, own := 300, totalPeriods := 444 }
#guard proRataArt50 germanAllHigher germanAlone == 1081
#guard othersCounted germanAllHigher germanAlone
#guard !newCalculation germanAllHigher germanAlone
-- Equal amounts: taking the periods into account does not give a lower amount, they count.
#guard othersCounted germanAlone germanAlone

/-! ## Art. 56(1)(a): maximum period of 40 years (480 months) for a full benefit -/

-- 30 years under the legislation applied and 20 years elsewhere: 600 months in total, more
-- than 480. Without the rule 1600 * 360 / 600 = 960; with it 1600 * 360 / 480 = 1200.
#guard proRata 1600 360 600 == 960
#guard proRataMax 1600 360 600 (some 480) == 1200
-- 45 years under the legislation applied: the full benefit, not 1600 * 540 / 480 = 1800.
#guard proRataMax 1600 540 600 (some 480) == 1600
-- Total periods under the maximum: the ordinary pro rata (1400 * 240 / 420 = 800).
#guard proRataMax 1400 240 420 (some 480) == 800
-- No maximum period, or an amount that does not depend on the length of insurance.
#guard proRataMax 1600 360 600 none == 960

/-! ## Art. 53(1) and (2): same kind and different kind -/

-- Person 1 has old-age pensions in France and Germany and an Italian invalidity pension, and
-- receives a Belgian survivor's pension on the periods of the deceased spouse, person 2.
def oldAgeFR : Benefit := { state := .FR, branch := .oldAge, insured := 1 }
def oldAgeDE : Benefit := { state := .DE, branch := .oldAge, insured := 1 }
def invalidityIT : Benefit := { state := .IT, branch := .invalidity, insured := 1 }
def survivorBE : Benefit := { state := .BE, branch := .survivors, insured := 2 }
def unemploymentES : Benefit := { state := .ES, branch := .other, insured := 1 }

#guard sameKind oldAgeFR oldAgeDE
#guard sameKind oldAgeFR invalidityIT
#guard differentKind oldAgeFR survivorBE
#guard differentKind survivorBE oldAgeDE
#guard differentKind oldAgeFR unemploymentES
#guard sameKind oldAgeDE oldAgeFR == sameKind oldAgeFR oldAgeDE

/-! ## Art. 53(3): what is taken into account -/

def foreignPension : ForeignItem := { gross := 500, net := 450 }
def voluntaryPension : ForeignItem := { gross := 200, net := 180, voluntary := true }

-- (a): only if the legislation provides for benefits acquired abroad to be taken into account.
#guard taken { countsForeign := false } foreignPension == 0
-- (b): gross by default, net if the legislation applies its rules after deductions.
#guard taken { countsForeign := true } foreignPension == 500
#guard taken { countsForeign := true, afterDeductions := true } foreignPension == 450
-- (c): voluntary or continued optional insurance is never taken into account.
#guard taken { countsForeign := true } voluntaryPension == 0

-- (d): a benefit of 1000 with a ceiling of 800 and 300 taken into account. The national rule
-- alone would take 500; a single Member State may reduce by 300 at most.
#guard ceilingReduction 1000 800 300 == 500
#guard reductionSingleState (ceilingReduction 1000 800 300) 300 == 300
-- A benefit under the ceiling: the national rule already stays within the limit.
#guard ceilingReduction 700 800 300 == 200
#guard reductionSingleState (ceilingReduction 700 800 300) 300 == 200

/-! ## Art. 54: benefits of the same kind -/

-- Para. 1: never a pro rata benefit, whatever its type.
#guard !sameKindRuleApplies
  { calculation := .proRata, benefitType := .durationIndependent,
    otherBenefitType := .ordinary }
-- Para. 2: an independent benefit not listed in Annex IX is not reduced either.
#guard !sameKindRuleApplies
  { calculation := .independent, benefitType := .ordinary, otherBenefitType := .ordinary }
-- Para. 2(a): a benefit the amount of which does not depend on the duration of the periods.
#guard sameKindRuleApplies
  { calculation := .independent, benefitType := .durationIndependent,
    otherBenefitType := .ordinary }
-- Para. 2(b)(i): two credited-period benefits, without and with an agreement.
#guard sameKindRuleApplies
  { calculation := .independent, benefitType := .creditedPeriod,
    otherBenefitType := .creditedPeriod }
#guard !sameKindRuleApplies
  { calculation := .independent, benefitType := .creditedPeriod,
    otherBenefitType := .creditedPeriod, agreement := true }
-- Para. 2(b)(ii): a credited-period benefit overlapping with a benefit of point (a).
#guard sameKindRuleApplies
  { calculation := .independent, benefitType := .creditedPeriod,
    otherBenefitType := .durationIndependent }
-- A credited-period benefit overlapping with an ordinary benefit is not reduced.
#guard !sameKindRuleApplies
  { calculation := .independent, benefitType := .creditedPeriod,
    otherBenefitType := .ordinary }

-- Arts. 52(3) and 54(1): independent benefit 900, pro rata benefit 700. A reduction of 100 of
-- the independent benefit leaves 800; a reduction of 400 leaves 500, so the pro rata benefit of
-- 700, which cannot be reduced, is due.
#guard awardAfterOverlap (some 900) 700 0 0 == 900
#guard awardAfterOverlap (some 900) 700 100 0 == 800
#guard awardAfterOverlap (some 900) 700 400 0 == 700
#guard awardAfterOverlap none 700 0 0 == 700

/-! ## Art. 55: a survivor with an own old-age pension of 600 from another Member State -/

-- Para. 1(a): two independent survivors' pensions, in Belgium and in Italy, both subject to
-- rules to prevent overlapping with the old-age pension: each institution takes 300 into
-- account, not 600.
def survivorsBE : SubjectBenefit :=
  { state := .BE, calculation := .independent, own := 240, totalPeriods := 360 }
def survivorsIT : SubjectBenefit :=
  { state := .IT, calculation := .independent, own := 120, totalPeriods := 360 }

#guard divisor .allSubject [survivorsBE, survivorsIT] == 2
#guard divisor .independentOnly [survivorsBE, survivorsIT] == 2
#guard takenDifferentKind .allSubject [survivorsBE, survivorsIT] survivorsBE 600 == 300
#guard takenDifferentKind .allSubject [survivorsBE, survivorsIT] survivorsIT 600 == 300
-- An odd amount: 300 + 300 of 601, never more than the income itself.
#guard takenDifferentKind .allSubject [survivorsBE, survivorsIT] survivorsBE 601 == 300

-- Para. 1(b): two pro rata pensions take 600 * 240 / 360 = 400 and 600 * 120 / 360 = 200.
def proRataBE : SubjectBenefit := { survivorsBE with calculation := .proRata }
def proRataIT : SubjectBenefit := { survivorsIT with calculation := .proRata }

#guard takenDifferentKind .allSubject [proRataBE, proRataIT] proRataBE 600 == 400
#guard takenDifferentKind .allSubject [proRataBE, proRataIT] proRataIT 600 == 200
-- The ceiling of the national rule is scaled in the same way: 900 * 120 / 360 = 300.
#guard scaledElement 900 120 360 == 300
#guard ceilingReduction 250 (scaledElement 900 120 360) 200 == 150

-- Para. 1(c): Belgian independent pension and Italian pro rata pension. Italy takes 200. Under
-- the default reading Belgium takes 600 / 2 = 300; counting the independent benefits only it
-- would take the whole 600.
#guard takenDifferentKind .allSubject [survivorsBE, proRataIT] proRataIT 600 == 200
#guard takenDifferentKind .allSubject [survivorsBE, proRataIT] survivorsBE 600 == 300
#guard takenDifferentKind .independentOnly [survivorsBE, proRataIT] survivorsBE 600 == 600

-- Para. 2: a legislation that already takes a proportional part makes no division.
#guard takenDifferentKind .allSubject [{ survivorsBE with proportional := true }, survivorsIT]
  { survivorsBE with proportional := true } 600 == 400

-- Without Art. 55 two ceiling rules would each count the 600: with benefits of 500 and ceilings
-- of 900 the person would lose 200 twice; with the division nothing is deducted.
#guard ceilingReduction 500 900 600 == 200
#guard ceilingReduction 500 900 300 == 0

/-! ## Art. 58: 20 years in Italy and 15 years in Spain (amounts of `SocialSecurityTests`) -/

def due : List (MemberState × Nat) := [(.IT, 800), (.ES, 514)]

#guard totalDue due == 1314
#guard payableIn .ES due
#guard !payableIn .FR due
-- Residence in Spain, minimum benefit 1400 for 35 years: supplement of 86.
#guard supplement .ES (some 1400) due == 86
#guard totalDue due + supplement .ES (some 1400) due == 1400
-- Residence in Italy with a minimum of 1200: the benefits due already exceed it.
#guard supplement .IT (some 1200) due == 0
-- A legislation of residence without a minimum benefit (Case 64/77 Torri).
#guard supplement .ES none due == 0
-- Residence in France, under whose legislation no benefit is payable.
#guard supplement .FR (some 1400) due == 0
-- A Member State that pays nothing because of Art. 57(1) owes no supplement either.
#guard supplement .AT (some 1400) [(.IT, 785), (.ES, 504), (.AT, 0)] == 0

/-! ## Art. 59: recalculation or direct revaluation -/

#guard requiresRecalculation .methodAltered
#guard requiresRecalculation .personalChange
#guard !requiresRecalculation (.percentage 220)
#guard !requiresRecalculation (.fixedAmount 25)
-- A pro rata benefit of 800 revalued by 2.2 %: 800 + 17 (17.6 rounded down), no new pro rata.
#guard revalued 800 (.percentage 220) == some 817
#guard revalued 800 (.fixedAmount 25) == some 825
#guard revalued 800 .methodAltered == none
#guard revalued 800 .personalChange == none

/-! ## Annex VIII: Art. 52(4) and (5), Art. 57(4) -/

def noObstacle : WaiverConditions := { overlapRulesApplicable := false, art57Applicable := false }

def longClaim : PensionClaim :=
  { state := .IE, periods := 240, independent := some 900, theoretical := 1400 }
def shortClaim : PensionClaim :=
  { state := .AT, periods := 8, independent := none, theoretical := 1300 }

-- Part 1: the pro rata calculation is waived and the independent benefit is due.
#guard proRataWaived .annexVIIIPart1 noObstacle
#guard awardScheme .annexVIIIPart1 noObstacle longClaim 420 0 == 900
-- Not waived for a scheme that is not listed, nor when Art. 57 applies elsewhere, nor when
-- rules against overlapping are applicable outside Art. 55(2).
#guard !proRataWaived .ordinary noObstacle
#guard !proRataWaived .annexVIIIPart1 { noObstacle with art57Applicable := true }
#guard !proRataWaived .annexVIIIPart1 { noObstacle with overlapRulesApplicable := true }
#guard proRataWaived .annexVIIIPart1
  { noObstacle with overlapRulesApplicable := true, art55_2Fulfilled := true }
#guard art57AppliesElsewhere .IE [longClaim, shortClaim]
#guard !art57AppliesElsewhere .AT [longClaim, shortClaim]
#guard !art57AppliesElsewhere .IE [longClaim]
-- Without the waiver: the higher of 900 and 1400 * 240 / 420 = 800.
#guard awardScheme .ordinary noObstacle longClaim 420 0 == 900
#guard awardScheme .ordinary noObstacle { longClaim with independent := some 700 } 420 0 == 800

-- Part 2 (Art. 57(4)): 8 months give nothing under an ordinary scheme (Art. 57(1)) but the
-- national amount under a scheme where periods are of no relevance to the calculation.
#guard awardScheme .ordinary noObstacle shortClaim 428 35 == 0
#guard awardScheme .annexVIIIPart2 noObstacle shortClaim 428 35 == 35

end EuLaw.Social.PensionCoordinationTests
