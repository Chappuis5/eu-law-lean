import EuLawLean.Environment.WaterReuse

namespace EuLaw.Environment.WaterReuse

-- Arts. 2 and 16: application and each element of ordinary scope.
#guard entryIntoForce == ⟨2020, 6, 25⟩
#guard !withinAgriculturalScope ⟨2023, 6, 25⟩ true true true
#guard withinAgriculturalScope ⟨2023, 6, 26⟩ true true true
#guard !withinAgriculturalScope ⟨2023, 6, 26⟩ true true false
#guard !withinAgriculturalScope ⟨2023, 6, 26⟩ true false true
#guard !withinAgriculturalScope ⟨2023, 6, 26⟩ false true true
#guard !withinAgriculturalScope ⟨2023, 13, 1⟩ true true true

private def basinDecision : BasinDecision := ⟨true, true, true, true, true, true⟩
#guard basinDecision.safeguardsMet
#guard !({ basinDecision with submittedToCommission := false }).safeguardsMet
#guard !({ basinDecision with comparativeEnvironmentalAndResourceCostsConsidered := false }).safeguardsMet
#guard basinReviewSafeguardsMet ⟨2024, 2, 29⟩ ⟨2030, 2, 28⟩ false false true true
#guard !basinReviewSafeguardsMet ⟨2024, 2, 29⟩ ⟨2030, 3, 1⟩ false false true true
#guard !basinReviewSafeguardsMet ⟨2024, 2, 29⟩ ⟨2028, 2, 29⟩ true false true true
#guard !basinReviewSafeguardsMet ⟨2024, 2, 29⟩ ⟨2028, 2, 29⟩ false false true false

#guard pilotExemptionMayBeGranted ⟨2023, 7, 1⟩ ⟨2028, 7, 1⟩ true true true true true
#guard !pilotExemptionMayBeGranted ⟨2023, 7, 1⟩ ⟨2028, 7, 2⟩ true true true true true
#guard !pilotExemptionMayBeGranted ⟨2023, 7, 1⟩ ⟨2028, 7, 1⟩ true true false true true
#guard !pilotExemptionMayBeGranted ⟨2023, 7, 1⟩ ⟨2028, 7, 1⟩ true true true false true
#guard !pilotExemptionMayBeGranted ⟨2023, 7, 1⟩ ⟨2028, 7, 1⟩ true true true true false
#guard pilotCropMarketingRestrictionMet true false
#guard pilotCropMarketingRestrictionMet false true
#guard !pilotCropMarketingRestrictionMet true true

-- Annex I, Table 1: permitted methods, overlapping crop categories and barriers.
private def noBarriers : AdditionalBarriers := ⟨false, false⟩
private def compliantBarriers : AdditionalBarriers := ⟨true, true⟩
#guard table1SafeguardsMet [.rawRootOrRawFoodInDirectContact] .other .a noBarriers false
#guard !table1SafeguardsMet [.rawRootOrRawFoodInDirectContact] .drip .b noBarriers false
#guard table1SafeguardsMet [.rawAboveGroundWithoutDirectContact] .rainImitating .b noBarriers false
#guard table1SafeguardsMet [.rawAboveGroundWithoutDirectContact] .drip .c noBarriers false
#guard table1SafeguardsMet [.processedFood] .otherWithoutEdiblePartContact .c noBarriers false
#guard !table1SafeguardsMet [.processedFood] .rainImitating .c noBarriers true
#guard table1SafeguardsMet [.nonFood] .other .b noBarriers false
#guard table1SafeguardsMet [.industrialEnergyOrSeed] .other .d noBarriers false
#guard !table1SafeguardsMet [.industrialEnergyOrSeed] .rainImitating .d noBarriers false
#guard table1SafeguardsMet [.industrialEnergyOrSeed] .rainImitating .d noBarriers true
#guard !table1SafeguardsMet [.industrialEnergyOrSeed, .nonFood] .drip .d noBarriers false
#guard table1SafeguardsMet [.industrialEnergyOrSeed, .nonFood] .drip .c noBarriers false
#guard !table1SafeguardsMet [.rawRootOrRawFoodInDirectContact] .drip .b ⟨true, false⟩ false
#guard table1SafeguardsMet [.rawRootOrRawFoodInDirectContact] .drip .b compliantBarriers false
#guard !table1SafeguardsMet [.industrialEnergyOrSeed, .nonFood] .rainImitating .d compliantBarriers false
#guard !table1SafeguardsMet [] .drip .a noBarriers false

end EuLaw.Environment.WaterReuse
