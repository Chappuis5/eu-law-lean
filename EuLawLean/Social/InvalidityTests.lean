import EuLawLean.Social.Invalidity

/-!
# Tests: invalidity benefits under Regulation (EC) No 883/2004 (Arts. 44 to 49)

Concrete cases checked at build time. Amounts are illustrative monthly amounts in euros, not
actual national figures; periods are in months. Which national legislation is of type A is
taken from Annex VI only as far as the Member State has an entry there; the legislations used in
the cases are assumed to be the listed ones.
-/

namespace EuLaw.Social.InvalidityTests

open EuLaw.Social.SocialSecurity EuLaw.Social.Invalidity
open EuLaw.Social.PensionCoordination EuLaw.Social.PensionSpecialSchemes

/-! ## Art. 44(1) and Annex VI: type A and type B -/

-- An Irish legislation listed in Annex VI, with an amount independent of the periods: type A.
#guard legislationType .IE true true == .typeA
-- The same Member State, a legislation that is not the listed one: type B.
#guard legislationType .IE true false == .typeB
-- France and Germany have no entry in Annex VI: type B whatever the method of calculation.
#guard legislationType .FR true true == .typeB
#guard legislationType .DE false false == .typeB
#guard annexVIStates.length == 9

/-! ## Arts. 44(2), 46(1) and (2): which regime -/

def ireland : Spell := { state := .IE, type := .typeA }
def sweden : Spell := { state := .SE, type := .typeA }
def france : Spell := { state := .FR, type := .typeB }
def germany : Spell := { state := .DE, type := .typeB }

-- Ireland then Sweden, both type A: one benefit, from the State of the incapacity.
def typeAOnly : InvalidityCase := { spells := [ireland, sweden], typeAtIncapacity := .typeA }
#guard onlyTypeA typeAOnly
#guard regime typeAOnly == .singleBenefit

-- France then Germany, both type B: Chapter 5, a benefit from each.
def typeBOnly : InvalidityCase := { spells := [france, germany], typeAtIncapacity := .typeB }
#guard regime typeBOnly == .chapter5

-- Ireland then France, incapacity in France: Chapter 5 (Art. 46(1)).
#guard regime { spells := [ireland, france], typeAtIncapacity := .typeB } == .chapter5

-- France then Ireland, incapacity in Ireland (Art. 46(2)): one Irish benefit if the Irish
-- conditions are satisfied without the French periods and no old-age claim is asserted.
def mixed : InvalidityCase :=
  { spells := [france, ireland], typeAtIncapacity := .typeA, satisfiesTypeAAlone := true }
#guard art46_2 mixed
#guard regime mixed == .singleBenefit
#guard regime { mixed with satisfiesTypeAAlone := false } == .chapter5
#guard regime { mixed with claimsOldAge := true } == .chapter5

/-! ## Art. 44(2) and (3): who pays, and how much -/

#guard payingState .SE true none == some .SE
#guard payingState .SE false (some .IE) == some .IE
#guard payingState .SE false none == none

def claims : List PensionClaim :=
  [{ state := .FR, periods := 240, independent := some 760, theoretical := 1400 },
   { state := .DE, periods := 180, independent := some 500, theoretical := 1200 }]

-- Single benefit: the Swedish amount alone, whatever the periods completed elsewhere.
#guard invalidityAwards .singleBenefit (some .SE) 950 claims == [(.SE, 950)]
#guard invalidityAwards .singleBenefit none 950 claims == []
-- Chapter 5: France 1400 * 240 / 420 = 800 (above 760), Germany 1200 * 180 / 420 = 514.
#guard invalidityAwards .chapter5 none 0 claims == [(.FR, 800), (.DE, 514)]

/-! ## Arts. 44(4) and 45 -/

-- A foreign benefit of 500 gross against a single invalidity benefit: Art. 53(3) applies.
#guard takenForInvalidity { countsForeign := true } { gross := 500, net := 450 } == 500
#guard takenForInvalidity { countsForeign := false } { gross := 500, net := 450 } == 0
#guard takenForInvalidity { countsForeign := true }
  { gross := 200, net := 180, voluntary := true } == 0
-- Aggregation for a special scheme follows Art. 51(1).
#guard countsForInvalidity .specialScheme
  { months := 72, underCorrespondingScheme := true, correspondingSchemeExists := true }
#guard !countsForInvalidity .specialScheme { months := 60 }

/-! ## Art. 46(3) and Annex VII: degree of invalidity -/

-- A French decision binds a Belgian institution where the Annex says "Concordance" for the two
-- schemes, and not where it says "No concordance".
#guard degreeBinding .FR .BE true
#guard !degreeBinding .FR .BE false
#guard degreeBinding .IT .FR true
-- Germany is not in Annex VII: no binding effect in either direction.
#guard !degreeBinding .FR .DE true
#guard !degreeBinding .DE .FR true
#guard !degreeBinding .FR .FR true

/-! ## Art. 47: aggravation -/

-- A person under type A legislations only, not subject elsewhere since: still one benefit.
#guard regimeAfterAggravation true false == .singleBenefit
#guard regimeAfterAggravation true true == .chapter5
#guard regimeAfterAggravation false false == .chapter5

-- The person received 900 from the institution previously competent. After the aggravation the
-- benefits payable total 840: that institution pays a supplement of 60.
#guard aggravationSupplement 900 840 == 60
#guard 840 + aggravationSupplement 900 840 == 900
#guard aggravationSupplement 900 1000 == 0

#guard providerAfterAggravation .IE none == .IE
#guard providerAfterAggravation .IE (some .FR) == .FR

/-! ## Art. 48: conversion into old-age benefits -/

-- The person reaches the French pension age: the French invalidity benefit is converted. The
-- German institution, whose conversion conditions are not yet satisfied, keeps paying its
-- invalidity benefit.
#guard providedBy { state := .FR, conversionApplies := true, invalidityConditionsMet := true }
  == .oldAge
#guard providedBy { state := .DE, conversionApplies := false, invalidityConditionsMet := true }
  == .invalidity
#guard providedBy { state := .DE, conversionApplies := false, invalidityConditionsMet := false }
  == .nothing

-- Para. 3: an Irish Art. 44 benefit is converted into an old-age pension; in France, where the
-- old-age conditions are not yet satisfied, invalidity benefits are due from that date.
#guard bridgingInvalidityDue true false
#guard !bridgingInvalidityDue true true
#guard !bridgingInvalidityDue false false

-- Para. 4: an Art. 44 benefit is recalculated under Chapter 5 on either event.
#guard art44Recalculated true false
#guard art44Recalculated false true
#guard !art44Recalculated false false

/-! ## Art. 49: civil servants -/

#guard appliesToCivilServants .art44
#guard appliesToCivilServants .art60_2_3
#guard !appliesToCivilServants .art45
#guard civilServantInvalidityPeriods
  { ownSchemeRequired := true, recognised := 120, ownGeneral := 0, foreign := 96 } == 120
#guard civilServantInvalidityPeriods
  { ownSchemeRequired := false, recognised := 120, ownGeneral := 0, foreign := 96 } == 216

end EuLaw.Social.InvalidityTests
