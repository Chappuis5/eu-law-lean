import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.Time.Reg1182_71

/-!
# Statistics on agricultural input and output, Regulation (EU) 2022/2379

Source: <https://eur-lex.europa.eu/eli/reg/2022/2379/oj>, OJ L 315, 7.12.2022, p. 1.
Original text (32022R2379, no subsequent consolidation or amending act identified on
12 December 2026). The Annex gives the baseline series. A frequency is distinct from a
reference period, a reference year from the eventual transmission date.

Art. 2, first paragraph imports Regulation (EU) 2018/1091, Art. 2(a), (b), (d) and (e)
respectively: agricultural holding, common land agricultural unit, livestock unit (LSU)
and utilised agricultural area (UAA). See <https://eur-lex.europa.eu/eli/reg/2018/1091/2021-12-22>.
Inputs are already qualified, deduplicated aggregates. In particular unallocated common
land used by multiple holdings counts once. Use thousandths of an LSU after Annex I
conversion and square metres for areas (10 000 per hectare). The sampling frame and
98 % thresholds in Art. 3 of that other act do not govern these statistics.

The checks concern a single Member State, period and series, using separate Union totals
where required. They assume legally identified observation units, valid calendar dates
and applicable Union duties that persist from their supplied dates. National derogations
and exemptions require separate decisions. The model omits individual implementing data
sets and thresholds, except for the specific transitional deadlines cited below. It does
not assess data quality, administer grants or simulate the legislative procedures.
-/

namespace EuLaw.Agriculture.AgriculturalInputOutput

open EuLaw.Time EuLaw.Institutions

/-- Art. 22, first paragraph. Publication on 7 December 2022. -/
def entryDate : Date := OfficialJournal.entryIntoForce ⟨2022, 12, 7⟩ (some .twentiethDay)

/-- Art. 22, second paragraph and Art. 21(1). Start of application and repeal date. -/
def appliesFrom : Date := ⟨2025, 1, 1⟩

/-- Art. 21(1). Data, metadata and quality reports under Regulations 1165/2008, 543/2009
and 1185/2009 and Directive 96/16/EC survive repeal for periods even partly before
application. For a nonempty period it suffices to inspect its start. -/
def oldReportingSurvives (periodStart : Date) : Bool := decide (periodStart < appliesFrom)

/-! ## Population and detailed topics -/

/-- Art. 2(1). Classes split where only some activities qualify. The first constructor
excludes A.01.49, which has its own exhaustive cases. -/
inductive Activity where
  | groups011to015Except0149 | maintenance016 | other016
  | semiDomesticatedOrOtherLiveAnimals0149 | insects0149 | apiculture0149 | other0149
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1). Economic activity, primary or secondary, within the Union economic territory.
This classifies activities only. The imported holding definition is an input assumption. -/
def agriculturalActivity (inUnion : Bool) (a : Activity) : Bool :=
  inUnion && match a with
    | .groups011to015Except0149 | .maintenance016
    | .semiDomesticatedOrOtherLiveAnimals0149 | .apiculture0149 => true
    | _ => false

/-- Art. 3(1)-(2). The first four examples and other qualified statistical units form
the population. Goods and services include inputs, purchases and collections. Processing
includes hatcheries, dairy enterprises and slaughterhouses. -/
inductive UnitKind where
  | holding | commonLand | supplyingOrCollecting | processing | otherStatisticalUnit
  | agriculturalLand | agriculturalAnimal | nonFarmEnterpriseTrade | transactionsAndFlows
  deriving DecidableEq, Repr

/-- Art. 3(2)(a)-(d). Additional observation units depend on the requested statistic. -/
def inFrame (relevant : Bool) : UnitKind → Bool
  | .agriculturalLand | .agriculturalAnimal | .nonFarmEnterpriseTrade
  | .transactionsAndFlows => relevant
  | _ => true

/-- Art. 5(1)-(2), Annex (a)-(e). Distinct detailed topics, including both the price
of fertilisers and their nutrient content. -/
inductive Detail where
  | livestock | meat | animalDelivery | consumptionEggs | hatchingAndChicks | hatcheryStructure
  | farmMilk | milkAvailable | milkProcessing | monthlyCowMilk | dairyStructure
  | arableAndPermanentGrass | horticulture | permanentCrops | cereals | oilSeeds | grassManagement
  | priceIndices | rebasing | fertiliserPrices | feedPrices | energyPrices | landPrices | landRents
  | inorganicFertilisers | organicFertilisers | cropAndForage | cropResidues | nitrogenFixation
  | nitrogenDeposition | seedContents | livestockExcretion | manureWithdrawals
  | placedOnMarket | useInAgriculture
  deriving DecidableEq, Repr

/-- Art. 4(2)-(5) and Art. 5(1). Groups with distinct coverage tests. -/
inductive Group where
  | animal | crop | prices | fertiliserNutrients | nutrientBalances | market | use
  deriving DecidableEq, Repr

/-- Art. 5(1)(a)-(e) and Annex. Only point (d)(i) attracts the fertiliser coverage rule. -/
def Detail.group : Detail → Group
  | .livestock | .meat | .animalDelivery | .consumptionEggs | .hatchingAndChicks
  | .hatcheryStructure | .farmMilk | .milkAvailable | .milkProcessing | .monthlyCowMilk
  | .dairyStructure => .animal
  | .arableAndPermanentGrass | .horticulture | .permanentCrops | .cereals | .oilSeeds
  | .grassManagement => .crop
  | .priceIndices | .rebasing | .fertiliserPrices | .feedPrices | .energyPrices
  | .landPrices | .landRents => .prices
  | .inorganicFertilisers | .organicFertilisers => .fertiliserNutrients
  | .cropAndForage | .cropResidues | .nitrogenFixation | .nitrogenDeposition
  | .seedContents | .livestockExcretion | .manureWithdrawals => .nutrientBalances
  | .placedOnMarket => .market
  | .useInAgriculture => .use

/-- Art. 5(2), Annex (a). Capacity in eggs for incubation and chick production.
The threshold does not filter trade flows or the separate hatchery structure series. -/
def hatcheryProductionInScope (capacity : Nat) : Bool := decide (1000 < capacity)

/-! ## Electronic records and the transitional regime -/

/-- Art. 14(2) and Art. 4(5)(b). First applicable dates of two different Union duties
of professional users. No applicable duty is represented by `none`. -/
structure RecordDuties where
  keep : Option Date
  transmitToAuthorities : Option Date
  deriving Repr

/-- Art. 14(2). Reading of Implementing Regulation 2023/564, Arts. 2-5 as amended by
2025/2203, <https://eur-lex.europa.eu/eli/reg_impl/2023/564/2025-11-23>.
Electronic record keeping applies from 2026, with a possible waiver for uses before
2027. Supply on request is not treated as a general electronic transmission mandate
under Art. 4(5)(b). Either keeping date meets the cut-off for 2028. -/
def currentDuties (earlyWaiver : Bool) : RecordDuties :=
  ⟨some ⟨if earlyWaiver then 2027 else 2026, 1, 1⟩, none⟩

/-- Art. 14(1)-(2) and Art. 4(5)(b). In a reporting year either the common list
alone applies, or a national professional-use minimum applies in addition. -/
inductive UseRule where
  | commonList | ordinary | increased
  deriving DecidableEq, Repr

/-- Art. 14(2). Test the start of the preceding calendar year, inclusively. -/
def keepingInTime (duties : RecordDuties) (year : Nat) : Bool :=
  duties.keep.any fun d => decide (d ≤ (⟨year - 1, 1, 1⟩ : Date))

/-- Art. 14(1)(a)-(b), Art. 14(2)(a)-(b), Art. 4(5)(b). No use return outside the
applicable years. For the fallback every two years, take 2028 as the first year,
two years after 2026. Re-evaluate the keeping condition each year. Under the annual
regime the increase begins in the year *following* applicability of transmission. -/
def useRule (duties : RecordDuties) (year : Nat) : Option UseRule :=
  if year < 2028 then
    if year = 2026 then some .commonList else none
  else if keepingInTime duties year then
    if duties.transmitToAuthorities.any (fun d => decide (d.year < year)) then
      some .increased
    else some .ordinary
  else if year % 2 = 0 then some .commonList else none

/-- Art. 14(1)(a). No electronic duty can add a second reporting year during 2025-27. -/
theorem transition_only_2026 (duties : RecordDuties) (y : Nat) (h : y < 2028) :
    (useRule duties y).isSome = true ↔ y = 2026 := by
  by_cases e : y = 2026 <;> simp [useRule, h, e]

/-- Art. 14(2). Without timely keeping, even mandatory transmission cannot activate
the national percentage. -/
theorem fallback (duties : RecordDuties) (y : Nat) (h : 2028 ≤ y)
    (late : keepingInTime duties y = false) :
    useRule duties y = if y % 2 = 0 then some .commonList else none := by
  simp [useRule, Nat.not_lt.mpr h, late]

/-- Art. 4(5)(b). With timely record keeping and a transmission mandate, the strict
year boundary is necessary and sufficient for the higher percentage. -/
theorem increase_iff (keep : Option Date) (start : Date) (y : Nat) (h : 2028 ≤ y)
    (ready : keepingInTime ⟨keep, some start⟩ y = true) :
    useRule ⟨keep, some start⟩ y = some .increased ↔ start.year < y := by
  simp [useRule, Nat.not_lt.mpr h, ready, Option.any]

/-! ## Exact coverage tests -/

/-- Art. 4(2)-(5). A covered subset and its universe in identical units. -/
structure Share where
  covered : Nat
  total : Nat
  deriving Repr

/-- Art. 4(2)-(5), Art. 14(1)(b). Read "cover 95 %" and "cover 75 %" as floors.
Cross multiplication never rounds. An empty universe satisfies the quantitative
bound precisely with an empty subset. Representativeness remains a separate test. -/
def Share.meets (s : Share) (percent : Nat) : Bool :=
  decide (s.covered ≤ s.total ∧ percent * s.total ≤ 100 * s.covered)

/-- Art. 4(2)-(5). Enlarging a genuine subset without exceeding the universe preserves
compliance for any of the percentage floors. -/
theorem meets_mono {a b total p : Nat} (ok : (Share.mk a total).meets p = true)
    (more : a ≤ b) (bounded : b ≤ total) : (Share.mk b total).meets p = true := by
  simp only [Share.meets, decide_eq_true_eq] at *
  omega

/-- Art. 4(2)-(4). The maximum number of uncovered units is the floor of one
twentieth of the total, including for totals not divisible by twenty. -/
theorem uncovered_bound (s : Share) :
    s.meets 95 = true ↔ s.covered ≤ s.total ∧ s.total - s.covered ≤ s.total / 20 := by
  simp only [Share.meets, decide_eq_true_eq]
  omega

/-- Art. 4(3)-(4). National UAA before the exclusion, kitchen gardens within it,
and covered UAA already excluding gardens, all in square metres. -/
structure NationalArea where
  uaa : Nat
  kitchenGardens : Nat
  coveredOutsideGardens : Nat
  deriving Repr

/-- Art. 4(3)-(4). Reject impossible exclusions before natural-number subtraction. -/
def NationalArea.meets (a : NationalArea) : Bool :=
  decide (a.kitchenGardens ≤ a.uaa) &&
    (Share.mk a.coveredOutsideGardens (a.uaa - a.kitchenGardens)).meets 95

/-- Art. 4(5)(b), Art. 14(1)(b) and Annex (e). The covered Union area is the union
of the common crops and permanent grassland, without double counting. The denominator
is *all* Union UAA in square metres. National professional agricultural use is a separate
share, in a consistent exact unit for the measure being assessed, never a proxy based on
Union land. `commonCropsIncluded` checks the common list (common part in normal years).
The detailed data include treated areas and all active substances, including emergency uses. -/
structure UseData where
  commonCropsIncluded : Bool
  areasAndSubstances : Bool
  unionArea : Share
  nationalUse : Share
  deriving Repr

/-- Art. 4(5)(b) and Art. 14. The transitional derogation replaces the national test
while preserving the list and the Union-level requirement. -/
def UseData.meets (u : UseData) (rule : UseRule) : Bool :=
  u.commonCropsIncluded && u.areasAndSubstances && u.unionArea.meets 75 &&
    match rule with
    | .commonList => true
    | .ordinary => u.nationalUse.meets 85
    | .increased => u.nationalUse.meets 95

/-- Art. 4(5)(b). Satisfying the heightened requirement suffices under the ordinary rule. -/
theorem increased_implies_ordinary (u : UseData) (h : u.meets .increased = true) :
    u.meets .ordinary = true := by
  simp only [UseData.meets, Bool.and_eq_true, Share.meets, decide_eq_true_eq] at *
  exact ⟨h.1, h.2.1, by omega⟩

/-- Art. 4(5)(b) and Art. 14(1)(b). Even complete national coverage cannot remedy
an insufficient Union area. -/
theorem union_floor (u : UseData) (r : UseRule) (ok : u.meets r = true) :
    u.unionArea.meets 75 = true := by
  simp only [UseData.meets, Bool.and_eq_true] at ok
  exact ok.1.2

/-- Art. 4(1)-(5) and Annex (d)-(e). A detailed topic selects the applicable test.
Supply coverage of the entire domain for animal or crop production and of the whole
fertiliser nutrients topic for Art. 4(4), not a new denominator per detailed series.
`livestock` is national milli-LSU. `related` covers the related
activities or outputs for animals, production volumes for crops and fertiliser nutrients.
`fertilisingProducts` uses Regulation 2019/1009 Art. 2(1), with animal manure excluded
from the organic fertilisers series. `market` counts all distinct products placed on
the national market under Regulation 1107/2009 Art. 3(9), including parallel trade and
emergency authorisations. All active substances in those products must be covered. -/
structure Evidence where
  representative : Bool
  livestock : Share
  area : NationalArea
  related : Bool
  fertilisingProducts : Bool
  market : Share
  allMarketSubstances : Bool
  useData : UseData
  deriving Repr

/-- Art. 4(1)-(5), Art. 9(2) and Art. 14. `none` means no applicable return under
these year rules. This checks coverage on a scheduled series, independently of any
specific exemption. Prices and nutrient balances have no extra Art. 4 percentage. -/
def coverage (topic : Detail) (duties : RecordDuties) (year : Nat) (e : Evidence) :
    Option Bool :=
  if year < 2025 then none else
    let specific := match topic.group with
      | .animal => some (e.livestock.meets 95 && e.related)
      | .crop => some (e.area.meets && e.related)
      | .fertiliserNutrients => some (e.fertilisingProducts && e.area.meets && e.related)
      | .prices | .nutrientBalances => some true
      | .market => some (e.market.covered == e.market.total && e.allMarketSubstances)
      | .use => (useRule duties year).map e.useData.meets
    specific.map fun ok => e.representative && ok

/-- Art. 4(1). No successful result, including under the transitional regime, can
dispense with representativeness. -/
theorem representative_required (t : Detail) (d : RecordDuties) (y : Nat) (e : Evidence)
    (h : coverage t d y e = some true) : e.representative = true := by
  unfold coverage at h
  split at h
  · contradiction
  · simp only [Option.map_eq_some_iff, Bool.and_eq_true] at h
    obtain ⟨_, _, hRep, _⟩ := h
    exact hRep

/-- Art. 4(3)-(4). The nutrient test for fertilisers implies the crop test for the
same area and volume evidence. The reverse requires product coverage too. -/
theorem fertiliser_implies_crop (d : RecordDuties) (y : Nat) (e : Evidence)
    (h : coverage .inorganicFertilisers d y e = some true) :
    coverage .arableAndPermanentGrass d y e = some true := by
  by_cases early : y < 2025
  · simp [coverage, early] at h
  · simp [coverage, early, Detail.group] at h ⊢
    exact ⟨h.1, h.2.1.2, h.2.2⟩

/-! ## Series, years and transmission -/

/-- Art. 7(1) and Art. 14. Three times in a decade differs from every three years. -/
inductive Frequency where
  | monthly | quarterly | twiceAYear | subannual | annual | threePerDecade
  | everyThreeYears | everyFiveYears | once | biennial
  deriving DecidableEq, Repr

/-- Art. 9(1)-(2), Annex (a)-(e). A common reference period for each series.
The two livestock observation windows have different dimensions. -/
inductive Reference where
  | month | quarter | year | mayOrJune | novemberOrDecember
  | fourQuarters | threeHalfYears | twoHalfYears
  deriving DecidableEq, Repr

/-- Art. 5(2). One combination of transmission frequency, reference period and
applicable dimensions. -/
structure Series where
  frequency : Frequency
  period : Reference
  organic : Bool
  regional : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2), Art. 7(1), Art. 9(2), Annex (a)-(e). Baseline rows, before exemptions
and Art. 14. In absolute input prices the five-year series is for the country weights.
The livestock and delivery series can concern different variables. -/
def Detail.series : Detail → List Series
  | .livestock => [⟨.twiceAYear, .mayOrJune, false, false⟩,
      ⟨.twiceAYear, .novemberOrDecember, true, true⟩,
      ⟨.annual, .novemberOrDecember, true, true⟩, ⟨.annual, .year, true, true⟩,
      ⟨.threePerDecade, .year, false, false⟩]
  | .meat => [⟨.monthly, .month, false, false⟩, ⟨.annual, .year, true, false⟩]
  | .animalDelivery => [⟨.twiceAYear, .fourQuarters, false, false⟩,
      ⟨.twiceAYear, .threeHalfYears, false, false⟩, ⟨.annual, .twoHalfYears, false, false⟩]
  | .consumptionEggs => [⟨.annual, .year, true, false⟩, ⟨.threePerDecade, .year, true, false⟩]
  | .hatchingAndChicks | .monthlyCowMilk => [⟨.monthly, .month, false, false⟩]
  | .hatcheryStructure | .cereals | .oilSeeds | .landPrices | .landRents
  | .inorganicFertilisers | .placedOnMarket => [⟨.annual, .year, false, false⟩]
  | .farmMilk => [⟨.annual, .year, true, true⟩]
  | .milkAvailable | .milkProcessing | .useInAgriculture => [⟨.annual, .year, true, false⟩]
  | .dairyStructure | .grassManagement => [⟨.threePerDecade, .year, false, false⟩]
  | .arableAndPermanentGrass | .permanentCrops =>
      [⟨.subannual, .year, false, false⟩, ⟨.annual, .year, true, true⟩]
  | .horticulture => [⟨.subannual, .year, false, false⟩, ⟨.annual, .year, true, false⟩]
  | .priceIndices => [⟨.quarterly, .quarter, false, false⟩, ⟨.annual, .year, false, false⟩]
  | .rebasing => [⟨.everyFiveYears, .quarter, false, false⟩, ⟨.everyFiveYears, .year, false, false⟩]
  | .fertiliserPrices | .feedPrices | .energyPrices =>
      [⟨.annual, .year, false, false⟩, ⟨.everyFiveYears, .year, false, false⟩]
  | .organicFertilisers => [⟨.everyThreeYears, .year, false, false⟩]
  | .cropAndForage | .cropResidues | .nitrogenFixation | .nitrogenDeposition
  | .seedContents | .livestockExcretion | .manureWithdrawals =>
      [⟨.everyFiveYears, .year, false, false⟩]

/-- Art. 7(1), Art. 9(2) and Art. 14(1)-(2). Frequencies in force for a reference
year. The Annex alone does not determine the phase of every multi-year series.
Only the use series has the special 2026 and fallback calendar here. -/
def applicableSeries (t : Detail) (duties : RecordDuties) (year : Nat) : List Series :=
  if year < 2025 then [] else
    match t with
    | .useInAgriculture =>
      match useRule duties year with
      | none => []
      | some .commonList => [⟨if year = 2026 then .once else .biennial, .year, true, false⟩]
      | some .ordinary | some .increased => t.series
    | _ => t.series

/-- Art. 5(2), Annex. No detailed topic is without a baseline series. -/
theorem every_detail_has_series (t : Detail) : t.series ≠ [] := by
  cases t <;> decide

/-- Art. 14(1)-(2). Only an actual use return gives rise to a use coverage result. -/
theorem use_schedule_agrees (d : RecordDuties) (y : Nat) (e : Evidence) :
    coverage .useInAgriculture d y e = none ↔ applicableSeries .useInAgriculture d y = [] := by
  by_cases h : y < 2025
  · simp [coverage, applicableSeries, h]
  · cases hr : useRule d y with
    | none => simp [coverage, applicableSeries, h, Detail.group, hr]
    | some r => cases r <;> simp [coverage, applicableSeries, h, Detail.group, hr, Detail.series]

/-- Art. 14(1), Implementing Regulation 2023/1537, Art. 6 and Annex I (data sets 1
and 2), <https://eur-lex.europa.eu/eli/reg_impl/2023/1537/2023-07-26>.
Market statistics concern calendar years, use concerns harvest year 2026.
No deadline is extrapolated to a later implementing regime. -/
def transitionalDeadline (t : Detail) (year : Nat) : Option Date :=
  if (t == .placedOnMarket && 2025 ≤ year && year ≤ 2027) ||
     (t == .useInAgriculture && year == 2026) then some ⟨year + 1, 12, 31⟩
  else none

/-- Art. 9(3). Permissible base years, including historical bases. -/
def priceBaseYear (year : Nat) : Bool := year % 5 == 0

/-- Art. 9(3). A five-year step preserves the base-year condition. -/
theorem base_cycle (y : Nat) : priceBaseYear (y + 5) = priceBaseYear y := by
  simp [priceBaseYear]

/-! ## Conditions, exemptions and limits -/

/-- Art. 5(3)-(5), (12). The aggregate must integrate the relevant organic production
and products under Regulation 2018/848 even where no separate breakdown is due.
Pre-checks, metadata, specified format and single entry point are mandatory.
When a regional dimension applies, only Germany may use NUTS 1. -/
def regularReturn (s : Series) (state : MemberState) (nutsLevel : Nat)
    (aggregated organicIntegrated organicBreakdown preChecked metadata format singleEntry : Bool) :
    Bool :=
  aggregated && organicIntegrated && (!s.organic || organicBreakdown) &&
  preChecked && metadata && format &&
  singleEntry && (!s.regional || nutsLevel == 2 || (state == .germany && nutsLevel == 1))

/-- Art. 5(6). Exclusion of values requires justification to Eurostat even at zero
prevalence. The regulation specifies no numerical limit for low prevalence. -/
def mayOmit (lowOrZero justified : Bool) : Bool := lowOrZero && justified

/-- Art. 7(2). Ceiling for the combined information loss from applying frequency
thresholds for a predefined variable. Compare to its expected EU total in the same
units. Limited impact of the particular Member State remains a separate condition. -/
def frequencyExemptionPossible (predefined limitedImpact : Bool) (lost expectedEU : Nat) : Bool :=
  predefined && limitedImpact && decide (100 * lost ≤ 5 * expectedEU)

/-- Art. 7(2). No subset of the losses allowed by a compliant threshold scheme can
itself exceed the ceiling. -/
theorem loss_bound {pre limited : Bool} {loss total part : Nat}
    (ok : frequencyExemptionPossible pre limited loss total = true) (h : part ≤ loss) :
    20 * part ≤ total := by
  simp [frequencyExemptionPossible] at ok
  omega

/-- Art. 7(3). A distinct possible transmission exemption for production statistics,
assessed against national or regional production. Neither exemption is automatic. -/
def productionExemptionPossible (t : Detail) (predefined limitedNationalOrRegional : Bool) :
    Bool :=
  (t.group == .animal || t.group == .crop) && predefined && limitedNationalOrRegional

/-- Art. 5(8)(b). Counts of distinct detailed topics in a rolling five-year window.
New topics are included in the amended count. -/
def topicChangeLimits (amended added : Nat) : Bool :=
  decide (added ≤ amended ∧ amended ≤ 4 ∧ added ≤ 1)

/-- Art. 5(11). In a five-year window following a qualifying delegated act under
Art. 5(8) or (9), exclude plant protection variables from the count. An act amending
the organic dimension does not trigger this cap. -/
def variableLimit (qualifyingAct : Bool) (allChanges plantChanges : Nat) : Bool :=
  decide (plantChanges ≤ allChanges ∧ (qualifyingAct = true → allChanges - plantChanges ≤ 90))

/-- Art. 5(10)(f). Durations are days from the end of the reference period, measured
against the first implementing act. The exception requires the reduction to be due
solely to innovation or new digital sources available in every Member State. It does
not remove the freeze or the feasibility study and consideration of its results. -/
def deadlineChange (onDate : Date) (originalDays revisedDays : Nat)
    (studyConsidered solelyEUWideInnovation : Bool) : Bool :=
  decide ((⟨2030, 1, 1⟩ : Date) ≤ onDate) && studyConsidered &&
    (solelyEUWideInnovation || decide (100 * revisedDays ≥ 80 * originalDays))

/-- Art. 5(10)(f). Without the exception at most one fifth of the original days
may be removed, irrespective of how many revisions have already occurred. -/
theorem reduction_bound (d : Date) (old new : Nat) (study : Bool)
    (h : deadlineChange d old new study false = true) : 5 * (old - new) ≤ old := by
  simp [deadlineChange] at h
  omega

/-- Art. 4(6), Art. 5(10), Art. 6(4), Art. 7(4), Art. 9(4) and Art. 14(1).
Adopt at least twelve months before the start of the reference year (1 January),
or the relevant reference period for Art. 9(4). The cut-off is the corresponding
date in the preceding year, clipped for leap day. -/
def timelySpecification (adopted start : Date) : Bool :=
  decide (adopted ≤ (⟨start.year - 1, start.month,
    min start.day (daysInMonth (start.year - 1) start.month)⟩ : Date))

/-- Art. 6(3)-(4)(a). Ad hoc power from reference year 2024, distinct from the first
regular periods in 2025. Count each characteristic, unit and dimension combination.
Where a previous return exists, require two complete years from its transmission
deadline to expire before the next collection starts, under Regulation 1182/71 Art. 3. -/
def adHocLimits (year variables : Nat) (previousDeadline : Option Date)
    (collectionStart : Date) (holidays : List Date) : Bool :=
  decide (2024 ≤ year ∧ variables ≤ 50) &&
    previousDeadline.all fun d =>
      decide (Reg1182_71.periodEnd holidays d (.years 2) < collectionStart.toDays)

/-- Art. 8(1), (3). For sources and methods under Art. 8(1)(c), notification with
quality details must take place during the preceding year. All sources must meet
Art. 10. The caller supplies a nonempty selection from Art. 8(1). -/
def sourceConditions (quality usesPointC : Bool) (year : Nat)
    (noticeWithDetails : Option Date) : Bool :=
  quality && (!usesPointC || noticeWithDetails.any fun d => d.year + 1 == year)

/-- Art. 13(2). Upper limit on the Union contribution in cents for already eligible
costs. This is a cap, subject to funding and the annual budget under Art. 13(3). -/
def withinGrantCap (grant eligible : Nat) : Bool := decide (100 * grant ≤ 95 * eligible)

/-- Art. 16(1). Latest day to request a derogation, measured from entry into force
of the act concerned. Regulation 1182/71 Art. 3 accounts for weekends and holidays. -/
def requestDeadline (entry : Date) (holidays : List Date) : Date :=
  Reg1182_71.periodEndDate holidays entry (.months 3)

/-- Art. 16(1). Necessary conditions for a grant, in whole months. The reasoned
request must explain the major adaptations and include a timeline. The Commission
still has discretion and must minimise effects on comparability and aggregates. -/
def derogationPossible (article14para1 majorAdaptations reasonedWithTimeline : Bool)
    (entry request : Date) (holidays : List Date) (months : Nat) : Bool :=
  !article14para1 && majorAdaptations && reasonedWithTimeline &&
    decide (entry ≤ request ∧ request ≤ requestDeadline entry holidays ∧ 0 < months ∧ months ≤ 36)

/-- Art. 16(1). The prohibition protects the entire Art. 14(1) regime even if
national adaptations are substantial. -/
theorem no_transition_derogation (major reasoned : Bool) (entry request : Date)
    (hol : List Date) (months : Nat) :
    derogationPossible true major reasoned entry request hol months = false := by
  simp [derogationPossible]

/-! ## Reports -/

/-- Art. 10(5)-(6). Deadlines for ordinary quality reports, numbered from zero.
Price indices, including weights and rebased indices, have a different schedule. -/
def qualityDeadline (topic : Detail) (n : Nat) : Option Date :=
  match topic with
  | .priceIndices | .rebasing => none
  | _ => some ⟨2028 + 3 * n, 6, 30⟩

/-- Art. 10(6). The first index quality report has a lower date bound. Further
reports are five years apart and accompany the weights, rebased indices and separate
methodological reports. The first transmission date is an input, not a due date. -/
def indexReport (first sent : Date) (n : Nat) (withWeightsIndicesAndMethods : Bool) : Bool :=
  withWeightsIndicesAndMethods && decide ((⟨2028, 12, 31⟩ : Date) ≤ first ∧
    first ≤ sent ∧ sent.year = first.year + 5 * n ∧ (n = 0 → sent = first))

/-- Art. 18. Deadline for the Commission's implementation report to Parliament and
the Council, numbered from zero. -/
def implementationDeadline (n : Nat) : Date := ⟨2029 + 5 * n, 12, 31⟩

/-! ### Art. 19 of 32022R2379: committee procedure -/

/-- Art. 19(1) of 32022R2379: the Commission is assisted by the European Statistical System Committee established by Regulation (EC) No 223/2009, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art19Committee : String := "the European Statistical System Committee established by Regulation (EC) No 223/2009"

/-- Art. 19(2) of 32022R2379: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art19ExaminationProcedure : Bool := true

/-- Art. 19(2) of 32022R2379: no provision that a missing opinion bars adoption. -/
def art19NoOpinionBars : Bool := false

end EuLaw.Agriculture.AgriculturalInputOutput
