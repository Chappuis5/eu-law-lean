import EuLawLean.Climate.EffortSharing

/-!
# Regulation (EU) 2018/841: land use, land use change and forestry (LULUCF)

Regulation (EU) 2018/841 of the European Parliament and of the Council of 30 May 2018 on the
inclusion of greenhouse gas emissions and removals from land use, land use change and forestry in
the 2030 climate and energy framework, and amending Regulation (EU) No 525/2013 and Decision
No 529/2013/EU (OJ L 156, 19.6.2018, p. 1), ELI http://data.europa.eu/eli/reg/2018/841/oj.

Version used: consolidated text 02018R0841-20230511, which incorporates the two amending acts
recorded by CELLAR: Commission Delegated Regulation (EU) 2021/268 (M1, forest reference levels in
Annex IV) and Regulation (EU) 2023/839 of 19 April 2023 (M2, scope 2026-2030, Union target,
Annex IIa, Arts. 13b to 13d). No later amendment is recorded.

## Checked figures and rules

* Art. 2(1): six land accounting categories for 2021-2025 (afforested, deforested land, managed
  cropland, grassland, forest land; managed wetland only if notified by 31 December 2020).
  Art. 2(2): ten land reporting categories or sectors for 2026-2030, points (a) to (j).
* Art. 4(1): for 2021-2025, taking into account Arts. 12, 13 and 13a, emissions "do not exceed"
  removals (the "no debit" rule; sign convention of Art. 5(1): emissions +, removals -).
* Art. 4(2): the 2030 Union target is 310 million tonnes of net removals, the sum of column D of
  Annex IIa.
* Art. 4(3): national 2030 target: the 2030 net figure (2032 submission) minus the 2016-2018
  average (2032 submission) does not exceed column C of Annex IIa.
* Art. 4(4): the budget 2026-2029 is the sum, over 2026 to 2029, of the annual limit values minus
  the 2021-2023 average (2025 submission); compliance compares the sum of the annual net figures
  minus the 2021-2023 average (2032 submission). The linear trajectory starts in 2022 at the
  2021-2023 average and ends in 2030 at column C plus the 2016-2018 average. Art. 4(5): the limit
  values are set by implementing acts (not read; inputs here).
* Art. 5(3): converted land is recategorised after 20 years; Art. 6(2): 30 years for land
  converted to forest land where duly justified.
* Art. 6(1): afforested and deforested land: total emissions and removals 2021-2025.
* Art. 7(1) to (3): managed cropland, grassland and wetland: emissions and removals 2021-2025
  minus five times the 2005-2009 annual average.
* Art. 8(1): managed forest land: emissions and removals 2021-2025 minus five times the forest
  reference level. Art. 8(2): a negative result is capped at 3.5 % of base-year emissions
  (Annex III) times five, except net removals from dead wood and harvested wood products other
  than paper. Art. 8(3), (7), (10): 31 December 2018, 31 December 2019, 31 October 2020.
* Art. 10(1), (2)(b): natural disturbance emissions above the background level may be excluded
  at the end of 2021-2025, together with all subsequent removals on the land affected.
* Art. 11(2): non-compliance with monitoring bars Art. 12(2) transfers and the Art. 13
  flexibility.
* Art. 12(1): deleted ESR annual emission allocations count towards compliance; Art. 12(2), (3):
  a surplus may be transferred after subtracting the quantity used under Art. 7 of Regulation
  (EU) 2018/842 (`EuLaw.Climate.EffortSharing.lulucfCredit`).
* Art. 13(2) and (3): managed forest land flexibility: compensation of a positive Art. 8(1)
  result, at most 50 % of Annex VII for 2021-2025, if the strategy includes forest sink measures
  and the Union as a whole has no debit. Art. 13(4): unused amounts pro rata.
* Art. 13a: Finland: up to 5 million tonnes more, limited by points (a) to (c) of
  paragraph 2; not transferable; unused amounts cancelled.
* Art. 13b(1): land use mechanism of up to 178 million tonnes. Art. 13b(3): conditions (a) to
  (c); for (c) the Commission includes up to 30 %, but not more than 20 Mt, of the unused
  2021-2025 surplus. Art. 13b(4): at most 50 % of Annex VII. Art. 13b(5): unused amounts pro
  rata. Art. 13b(6), (7): climate change and organic soils, at most 50 million tonnes for the
  Union, pro rata. Art. 13b(10): implementing acts by 12 May 2024.
* Art. 13c: excess over the budget 2026-2029, multiplied by 1.08, added to the 2030 figure
  (the ESR factor `EuLaw.Climate.EffortSharing.addition` is reused).
* Art. 13d(1), (3): corrective action plan within three months; Commission opinion within four
  months (the ESR plan structure and deadlines are reused).
* Art. 14(1): compliance reports by 15 March 2027 and 15 March 2032; Art. 14(3): Commission
  report in 2027 and 2032, total for the period minus five times the 2000-2009 Union average.
* Art. 16(2), (6): delegation for five years from 9 July 2018; objection within two months,
  extendable by two.
* Art. 20: in force on the twentieth day following publication (19 June 2018): 9 July 2018.

## Annexes

* Annex IIa (kt CO2 equivalent): columns B, C and D are transcribed verbatim. Column B adds up to
  the stated -267 704 and column D to -310 000, but column C adds up to -42 295, not the stated
  -42 296 (`annexIIa_sumC`), and for seven Member States (BG, EE, HR, IT, LV, HU, SI) B + C
  differs from D by 1 kt (`annexIIa_rounding`).
* Annex III: base year or period for Art. 8(2) (1990 for most, Hungary 1985-87).
* Annex VII: in the extracted consolidated text every figure of 1 Mt or more carries a minus
  sign, while every figure below 1 Mt (DK, IE, CY, LU, HU, NL in the limit column) has none
  (`annexVII_unsigned_small`); this looks like a loss of signs in the extraction, so only the
  magnitudes are used. The heading still refers to "point (B) of Article 13(3)", which no longer
  has points. The magnitudes add up to 356 130 kt; half of that, 178 065 kt, is 65 kt above the
  178 million tonnes of the land use mechanism of Art. 13b(1) (`annexVII_half_total`).

## Differences from the brief

The budget 2026-2029 is in Art. 4(4) (not 4(3)); Art. 4(3) holds the national 2030 targets of
column C, and Art. 4(2) the Union target of column D. The "managed forest land cap" is the 3.5 %
cap of Art. 8(2); the Art. 13 flexibility is capped by Annex VII.

## Case law

C-565/19 P Carvalho and Others v Parliament and Council (25 March 2021, operative part read):
the appeal against the order dismissing as inadmissible an action against, among others, Art. 4
of Regulation 2018/841 (original version) is dismissed.

## Not modelled

Art. 3 (definitions, Annex II forest parameters), Art. 5(1), (4), (5) beyond the sign convention,
Art. 8(4) to (9), (11) (determination of forest reference levels, Annex IV), Art. 9 and Annex V
(harvested wood products, first order decay), Annex VI (background level), Art. 14(1a) to (1c),
Art. 15 (registry), Art. 16a (committee), Art. 17 (review), Arts. 18 and 19 (amendments to
Regulation No 525/2013 and Decision No 529/2013/EU). Pending proposals were not checked against
their text; none is modelled.

## Assumptions

* Flows are signed whole tonnes of CO2 equivalent (`Int`); annex tables in kt. Caps are `Nat`.
* Annex VII: the "maximum amount of compensation" is the magnitude of the printed limit.
* Art. 13b(1): the Union-wide 178 Mt ceiling of the mechanism is a constant (`mechanismCap`);
  it is not enforced on the sum of the individual compensations of Art. 13b(4), (5).
* Art. 8(2): 3.5 % times five is 175 per mille of base-year emissions, rounded down; base-year
  emissions and the exempt net removals are inputs. The exempt part is counted only within the
  credit.
* Art. 10: the exclusion is applied to the total after Art. 8, not inside the cap.
* Art. 13(2), 13b(4): compensation is limited also to the excess it serves to cover (Art. 13(1),
  13b(2) "in order to comply").
* Art. 4(4): the 2016-2018 average used for the end point of the trajectory is the one submitted
  in 2025 (the budget "shall be defined on the basis of" the 2025 data).
* Art. 13b(3)(c): "negative" is strict: a Union net figure of exactly -310 Mt does not qualify.
* Art. 13c: the 1.08 multiplication is rounded down, as in the ESR module.
-/

namespace EuLaw.Climate.LULUCF

open EuLaw.Time
open EuLaw.Climate.EffortSharing (MemberState allStates listSum proRata proRata_sum_le addition)

/-! ## Art. 2: scope and categories -/

/-- Art. 2(1): the land accounting categories for 2021 to 2025, points (a) to (f). -/
inductive AccountingCategory where
  /-- Art. 2(1)(a): land converted to forest land. -/
  | afforested
  /-- Art. 2(1)(b): forest land converted to other land. -/
  | deforested
  /-- Art. 2(1)(c): managed cropland. -/
  | managedCropland
  /-- Art. 2(1)(d): managed grassland. -/
  | managedGrassland
  /-- Art. 2(1)(e): forest land remaining forest land. -/
  | managedForest
  /-- Art. 2(1)(f): managed wetland, if notified. -/
  | managedWetland
  deriving DecidableEq, Repr

/-- Art. 2(1): the IPCC land-use types used to describe a conversion. -/
inductive LandUse where
  | forest | cropland | grassland | wetland | settlement | other
  deriving DecidableEq, Repr

/-- Art. 2(1)(a) to (f): the land accounting category of land reported as converted from `src`
    to `dst` (or remaining, if equal); `none` for settlements and other land outside points
    (c) to (f). One category per land, as Art. 5(2) requires. -/
def classify : LandUse → LandUse → Option AccountingCategory
  | .forest, .forest => some .managedForest
  | .forest, _ => some .deforested
  | _, .forest => some .afforested
  | .cropland, .cropland => some .managedCropland
  | _, .cropland => some .managedCropland
  | .cropland, .grassland => some .managedGrassland
  | .cropland, _ => some .managedCropland
  | _, .grassland => some .managedGrassland
  | .grassland, _ => some .managedGrassland
  | _, .wetland => some .managedWetland
  | .wetland, _ => some .managedWetland
  | _, _ => none

/-- Art. 2(1)(a): any conversion to forest land is afforested land. -/
theorem classify_to_forest (s : LandUse) (h : s ≠ .forest) :
    classify s .forest = some .afforested := by
  cases s <;> simp_all [classify]

/-- Art. 2(1)(b): any conversion of forest land is deforested land. -/
theorem classify_from_forest (d : LandUse) (h : d ≠ .forest) :
    classify .forest d = some .deforested := by
  cases d <;> simp_all [classify]

/-- Art. 2(1): settlements and other land among themselves are not accounted for. -/
theorem classify_none :
    classify .settlement .settlement = none ∧ classify .other .settlement = none ∧
    classify .settlement .other = none ∧ classify .other .other = none := by decide

/-- Art. 2(1)(f) and 7(3): the deadline for notifying the inclusion of managed wetland. -/
def wetlandNotificationDeadline : Date := ⟨2020, 12, 31⟩

/-- Art. 2(1)(f): whether a category is within a Member State's 2021-2025 commitment, given the
    date of its notification on managed wetland, if any. -/
def inScope2125 (wetlandNotified : Option Date) : AccountingCategory → Bool
  | .managedWetland =>
    match wetlandNotified with
    | some d => decide (d ≤ wetlandNotificationDeadline)
    | none => false
  | _ => true

/-- Art. 2(2): the land reporting categories or sectors for 2026 to 2030, points (a) to (j). -/
inductive ReportingCategory where
  | forestLand | cropland | grassland | wetlands | settlements | otherLand
  | harvestedWoodProducts | other | atmosphericDeposition | nitrogenLeachingRunOff
  deriving DecidableEq, Repr

/-- Art. 2(2): the ten categories, points (a) to (j). -/
def reportingCategories : List ReportingCategory :=
  [.forestLand, .cropland, .grassland, .wetlands, .settlements, .otherLand,
   .harvestedWoodProducts, .other, .atmosphericDeposition, .nitrogenLeachingRunOff]

/-- Art. 2(2): ten categories. -/
theorem reportingCategories_length : reportingCategories.length = 10 := by decide

/-- Art. 5(3) and 6(2): whether land converted `years` ago is still categorised as converted
    land; `toForest` with `optionUsed` is the duly justified 30-year derogation of Art. 6(2). -/
def stillConverted (years : Nat) (toForest optionUsed : Bool) : Bool :=
  if toForest && optionUsed then decide (years < 30) else decide (years < 20)

/-- Art. 5(3): after 20 years converted land becomes land remaining in its category. -/
theorem converted_after_twenty (t : Bool) : stillConverted 20 t false = false := by
  cases t <;> decide

/-! ## Annex IIa: the 2030 targets -/

/-- Helper for Art. 4 and Annex IIa: sum of a list of integers. -/
def intSum (l : List Int) : Int := l.foldr (· + ·) 0

/-- Annex IIa, column B: the average greenhouse gas inventory data for 2016, 2017 and 2018,
    2020 submission, kt CO2 equivalent (removals negative). -/
def annexIIaB : MemberState → Int
  | .BE => -1032 | .BG => -8554 | .CZ => -401 | .DK => 5779 | .DE => -27089 | .EE => -2112
  | .IE => 4354 | .EL => -3219 | .ES => -38326 | .FR => -27353 | .HR => -4933
  | .IT => -32599 | .CY => -289 | .LV => -6 | .LT => -3972 | .LU => -376 | .HU => -4791
  | .MT => 4 | .NL => 4958 | .AT => -4771 | .PL => -34820 | .PT => -390 | .RO => -23285
  | .SI => 67 | .SK => -6317 | .FI => -14865 | .SE => -43366

/-- Annex IIa, column C (Art. 4(3)): the Member State targets for 2030, kt CO2 equivalent. -/
def annexIIaC : MemberState → Int
  | .BE => -320 | .BG => -1163 | .CZ => -827 | .DK => -441 | .DE => -3751 | .EE => -434
  | .IE => -626 | .EL => -1154 | .ES => -5309 | .FR => -6693 | .HR => -593 | .IT => -3158
  | .CY => -63 | .LV => -639 | .LT => -661 | .LU => -27 | .HU => -934 | .MT => -2
  | .NL => -435 | .AT => -879 | .PL => -3278 | .PT => -968 | .RO => -2380 | .SI => -212
  | .SK => -504 | .FI => -2889 | .SE => -3955

/-- Annex IIa, column D (Art. 4(2)): the value of net removals in 2030, 2020 submission
    (columns B + C), kt CO2 equivalent. -/
def annexIIaD : MemberState → Int
  | .BE => -1352 | .BG => -9718 | .CZ => -1228 | .DK => 5338 | .DE => -30840 | .EE => -2545
  | .IE => 3728 | .EL => -4373 | .ES => -43635 | .FR => -34046 | .HR => -5527
  | .IT => -35758 | .CY => -352 | .LV => -644 | .LT => -4633 | .LU => -403 | .HU => -5724
  | .MT => 2 | .NL => 4523 | .AT => -5650 | .PL => -38098 | .PT => -1358 | .RO => -25665
  | .SI => -146 | .SK => -6821 | .FI => -17754 | .SE => -47321

/-- Annex IIa, row "EU-27/Union": the stated totals of columns B, C and D, kt. -/
def annexIIaStated : Int × Int × Int := (-267704, -42296, -310000)

/-- Annex IIa: column B adds up to the stated total. -/
theorem annexIIa_sumB : intSum (allStates.map annexIIaB) = annexIIaStated.1 := by decide

/-- Annex IIa and Art. 4(2): column D adds up to the stated -310 000 kt. -/
theorem annexIIa_sumD : intSum (allStates.map annexIIaD) = annexIIaStated.2.2 := by decide

/-- Annex IIa: column C adds up to -42 295 kt, 1 kt short of the stated -42 296. -/
theorem annexIIa_sumC : intSum (allStates.map annexIIaC) = -42295 ∧
    intSum (allStates.map annexIIaC) ≠ annexIIaStated.2.1 := by decide

/-- Annex IIa: B + C equals D except for seven Member States, by rounding. -/
theorem annexIIa_rounding :
    allStates.filter (fun m => annexIIaB m + annexIIaC m != annexIIaD m) =
      [.BG, .EE, .HR, .IT, .LV, .HU, .SI] := by decide

/-- Annex IIa: the rounding differences never exceed 1 kt. -/
theorem annexIIa_rounding_le (m : MemberState) :
    (annexIIaB m + annexIIaC m - annexIIaD m).natAbs ≤ 1 := by
  cases m <;> decide

/-- Art. 4(3) and Annex IIa: every Member State must increase its net removals (column C is
    negative), from 2 kt (Malta) to 6 693 kt (France). -/
theorem annexIIaC_range (m : MemberState) : -6693 ≤ annexIIaC m ∧ annexIIaC m ≤ -2 := by
  cases m <;> decide

/-- Annex IIa, column D: four Member States remain net emitters in 2030. -/
theorem annexIIaD_net_emitters :
    allStates.filter (fun m => decide (0 < annexIIaD m)) = [.DK, .IE, .MT, .NL] := by decide

/-- Art. 4(2): the 2030 Union target, 310 million tonnes of net removals, as a signed figure in
    tonnes (Art. 5(1): removals negative). -/
def unionTarget : Int := -310000000

/-- Art. 4(2): the Union target is the sum of column D of Annex IIa. -/
theorem unionTarget_eq : intSum (allStates.map annexIIaD) * 1000 = unionTarget := by decide

/-! ## Annex III and Annex VII -/

/-- Annex III: a base year or a base period. -/
inductive BaseYear where
  | year (y : Nat)
  | period (first last : Nat)
  deriving DecidableEq, Repr

/-- Annex III (Art. 8(2)): the base year or period for the managed forest land cap. -/
def baseYear : MemberState → BaseYear
  | .BG => .year 1988 | .HU => .period 1985 1987 | .PL => .year 1988 | .RO => .year 1989
  | .SI => .year 1986 | _ => .year 1990

/-- Annex III: 22 Member States use 1990. -/
theorem baseYear_1990 :
    (allStates.filter (fun m => baseYear m == .year 1990)).length = 22 := by decide

/-- Annex VII, second column: reported average removals by sinks from forest land 2000-2009,
    kt CO2 equivalent per year, as printed. -/
def annexVIIAverage : MemberState → Int
  | .BE => -3610 | .BG => -9310 | .CZ => -5140 | .DK => 560 | .DE => -45940 | .EE => -3070
  | .IE => 850 | .EL => -1750 | .ES => -26510 | .FR => -51230 | .HR => -8040
  | .IT => -24170 | .CY => 150 | .LV => -8010 | .LT => -5710 | .LU => 490 | .HU => -1580
  | .MT => 0 | .NL => -1720 | .AT => -5340 | .PL => -37500 | .PT => -5130 | .RO => -22340
  | .SI => -5380 | .SK => -5420 | .FI => -36790 | .SE => -39550

/-- Annex VII, third column: compensation limit for 2021-2030, kt CO2 equivalent, as printed. -/
def annexVIILimit : MemberState → Int
  | .BE => -2200 | .BG => -5600 | .CZ => -3100 | .DK => 100 | .DE => -27600 | .EE => -9800
  | .IE => 200 | .EL => -1000 | .ES => -15900 | .FR => -61500 | .HR => -9600
  | .IT => -14500 | .CY => 30 | .LV => -25600 | .LT => -3400 | .LU => 300 | .HU => 900
  | .MT => 0 | .NL => 300 | .AT => -17100 | .PL => -22500 | .PT => -6200 | .RO => -13400
  | .SI => -17200 | .SK => -6500 | .FI => -44100 | .SE => -47500

/-- Arts. 13(3), 13b(4) and Annex VII: the maximum amount of compensation for 2021-2030, kt,
    read as the magnitude of the printed limit. -/
def maxCompensation (m : MemberState) : Nat := (annexVIILimit m).natAbs

/-- Annex VII: in the extracted text, the figures printed without a minus sign are all below
    1 Mt in magnitude (a likely extraction artefact; only magnitudes are used). -/
theorem annexVII_unsigned_small (m : MemberState) :
    (0 < annexVIILimit m → annexVIILimit m < 1000) ∧
    (0 < annexVIIAverage m → annexVIIAverage m < 1000) := by
  cases m <;> decide

/-- Arts. 13(3), 13b(4): half of the Annex VII maximum, in tonnes (for 2021-2025 and for
    2026-2030 separately). -/
def halfCompensation (m : MemberState) : Nat := maxCompensation m * 1000 / 2


/-! ## Arts. 6 to 8 and 10: accounting for 2021 to 2025 -/

/-- Arts. 6 to 8 and 10: the accounting data of a Member State for 2021 to 2025, in tonnes
    (emissions positive, removals negative, Art. 5(1)). -/
structure Accounts2125 where
  /-- Art. 6(1): total emissions and removals of afforested land, 2021-2025. -/
  afforested : Int
  /-- Art. 6(1): total emissions and removals of deforested land, 2021-2025. -/
  deforested : Int
  /-- Art. 7(1): managed cropland, 2021-2025. -/
  cropland : Int
  /-- Art. 7(1): average annual managed cropland figure of 2005-2009. -/
  croplandBase : Int
  /-- Art. 7(2): managed grassland, 2021-2025. -/
  grassland : Int
  /-- Art. 7(2): average annual managed grassland figure of 2005-2009. -/
  grasslandBase : Int
  /-- Art. 2(1)(f), 7(3): managed wetland included in the commitment. -/
  wetlandIncluded : Bool
  /-- Art. 7(3): managed wetland, 2021-2025. -/
  wetland : Int
  /-- Art. 7(3): average annual managed wetland figure of 2005-2009. -/
  wetlandBase : Int
  /-- Art. 8(1): managed forest land, 2021-2025. -/
  forest : Int
  /-- Art. 8(1) and Annex IV: the annual forest reference level. -/
  frl : Int
  /-- Art. 8(2) and Annex III: emissions of the Member State in its base year or period. -/
  baseYearEmissions : Nat
  /-- Art. 8(2), second sentence: net removals from dead wood and harvested wood products
      other than paper, not subject to the cap. -/
  exemptRemovals : Nat
  /-- Art. 10(1): emissions from natural disturbances on afforested and managed forest land. -/
  disturbance : Nat
  /-- Art. 10(1) and Annex VI: the background level. -/
  background : Nat
  /-- Art. 10(1): whether the Member State applies the exclusion. -/
  applyArt10 : Bool
  /-- Art. 10(2)(b): subsequent removals on the land affected (magnitude). -/
  subsequentRemovals : Nat
  deriving Repr

/-- Art. 7(1) to (3): emissions and removals of the period minus five times the 2005-2009
    annual average. -/
def managed (period baseAverage : Int) : Int := period - 5 * baseAverage

/-- Art. 7: a stable managed land category is accounted for as zero. -/
theorem managed_stable (b : Int) : managed (5 * b) b = 0 := by
  unfold managed; omega

/-- Art. 8(1): managed forest land minus five times the forest reference level. -/
def forestRaw (a : Accounts2125) : Int := a.forest - 5 * a.frl

/-- Art. 8(2): the cap on net removals, 3.5 % of base-year emissions multiplied by five
    (175 per mille), rounded down. -/
def forestCap (e : Nat) : Nat := e * 175 / 1000

/-- Art. 8(2): the credit accounted for out of a credit `credit`, of which the exempt pools
    `exempt` are not capped. -/
def creditAccounted (credit exempt cap : Nat) : Nat :=
  min (credit - min exempt credit) cap + min exempt credit

/-- Art. 8(2): the accounted credit is the credit, capped at the cap plus the exempt pools. -/
theorem creditAccounted_eq (c e k : Nat) : creditAccounted c e k = min c (k + e) := by
  unfold creditAccounted; omega

/-- Art. 8(1), (2): the managed forest land account. A positive result is not capped; a
    negative result is capped under Art. 8(2). -/
def accountForest (raw : Int) (exempt cap : Nat) : Int :=
  if 0 ≤ raw then raw else -((creditAccounted (-raw).toNat exempt cap : Nat) : Int)

/-- Art. 8(2): the forest account is the larger of the raw result and minus the cap plus the
    exempt pools. -/
theorem accountForest_eq_max (r : Int) (e k : Nat) :
    accountForest r e k = max r (-((k + e : Nat) : Int)) := by
  unfold accountForest
  rw [creditAccounted_eq]
  split <;> omega

/-- Art. 8(2): more forest emissions never give a smaller account (monotonicity). -/
theorem accountForest_mono {r s : Int} (h : r ≤ s) (e k : Nat) :
    accountForest r e k ≤ accountForest s e k := by
  rw [accountForest_eq_max, accountForest_eq_max]; omega

/-- Art. 8(2): the cap only removes credits: the account is never below the raw result. -/
theorem raw_le_accountForest (r : Int) (e k : Nat) : r ≤ accountForest r e k := by
  rw [accountForest_eq_max]; omega

/-- Art. 8(2): the credit never exceeds the cap plus the exempt pools. -/
theorem accountForest_lower (r : Int) (e k : Nat) :
    -((k + e : Nat) : Int) ≤ accountForest r e k := by
  rw [accountForest_eq_max]; omega

/-- Art. 8(1): a debit (positive result) is accounted for in full. -/
theorem accountForest_debit {r : Int} (h : 0 ≤ r) (e k : Nat) : accountForest r e k = r := by
  rw [accountForest_eq_max]; omega

/-- Art. 8(2), counterexample to strict monotonicity: once the cap binds, credits of 30 and
    25 (cap 12, exempt 3) are accounted for identically. -/
theorem accountForest_cap_binds : accountForest (-30) 3 12 = accountForest (-25) 3 12 ∧
    accountForest (-30) 3 12 = -15 := by decide

/-- Art. 8(1), (2): the managed forest land account of a Member State. -/
def forestAccounted (a : Accounts2125) : Int :=
  accountForest (forestRaw a) a.exemptRemovals (forestCap a.baseYearEmissions)

/-- Art. 10(1), (2)(b): the net effect of the natural disturbances provision: emissions above
    the background level are excluded and subsequent removals are excluded too. -/
def art10Adjustment (a : Accounts2125) : Int :=
  if a.applyArt10 then (a.subsequentRemovals : Int) - ((a.disturbance - a.background : Nat) : Int)
  else 0

/-- Art. 10(1): only emissions above the background level can be excluded. -/
theorem art10_below_background (a : Accounts2125) (h : a.disturbance ≤ a.background) :
    0 ≤ art10Adjustment a := by
  unfold art10Adjustment; split <;> omega

/-- Arts. 4(1), 6 to 8 and 10: the accounted net emissions (positive) or removals (negative)
    of a Member State for 2021 to 2025. -/
def netAccounted (a : Accounts2125) : Int :=
  a.afforested + a.deforested + managed a.cropland a.croplandBase
    + managed a.grassland a.grasslandBase
    + (if a.wetlandIncluded then managed a.wetland a.wetlandBase else 0)
    + forestAccounted a + art10Adjustment a

/-! ## Arts. 4(1), 11, 12, 13 and 13a: the 2021-2025 commitment and its flexibilities -/

/-- Arts. 12, 13 and 13a: the flexibilities used by a Member State for 2021 to 2025, in
    tonnes. -/
structure Flex2125 where
  /-- Art. 12(1): ESR annual emission allocations deleted. -/
  deletedAEAs : Nat
  /-- Art. 12(2), second sentence: removals received from other Member States. -/
  received : Nat
  /-- Art. 12(2): removals transferred to other Member States. -/
  transferred : Nat
  /-- Art. 13: managed forest land flexibility used. -/
  mfl : Nat
  /-- Art. 13a: additional compensation (Finland only). -/
  additional : Nat
  deriving Repr

/-- Art. 4(1): the position after flexibilities: positive is a debit. -/
def position2125 (a : Accounts2125) (f : Flex2125) : Int :=
  netAccounted a - f.deletedAEAs - f.received + f.transferred - f.mfl - f.additional

/-- Art. 4(1): emissions do not exceed removals ("no debit"), taking Arts. 12, 13 and 13a into
    account. -/
def compliant2125 (a : Accounts2125) (f : Flex2125) : Bool := decide (position2125 a f ≤ 0)

/-- Art. 4(1): more flexibility used never turns compliance into non-compliance. -/
theorem compliant2125_mono (a : Accounts2125) (f : Flex2125) (k : Nat)
    (h : compliant2125 a f = true) : compliant2125 a { f with deletedAEAs := f.deletedAEAs + k } = true := by
  simp only [compliant2125, decide_eq_true_eq] at *
  unfold position2125 at *
  simp only [Int.natCast_add] at *
  omega

/-- Art. 4(1), non-vacuity: a debit of 27 covered by 5 deleted allocations, 2 received and 20
    of managed forest land flexibility is compliant; without them it is not. -/
theorem compliant2125_witness :
    let a : Accounts2125 :=
      { afforested := 27, deforested := 0, cropland := 0, croplandBase := 0, grassland := 0,
        grasslandBase := 0, wetlandIncluded := false, wetland := 0, wetlandBase := 0,
        forest := 0, frl := 0, baseYearEmissions := 0, exemptRemovals := 0, disturbance := 0,
        background := 0, applyArt10 := false, subsequentRemovals := 0 }
    compliant2125 a ⟨5, 2, 0, 20, 0⟩ = true ∧ compliant2125 a ⟨0, 0, 0, 0, 0⟩ = false := by
  decide

/-- Art. 12(2): the surplus, net removals beyond the commitment (0 if there is a debit). -/
def surplus (pos : Int) : Nat := (-pos).toNat

/-- Art. 12(2), (3): the quantity a Member State may transfer, after subtracting the quantity
    taken into account under Art. 7 of Regulation (EU) 2018/842; Art. 11(2): nothing if it does
    not comply with the monitoring requirements. -/
def transferable (monitoringOk : Bool) (pos : Int) (esrUsed : Nat) : Nat :=
  if monitoringOk then surplus pos - esrUsed else 0

/-- Art. 12(3): no double counting: transfers and ESR use together never exceed the surplus. -/
theorem transferable_add_le (b : Bool) (pos : Int) (u : Nat) (h : u ≤ surplus pos) :
    transferable b pos u + u ≤ surplus pos := by
  unfold transferable; split <;> omega

/-- Helper for Art. 12(3): the ESR Art. 7 credit never exceeds the net removals declared. -/
theorem lulucfCredit_le_netRemovals (m : MemberState) (u : EffortSharing.LulucfUse) :
    EffortSharing.lulucfCredit m u ≤ u.netRemovals := by
  unfold EffortSharing.lulucfCredit
  split
  · have := Nat.min_le_right u.excessOverAEA (min u.netRemovals (EffortSharing.halfCap m - u.usedInHalf))
    have := Nat.min_le_left u.netRemovals (EffortSharing.halfCap m - u.usedInHalf)
    omega
  · exact Nat.zero_le _

/-- Art. 12(2), (3) with Art. 7 of Regulation (EU) 2018/842: when the ESR is fed the LULUCF
    surplus, the ESR credit and the transfers together stay within that surplus. -/
theorem no_double_counting (m : MemberState) (u : EffortSharing.LulucfUse) (b : Bool) (pos : Int)
    (h : u.netRemovals = surplus pos) :
    transferable b pos (EffortSharing.lulucfCredit m u) + EffortSharing.lulucfCredit m u ≤
      surplus pos := by
  have := lulucfCredit_le_netRemovals m u
  exact transferable_add_le b pos _ (by omega)

/-- Art. 13(2)(b) and 13a(1)(b): total emissions within the Union do not exceed total
    removals, given each Member State's accounted figure. -/
def unionNoDebit (nets : List Int) : Bool := decide (intSum nets ≤ 0)

/-- Art. 13: a Member State's claim to the managed forest land flexibility. -/
structure MflClaim where
  /-- Art. 13(2): the positive result of the Art. 8(1) calculation. -/
  debit : Nat
  /-- Art. 13(1): the excess of emissions over removals to be covered. -/
  excess : Nat
  /-- Art. 13(2)(a): forest sink measures included in the long-term strategy. -/
  strategy : Bool
  /-- Art. 11(2): compliance with the monitoring requirements. -/
  monitoringOk : Bool
  deriving Repr

/-- Art. 13(2): the debit of managed forest land, the positive part of the Art. 8(1) result. -/
def mflDebit (a : Accounts2125) : Nat := (forestRaw a).toNat

/-- Art. 13(1) to (3): the compensation available: at most the debit against the forest
    reference level, the excess, and 50 % of Annex VII. -/
def mflCompensation (m : MemberState) (unionOk : Bool) (c : MflClaim) : Nat :=
  if c.strategy && unionOk && c.monitoringOk then min c.excess (min c.debit (halfCompensation m))
  else 0

/-- Art. 13(3): compensation never exceeds 50 % of the Annex VII maximum. -/
theorem mflCompensation_le_half (m : MemberState) (u : Bool) (c : MflClaim) :
    mflCompensation m u c ≤ halfCompensation m := by
  unfold mflCompensation; split <;> omega

/-- Art. 13(3): compensation only covers sinks accounted for as emissions against the forest
    reference level. -/
theorem mflCompensation_le_debit (m : MemberState) (u : Bool) (c : MflClaim) :
    mflCompensation m u c ≤ c.debit := by
  unfold mflCompensation; split <;> omega

/-- Art. 13(2)(b): no compensation if the Union as a whole is in debit. -/
theorem mflCompensation_union_debit (m : MemberState) (c : MflClaim) :
    mflCompensation m false c = 0 := by
  simp [mflCompensation]

/-- Art. 11(2): no compensation while the monitoring requirements are breached. -/
theorem mflCompensation_monitoring (m : MemberState) (u : Bool) (c : MflClaim)
    (h : c.monitoringOk = false) : mflCompensation m u c = 0 := by
  simp [mflCompensation, h]

/-- Art. 13(4): the unused compensation of other Member States, distributed pro rata among
    the Member States that submitted natural disturbance evidence. -/
def unusedShares (unused : Nat) (demands : List Nat) : List Nat := proRata unused demands

/-- Art. 13(4) and 13b(5): the shares never exceed the unused amount. -/
theorem unusedShares_le (unused : Nat) (ds : List Nat) :
    listSum (unusedShares unused ds) ≤ unused := proRata_sum_le unused ds

/-- Art. 13a(1): Finland's additional compensation, 5 million tonnes. -/
def finlandCap : Nat := 5000000

/-- Art. 13a: Finland's claim. -/
structure FinlandClaim where
  /-- Art. 13a(2)(a): the amount exceeding the Art. 13 flexibility available. -/
  beyondMfl : Nat
  /-- Art. 13a(2)(b): emissions from forest land converted no later than 31 December 2017. -/
  historicDeforestation : Nat
  /-- Art. 13a(2)(c): the amount necessary for compliance with Art. 4. -/
  necessary : Nat
  /-- Art. 13a(1)(a): forest sink measures in the long-term strategy. -/
  strategy : Bool
  deriving Repr

/-- Art. 13a(1), (2): the additional compensation; only Finland may use it (Art. 11(1)). -/
def additionalCompensation (m : MemberState) (unionOk : Bool) (c : FinlandClaim) : Nat :=
  if m = .FI && c.strategy && unionOk then
    min finlandCap (min c.beyondMfl (min c.historicDeforestation c.necessary))
  else 0

/-- Art. 13a(1): at most 5 million tonnes. -/
theorem additional_le_cap (m : MemberState) (u : Bool) (c : FinlandClaim) :
    additionalCompensation m u c ≤ finlandCap := by
  unfold additionalCompensation; split <;> omega

/-- Art. 11(1): no other Member State may use Art. 13a. -/
theorem additional_only_finland (m : MemberState) (h : m ≠ .FI) (u : Bool) (c : FinlandClaim) :
    additionalCompensation m u c = 0 := by
  simp [additionalCompensation, h]

/-- Art. 13a(4): the unused part of the 5 million tonnes is cancelled. -/
def cancelledFinland (used : Nat) : Nat := finlandCap - used

/-- Art. 13a(2)(c), (3): since the compensation is limited to the amount necessary for
    compliance, it never creates or increases a transferable surplus. -/
theorem additional_no_surplus (u : Bool) (c : FinlandClaim) (pos : Int)
    (h : c.necessary = pos.toNat) :
    surplus (pos - additionalCompensation .FI u c) = surplus pos := by
  have hx : additionalCompensation .FI u c ≤ c.necessary := by
    unfold additionalCompensation; split <;> omega
  unfold surplus
  rcases Int.le_total 0 pos with hp | hp
  · have h1 : ((pos.toNat : Nat) : Int) = pos := Int.toNat_of_nonneg hp
    rw [Int.toNat_eq_zero.mpr (by omega), Int.toNat_eq_zero.mpr (by omega)]
  · have h1 : pos.toNat = 0 := Int.toNat_eq_zero.mpr hp
    have h2 : additionalCompensation .FI u c = 0 := by omega
    rw [h2]
    simp

/-! ## Arts. 4(3), 4(4), 12, 13b and 13c: the 2026-2030 targets and budget -/

/-- Art. 4(3) to (5): the inventory data of a Member State for 2026 to 2030, in tonnes. -/
structure Inventory2630 where
  /-- Art. 4(3), (4): net emissions and removals of a year, Art. 2(2)(a) to (j), 2032
      submission. -/
  net : Nat → Int
  /-- Art. 4(3): average of 2016-2018, 2032 submission. -/
  avg1618in2032 : Int
  /-- Art. 4(4), third subparagraph: average of 2016-2018, 2025 submission (assumption). -/
  avg1618in2025 : Int
  /-- Art. 4(4), second subparagraph, point (b): average of 2021-2023, 2025 submission. -/
  avg2123in2025 : Int
  /-- Art. 4(4), first subparagraph, point (b): average of 2021-2023, 2032 submission. -/
  avg2123in2032 : Int
  /-- Art. 4(4), (5): annual limit values set by the implementing acts. -/
  limits : Nat → Int

/-- Art. 4(3): the 2030 net figure against the 2016-2018 average, minus the column C target;
    positive means the target is missed. -/
def targetGap (m : MemberState) (i : Inventory2630) : Int :=
  i.net 2030 - i.avg1618in2032 - annexIIaC m * 1000

/-- Art. 4(4), second subparagraph: the budget 2026-2029. -/
def budget (i : Inventory2630) : Int :=
  (i.limits 2026 - i.avg2123in2025) + (i.limits 2027 - i.avg2123in2025)
    + (i.limits 2028 - i.avg2123in2025) + (i.limits 2029 - i.avg2123in2025)

/-- Art. 4(4), first subparagraph: the quantity assessed against the budget. -/
def budgetUse (i : Inventory2630) : Int :=
  (i.net 2026 - i.avg2123in2032) + (i.net 2027 - i.avg2123in2032)
    + (i.net 2028 - i.avg2123in2032) + (i.net 2029 - i.avg2123in2032)

/-- Art. 4(4): the use of the budget minus the budget; positive means it is exceeded. -/
def budgetGap (i : Inventory2630) : Int := budgetUse i - budget i

/-- Art. 4(4), third subparagraph: the end point of the trajectory in 2030. -/
def trajectoryEnd (m : MemberState) (i : Inventory2630) : Int :=
  annexIIaC m * 1000 + i.avg1618in2025

/-- Art. 4(4), third subparagraph: eight times the linear trajectory `k` years after 2022,
    from `start` in 2022 to `stop` in 2030 (multiplied by eight to stay exact). -/
def trajectory8 (start stop : Int) (k : Int) : Int := 8 * start + k * (stop - start)

/-- Art. 4(4): the trajectory starts in 2022 at the start value and ends in 2030 at the end
    point. -/
theorem trajectory8_ends (s e : Int) : trajectory8 s e 0 = 8 * s ∧ trajectory8 s e 8 = 8 * e := by
  unfold trajectory8; omega

/-- Art. 4(4): if the limit values lie exactly on the linear trajectory, the budget is
    eleven quarters of the distance from the start to the end point (4 + 5 + 6 + 7 = 22
    eighths). -/
theorem budget_on_trajectory (m : MemberState) (i : Inventory2630)
    (h : 8 * i.limits 2026 = trajectory8 i.avg2123in2025 (trajectoryEnd m i) 4 ∧
      8 * i.limits 2027 = trajectory8 i.avg2123in2025 (trajectoryEnd m i) 5 ∧
      8 * i.limits 2028 = trajectory8 i.avg2123in2025 (trajectoryEnd m i) 6 ∧
      8 * i.limits 2029 = trajectory8 i.avg2123in2025 (trajectoryEnd m i) 7) :
    4 * budget i = 11 * (trajectoryEnd m i - i.avg2123in2025) := by
  unfold trajectory8 at h
  unfold budget
  omega

/-- Arts. 12 and 13b: the flexibilities used for one obligation of 2026 to 2030, in tonnes. -/
structure Flex2630 where
  /-- Art. 12(1): ESR annual emission allocations deleted. -/
  deletedAEAs : Nat
  /-- Art. 12(2): removals received. -/
  received : Nat
  /-- Art. 12(2): removals transferred. -/
  transferred : Nat
  /-- Art. 13b: compensation from the land use mechanism. -/
  mechanism : Nat
  deriving Repr

/-- Arts. 12 and 13b: the net credit of the flexibilities. -/
def Flex2630.credit (f : Flex2630) : Int :=
  (f.deletedAEAs : Int) + f.received + f.mechanism - f.transferred

/-- Art. 4(3): the 2030 target is met, taking Arts. 12 and 13b into account. -/
def targetMet (m : MemberState) (i : Inventory2630) (f : Flex2630) : Bool :=
  decide (targetGap m i - f.credit ≤ 0)

/-- Art. 4(4): the budget is respected, taking Arts. 12 and 13b into account. -/
def budgetMet (i : Inventory2630) (f : Flex2630) : Bool :=
  decide (budgetGap i - f.credit ≤ 0)

/-- Art. 13c: the excess over the budget, after flexibilities. -/
def budgetExcess (i : Inventory2630) (f : Flex2630) : Nat := (budgetGap i - f.credit).toNat

/-- Art. 13c: the 2030 figure after adding 1.08 times the excess over the budget. -/
def withBudgetPenalty (i : Inventory2630) (f : Flex2630) : Inventory2630 :=
  { i with net := fun y => if y = 2030 then i.net y + addition (budgetExcess i f) else i.net y }

/-- Art. 13c: the addition increases the 2030 target gap by 1.08 times the excess. -/
theorem targetGap_penalty (m : MemberState) (i : Inventory2630) (f : Flex2630) :
    targetGap m (withBudgetPenalty i f) = targetGap m i + addition (budgetExcess i f) := by
  simp only [targetGap, withBudgetPenalty, ↓reduceIte]
  omega

/-- Art. 13c: a respected budget triggers no addition. -/
theorem no_penalty_if_budgetMet (i : Inventory2630) (f : Flex2630) (h : budgetMet i f = true) :
    budgetExcess i f = 0 := by
  simp only [budgetMet, decide_eq_true_eq] at h
  unfold budgetExcess
  omega

/-- Art. 13c: the addition is at least the excess (factor 1.08). -/
theorem excess_le_addition (i : Inventory2630) (f : Flex2630) :
    budgetExcess i f ≤ addition (budgetExcess i f) := EffortSharing.le_addition _

/-- Art. 13b(1): the land use mechanism, 178 million tonnes. -/
def mechanismCap : Nat := 178000000

/-- Annex VII and Art. 13b(1): the magnitudes add up to 356 130 kt; the halves for 2026-2030
    add up to 178 065 000 tonnes, 65 000 tonnes above the 178 million tonnes of the land use
    mechanism. -/
theorem annexVII_half_total : listSum (allStates.map maxCompensation) = 356130 ∧
    listSum (allStates.map halfCompensation) = 178065000 ∧
    listSum (allStates.map halfCompensation) - mechanismCap = 65000 := by decide

/-- Art. 13b(3), second subparagraph: at most 20 million tonnes of the 2021-2025 surplus. -/
def surplusInclusionCap : Nat := 20000000

/-- Art. 13b(3), second subparagraph: the part of the unused 2021-2025 surplus included in the
    assessment of condition (c): 30 %, at most 20 Mt, if natural disturbance evidence was
    submitted under Art. 13b(5). -/
def includedSurplus (unusedSurplus : Nat) (evidence : Bool) : Nat :=
  if evidence then min (unusedSurplus * 30 / 100) surplusInclusionCap else 0

/-- Art. 13b(3): the included surplus never exceeds 20 million tonnes. -/
theorem includedSurplus_le (s : Nat) (b : Bool) : includedSurplus s b ≤ surplusInclusionCap := by
  unfold includedSurplus; split <;> omega

/-- Art. 13b(1) and (3)(c): the difference between the Union's 2030 net figure (minus the
    included surplus) and the Union target is negative. -/
def unionCondition (unionNet2030 : Int) (unusedSurplus : Nat) (evidence : Bool) : Bool :=
  decide (unionNet2030 - includedSurplus unusedSurplus evidence - unionTarget < 0)

/-- Art. 13b(3)(c): with no surplus included, the condition is a Union net figure strictly
    below -310 million tonnes. -/
theorem unionCondition_no_evidence (n : Int) (s : Nat) :
    unionCondition n s false = decide (n < -310000000) := by
  simp only [unionCondition, includedSurplus, unionTarget, Bool.false_eq_true, ↓reduceIte]
  apply decide_eq_decide.mpr
  constructor <;> intro h <;> omega

/-- Art. 13b(2), (3): a Member State's claim on the mechanism for its target or budget. -/
structure MechanismClaim where
  /-- Art. 13b(2): the positive difference against the target or the budget. -/
  gap : Nat
  /-- Art. 13b(3)(a): land sink measures in the updated national energy and climate plan. -/
  necpMeasures : Bool
  /-- Art. 13b(3)(b): the Art. 12(1) flexibility exhausted. -/
  exhausted12 : Bool
  deriving Repr

/-- Art. 13b(3), (4): the compensation available, at most the gap and 50 % of Annex VII. -/
def mechanismCompensation (m : MemberState) (unionOk : Bool) (c : MechanismClaim) : Nat :=
  if c.necpMeasures && c.exhausted12 && unionOk then min c.gap (halfCompensation m) else 0

/-- Art. 13b(4): compensation never exceeds 50 % of the Annex VII maximum. -/
theorem mechanism_le_half (m : MemberState) (u : Bool) (c : MechanismClaim) :
    mechanismCompensation m u c ≤ halfCompensation m := by
  unfold mechanismCompensation; split <;> omega

/-- Art. 13b(1), (3)(c): nothing if the Union target condition fails. -/
theorem mechanism_union_fail (m : MemberState) (c : MechanismClaim) :
    mechanismCompensation m false c = 0 := by
  simp [mechanismCompensation]

/-- Art. 13b(6), (7): the Union-wide cap for climate change and organic soils compensation. -/
def climateCap : Nat := 50000000

/-- Art. 13b(6): a claim for compensation for the effects of climate change or organic
    soils. -/
structure ClimateClaim where
  /-- Art. 13b(6)(a): Art. 12(1) and 13b(3), (5) exhausted. -/
  exhausted : Bool
  /-- Art. 13b(6)(b)(i): evidence of the long-term impact of climate change. -/
  climateEvidence : Bool
  /-- Art. 13b(6)(b)(ii): evidence of an exceptionally high proportion of organic soils. -/
  organicSoilsEvidence : Bool
  /-- Art. 13b(6)(c): measures in the latest national energy and climate plan. -/
  necpMeasures : Bool
  /-- Art. 13b(6): the compensation requested. -/
  demand : Nat
  deriving Repr

/-- Art. 13b(6): the eligibility conditions (a) to (c). -/
def ClimateClaim.eligible (c : ClimateClaim) : Bool :=
  c.exhausted && (c.climateEvidence || c.organicSoilsEvidence) && c.necpMeasures

/-- Art. 13b(6), (7): the shares of the unused 2021-2030 amounts, at most 50 Mt for the Union,
    pro rata if demand exceeds it. -/
def climateShares (unused : Nat) (cs : List ClimateClaim) : List Nat :=
  proRata (min unused climateCap) (cs.map (fun c => if c.eligible then c.demand else 0))

/-- Art. 13b(7): the Union total never exceeds 50 million tonnes. -/
theorem climateShares_le (u : Nat) (cs : List ClimateClaim) :
    listSum (climateShares u cs) ≤ climateCap := by
  have := proRata_sum_le (min u climateCap) (cs.map (fun c => if c.eligible then c.demand else 0))
  unfold climateShares; omega

/-- Art. 13b(6): nor the unused amounts. -/
theorem climateShares_le_unused (u : Nat) (cs : List ClimateClaim) :
    listSum (climateShares u cs) ≤ u := by
  have := proRata_sum_le (min u climateCap) (cs.map (fun c => if c.eligible then c.demand else 0))
  unfold climateShares; omega

/-! ## Arts. 8, 13b, 13d, 14, 16 and 20: dates -/

/-- Art. 8(3): national forestry accounting plans for 2021-2025, by 31 December 2018. -/
def forestryPlanDue : Date := ⟨2018, 12, 31⟩

/-- Art. 8(7): revised proposed forest reference levels, by 31 December 2019. -/
def revisedLevelsDue : Date := ⟨2019, 12, 31⟩

/-- Art. 8(10): delegated acts laying down the forest reference levels, by 31 October 2020. -/
def referenceLevelActsDue : Date := ⟨2020, 10, 31⟩

/-- Art. 8(3), (7), (10): the deadlines are in order. -/
theorem art8_deadlines_ordered :
    forestryPlanDue < revisedLevelsDue ∧ revisedLevelsDue < referenceLevelActsDue := by decide

/-- Art. 13b(10): implementing acts on the evidence, by 12 May 2024. -/
def evidenceActsDue : Date := ⟨2024, 5, 12⟩

/-- Art. 14(1): the two compliance periods. -/
inductive Period where
  | p2021to2025 | p2026to2030
  deriving DecidableEq, Repr

/-- Art. 14(1): compliance reports due by 15 March 2027 and 15 March 2032. -/
def complianceReportDue : Period → Date
  | .p2021to2025 => ⟨2027, 3, 15⟩
  | .p2026to2030 => ⟨2032, 3, 15⟩

/-- Art. 14(3): the year of the Commission's report. -/
def commissionReportYear : Period → Nat
  | .p2021to2025 => 2027
  | .p2026to2030 => 2032

/-- Art. 14(3): the Union total for a period minus five times its 2000-2009 annual average. -/
def unionReportFigure (total average0009 : Int) : Int := total - 5 * average0009

/-- Art. 13d(1): the corrective action plan has the contents of points (a) to (d), as in
    Art. 8(1) of Regulation (EU) 2018/842. -/
abbrev Plan := EffortSharing.Plan

/-- Art. 13d(1): the plan is due within three months of the Commission's finding
    (Reg 1182/71). -/
def planDue (hol : List Date) (finding : Date) : Date := EffortSharing.planDue hol finding

/-- Art. 13d(3): any Commission opinion is due within four months of receipt of the plan. -/
def opinionDue (hol : List Date) (receipt : Date) : Date := EffortSharing.opinionDue hol receipt

/-- Art. 20: publication in the Official Journal (OJ L 156, 19.6.2018). -/
def published : Date := ⟨2018, 6, 19⟩

/-- Art. 20: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 20: the Regulation entered into force on 9 July 2018. -/
theorem inForce_eq : inForce = ⟨2018, 7, 9⟩ := by decide

/-- Art. 16(2): the delegation runs for five years from 9 July 2018, tacitly extended. -/
def delegationStart : Date := ⟨2018, 7, 9⟩

/-- Art. 16(2): end of the first five-year period. -/
def delegationEnd : Date := delegationStart.addMonths 60

/-- Art. 16(2): the delegation starts on the day of entry into force, and its first period
    ends on 9 July 2023. -/
theorem delegation_dates : delegationStart = inForce ∧ delegationEnd = ⟨2023, 7, 9⟩ := by decide

/-- Art. 16(6): the objection period in months, extendable by two months. -/
def objectionMonths (extended : Bool) : Nat := if extended then 4 else 2

/-! ### Art. 16a of 32018R0841: committee procedure -/

/-- Art. 16a(1) of 32018R0841: the Commission is assisted by the Climate Change Committee established by Article 44(3) of Regulation (EU) 2018/1999, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art16aCommittee : String := "the Climate Change Committee established by Article 44(3) of Regulation (EU) 2018/1999"

/-- Art. 16a(2) of 32018R0841: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art16aExaminationProcedure : Bool := true

/-- Art. 16a(2) of 32018R0841: no provision that a missing opinion bars adoption. -/
def art16aNoOpinionBars : Bool := false

end EuLaw.Climate.LULUCF
