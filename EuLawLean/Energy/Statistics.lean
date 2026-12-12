import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.Population2026

/-!
# Energy statistics: Regulation (EC) No 1099/2008 and Regulation (EU) 2016/1952

## Legal status on 10 December 2026

**Regulation (EC) No 1099/2008** of 22 October 2008 on energy statistics (OJ L 304, 14.11.2008,
p. 1) is **in force**. It entered into force on 4 December 2008 (Art. 12). It was amended only
by Commission Regulations (EU) No 844/2010 (nuclear statistics), No 147/2013, No 431/2014
(final energy consumption in households), 2017/2010, 2019/2146, 2022/132 and 2024/264. The
latest consolidated version is 02008R1099-20240207 (CELLAR, retrieved 10 December 2026; no later
consolidation, no later amending act in the CELLAR metadata). Regulation 2024/264 (OJ L,
18.1.2024, in force 7 February 2024) replaced all the Annexes (Art. 1) but kept the deadlines
introduced by 2022/132; it adds hydrogen, data centres, non-energy use of renewables and more
hydropower detail. The only related pending file is COM(2026) 584 (28 October 2026), a proposal
for a Council Decision on the EU position in the EEA Joint Committee to incorporate Regulation
2019/2146 and related acts into Annex XXI of the EEA Agreement: it does not amend 1099/2008 and
is not modelled.

The Articles still refer to Regulation 322/97 and Decision 1999/468 (regulatory procedure with
scrutiny); these references were not aligned and are only described here.

Derogations under Art. 5(4) were granted by Commission Implementing Decisions (EU) 2015/1504
(BE, EE, CY, SK, household end uses, reference years 2015 to 2017), 2018/1688 (SK, renewables,
reference years 2017 to 2019), 2021/553 (EL, ES, MT, detailed industry consumption, 1 to 3
years) and 2023/2199 (BE, DE, EL, ES, CY, RO, SK, FI, 1 to 3 years, including derogations from
the annual deadline itself for BE, EL and FI). The first two are spent; the last two state a
"derogation period" in years without a starting reference year (see Assumptions).

**Regulation (EU) 2016/1952** of 26 October 2016 on European statistics on natural gas and
electricity prices (OJ L 311, 17.11.2016, p. 1) is **in force** and has never been amended (no
consolidated version exists in CELLAR). It repealed Directive 2008/92/EC with effect from
1 March 2017 (Art. 11). Its implementing acts are Implementing Regulation (EU) 2017/2169
(transmission format, single entry point) and Implementing Regulation (EU) 2019/803 (content of
quality reports, first reports by 15 June 2019 covering 2017 and 2018). Its only derogation act,
Implementing Decision (EU) 2018/1734 (DE, ES, IT for 2017 and 2018, CY for 2017), is spent.

## What is modelled

* 1099/2008: data sources (Art. 3), the three transmission frequencies and their Annexes
  (Art. 4), the dissemination deadline (Art. 5(5)), quality dimensions and reports (Art. 6),
  first reference years of nuclear, renewables and final consumption statistics (Arts. 7 to 9),
  the deadlines of every Annex B, C and D collection in each version of the Annexes (2008, 2013,
  2017, 2020, 2022 and 2024 texts), the first reference years and thresholds of the 2024
  Annexes (hydrogen, data centres, batteries, non-energy use), the Cyprus exemptions, and the
  Art. 5(4) derogation decisions.
* 2016/1952: coverage exemption for household gas (Art. 4(2)), reference periods and frequency
  (Art. 6), the three-month transmission deadline (Art. 5(3)), quality (Art. 7 and Reg. 2019/803),
  dissemination (Art. 8), derogations (Art. 9, Decision 2018/1734), the repeal of Directive
  2008/92 (Art. 11), all consumption bands of Annexes I and II, price components and the three
  taxation levels.

## Assumptions

* "Within N calendar months following the reported month" ends on the last day of the N-th
  month after the reported month; "within 55 (25) days following the reported month" ends 55
  (25) days after its last day. "Within three months" in the 2008 to 2013 texts is read the same
  way as "three calendar months". These are fixed reporting deadlines; Regulation 1182/71 Art.
  3(4) (next working day) is offered separately for the 2016/1952 three-month period only.
* The version of the Annexes applicable to a reporting obligation is the one in force on the
  first day after the reported period (entry into force dates of the amending acts: 14 March
  2013, 30 November 2017, 5 January 2020, 20 February 2022, 7 February 2024). Regulation 431/2014
  did not change any deadline (consolidation 02008R1099-20140521 has the 2013 deadlines).
* Decisions 2021/553 and 2023/2199 give periods ("3 years") without a first reference year; the
  model takes the first reference year as a parameter.
* 2016/1952 Art. 7(3) "every three years": the cycle is assumed to run from the first deadline
  of 15 June 2019 (Reg. 2019/803 Art. 1(2)), so reports fall due on 15 June 2022, 2025, 2028.
* "Until reference year 2027" (Annex B 5.2.9) is read inclusively.
-/

namespace EuLaw.Energy.Statistics

open EuLaw.Time EuLaw.Institutions

/-! ## Calendar helpers -/

/-- Last day of month `m` of year `y`. -/
def monthEnd (y m : Nat) : Date := ⟨y, m, daysInMonth y m⟩

/-- Last day of the `n`-th month after month `m` of year `y` (`n = 0`: month `m` itself). -/
def monthEndAfter (y m n : Nat) : Date :=
  let idx := y * 12 + (m - 1) + n
  monthEnd (idx / 12) (idx % 12 + 1)

/-- Day number of a date `k` days later. -/
theorem toDays_addDays (d : Date) (k : Nat) : (d.addDays k).toDays = d.toDays + k :=
  (Date.ofDays_spec _).2

/-- Ordering key of `monthEndAfter`, as a function of the month index. -/
theorem key_monthEndAfter (y m n : Nat) :
    (monthEndAfter y m n).key =
      (y * 12 + (m - 1) + n) / 12 * 10000 + ((y * 12 + (m - 1) + n) % 12 + 1) * 100 +
        daysInMonth ((y * 12 + (m - 1) + n) / 12) ((y * 12 + (m - 1) + n) % 12 + 1) := rfl

/-- A month end is a valid date when the year is at least 1. -/
theorem monthEndAfter_valid (y m n : Nat) (hy : 1 ≤ y) (_hm : 1 ≤ m) :
    (monthEndAfter y m n).Valid := by
  unfold monthEndAfter monthEnd Date.Valid
  simp only
  have h12 : (y * 12 + (m - 1) + n) % 12 < 12 := Nat.mod_lt _ (by decide)
  have hpos := daysInMonth_pos ((y * 12 + (m - 1) + n) / 12) ((y * 12 + (m - 1) + n) % 12 + 1)
    (by omega) (by omega)
  refine ⟨?_, by omega, by omega, hpos, Nat.le_refl _⟩
  omega

/-- A later month ends later: month-end deadlines are monotone in the number of months. -/
theorem monthEndAfter_lt (y m : Nat) {a b : Nat} (hy : 1 ≤ y) (hm : 1 ≤ m) (h : a < b) :
    monthEndAfter y m a < monthEndAfter y m b := by
  apply Date.toDays_lt_of_key_lt (monthEndAfter_valid y m a hy hm) (monthEndAfter_valid y m b hy hm)
  rw [key_monthEndAfter, key_monthEndAfter]
  have h1 := daysInMonth_le ((y * 12 + (m - 1) + a) / 12) ((y * 12 + (m - 1) + a) % 12 + 1)
  have h2 := daysInMonth_pos ((y * 12 + (m - 1) + b) / 12) ((y * 12 + (m - 1) + b) % 12 + 1)
    (by omega) (by have := Nat.mod_lt (y * 12 + (m - 1) + b) (show 12 > 0 by decide); omega)
  omega

/-! # Part I: Regulation (EC) No 1099/2008 on energy statistics -/

/-! ## Article 3: data sources -/

/-- Art. 3(1): the sources from which Member States compile the data. -/
inductive DataSource where
  /-- (a) surveys of producers, traders, distributors, transporters, importers and exporters. -/
  | supplySideSurvey
  /-- (b) surveys of final users (manufacturing, transport, other sectors incl. households). -/
  | finalUserSurvey
  /-- (c) estimation procedures or other sources, including administrative sources such as
      electricity and gas regulators. -/
  | estimationOrAdministrative
  deriving DecidableEq, Repr

/-! ## Article 4: frequencies and Annexes -/

/-- Art. 4(1): the three transmission frequencies, each with its Annex. -/
inductive Frequency where
  | annual
  | monthly
  | shortTermMonthly
  deriving DecidableEq, Repr

/-- Art. 4(1): the Annex setting out each frequency (B, C, D). -/
def Frequency.annex : Frequency → Char
  | .annual => 'B'
  | .monthly => 'C'
  | .shortTermMonthly => 'D'

/-- Annex A clarifies terminology for all of them; no two frequencies share an Annex. -/
theorem annex_injective (a b : Frequency) (h : a.annex = b.annex) : a = b := by
  cases a <;> cases b <;> first | rfl | (simp [Frequency.annex] at h)

/-! ## Article 6: quality -/

/-- Art. 6(3): the quality assessment dimensions ((e) groups accessibility and clarity). -/
inductive QualityDimension where
  | relevance | accuracy | timeliness | punctuality | accessibilityClarity | comparability
  | coherence
  deriving DecidableEq, Repr

/-- Art. 6(3) (a) to (g). -/
def qualityDimensions : List QualityDimension :=
  [.relevance, .accuracy, .timeliness, .punctuality, .accessibilityClarity, .comparability,
   .coherence]

/-- Art. 6(4): a quality and methodology report every five years. -/
def qualityReportCycleYears : Nat := 5

/-- Art. 6(5): implementation report within six months of receipt of a Eurostat request
    (a period, computed under Regulation 1182/71 with the given public holidays). -/
def implementationReportDeadline (hol : List Date) (request : Date) : Date :=
  Reg1182_71.periodEndDate hol request (.months 6)

/-! ## Articles 7 to 9: first reference periods -/

/-- Entry into force of Regulation 1099/2008 (Art. 12: twentieth day after publication on
    14 November 2008). -/
def entryIntoForce : Date := ⟨2008, 12, 4⟩

/-- Art. 7: data compiled from the beginning of the calendar year following adoption
    (adopted 22 October 2008), so 2009 is the first reference year. -/
def firstReferenceYear : Nat := 2008 + 1

/-- Art. 8: annual nuclear statistics, 2009 being the first reported period. -/
def nuclearFirstYear : Nat := 2009

/-- Art. 9(1)(a): detailed renewable energy statistics from reference year 2010. -/
def renewablesDetailFirstYear : Nat := 2010

/-- Art. 9(1)(b): final energy consumption breakdowns integrated from reference year 2012. -/
def finalConsumptionFirstYear : Nat := 2012

/-- Art. 7 and Art. 8 agree on the first reference year. -/
theorem nuclear_first_year_eq : nuclearFirstYear = firstReferenceYear := rfl

/-! ## Versions of the Annexes -/

/-- The successive versions of the Annexes, named by the year the amending act entered into
    force. `v2008` original text; `v2013` Reg. 147/2013 (14 March 2013); `v2017` Reg. 2017/2010
    (30 November 2017); `v2020` Reg. 2019/2146 (5 January 2020); `v2022` Reg. 2022/132
    (20 February 2022); `v2024` Reg. 2024/264 (7 February 2024). Regulations 844/2010 and
    431/2014 added data sets without changing any deadline. -/
inductive Version where
  | v2008 | v2013 | v2017 | v2020 | v2022 | v2024
  deriving DecidableEq, Repr

/-- Date from which each version applies. -/
def Version.since : Version → Date
  | .v2008 => entryIntoForce
  | .v2013 => ⟨2013, 3, 14⟩
  | .v2017 => ⟨2017, 11, 30⟩
  | .v2020 => ⟨2020, 1, 5⟩
  | .v2022 => ⟨2022, 2, 20⟩
  | .v2024 => ⟨2024, 2, 7⟩

/-- The version of the Annexes in force on a date (the original text before 14 March 2013). -/
def versionOn (d : Date) : Version :=
  if Version.v2024.since ≤ d then .v2024
  else if Version.v2022.since ≤ d then .v2022
  else if Version.v2020.since ≤ d then .v2020
  else if Version.v2017.since ≤ d then .v2017
  else if Version.v2013.since ≤ d then .v2013
  else .v2008

/-! ## Annex B: annual statistics -/

/-- The annual data collections of Annex B with their own deadline. -/
inductive AnnualCollection where
  /-- Chapters 1 to 7 (fuels, electricity and heat, oil, renewables, nuclear, hydrogen):
      the general deadline of point (c). -/
  | core
  /-- Chapter 8 (7 in the 2020 text): detailed final energy consumption, a separate collection
      since Regulation 2019/2146. Before, the household end-use breakdown added by Regulation
      431/2014 (from reference year 2015) was part of the core collection. -/
  | detailedFinalConsumption
  /-- Chapter 9: preliminary annual data (introduced by Regulation 2022/132). -/
  | preliminary
  deriving DecidableEq, Repr

/-- Annex B deadline for reference year `y` under a version of the Annexes; `none` when the
    collection does not exist in that version.
    * point (c): 30 November of year `y + 1` up to the 2020 text; 31 October of `y + 1` from
      the 2022 text ("starting at reference year 2022");
    * detailed final consumption: 31 March of `y + 2`, from the 2020 text;
    * preliminary data: 31 May of `y + 1` from the 2022 text. -/
def annualDeadline (v : Version) (y : Nat) : AnnualCollection → Option Date
  | .core => match v with
    | .v2022 | .v2024 => some ⟨y + 1, 10, 31⟩
    | _ => some ⟨y + 1, 11, 30⟩
  | .detailedFinalConsumption => match v with
    | .v2008 | .v2013 | .v2017 => none
    | _ => some ⟨y + 2, 3, 31⟩
  | .preliminary => match v with
    | .v2022 | .v2024 => some ⟨y + 1, 5, 31⟩
    | _ => none

/-- Art. 5(5): Eurostat disseminates yearly statistics by 31 January of the second year after
    the reported period. -/
def disseminationDeadline (y : Nat) : Date := ⟨y + 2, 1, 31⟩

private theorem valid_31 (y m : Nat) (hm : m = 1 ∨ m = 3 ∨ m = 5 ∨ m = 10) :
    (⟨y + 1, m, 31⟩ : Date).Valid := by
  rcases hm with h | h | h | h <;> subst h <;>
    simp [Date.Valid, daysInMonth]

/-- Regulation 2022/132 tightened the annual deadline by one month: from reference year 2022 the
    core data are due on 31 October instead of 30 November. -/
theorem annual_deadline_tightened (y : Nat) (d₁ d₂ : Date)
    (h1 : annualDeadline .v2022 y .core = some d₁) (h2 : annualDeadline .v2020 y .core = some d₂) :
    d₁ < d₂ := by
  simp [annualDeadline] at h1 h2
  subst h1; subst h2
  apply Date.toDays_lt_of_key_lt (valid_31 y 10 (by simp))
    (by simp [Date.Valid, daysInMonth])
  simp [Date.key]

/-- Preliminary data (31 May) come five months before the full annual data (31 October). -/
theorem preliminary_before_core (y : Nat) :
    (⟨y + 1, 5, 31⟩ : Date) < ⟨y + 1, 10, 31⟩ :=
  Date.toDays_lt_of_key_lt (valid_31 y 5 (by simp)) (valid_31 y 10 (by simp)) (by simp [Date.key])

/-- Eurostat's dissemination deadline (31 January of `y + 2`) falls after the core annual
    deadline of every version, ... -/
theorem dissemination_after_core (v : Version) (y : Nat) (d : Date)
    (h : annualDeadline v y .core = some d) : d < disseminationDeadline y := by
  have hv : (disseminationDeadline y).Valid := by
    simp [disseminationDeadline, Date.Valid, daysInMonth]
  cases v <;> simp [annualDeadline] at h <;> subst h <;>
    exact Date.toDays_lt_of_key_lt (by simp [Date.Valid, daysInMonth]) hv
      (by simp [Date.key, disseminationDeadline]; omega)

/-- ... but before the detailed final consumption data are due (31 March of `y + 2`): Art. 5(5)
    can only cover those breakdowns for the previous reference year. -/
theorem dissemination_before_detailed (v : Version) (y : Nat) (d : Date)
    (h : annualDeadline v y .detailedFinalConsumption = some d) :
    disseminationDeadline y < d := by
  cases v <;> simp [annualDeadline] at h <;> subst h <;>
    exact Date.toDays_lt_of_key_lt (by simp [disseminationDeadline, Date.Valid, daysInMonth])
      (by simp [Date.Valid, daysInMonth]) (by simp [Date.key, disseminationDeadline])

/-! ### 2024 Annex B: new items, first reference years and thresholds -/

/-- Items of the 2024 Annex B with a stated first reference year. -/
inductive NewItem where
  /-- Chapter 7: hydrogen supply, transformation, consumption and capacity. -/
  | hydrogen
  /-- 8.1.3.16: final energy consumption of data centres. -/
  | dataCentres
  /-- 5.2.9: non-energy use of renewables. -/
  | renewablesNonEnergyUse
  deriving DecidableEq, Repr

/-- First reference year of each item: 2024 for all three. -/
def NewItem.firstYear : NewItem → Nat
  | .hydrogen | .dataCentres | .renewablesNonEnergyUse => 2024

/-- Whether the item must be reported for reference year `y`. -/
def NewItem.required (i : NewItem) (y : Nat) : Bool := i.firstYear ≤ y

/-- 5.2.9: up to and including reference year 2027 only the total non-energy use may be
    declared instead of items 5.2.9.1 to 5.2.9.3. -/
def nonEnergyTotalOnlyAllowed (y : Nat) : Bool := 2024 ≤ y && y ≤ 2027

/-- 8.1.3.16: only data centres of reporting units with a total power capacity of 1 MW or more
    (capacity in kW). -/
def dataCentreReportable (capacityKW : Nat) : Bool := 1000 ≤ capacityKW

/-- 3.2.16: battery size groups (storage capacity in kWh). -/
inductive BatteryGroup where
  /-- From 1 MWh to 10 MWh. -/
  | small
  /-- More than 10 MWh to 100 MWh. -/
  | medium
  /-- More than 100 MWh. -/
  | large
  deriving DecidableEq, Repr

/-- 3.2.16: only grid batteries of at least 1 MWh are declared, in one of three groups. -/
def batteryGroup (kWh : Nat) : Option BatteryGroup :=
  if kWh < 1000 then none
  else if kWh ≤ 10000 then some .small
  else if kWh ≤ 100000 then some .medium
  else some .large

/-- Every battery of 1 MWh or more falls in exactly one group, and smaller ones in none. -/
theorem batteryGroup_isSome_iff (kWh : Nat) : (batteryGroup kWh).isSome ↔ 1000 ≤ kWh := by
  unfold batteryGroup
  split
  · simp; omega
  · split <;> (try split) <;> simp <;> omega

/-! ### Exemptions -/

/-- The exemptions written into the Annexes (unchanged since the 2017 text). -/
inductive AnnexExemption where
  /-- Annex B 4.4: Cyprus reports only totals for oil final consumption in other sectors and no
      non-energy use breakdowns. -/
  | cyprusOilOtherSectors
  /-- Annex B 8.5 (7.5 before 2022): Cyprus does not report the household end-use breakdown of
      oil products. -/
  | cyprusOilHouseholdEndUses
  deriving DecidableEq, Repr

/-- The Member State benefiting from an Annex exemption: Cyprus in both cases. -/
def AnnexExemption.state : AnnexExemption → MemberState
  | .cyprusOilOtherSectors | .cyprusOilHouseholdEndUses => .cyprus

/-- Annex B 1.4: no derogation or exemption for solid fossil fuels. -/
def solidFuelsExemptions : List AnnexExemption := []

/-! ## Annex C: monthly statistics -/

/-- The monthly collections of Annex C. -/
inductive MonthlyCollection where
  | solidFuels | electricity | oil | naturalGas
  deriving DecidableEq, Repr

/-- Monthly deadline for reported month `m` of year `y`:
    * 2008 text: three months for everything;
    * 2013 and 2017 texts: 55 days for oil and natural gas, three (calendar) months otherwise;
    * from the 2020 text: 55 days for oil and natural gas, two calendar months for solid fuels
      and electricity. -/
def monthlyDeadline (v : Version) (y m : Nat) : MonthlyCollection → Date
  | .oil | .naturalGas => match v with
    | .v2008 => monthEndAfter y m 3
    | _ => (monthEnd y m).addDays 55
  | .solidFuels | .electricity => match v with
    | .v2008 | .v2013 | .v2017 => monthEndAfter y m 3
    | _ => monthEndAfter y m 2

/-- Regulation 2019/2146 brought the solid fuels and electricity deadline forward by one
    month. -/
theorem monthly_2020_earlier (y m : Nat) (hy : 1 ≤ y) (hm : 1 ≤ m) (c : MonthlyCollection)
    (hc : c = .solidFuels ∨ c = .electricity) :
    monthlyDeadline .v2020 y m c < monthlyDeadline .v2017 y m c := by
  rcases hc with h | h <;> subst h <;> exact monthEndAfter_lt y m hy hm (by decide)

/-- The 55-day deadline runs from the last day of the reported month. -/
theorem fiftyFiveDays (v : Version) (hv : v ≠ .v2008) (y m : Nat) :
    (monthlyDeadline v y m .oil).toDays = (monthEnd y m).toDays + 55 := by
  cases v <;> first | exact absurd rfl hv | exact toDays_addDays _ _

/-! ## Annex D: short-term monthly statistics -/

/-- The short-term monthly collections that existed in some version of Annex D. -/
inductive ShortTermCollection where
  | naturalGas
  | electricity
  /-- Crude oil imports and supply (CIF prices, API gravity), added by Regulation 2017/2010. -/
  | crudeOilImports
  | oilProducts
  deriving DecidableEq, Repr

/-- Annex D collections in each version: gas, electricity and oil products in 2008 and 2013;
    crude oil imports added in 2017; electricity dropped in 2020; only crude oil imports and
    supply since the 2022 text. -/
def shortTermCollections : Version → List ShortTermCollection
  | .v2008 | .v2013 => [.naturalGas, .electricity, .oilProducts]
  | .v2017 => [.naturalGas, .electricity, .crudeOilImports, .oilProducts]
  | .v2020 => [.naturalGas, .crudeOilImports, .oilProducts]
  | .v2022 | .v2024 => [.crudeOilImports]

/-- Short-term deadline: 25 days after the reported month for oil products, one (calendar)
    month otherwise; `none` if the collection is not in that version. -/
def shortTermDeadline (v : Version) (y m : Nat) (c : ShortTermCollection) : Option Date :=
  if c ∈ shortTermCollections v then
    some (match c with
      | .oilProducts => (monthEnd y m).addDays 25
      | _ => monthEndAfter y m 1)
  else none

/-- In the current Annexes the crude oil short-term data are due before the monthly data on
    solid fuels and electricity, which justifies calling them "short-term". -/
theorem shortTerm_before_monthly (y m : Nat) (hy : 1 ≤ y) (hm : 1 ≤ m) (d : Date)
    (h : shortTermDeadline .v2024 y m .crudeOilImports = some d) :
    d < monthlyDeadline .v2024 y m .electricity := by
  simp [shortTermDeadline, shortTermCollections] at h
  subst h
  exact monthEndAfter_lt y m hy hm (by decide)

/-- Since 2022 there are no short-term natural gas data under 1099/2008. -/
theorem no_shortTerm_gas_since_2022 (y m : Nat) :
    shortTermDeadline .v2024 y m .naturalGas = none := by
  simp [shortTermDeadline, shortTermCollections]

/-! ## Article 5(4): derogation decisions -/

/-- A derogation granted by a Commission implementing decision under Art. 5(4). -/
structure Derogation where
  decision : String
  state : MemberState
  /-- Subject of the derogation. -/
  subject : String
  /-- First reference year, when the decision states it. -/
  firstYear : Option Nat
  /-- Number of reference years covered (longest period for that subject). -/
  years : Nat
  deriving Repr

open MemberState in
/-- The derogations granted under Art. 5(4) (one entry per Member State and subject; for
    2023/2199 the entry keeps the longest period granted for that kind of item). -/
def derogations : List Derogation :=
  [ ⟨"2015/1504", belgium, "household end uses", some 2015, 1⟩,
    ⟨"2015/1504", estonia, "household end uses", some 2015, 3⟩,
    ⟨"2015/1504", cyprus, "household end uses", some 2015, 3⟩,
    ⟨"2015/1504", slovakia, "household end uses", some 2015, 2⟩,
    ⟨"2018/1688", slovakia, "renewables: item 5.2.11.6", some 2017, 1⟩,
    ⟨"2018/1688", slovakia, "renewables: industrial waste and ambient heat", some 2017, 3⟩,
    ⟨"2021/553", greece, "detailed industry consumption", none, 3⟩,
    ⟨"2021/553", spain, "detailed industry consumption", none, 2⟩,
    ⟨"2021/553", malta, "detailed industry consumption", none, 3⟩,
    ⟨"2023/2199", belgium, "annual deadline", none, 3⟩,
    ⟨"2023/2199", belgium, "services sector consumption", none, 3⟩,
    ⟨"2023/2199", germany, "CHP and auto-consumed electricity", none, 3⟩,
    ⟨"2023/2199", greece, "annual deadline (oil, renewables)", none, 3⟩,
    ⟨"2023/2199", greece, "electricity by sector, batteries, transport, services", none, 3⟩,
    ⟨"2023/2199", spain, "solar PV by capacity, transport, final consumption", none, 3⟩,
    ⟨"2023/2199", cyprus, "auto-consumed electricity, solar PV, services", none, 3⟩,
    ⟨"2023/2199", romania, "consumption, losses, transport, capacity, batteries, heat pumps",
      none, 3⟩,
    ⟨"2023/2199", slovakia, "rooftop PV, electricity by sector, CHP", none, 3⟩,
    ⟨"2023/2199", finland, "annual deadline, solar PV, transport", none, 2⟩ ]

/-- Reference years covered, given the first year when the decision does not state it. -/
def Derogation.covers (d : Derogation) (start : Nat) (y : Nat) : Bool :=
  let s := d.firstYear.getD start
  s ≤ y && y < s + d.years

/-- No derogation ever granted under Art. 5(4) exceeds three reference years (the Regulation
    itself sets no cap, unlike Art. 9(3) of 2016/1952). -/
theorem derogations_at_most_three : ∀ d ∈ derogations, d.years ≤ 3 := by decide

/-- The derogations with a stated first year all ended with reference year 2019. -/
theorem dated_derogations_spent :
    ∀ d ∈ derogations, ∀ s, d.firstYear = some s → s + d.years ≤ 2020 := by decide

/-- Member States with a derogation from the annual deadline itself (Annex B (c)). -/
def deadlineDerogationStates : List MemberState :=
  (derogations.filter (fun d => d.subject.startsWith "annual deadline")).map (·.state)

/-! # Part II: Regulation (EU) 2016/1952 on natural gas and electricity prices -/

/-- Art. 11(1): Directive 2008/92/EC repealed with effect from 1 March 2017. -/
def directive200892Repeal : Date := ⟨2017, 3, 1⟩

/-- Art. 9(2): derogation requests had to be submitted by 8 August 2017. -/
def derogationRequestDeadline : Date := ⟨2017, 8, 8⟩

/-- Art. 9(3): a derogation lasts at most three years. -/
def maxDerogationYears : Nat := 3

/-! ## Article 4(2): coverage of household gas -/

/-- Art. 4(2): no obligation to transmit household gas prices if household gas consumption is
    below 1,5 % of household final energy consumption (exact test `1000 * gas < 15 * total`). -/
def householdGasExempt (gas total : Nat) : Bool := 1000 * gas < 15 * total

/-- The exemption is monotone: a Member State using less gas stays exempt. -/
theorem householdGasExempt_mono {g₁ g₂ t : Nat} (h : g₁ ≤ g₂)
    (h2 : householdGasExempt g₂ t = true) : householdGasExempt g₁ t = true := by
  simp [householdGasExempt] at *; omega

/-- Art. 4(3): the Commission reviews the list at least every three years. -/
def coverageReviewYears : Nat := 3

/-! ## Article 6: reference periods and frequency -/

/-- Art. 6(1): reference periods, annual (January to December) or half-yearly; the first ones
    start in 2017. -/
inductive RefPeriod where
  | firstHalf (y : Nat)
  | secondHalf (y : Nat)
  | year (y : Nat)
  deriving DecidableEq, Repr

/-- Last day of a reference period. -/
def RefPeriod.lastDay : RefPeriod → Date
  | .firstHalf y => ⟨y, 6, 30⟩
  | .secondHalf y | .year y => ⟨y, 12, 31⟩

/-- Year of the reference period. -/
def RefPeriod.yr : RefPeriod → Nat
  | .firstHalf y | .secondHalf y | .year y => y

/-- Art. 6(1): first reference periods start in 2017. -/
def RefPeriod.covered (p : RefPeriod) : Bool := 2017 ≤ p.yr

/-- Data items whose frequency Art. 6(2) fixes. -/
inductive PriceData where
  /-- Annex I 6(a), Annex II 5(a): components and sub-components (annual). -/
  | components
  /-- Annex I 7, Annex II 6: consumption volumes (annual, with the second half data). -/
  | volumes
  /-- Annex I 6(b), Annex II 5(b): prices by taxation level (half-yearly). -/
  | taxationLevels
  deriving DecidableEq, Repr

/-- Art. 6(2): the reference periods for which each item is transmitted. -/
def PriceData.periods (y : Nat) : PriceData → List RefPeriod
  | .components | .volumes => [.year y]
  | .taxationLevels => [.firstHalf y, .secondHalf y]

/-! ## Articles 5(3), 7, 8: deadlines -/

/-- Art. 5(3): statistics within three months of the end of the reference period. -/
def transmissionDeadline (p : RefPeriod) : Date := p.lastDay.addMonths 3

/-- The same period, extended to the next working day under Regulation 1182/71. -/
def transmissionDeadlineWorking (hol : List Date) (p : RefPeriod) : Date :=
  Reg1182_71.periodEndDate hol p.lastDay (.months 3)

/-- Art. 8: Eurostat disseminates no later than five months after the end of the period. -/
def priceDisseminationDeadline (p : RefPeriod) : Date := p.lastDay.addMonths 5

/-- Art. 7(2): methodological changes notified no later than one month after they occur. -/
def changeNotificationDeadline (change : Date) : Date := change.addMonths 1

private theorem lastDay_valid (p : RefPeriod) (hy : 1 ≤ p.yr) : p.lastDay.Valid := by
  cases p <;> simp [RefPeriod.lastDay, RefPeriod.yr, Date.Valid, daysInMonth] at * <;> omega

/-- Member States transmit before Eurostat must disseminate (three months before five). -/
theorem transmission_before_dissemination (p : RefPeriod) (hy : 1 ≤ p.yr) :
    transmissionDeadline p < priceDisseminationDeadline p := by
  have hv := lastDay_valid p hy
  apply Date.toDays_lt_of_key_lt (Date.addMonths_valid hv 3) (Date.addMonths_valid hv 5)
  cases p <;>
    simp [RefPeriod.lastDay, Date.addMonths,
      Date.key, daysInMonth] <;> omega

/-- The transmission deadline is the last day of the third month after the period: 30
    September for the first half, 31 March of the next year for the second half and the year. -/
theorem transmissionDeadline_eq (y : Nat) :
    transmissionDeadline (.firstHalf y) = ⟨y, 9, 30⟩ ∧
      transmissionDeadline (.secondHalf y) = ⟨y + 1, 3, 31⟩ ∧
      transmissionDeadline (.year y) = ⟨y + 1, 3, 31⟩ := by
  have a1 : (y * 12 + 5 + 3) / 12 = y := by omega
  have a2 : (y * 12 + 5 + 3) % 12 = 8 := by omega
  have b1 : (y * 12 + 11 + 3) / 12 = y + 1 := by omega
  have b2 : (y * 12 + 11 + 3) % 12 = 2 := by omega
  refine ⟨?_, ?_, ?_⟩ <;>
    simp [transmissionDeadline, RefPeriod.lastDay, Date.addMonths, daysInMonth, a1, a2, b1, b2]

/-- Art. 7(3): standard quality report every three years. -/
def qualityReportCycle : Nat := 3

/-- Reg. 2019/803 Art. 1(2) and the three-year cycle (assumption): report `n` (from 0) due on
    15 June of `2019 + 3n`. -/
def qualityReportDue (n : Nat) : Date := ⟨2019 + qualityReportCycle * n, 6, 15⟩

/-- Reg. 2019/803 Art. 1(3): the first report covers 2017 and 2018; later ones the full years
    since the previous report. -/
def qualityReportYears : Nat → List Nat
  | 0 => [2017, 2018]
  | n + 1 => [2019 + 3 * n, 2020 + 3 * n, 2021 + 3 * n]

/-- Consecutive quality reports cover consecutive years with no gap and no overlap. -/
theorem qualityReportYears_contiguous (n : Nat) :
    (qualityReportYears (n + 1)).head? = (qualityReportYears n).getLast?.map (· + 1) := by
  cases n <;> simp [qualityReportYears] <;> omega

/-! ## Article 9: derogations (Decision 2018/1734) -/

/-- A derogation under Art. 9, with the reference years covered. -/
structure PriceDerogation where
  state : MemberState
  firstYear : Nat
  lastYear : Nat
  /-- Gas I6 band and components. -/
  gas : Bool
  deriving Repr

open MemberState in
/-- Implementing Decision 2018/1734. -/
def decision2018_1734 : List PriceDerogation :=
  [⟨germany, 2017, 2018, true⟩, ⟨spain, 2017, 2018, true⟩, ⟨italy, 2017, 2018, true⟩,
   ⟨cyprus, 2017, 2017, false⟩]

/-- Art. 9(3): every derogation granted respects the three-year cap, ... -/
theorem decision2018_1734_within_cap :
    ∀ d ∈ decision2018_1734, d.lastYear + 1 - d.firstYear ≤ maxDerogationYears := by decide

/-- ... starts with the first reference year 2017, and is spent before 2019. -/
theorem decision2018_1734_spent : ∀ d ∈ decision2018_1734, d.firstYear = 2017 ∧ d.lastYear < 2019 :=
  by decide

/-- Art. 9(4): during a derogation, Directive 2008/92 still applies to the Member State for the
    derogated obligation (Art. 11(2)). -/
def directive200892Applies (ms : MemberState) (y : Nat) : Bool :=
  decision2018_1734.any (fun d => d.state == ms && d.firstYear ≤ y && y ≤ d.lastYear)

/-! ## Annexes I and II: consumption bands -/

/-- Annex I 5(a): household gas bands (annual consumption in GJ). -/
inductive GasHouseholdBand where
  | D1 | D2 | D3
  deriving DecidableEq, Repr

/-- D1 below 20 GJ, D2 from 20 to below 200 GJ, D3 from 200 GJ. -/
def gasHouseholdBand (gj : Nat) : GasHouseholdBand :=
  if gj < 20 then .D1 else if gj < 200 then .D2 else .D3

/-- Annex I 5(b): non-household gas bands I1 to I6 (GJ). -/
def gasNonHouseholdBounds : List Nat := [1000, 10000, 100000, 1000000, 4000000]

/-- Annex II 4(a): household electricity bands DA to DE (kWh). -/
def elecHouseholdBounds : List Nat := [1000, 2500, 5000, 15000]

/-- Annex II 4(b): non-household electricity bands IA to IG (MWh). -/
def elecNonHouseholdBounds : List Nat := [20, 500, 2000, 20000, 70000, 150000]

/-- Annex I 5(a) as bounds. -/
def gasHouseholdBounds : List Nat := [20, 200]

/-- Band index (0 for the first band) for a list of lower bounds: the number of bounds at or
    below the consumption ("≥ minimum, < maximum"). -/
def bandIndex (bounds : List Nat) (c : Nat) : Nat := (bounds.filter (· ≤ c)).length

/-- Number of bands: one more than the number of bounds (3, 6, 5 and 7). -/
def bandCount (bounds : List Nat) : Nat := bounds.length + 1

/-- Every consumption falls in one of the bands. -/
theorem bandIndex_lt (bounds : List Nat) (c : Nat) : bandIndex bounds c < bandCount bounds :=
  Nat.lt_succ_of_le (List.length_filter_le _ _)

/-- Band assignment is monotone: more consumption never moves a customer to a lower band. -/
theorem bandIndex_mono (bounds : List Nat) {a b : Nat} (h : a ≤ b) :
    bandIndex bounds a ≤ bandIndex bounds b := by
  unfold bandIndex
  induction bounds with
  | nil => simp
  | cons x xs ih =>
    simp only [List.filter_cons]
    by_cases ha : x ≤ a
    · have hb : x ≤ b := Nat.le_trans ha h
      simp [ha, hb, ih]
    · by_cases hb : x ≤ b
      · simp [ha, hb]; omega
      · simp [ha, hb, ih]

/-- The named household gas band agrees with the generic band index. -/
theorem gasHouseholdBand_index (gj : Nat) :
    bandIndex gasHouseholdBounds gj =
      match gasHouseholdBand gj with | .D1 => 0 | .D2 => 1 | .D3 => 2 := by
  unfold bandIndex gasHouseholdBounds gasHouseholdBand
  by_cases h1 : gj < 20
  · have : ¬ 200 ≤ gj := by omega
    simp [h1, this, show ¬ 20 ≤ gj by omega]
  · by_cases h2 : gj < 200
    · simp [h1, h2, show 20 ≤ gj by omega, show ¬ 200 ≤ gj by omega]
    · simp [h1, h2, show 20 ≤ gj by omega, show 200 ≤ gj by omega]

/-! ## Price components and taxation levels -/

/-- Annex I 6(a) and Annex II 5(a): sub-components of taxes, fees, levies and charges: five for
    gas, six for electricity (the nuclear item exists only for electricity). -/
def taxSubComponents (electricity : Bool) : Nat := if electricity then 6 else 5

/-- A price for one band, in national currency per unit (exact cents per GJ or per 100 kWh). -/
structure Price where
  energySupply : Nat
  network : Nat
  vat : Nat
  /-- Taxes, fees, levies and charges other than VAT that are recoverable (non-households). -/
  otherRecoverable : Nat
  /-- Taxes, fees, levies and charges that are not recoverable. -/
  nonRecoverable : Nat
  deriving Repr

/-- The final customer price is the sum of the three main components. -/
def Price.total (p : Price) : Nat :=
  p.energySupply + p.network + (p.vat + p.otherRecoverable + p.nonRecoverable)

/-- Level 1: excluding all taxes, fees, levies and charges. -/
def Price.level1 (p : Price) : Nat := p.energySupply + p.network

/-- Level 2: excluding VAT and other recoverable taxes. For households only VAT is excluded
    (their taxes are not recoverable). -/
def Price.level2 (p : Price) (household : Bool) : Nat :=
  if household then p.energySupply + p.network + p.otherRecoverable + p.nonRecoverable
  else p.energySupply + p.network + p.nonRecoverable

/-- Level 3: including all taxes. -/
def Price.level3 (p : Price) : Nat := p.total

/-- The three taxation levels are ordered, for households and non-households alike. -/
theorem levels_ordered (p : Price) (household : Bool) :
    p.level1 ≤ p.level2 household ∧ p.level2 household ≤ p.level3 := by
  cases household <;> simp [Price.level1, Price.level2, Price.level3, Price.total] <;> omega

/-- For the same price, the non-household level 2 never exceeds the household one: recoverable
    taxes are removed only for non-households. -/
theorem level2_nonhousehold_le (p : Price) : p.level2 false ≤ p.level2 true := by
  simp [Price.level2]

/-- Network sub-components: transmission and distribution shares, in % of network costs. -/
def networkSharesValid (transmissionPct distributionPct : Nat) : Bool :=
  transmissionPct + distributionPct == 100

/-- Annex I 7, Annex II 6: consumption volume data must not be older than two years. -/
def volumesFresh (dataYear refYear : Nat) : Bool := refYear ≤ dataYear + 2

/-! ### Art. 12 of 32016R1952: entry into force -/

/-- Art. 12 of 32016R1952: publication in the Official Journal on 17 November 2016. -/
def art12Publication : EuLaw.Time.Date := ⟨2016, 11, 17⟩

/-- Art. 12 of 32016R1952: entry into force on the twentieth day following its publication, that is 7 December 2016. -/
def art12EntryIntoForce : EuLaw.Time.Date := ⟨2016, 12, 7⟩

end EuLaw.Energy.Statistics
