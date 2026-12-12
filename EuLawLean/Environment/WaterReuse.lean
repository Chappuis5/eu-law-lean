import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2020/741: agricultural water reuse

Source: https://eur-lex.europa.eu/eli/reg/2020/741/oj/eng (OJ L 177, 5 June 2020).
This module covers the scope, basin decisions and research derogations,
the application dates, and the crop and irrigation rules in Annex I, Table 1.
For the cross-reference to Directive 91/271/EEC, use the applicable wastewater
rules, including the repeal and reference provisions of Directive (EU) 2024/3019,
Art. 32. The module takes the wastewater classification and compliance as inputs.
-/

namespace EuLaw.Environment.WaterReuse

open EuLaw.Time

/-- Art. 16: entry into force on the twentieth day after publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2020, 6, 5⟩ (some .twentiethDay)

/-- Art. 16: the first day of application. -/
def applicationStart : Date := ⟨2023, 6, 26⟩

/-- Art. 2(1), Art. 16 and Annex I, Section 1: the ordinary scope before
    basin decisions and research derogations. Compliance with the applicable
    wastewater reuse provision and the intended use are case inputs. -/
def withinAgriculturalScope (onDate : Date) (treatedUrbanWasteWater
    wastewaterReuseProvisionMet agriculturalIrrigation : Bool) : Bool :=
  decide (onDate.Valid ∧ applicationStart ≤ onDate) &&
    treatedUrbanWasteWater && wastewaterReuseProvisionMet && agriculturalIrrigation

/-- Art. 2(2): findings required for a Member State decision concerning
    an identified river basin district or part of one. -/
structure BasinDecision where
  geographicAndClimaticConditionsConsidered : Bool
  otherWaterResourcesAndGroundwaterConsidered : Bool
  receivingSurfaceWaterBodiesConsidered : Bool
  comparativeEnvironmentalAndResourceCostsConsidered : Bool
  decisionJustifiedOnThoseCriteria : Bool
  submittedToCommission : Bool

/-- Art. 2(2): the grounds and notification for the basin decision. -/
def BasinDecision.safeguardsMet (decision : BasinDecision) : Bool :=
  decision.geographicAndClimaticConditionsConsidered &&
    decision.otherWaterResourcesAndGroundwaterConsidered &&
    decision.receivingSurfaceWaterBodiesConsidered &&
    decision.comparativeEnvironmentalAndResourceCostsConsidered &&
    decision.decisionJustifiedOnThoseCriteria && decision.submittedToCommission

/-- Art. 2(2): assess one completed review against the previous decision
    or review date. The six-year outer interval does not replace review when
    necessary, including consideration of projections and adaptation strategies. -/
def basinReviewSafeguardsMet (previousDate reviewDate : Date)
    (earlierReviewNeeded earlierReviewTimely climateFactorsConsidered
      basinPlansConsidered : Bool) : Bool :=
  decide (previousDate.Valid ∧ reviewDate.Valid ∧ previousDate ≤ reviewDate ∧
    reviewDate ≤ previousDate.addMonths 72) &&
    (!earlierReviewNeeded || earlierReviewTimely) &&
    climateFactorsConsidered && basinPlansConsidered

/-- Art. 2(3): the competent authority must establish the conditions for
    exempting a research or pilot project involving a reclamation facility.
    `outsideDrinkingAbstractionWater` and `outsideSafeguardZone` are findings
    about the project location under Directive 2000/60/EC. -/
def pilotExemptionMayBeGranted (startsOn endsOn : Date) (qualifyingResearchOrPilot
    authorityEstablishedConditions outsideDrinkingAbstractionWater outsideSafeguardZone
    appropriatelyMonitored : Bool) : Bool :=
  decide (startsOn.Valid ∧ endsOn.Valid ∧ startsOn < endsOn ∧ endsOn ≤ startsOn.addMonths 60) &&
    qualifyingResearchOrPilot && authorityEstablishedConditions &&
    outsideDrinkingAbstractionWater && outsideSafeguardZone && appropriatelyMonitored

/-- Art. 2(3): crops from a project granted the exemption may not be
    placed on the market. -/
def pilotCropMarketingRestrictionMet (grantedExemption cropPlacedOnMarket : Bool) : Bool :=
  !grantedExemption || !cropPlacedOnMarket

/-- Annex I, Section 2, Table 1: quality classes in order of decreasing stringency. -/
inductive QualityClass where
  | a | b | c | d
  deriving DecidableEq, Repr

private def QualityClass.rank : QualityClass → Nat
  | .a => 0
  | .b => 1
  | .c => 2
  | .d => 3

/-- Annex I, Table 1: crop categories, including direct water contact
    for raw produce. Supply all applicable categories for a given crop. -/
inductive CropCategory where
  | rawRootOrRawFoodInDirectContact
  | rawAboveGroundWithoutDirectContact
  | processedFood
  | nonFood
  | industrialEnergyOrSeed
  deriving DecidableEq, Repr

/-- Annex I, Table 1 and footnote 2: drip as specified in the table, another
    method avoiding edible-part contact, or another method. Rain imitation
    is separate because footnote 3 requires protective measures. -/
inductive IrrigationMethod where
  | drip | otherWithoutEdiblePartContact | rainImitating | other
  deriving DecidableEq, Repr

/-- Annex I, Table 1: the least stringent class that satisfies this row
    for the chosen crop and method. -/
def minimumClass (category : CropCategory) (method : IrrigationMethod) : QualityClass :=
  match category with
  | .rawRootOrRawFoodInDirectContact => .a
  | .industrialEnergyOrSeed => .d
  | .rawAboveGroundWithoutDirectContact | .processedFood | .nonFood =>
    match method with
    | .drip | .otherWithoutEdiblePartContact => .c
    | .rainImitating | .other => .b

/-- Art. 4(1), Art. 5(4)(c), Annex I, Table 1: an alternative based on
    additional barriers requires evidence both of the specified barriers
    and of reaching the water quality required for the controlling class. -/
structure AdditionalBarriers where
  specifiedAndUsed : Bool
  controllingQualityRequirementsAchieved : Bool

/-- Art. 4(1), Annex I, Section 2: check the Table 1 crop and method
    restrictions. Check each supplied category, thereby applying the
    strictest category if they overlap. A nonempty classification is
    required. The barrier route presupposes evidence for the controlling
    class, and does not displace footnote 3 for rain-imitating irrigation
    of crops in the class D row. This is separate from verifying the
    site's water-quality and monitoring results under Tables 2 to 4. -/
def table1SafeguardsMet (categories : List CropCategory) (method : IrrigationMethod)
    (waterClass : QualityClass) (barriers : AdditionalBarriers)
    (workerAndBystanderMeasuresApplied : Bool) : Bool :=
  !categories.isEmpty &&
    (categories.all (fun category => decide (waterClass.rank ≤ (minimumClass category method).rank)) ||
      (barriers.specifiedAndUsed && barriers.controllingQualityRequirementsAchieved)) &&
    (!(categories.contains .industrialEnergyOrSeed && method == .rainImitating) ||
      workerAndBystanderMeasuresApplied)

/-- Annex I, Table 1: raw roots or raw food in direct contact require class
    A for the ordinary route, regardless of irrigation method. -/
theorem directContactMinimumIsA (method : IrrigationMethod) :
    minimumClass .rawRootOrRawFoodInDirectContact method = .a := rfl

/-- Art. 2(3): the crop marketing restriction binds an exempted project. -/
theorem exemptPilotCropsCannotBeMarketed :
    pilotCropMarketingRestrictionMet true true = false := rfl

/-! ### Art. 14 of 32020R0741: committee procedure -/

/-- Art. 14(1) of 32020R0741: the Commission is assisted by the Committee established by Directive 2000/60/EC, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art14Committee : String := "the Committee established by Directive 2000/60/EC"

/-- Art. 14(2) of 32020R0741: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art14ExaminationProcedure : Bool := true

/-- Art. 14(2) of 32020R0741: where the committee delivers no opinion, the Commission does not adopt the draft (third subparagraph of Art. 5(4) of Regulation 182/2011). -/
def art14NoOpinionBars : Bool := true

end EuLaw.Environment.WaterReuse
