import EuLawLean.Institutions.Population2026
import EuLawLean.Time.Reg1182_71

/-!
# Integrated farm statistics (Regulation (EU) 2018/1091, CELEX 32018R1091)

* [Basic act](https://eur-lex.europa.eu/eli/reg/2018/1091/oj).
* [Consolidation of 22 December 2021](https://eur-lex.europa.eu/eli/reg/2018/1091/2021-12-22/eng)
  (02018R1091-20211222), checked on 12 December 2026. Regulation (EU) 2021/2269
  amended the financing provisions (Arts. 13 and 14). The initiative for 2030 to 2039
  (Ares(2026)8956475, consultation report) is outside the enacted schedule.
* Art. 2(a), (b), (d) and (e) also supply the four definitions used by Art. 2 of
  Regulation (EU) 2022/2379. The coverage tests below belong to 2018/1091 alone.
* See also Implementing Regulation (EU) 2024/2914, Annex, section II (2026 land
  variables), <https://eur-lex.europa.eu/eli/reg_impl/2024/2914/oj>.

Scope: statistical units, frame construction, core and module collections, reference
periods and transmission time limits. Inputs describe one Member State at a time.
The register must be exhaustive, without duplicate units or double counting of common
land. Regional representativeness, Annex V precision, the correspondence of economic
thresholds and evidence sent to Eurostat are facts supplied by the caller. No estimation
of weights, variable catalogues, ad hoc data, administrative sources or funding rules.
-/

namespace EuLaw.Agriculture.IntegratedFarmStatistics

open EuLaw.Institutions EuLaw.Time

/-! ## Statistical units -/

/-- Art. 2(a). NACE Rev. 2 groups A.01.1 to A.01.5, with class 01.49 split out,
and the maintenance activity of A.01.6. Classifications refer to economic activities. -/
inductive Activity where
  | nonPerennial | perennial | propagation | animalsExcept0149 | mixed
  | semiDomesticatedOrOtherExceptInsects | raisingInsects | beekeepingHoneyWax
  | other0149 | maintainGoodAgriculturalAndEnvironmentalCondition | other
  deriving DecidableEq

/-- Art. 2(a), second sentence. Beekeeping is independently included in class 01.49. -/
def Activity.qualifies : Activity → Bool
  | .raisingInsects | .other0149 | .other => false
  | _ => true

/-- Art. 2(a). Both primary and secondary activities in the Union's economic
territory count. The lists omit all activities outside that territory. -/
structure Enterprise where
  technicalUnit : Bool
  economicUnit : Bool
  singleManagement : Bool
  primaryInEU : List Activity
  secondaryInEU : List Activity

/-- Art. 2(a). A qualifying secondary activity suffices under the same management. -/
def Enterprise.isHolding (e : Enterprise) : Bool :=
  e.technicalUnit && e.economicUnit && e.singleManagement &&
    (e.primaryInEU ++ e.secondaryInEU).any Activity.qualifies

/-- Art. 2(b). Count distinct Art. 2(a) holdings using this land for production. -/
structure CommonLand where
  commonRights : Bool
  producingHoldings : Nat
  allocatedAmongThem : Bool

/-- Art. 2(b). Land already allocated among the users is not a separate common unit. -/
def CommonLand.isUnit (l : CommonLand) : Bool :=
  l.commonRights && decide (2 ≤ l.producingHoldings) && !l.allocatedAmongThem

/-- Art. 3(2), Art. 2(a) and (b). A candidate is tested in its own capacity. -/
inductive Candidate where
  | enterprise (e : Enterprise)
  | common (l : CommonLand)

/-- Art. 3(2). Eligibility precedes application of the physical thresholds. -/
def Candidate.eligible : Candidate → Bool
  | .enterprise e => e.isHolding
  | .common l => l.isUnit

/-- Art. 2(d), Annex I. Age bands are in completed years, pig weights are live
weights. A breeding doe is a female rabbit used for breeding.
Cattle age 2 and above are split by sex and cow status. -/
inductive Animal where
  | bovineUnderOne | bovineOneToUnderTwo | maleBovineTwoPlus | heiferTwoPlus
  | dairyCow | nonDairyCow | sheepOrGoat
  | pigletUnder20kg | breedingSowAtLeast50kg | otherPig
  | broiler | layingHen | turkey | duck | goose | ostrich | otherPoultry
  | breedingDoe
  deriving DecidableEq

/-- Art. 2(d), Annex I. Thousandths of a livestock unit per head, exactly. -/
def Animal.milliLSU : Animal → Nat
  | .bovineUnderOne => 400
  | .bovineOneToUnderTwo => 700
  | .maleBovineTwoPlus | .dairyCow => 1000
  | .heiferTwoPlus | .nonDairyCow => 800
  | .sheepOrGoat => 100
  | .pigletUnder20kg => 27
  | .breedingSowAtLeast50kg => 500
  | .otherPig => 300
  | .broiler => 7
  | .layingHen => 14
  | .turkey => 30
  | .duck => 10
  | .goose | .breedingDoe => 20
  | .ostrich => 350
  | .otherPoultry => 1

/-- Art. 2(d), Annex I. Sum the classified head counts before comparing to any limit. -/
def livestock : List (Animal × Nat) → Nat
  | [] => 0
  | (a, n) :: rest => n * a.milliLSU + livestock rest

/-- Art. 2(e) and (g). Disjoint farming areas in square metres. Separate out kitchen
gardens for own food consumption from all other components, regardless of tenure. -/
structure Land where
  arable : Nat := 0
  permanentGrassland : Nat := 0
  permanentCrops : Nat := 0
  otherUtilised : Nat := 0
  kitchenGardens : Nat := 0

/-- Art. 3(1), (3). Apply the exclusion on both sides of the national comparison. -/
def Land.coverageArea (l : Land) : Nat :=
  l.arable + l.permanentGrassland + l.permanentCrops + l.otherUtilised

/-- Art. 2(e), Annex II. Use the full UAA where the text does not exclude gardens. -/
def Land.uaa (l : Land) : Nat := l.coverageArea + l.kitchenGardens

/-- Art. 3(2), Annex II, including footnote 1. Subareas are in square metres and
can overlap other rows, so they never get added to UAA. Use fresh vegetables with
strawberries and count only cultivated mushrooms. The specialist group sums
aromatic, medicinal and culinary plants, flowers, ornamentals, seeds, seedlings and
nurseries. The fruit group sums fruit (including citrus), berries, nuts and remaining
permanent crops apart from nurseries, vines and olives. Standard Output (SO) in euro
cents is an input under Delegated Regulation (EU) No 1198/2014 for Art. 3(3). -/
structure Record where
  unit : Candidate
  land : Land := {}
  animals : List (Animal × Nat) := []
  potatoes : Nat := 0
  vegetablesAndStrawberries : Nat := 0
  specialistGroup : Nat := 0
  fruitGroup : Nat := 0
  vineyards : Nat := 0
  olives : Nat := 0
  greenhouses : Nat := 0
  mushrooms : Nat := 0
  standardOutput : Nat

/-- Art. 3(2), Annex II. Each row is an alternative, including each grouped row. -/
inductive Item where
  | uaa | arable | potatoes | vegetablesAndStrawberries | specialistGroup | fruitGroup
  | vineyards | olives | greenhouses | mushrooms | stock
  deriving DecidableEq

/-- Art. 3(2), Annex II. Compare areas in m² (1 ha = 10,000 m²) and stock in milli-LSU. -/
def Item.threshold : Item → Nat
  | .uaa => 50000
  | .arable => 20000
  | .potatoes | .vegetablesAndStrawberries => 5000
  | .specialistGroup => 2000
  | .fruitGroup | .olives => 3000
  | .vineyards => 1000
  | .greenhouses | .mushrooms => 100
  | .stock => 1700

/-- Art. 3(2), Annex II. Stock uses the same Annex I weights as national coverage. -/
def Record.amount (r : Record) : Item → Nat
  | .uaa => r.land.uaa
  | .arable => r.land.arable
  | .potatoes => r.potatoes
  | .vegetablesAndStrawberries => r.vegetablesAndStrawberries
  | .specialistGroup => r.specialistGroup
  | .fruitGroup => r.fruitGroup
  | .vineyards => r.vineyards
  | .olives => r.olives
  | .greenhouses => r.greenhouses
  | .mushrooms => r.mushrooms
  | .stock => livestock r.animals

/-- Art. 3(2), Annex II. The eleven rows in legislative order. -/
def items : List Item :=
  [Item.uaa, .arable, .potatoes, .vegetablesAndStrawberries, .specialistGroup,
   .fruitGroup, .vineyards, .olives, .greenhouses, .mushrooms, .stock]

/-- Art. 3(2), Annex II. "Meet" includes equality. -/
def meetsAny (threshold : Item → Nat) (r : Record) : Bool :=
  items.any
    (fun i => decide (threshold i ≤ r.amount i))

/-- Art. 3(2). Ordinary frame membership before any national adjustment. -/
def ordinary (r : Record) : Bool := r.unit.eligible && meetsAny Item.threshold r

/-! ## National coverage and adjustments -/

/-- Art. 3(1)-(4). Area excluding gardens in m², stock in milli-LSU and SO in cents. -/
structure Totals where
  area : Nat
  stock : Nat
  output : Nat
  deriving DecidableEq, Repr

/-- Art. 3(1)-(4). Aggregate represented units, not the unweighted sample. -/
def totals : List Record → Totals
  | [] => ⟨0, 0, 0⟩
  | r :: rs =>
    let t := totals rs
    ⟨r.land.coverageArea + t.area, livestock r.animals + t.stock, r.standardOutput + t.output⟩

/-- Art. 3(1). Exact minimum. An absent resource has no uncovered quantity.
The subsets in the frame calculations ensure that represented amounts cannot exceed totals. -/
def reaches98 (represented national : Nat) : Bool :=
  decide (98 * national ≤ 100 * represented)

/-- Art. 3(1), (3) and (4). Both tests use their own national denominator. -/
def Totals.covers (part national : Totals) : Bool :=
  reaches98 part.area national.area && reaches98 part.stock national.stock

/-- Art. 3(1). At most one fiftieth may be missing, even for small indivisible counts. -/
theorem reaches98_iff_missing (part national : Nat) :
    reaches98 part national = true ↔ 50 * (national - part) ≤ national := by
  simp only [reaches98, decide_eq_true_eq]
  omega

/-- Art. 3(1). Surplus in either measure cannot compensate for a shortfall in the other. -/
theorem coverage_fails_iff (p n : Totals) :
    p.covers n = false ↔ 100 * p.area < 98 * n.area ∨ 100 * p.stock < 98 * n.stock := by
  simp [Totals.covers, reaches98]
  omega

/-- Art. 3(1). Enlarging either represented amount preserves compliance. -/
theorem coverage_mono {p q n : Totals} (h : p.covers n = true)
    (ha : p.area ≤ q.area) (hs : p.stock ≤ q.stock) : q.covers n = true := by
  simp only [Totals.covers, reaches98, Bool.and_eq_true, decide_eq_true_eq] at *
  constructor <;> omega

/-- Art. 3(1)-(2). Keep eligible sub-threshold units in the national denominators. -/
def nationalTotals (register : List Record) : Totals :=
  totals (register.filter fun r => r.unit.eligible)

/-- Art. 3(4). The duty to extend turns on the ordinary frame alone.
Read the abbreviated UAA reference here with the garden exclusion in Art. 3(1). -/
def mustExtend (register : List Record) : Bool :=
  !(totals (register.filter ordinary)).covers (nationalTotals register)

/-- Art. 3(3). Higher physical cut-offs are expressed as increments in each row's
units. For an economic cut-off we take SO as the measure and require correspondence
as an external finding. A reduction is read as retaining a subset of the ordinary frame. -/
inductive Reduction where
  | physical (increase : Item → Nat)
  | economic (minimumSO : Nat) (corresponding : Bool)

/-- Art. 3(3). Economic correspondence is a condition on the rule itself. -/
def Reduction.valid : Reduction → Bool
  | .physical increase =>
    items.any
      (fun i => increase i != 0)
  | .economic _ corresponding => corresponding

/-- Art. 3(3). Apply the approved alternative to the original frame. -/
def Reduction.retains (rule : Reduction) (r : Record) : Bool :=
  ordinary r && match rule with
    | .physical increase => meetsAny (fun i => i.threshold + increase i) r
    | .economic minimumSO _ => decide (minimumSO ≤ r.standardOutput)

/-- Art. 3(3)-(4). SO is tested strictly on the original frame, physical cover on
the result. The ordinary frame cannot be reduced when extension is compulsory. -/
def mayReduce (register : List Record) (rule : Reduction) (priorEurostatApproval : Bool) : Bool :=
  let n := nationalTotals register
  let base := totals (register.filter ordinary)
  priorEurostatApproval && rule.valid && base.covers n &&
    decide (98 * n.output < 100 * base.output) &&
    (totals (register.filter rule.retains)).covers n

/-- Art. 3(3). A reduced frame never removes the need for prior approval or for
both independent physical minima, irrespective of how much SO it represents. -/
theorem reduction_safeguards {rs : List Record} {rule : Reduction} {approved : Bool}
    (h : mayReduce rs rule approved = true) :
    approved = true ∧ (totals (rs.filter rule.retains)).covers (nationalTotals rs) = true := by
  simp only [mayReduce, Bool.and_eq_true] at h
  exact ⟨h.1.1.1.1, h.2⟩

/-- Art. 3(3). Exactly 98% of SO is insufficient, including the zero-output case. -/
theorem no_reduction_at_equality (rs : List Record) (rule : Reduction) (approved : Bool)
    (h : 100 * (totals (rs.filter ordinary)).output = 98 * (nationalTotals rs).output) :
    mayReduce rs rule approved = false := by
  simp [mayReduce, h]

/-- Art. 3(4). A decrease in a row's units (bounded below at zero), an additional
threshold test supplied by the Member State, or both. Use zero and false for unused
options. An additional threshold can concern a characteristic outside Annex II. -/
structure Extension where
  decrease : Item → Nat
  additional : Record → Bool

/-- Art. 3(4). New thresholds cannot turn ineligible entities into statistical units. -/
def Extension.includes (e : Extension) (r : Record) : Bool :=
  r.unit.eligible && (meetsAny (fun i => i.threshold - e.decrease i) r || e.additional r)

/-- Art. 3(4). Lower or additional thresholds retain every ordinary unit. -/
theorem ordinary_in_extension (e : Extension) (r : Record) (h : ordinary r = true) :
    e.includes r = true := by
  simp only [ordinary, Bool.and_eq_true, meetsAny, List.any_eq_true, decide_eq_true_eq] at h
  obtain ⟨eligible, i, mem, hi⟩ := h
  simp only [Extension.includes, eligible, Bool.true_and, Bool.or_eq_true, meetsAny,
    List.any_eq_true, decide_eq_true_eq]
  exact Or.inl ⟨i, mem, Nat.le_trans (Nat.sub_le _ _) hi⟩

/-- Art. 3(1), (4). A required extension must cure the deficit, not merely add units. -/
def adequateExtension (rs : List Record) (e : Extension) : Bool :=
  mustExtend rs && (totals (rs.filter e.includes)).covers (nationalTotals rs)

/-- Art. 3(3)-(4). The two adjustment routes are mutually exclusive. -/
theorem extension_bars_reduction {rs : List Record} (h : mustExtend rs = true)
    (rule : Reduction) (approved : Bool) : mayReduce rs rule approved = false := by
  simp [mustExtend] at h
  simp [mayReduce, h]

/-! ## Collection programme -/

/-- Art. 5(1). The three statutory waves, before the limited Art. 19 substitution. -/
inductive Wave where
  | first | y2023 | y2026
  deriving DecidableEq

/-- Art. 19. Apply the 2020 to 2019 substitution only where necessary for Greece
or Portugal. Here it feeds Art. 5, Art. 6(1), Art. 7(1)(a)-(c) and Art. 12(1).
The further references in Art. 8(2), Art. 13(4), Art. 14(1) and Annex V are outside scope. -/
def Wave.year (w : Wave) (state : MemberState) (necessary : Bool) : Nat :=
  match w with
  | .first => if necessary && (state == .greece || state == .portugal) then 2019 else 2020
  | .y2023 => 2023
  | .y2026 => 2026

/-- Art. 19. The derogation cannot move either later wave or benefit a third State. -/
theorem early_iff (w : Wave) (s : MemberState) (need : Bool) :
    w.year s need = 2019 ↔ w = .first ∧ need = true ∧ (s = .greece ∨ s = .portugal) := by
  cases w <;> simp [Wave.year]
  by_cases hg : s = .greece <;> simp [hg]

/-- Arts. 5(1)-(2), 6(1)-(2) and 7(3). A sample must be weighted to represent
holdings in each region and designed to achieve Annex V precision. -/
inductive Method where
  | census
  | sample (representativeInEveryRegion annexVDesign : Bool)
  deriving DecidableEq

/-- Art. 5(2), Art. 6(2) and Art. 7(3). The two sampling safeguards are cumulative. -/
def Method.valid : Method → Bool
  | .census => true
  | .sample regional precision => regional && precision

/-- Art. 5(1)-(2), Art. 6(1)-(2). A missing return is represented by none.
The first wave requires a census of the ordinary or approved reduced frame. The
extension stratum, if present, must provide Annex III data only for that wave.
For later waves no additional Art. 6 obligation is tested. -/
def coreCompliant (w : Wave) (extensionStratum : Bool) (method : Option Method) : Bool :=
  if extensionStratum && w != .first then true
  else if !extensionStratum && w == .first then method == some .census
  else method.any Method.valid

/-- Art. 5(1), Art. 6(2). The sampling option on the extension cannot spill
over to the original census population. -/
theorem first_sample_iff (ext regional precision : Bool) :
    coreCompliant .first ext (some (.sample regional precision)) = true ↔
      ext = true ∧ regional = true ∧ precision = true := by
  cases ext <;> simp [coreCompliant, Method.valid]

/-- Art. 7(1)(a)-(h), Annex IV. Orchard is assessed per individual crop. -/
inductive Topic where
  | labour | ruralDevelopment | animalHousingAndManure | irrigation | soil
  | machinery | orchard | vineyard
  deriving DecidableEq

/-- Art. 7(1)(a)-(h). Schedule before applying the national conditions. -/
def Topic.scheduled (t : Topic) (w : Wave) : Bool :=
  match t with
  | .labour | .ruralDevelopment => true
  | .animalHousingAndManure => w != .y2023
  | .irrigation | .soil | .machinery | .orchard => w == .y2023
  | .vineyard => w == .y2026

/-- Art. 7(7). Irrigable area and full UAA in m² for one NUTS 2 region.
Assume a complete partition of the country and irrigable area within UAA. -/
structure Region where
  irrigable : Nat
  uaa : Nat

/-- Art. 7(7). Derive both national totals from the same NUTS 2 regions.
A zero-area region contributes no irrigable land and cannot block the exemption.
With zero national UAA the strict national test fails, so no exemption is inferred. -/
def irrigationExempt (regions : List Region) : Bool :=
  decide (100 * (regions.map Region.irrigable).sum < 2 * (regions.map Region.uaa).sum) &&
    regions.all (fun r => r.uaa == 0 || decide (100 * r.irrigable < 5 * r.uaa))

/-- Art. 7(7). A single positive-area region at 5% or above vetoes the exemption. -/
theorem region_blocks_exemption {r : Region} {rs : List Region} (mem : r ∈ rs)
    (pos : 0 < r.uaa) (h : 5 * r.uaa ≤ 100 * r.irrigable) : irrigationExempt rs = false := by
  apply Bool.eq_false_iff.mpr
  intro exempt
  simp only [irrigationExempt, Bool.and_eq_true, List.all_eq_true, Bool.or_eq_true,
    beq_iff_eq, decide_eq_true_eq] at exempt
  have := exempt.2 r mem
  omega

/-- Art. 7(1)-(2), (5)-(7). The population is the Art. 3(2) or (3) frame.
Use national m² producing entirely or mainly for the market, separately for the
orchard crop in question or for wine grapes. 1,000 ha = 10,000,000 m². -/
def moduleRequired (t : Topic) (w : Wave) (marketArea : Nat) (regions : List Region) : Bool :=
  t.scheduled w && match t with
    | .orchard | .vineyard => decide (10000000 ≤ marketArea)
    | .irrigation => !irrigationExempt regions
    | _ => true

/-- Art. 7(8). For the Art. 7(5)-(7) cases, Eurostat must be informed by the
end of June of the preceding year. This reporting duty is separate from eligibility. -/
def notificationBy (referenceYear : Nat) : Date := ⟨referenceYear - 1, 6, 30⟩

/-- Art. 5(3) and Art. 7(9). For core or module variables, the year of a duly
justified submission to Eurostat must be the immediately preceding calendar year. -/
def mayOmitVariable (year : Nat) (lowOrZero : Bool) (justificationYear : Option Nat) : Bool :=
  lowOrZero && justificationYear.any (fun y => y + 1 == year)

/-- Art. 7(4). The situation described is always that of the reference year.
Only machinery, orchard and vineyard may draw on an adjacent source year. -/
def Topic.sourceAllowed (t : Topic) (referenceYear sourceYear : Nat) : Bool :=
  sourceYear == referenceYear ||
    ([Topic.machinery, .orchard, .vineyard].contains t &&
      (sourceYear + 1 == referenceYear || referenceYear + 1 == sourceYear))

/-- Art. 7(2)-(4). Check the linkage and sampling of a record in a scheduled
module. The core subsample is drawn from the Art. 3(2) or (3) frame, excluding
extension-only units. The source year exception does not dispense with accompanying core data. -/
def moduleRecordOK (t : Topic) (w : Wave) (state : MemberState) (necessary : Bool)
    (sourceYear : Nat) (method : Method) (inCoreSubsample coreAttached : Bool) : Bool :=
  t.scheduled w && method.valid && inCoreSubsample && coreAttached &&
    t.sourceAllowed (w.year state necessary) sourceYear

/-! ## Reference periods and transmission -/

/-- Art. 10(b)-(d), (f). Dates selected by the State for one reference year.
The common livestock day also governs housing and must fall in the manure window. -/
structure Calendar where
  year : Nat
  livestockDay : Date
  labourDay : Date
  otherDay : Date

/-- Art. 10. A day must exist and fall in the relevant calendar year. -/
def Calendar.inYear (c : Calendar) (d : Date) : Bool :=
  decide d.Valid && d.year == c.year

/-- Art. 10(a)-(f). The land input is the use year or, for successive crops, the
harvest year of the selected crop. For a rolling year supply its inclusive end day.
The State's choice for irrigation and soil must take production cycles into account. -/
inductive Observation where
  | land (useOrHarvestYear : Nat)
  | irrigationOrSoil (endDay : Date) (accountsForCycles : Bool)
  | livestockOrHousing (onDay : Date)
  | manure (endDay : Date)
  | labour (endDay : Date)
  | ruralDevelopment
  | other (onDay : Date)

/-- Art. 10(b)-(d). Twelve calendar months ending on the given day, inclusive.
Use the day after the corresponding date a year earlier, clipping 29 February
to the last day of February if necessary. No working-day shift for observations. -/
def rollingYear (last : Date) : Date × Date :=
  let prev : Date := ⟨last.year - 1, last.month, min last.day (daysInMonth (last.year - 1) last.month)⟩
  (prev.addDays 1, last)

/-- Art. 10(a)-(f). Return inclusive bounds or reject an inconsistent observation.
The manure window must contain the common day, but need not end in the same year.
Land is reported for the calendar year irrespective of the sowing date. -/
def Calendar.window (c : Calendar) : Observation → Option (Date × Date)
  | .land y =>
    if y == c.year then some (⟨y, 1, 1⟩, ⟨y, 12, 31⟩) else none
  | .irrigationOrSoil d cycles =>
    if c.inYear d && cycles then some (rollingYear d) else none
  | .livestockOrHousing d =>
    if c.inYear d && d == c.livestockDay then some (d, d) else none
  | .manure d =>
    let span := rollingYear d
    if c.inYear c.livestockDay && decide d.Valid &&
        decide (span.1 ≤ c.livestockDay ∧ c.livestockDay ≤ d) then some span else none
  | .labour d =>
    if c.inYear d && d == c.labourDay then some (rollingYear d) else none
  | .ruralDevelopment => some (⟨c.year - 2, 1, 1⟩, ⟨c.year, 12, 31⟩)
  | .other d => if c.inYear d && d == c.otherDay then some (d, d) else none

/-- Art. 12(1)-(2), Art. 19. Validated core and module data and the quality report
are due 15 months after the first year-end and 12 months after each later one.
Apply Art. 3 of Regulation 1182/71 with the relevant public holidays supplied. -/
def transmissionDeadline (w : Wave) (state : MemberState) (necessary : Bool)
    (holidays : List Date) : Date :=
  Reg1182_71.periodEndDate holidays ⟨w.year state necessary, 12, 31⟩
    (.months (if w == .first then 15 else 12))

/-! ### Art. 21 of 32018R1091: entry into force -/

/-- Art. 21 of 32018R1091: publication in the Official Journal on 7 August 2018. -/
def art21Publication : EuLaw.Time.Date := ⟨2018, 8, 7⟩

/-- Art. 21 of 32018R1091: entry into force on the twentieth day following its publication, that is 27 August 2018. -/
def art21EntryIntoForce : EuLaw.Time.Date := ⟨2018, 8, 27⟩

end EuLaw.Agriculture.IntegratedFarmStatistics
