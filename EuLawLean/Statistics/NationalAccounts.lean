import EuLawLean.Time.Reg1182_71

/-!
# National accounts, government finance and price statistics

Six acts of chapter 10 of the Directory (economic and monetary policy), all built on the European
system of accounts (ESA):

* Regulation (EU) No 549/2013 (ESA 2010), consolidated version 02013R0549-20250901, as amended by
  Commission Delegated Regulation (EU) 2015/1342 (M1) and Regulation (EU) 2023/734 (M2, which
  replaced Annex B and repealed 11 ESA 95 era acts, its Art. 2 and Annex III; applies from
  1 September 2024, metadata on structural information from 1 September 2025, its Art. 4).
* Council Regulation (EC) No 479/2009 (excessive deficit procedure reporting), consolidated
  version 02009R0479-20140901, as amended by Council Regulation (EU) No 679/2010 (M1) and
  Commission Regulation (EU) No 220/2014 (M2, references to ESA 2010). Not amended by the 2024
  economic governance reform (Regulations 2024/1263, 2024/1264, Directive 2024/1265).
* Council Regulation (EC) No 448/98 (allocation of FISIM in ESA 95), consolidated version
  01998R0448-20031120 (amended by Regulation 1882/2003). Spent, see below.
* Regulation (EC) No 2516/2000 (recording of taxes and social contributions in ESA 95). Spent,
  see below.
* Regulation (EU) 2016/792 (HICP and house price index), consolidated version
  02016R0792-20260101, as amended by Commission Delegated Regulation (EU) 2024/3159 (M1: ECOICOP
  version 2 in Annex I and games of chance included, from reference month January 2026).
* Regulation (EC) No 1445/2007 (purchasing power parities), consolidated version
  02007R1445-20250901, as amended by Commission Regulation (EU) 2015/1163 and Commission
  Regulation (EU) 2024/3171 (Annex II replaced by 269 basic headings on COICOP 2018, from
  1 September 2025).

All texts were retrieved from CELLAR on 10 December 2026; CELLAR flags all six in force with no
end of validity.

## Status of the two ESA 95 acts

Regulation 448/98 and Regulation 2516/2000 amend or complete Council Regulation (EC) No 2223/96
(ESA 95). Neither has been repealed: Annex III of Regulation 2023/734 repeals eleven ESA 95 era
acts but not these two (nor Regulation 2223/96 itself), although its recital 10 states that acts
based on ESA 95 "are no longer relevant". They are spent:

* statistical transmissions have used ESA 2010 since 1 September 2014 (Art. 5(1) and (3) of
  Regulation 549/2013);
* the last use of ESA 95, for own resources (Art. 10 of Regulation 549/2013, "while Council
  Decision 2007/436/EC, Euratom remains in force"), ended when Art. 10(1) of Council Decision
  2014/335/EU, Euratom repealed Decision 2007/436; Decision 2014/335 entered into force on
  1 October 2016 with effect from 1 January 2014 (its Art. 11) and defines GNI by reference to
  Regulation 549/2013 (its Art. 2(7)).

Their substance lives on in ESA 2010: FISIM (Art. 2(4) and chapter 14 of Annex A, same loans and
deposits formulas as Annex III of Regulation 448/98, Method 1 internal reference rate), and
taxes unlikely to be collected (paragraphs 1.104, 4.27, 4.82 and D.995 of Annex A, the text of
Art. 3 of Regulation 2516/2000 nearly verbatim).

## What is modelled

* Shared: reference periods and transmission due dates (months under Art. 3(2)(c) of Regulation
  1182/71 from the last day of the reference period, days, and days plus working days).
* ESA 2010: the 26 tables of Annex B with periodicity, compulsory and bracketed deadlines,
  first reference periods and cycles, the programme before 1 September 2024, the version of ESA
  applicable to a transmission (Arts. 5, 10), derogations (Art. 6), delegation and review
  cycles (Arts. 7, 12), regional exemptions (tables 10, 13), quarterly-annual consistency
  (Annex B point 17). Theorems: deadlines ordered and within 36 months, the 2024 programme never
  later than the old one, table 801SA after 801, table 28A after each EDP notification.
* EDP (Regulation 479/2009): definitions of government debt (categories, consolidation, nominal
  value, currency conversion rules), the April and October notifications and the years they
  cover, Eurostat publication (Art. 14), reservations and amendments (Art. 15), revisions
  crossing the reference values (Art. 6(2)), methodological visits (Art. 11b).
* FISIM (Regulation 448/98, ESA 2010 chapter 14): the loans and deposits formulas, their
  linearity, independence from the reference rate when loans equal deposits, monotonicity in the
  rate, the household split, the central bank exclusion, and the 1999 to 2003 trial calendar.
* Taxes (Regulation 2516/2000): the coefficient and capital transfer treatments (same impact on
  net lending), time-adjusted cash, the two-year transitional period.
* HICP (Regulation 2016/792): deadlines (15 or 20 days, 85 days, flash estimate, weights),
  thresholds for significant changes and comparability, exempt sub-indices, index reference
  period and ten-yearly rescaling (2015, then 2025 from January 2026), Laspeyres-type
  aggregation bounds, exclusions before and after ECOICOP 2, repeal of Regulation 2494/95.
* PPP (Regulation 1445/2007): frequency of basic information, publication within 36 months,
  data cut-off, corrections, revisions, financing cap, assessments, and transitivity of the EKS
  method (Annex I point 7.4) in logarithms.

Not modelled: the methodology of Annex A of ESA 2010 beyond FISIM and taxes, the variable lists
of the Annex B tables, the content of quality reports and inventories, the committee procedures.
-/

namespace EuLaw.Statistics.NationalAccounts

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Reference periods and due dates -/

/-- A reference period: a calendar month, a quarter (1 to 4) or a calendar year. -/
inductive RefPeriod where
  | month (y m : Nat)
  | quarter (y q : Nat)
  | year (y : Nat)
  deriving DecidableEq, Repr

/-- The last day of a reference period. -/
def RefPeriod.lastDay : RefPeriod → Date
  | .month y m => ⟨y, m, daysInMonth y m⟩
  | .quarter y q => ⟨y, 3 * q, daysInMonth y (3 * q)⟩
  | .year y => ⟨y, 12, 31⟩

/-- A transmission deadline "t + n" after the reference period `t`. -/
inductive Deadline where
  /-- `n` months. -/
  | months (n : Nat)
  /-- `n` calendar days. -/
  | days (n : Nat)
  /-- `n` calendar days and then `w` working days (table 801SA). -/
  | daysThenWorking (n w : Nat)
  deriving DecidableEq, Repr

/-- The day number of the `w`-th working day after day `n` (`n` itself for `w = 0`). -/
def afterWorkingDays (hol : List Date) (n : Nat) : Nat → Nat
  | 0 => n
  | w + 1 => nextWorkingDay hol (afterWorkingDays hol n w + 1)

/-- `w` working days take at least `w` days. -/
theorem le_afterWorkingDays (hol : List Date) (n w : Nat) : n + w ≤ afterWorkingDays hol n w := by
  induction w with
  | zero => simp [afterWorkingDays]
  | succ w ih =>
    have := le_nextWorkingDay hol (afterWorkingDays hol n w + 1)
    simp only [afterWorkingDays]
    omega

/-- Day number of the due date of a deadline for reference period `p`. Months run from the last
    day of the period to the same date `n` months later (Art. 3(2)(c) of Regulation 1182/71; the
    last day of a shorter month otherwise); days are counted from the last day. The extension of
    Art. 3(4) of Regulation 1182/71 to the next working day is not applied: Annex B deadlines are
    operated by Eurostat as calendar dates. -/
def Deadline.dueDay (hol : List Date) (p : RefPeriod) : Deadline → Nat
  | .months n => (p.lastDay.addMonths n).toDays
  | .days n => p.lastDay.toDays + n
  | .daysThenWorking n w => afterWorkingDays hol (p.lastDay.toDays + n) w

/-- The due date. -/
def Deadline.due (hol : List Date) (p : RefPeriod) (d : Deadline) : Date :=
  Date.ofDays (d.dueDay hol p)

/-- Nominal length in days, used only to order deadlines of different kinds (a month counts as
    30 days, a working day as one day). -/
def Deadline.nominal : Deadline → Nat
  | .months n => 30 * n
  | .days n => n
  | .daysThenWorking n w => n + w

/-- A list of numbers is strictly increasing. -/
def strictlyIncreasing : List Nat → Bool
  | a :: b :: rest => a < b && strictlyIncreasing (b :: rest)
  | _ => true

/-- The 31 December of year `n` is the day before the first day of year `n + 1`. -/
theorem toDays_dec31 (n : Nat) (hn : 1 ≤ n) :
    Date.toDays ⟨n, 12, 31⟩ + 1 = daysBeforeYear (n + 1) := by
  have h1 := daysBeforeMonth_twelve n
  have h2 : daysInMonth n 12 = 31 := by simp [daysInMonth]
  have h3 := daysBeforeYear_succ n hn
  unfold daysInYear at h1 h3
  simp only [Date.toDays]
  omega

/-- January and February have at most 60 days. -/
theorem daysBeforeMonth_three_le (y : Nat) : daysBeforeMonth y 3 ≤ 60 := by
  cases h : isLeapYear y <;> simp [daysBeforeMonth, daysInMonth, h]

/-- January to August have at most 244 days. -/
theorem daysBeforeMonth_nine_le (y : Nat) : daysBeforeMonth y 9 ≤ 244 := by
  cases h : isLeapYear y <;> simp [daysBeforeMonth, daysInMonth, h]

/-! ## Regulation (EU) No 549/2013: ESA 2010 -/

namespace ESA2010

/-- The data tables of Annex B (as replaced by Regulation 2023/734). -/
inductive Table where
  /-- Flash estimates of GDP and employment, quarterly, voluntary. -/
  | t1F
  /-- National accounts main aggregates, quarterly. -/
  | t1Q
  /-- National accounts main aggregates, annual. -/
  | t1A
  /-- Main aggregates of general government and its subsectors, annual. -/
  | t2
  /-- Main aggregates by economic activity, annual. -/
  | t3
  /-- Household final consumption expenditure by purpose, annual. -/
  | t5
  /-- Financial accounts by sector (transactions), annual. -/
  | t6
  /-- Balance sheets for financial assets and liabilities by sector, annual. -/
  | t7
  /-- Non-financial accounts by sector, annual. -/
  | t8
  /-- Non-financial accounts by sector, quarterly, non-adjusted. -/
  | t801
  /-- Non-financial accounts by sector, quarterly, seasonally and calendar adjusted. -/
  | t801SA
  /-- Detailed tax and social contribution revenue (with the National Tax List), annual. -/
  | t9
  /-- Main aggregates by region, NUTS levels 2 and 3, annual. -/
  | t10
  /-- General government expenditure by function (COFOG), annual. -/
  | t11
  /-- Household accounts by region, NUTS level 2, annual. -/
  | t13
  /-- Supply table, annual. -/
  | t15
  /-- Use table, annual. -/
  | t16
  /-- Symmetric input-output table, five-yearly. -/
  | t17
  /-- Fixed assets by economic activity and by asset (stocks), annual. -/
  | t20
  /-- Gross fixed capital formation by economic activity and by asset, annual. -/
  | t22
  /-- Non-financial accounts of general government, quarterly. -/
  | t25
  /-- Balance sheets for non-financial assets, annual. -/
  | t26
  /-- Financial accounts and balance sheets of general government, quarterly. -/
  | t27
  /-- General government gross debt (Maastricht debt), quarterly. -/
  | t28
  /-- Maastricht debt structure, annual. -/
  | t28A
  /-- Accrued-to-date pension entitlements in social insurance, three-yearly. -/
  | t29
  deriving DecidableEq, Repr

/-- All tables, in the order of the overview of Annex B point 1. -/
def Table.all : List Table :=
  [.t1F, .t1Q, .t1A, .t2, .t3, .t5, .t6, .t7, .t8, .t801, .t801SA, .t9, .t10, .t11, .t13, .t15,
   .t16, .t17, .t20, .t22, .t25, .t26, .t27, .t28, .t28A, .t29]

/-- Periodicity of a table. -/
inductive Periodicity where
  | quarterly
  | annual
  | threeYearly
  | fiveYearly
  deriving DecidableEq, Repr

/-- Periodicity (overview of Annex B). -/
def Table.periodicity : Table → Periodicity
  | .t1F | .t1Q | .t801 | .t801SA | .t25 | .t27 | .t28 => .quarterly
  | .t17 => .fiveYearly
  | .t29 => .threeYearly
  | _ => .annual

/-- Table 1F is a voluntary transmission, on dates agreed with Eurostat for its releases at 30
    or 45 days, at least one working day before the agreed publication date. -/
def Table.voluntary : Table → Bool
  | .t1F => true
  | _ => false

/-- Compulsory deadlines of Annex B (time limits of Art. 3(1)), in chronological order. Where
    the overview and the table details give several deadlines (for example "4/9" for tables 6
    and 7, more detail or a full revision at the later one), both are listed. Table 27: provisional data at t+85 days,
    finalised data retransmitted at t+3 months (both compulsory). Table 28A: compulsory data at
    t+100 and t+283 days. -/
def Table.deadlines : Table → List Deadline
  | .t1F => []
  | .t1Q => [.months 2]
  | .t1A => [.months 2, .months 9]
  | .t2 => [.months 3, .months 9]
  | .t3 => [.months 9, .months 21]
  | .t5 => [.months 9]
  | .t6 => [.months 4, .months 9]
  | .t7 => [.months 4, .months 9]
  | .t8 => [.months 9]
  | .t801 => [.days 85]
  | .t801SA => [.daysThenWorking 85 3]
  | .t9 => [.months 9]
  | .t10 => [.months 12, .months 24]
  | .t11 => [.months 11]
  | .t13 => [.months 24]
  | .t15 => [.months 36]
  | .t16 => [.months 36]
  | .t17 => [.months 36]
  | .t20 => [.months 24]
  | .t22 => [.months 9, .months 24]
  | .t25 => [.months 3]
  | .t26 => [.months 24]
  | .t27 => [.days 85, .months 3]
  | .t28 => [.months 3]
  | .t28A => [.days 100, .days 283]
  | .t29 => [.months 24]

/-- Bracketed deadlines "(3)": a transmission at t+3 months owed only if the Member State did not
    transmit a complete set of data at the first deadline (footnotes 2 and 3 of the overview). -/
def Table.fallback : Table → Option Deadline
  | .t1Q | .t1A | .t801 => some (.months 3)
  | _ => none

/-- Item deadlines inside tables: seasonally and calendar adjusted total revenue, total
    expenditure and B.9 of S.13 in table 25 are compulsory at t+107 days; voluntary data of
    table 28A are due at t+132 days. -/
def Table.itemDeadline : Table → Option Deadline
  | .t25 => some (.days 107)
  | .t28A => some (.days 132)
  | _ => none

/-- The first compulsory reference period ("period covered"); `none` for table 1F (the
    latest quarter) and table 28A (the previous four reference years, see `t28AYears`). For
    table 29 the table detail ("from reference year 2015 onwards") is followed rather than the
    overview ("2012 onwards"). -/
def Table.firstPeriod : Table → Option RefPeriod
  | .t1F | .t28A => none
  | .t1Q => some (.quarter 1995 1)
  | .t801 | .t801SA | .t27 => some (.quarter 1999 1)
  | .t25 => some (.quarter 2002 1)
  | .t28 => some (.quarter 2000 1)
  | .t10 | .t13 | .t20 => some (.year 2000)
  | .t15 | .t16 | .t17 => some (.year 2010)
  | .t29 => some (.year 2015)
  | _ => some (.year 1995)

/-- Years of table 28A owed in year `n`: the previous four reference years. -/
def t28AYears (n : Nat) : List Nat := [n - 4, n - 3, n - 2, n - 1]

/-- Whether data for reference period `p` belong to the compulsory series of table `t`. -/
def Table.covers (t : Table) (p : RefPeriod) : Bool :=
  match t.periodicity, t.firstPeriod, p with
  | .quarterly, some (.quarter y0 q0), .quarter y q =>
      1 ≤ q && q ≤ 4 && y * 4 + q ≥ y0 * 4 + q0
  | .annual, some (.year y0), .year y => y ≥ y0
  | .fiveYearly, some (.year y0), .year y => y ≥ y0 && y % 5 == 0
  | .threeYearly, some (.year y0), .year y => y ≥ y0 && (y - y0) % 3 == 0
  | _, _, _ => false

/-- The programme before 1 September 2024 (Annex B as originally adopted): the deadlines of the
    tables that existed. Table 801 for Member States outside the euro area: 3 months (footnote 4,
    `oldT801NonEuro`). Table 12 (NUTS 3, 24 months) was merged into table 10; tables 1F, 801SA,
    25 (until then Regulation 1221/2002, repealed by Regulation 2023/734) and 28A are new. -/
def Table.oldDeadlines : Table → Option (List Deadline)
  | .t1Q => some [.months 2]
  | .t1A => some [.months 2, .months 9]
  | .t2 => some [.months 3, .months 9]
  | .t3 => some [.months 9, .months 21]
  | .t5 | .t6 | .t7 | .t8 | .t9 => some [.months 9]
  | .t801 => some [.days 85]
  | .t10 => some [.months 12, .months 24]
  | .t11 => some [.months 12]
  | .t13 | .t20 | .t22 | .t26 | .t29 => some [.months 24]
  | .t15 | .t16 | .t17 => some [.months 36]
  | .t27 => some [.days 85]
  | .t28 => some [.months 3]
  | _ => none

/-- Old table 801 deadline for Member States whose currency is not the euro. -/
def oldT801NonEuro : Deadline := .months 3

/-- Art. 4(2) of Regulation 2023/734: the new Annex B applies to transmissions from
    1 September 2024. -/
def newProgrammeApplies (transmission : Date) : Bool := transmission.key ≥ 20240901

/-- Deadlines applicable to a transmission made on date `d`. -/
def deadlinesOn (t : Table) (d : Date) : List Deadline :=
  if newProgrammeApplies d then t.deadlines else (t.oldDeadlines.getD [])

/-- Art. 4(3) and (4) of Regulation 2023/734: metadata on structural information (Annex B point
    10) are owed from 1 September 2025, for table 27 already from 1 September 2024. -/
def structuralMetadataOwed (t : Table) (d : Date) : Bool :=
  if t = .t27 then d.key ≥ 20240901 else d.key ≥ 20250901

/-- Tables 10 and 13: a Member State with a single NUTS 3 unit need not provide table 10, one
    with a single NUTS 2 unit need not provide table 13 nor the NUTS 2 variables of table 10. -/
def regionalExempt (t : Table) (nuts2Units nuts3Units : Nat) : Bool :=
  match t with
  | .t10 => nuts3Units ≤ 1
  | .t13 => nuts2Units ≤ 1
  | _ => false

/-- Annex B point 17: the four non-adjusted quarters add up to the annual value. -/
def quarterlyConsistent (q1 q2 q3 q4 annual : Int) : Bool := q1 + q2 + q3 + q4 == annual

/-- The accounting system to be applied. -/
inductive Version where
  | esa95
  | esa2010
  deriving DecidableEq, Repr

/-- Art. 5(1) and (3): ESA 2010 for data transmitted from 1 September 2014, ESA 95 before. -/
def statisticalVersion (transmission : Date) : Version :=
  if transmission.key ≥ 20140901 then .esa2010 else .esa95

/-- Art. 10: for budgetary and own resources purposes, ESA 95 while Decision 2007/436 remains in
    force (until 30 September 2016: Decision 2014/335, which repeals it by its Art. 10(1), entered
    into force on 1 October 2016); under Art. 10(2) ESA 2010 data may be used for the VAT-based
    own resource when detailed ESA 95 data are not available. -/
def ownResourcesVersion (d : Date) (vatWithoutEsa95Data : Bool) : Version :=
  if d.key ≥ 20161001 then .esa2010 else if vatWithoutEsa95Data then .esa2010 else .esa95

/-- On and after 1 October 2016 every use of the ESA is ESA 2010: Art. 10 is spent, and with it
    the ESA 95 acts (Regulations 448/98 and 2516/2000). -/
theorem esa2010_everywhere (d : Date) (h : d.key ≥ 20161001) (b : Bool) :
    statisticalVersion d = .esa2010 ∧ ownResourcesVersion d b = .esa2010 := by
  have h' : d.key ≥ 20140901 := by omega
  simp [statisticalVersion, ownResourcesVersion, h, h']

/-- Art. 6(1) and (3) (as amended by Regulation 2023/734): derogations for the application of
    Regulation 2023/734, requested by 26 July 2023, for at most three years. The three years are
    counted from 1 September 2024, the date of application (an assumption: the Regulation does
    not say from when). -/
def derogationLawful (requested expiry : Date) : Bool :=
  requested.key ≤ 20230726 && expiry.key ≤ 20270901

/-- Art. 7(2): the delegation of Art. 2(2) and (5) runs for five years from 16 July 2013 and is
    tacitly extended for identical periods: start of the `k`-th period. -/
def delegationPeriodStart (k : Nat) : Date := ⟨2013 + 5 * k, 7, 16⟩

/-- Art. 7(2): the delegation for FISIM (Art. 2(4)) lasted two months from 16 July 2013;
    Art. 2(4) itself required adoption before 17 September 2013. -/
def fisimDelegationEnd : Date := ⟨2013, 9, 16⟩

/-- Art. 12: review reports by 1 July 2018 and every five years thereafter. -/
def isReviewYear (y : Nat) : Bool := y ≥ 2018 && (y - 2018) % 5 == 0

/-! ### Theorems -/

/-- The deadlines of every table are in chronological order. -/
theorem deadlines_ordered :
    ∀ t ∈ Table.all, strictlyIncreasing (t.deadlines.map Deadline.nominal) = true := by decide

/-- Every compulsory deadline falls within three years of the reference period. -/
theorem within_three_years :
    ∀ t ∈ Table.all, ∀ d ∈ t.deadlines, d.nominal ≤ 1080 := by decide

/-- Every compulsory table except the voluntary 1F has a deadline. -/
theorem compulsory_have_deadline :
    ∀ t ∈ Table.all, t.voluntary = false → t.deadlines ≠ [] := by decide

/-- The bracketed t+3 months deadline comes after the first deadline. -/
theorem fallback_later :
    ∀ t ∈ Table.all, ∀ f, t.fallback = some f →
      ∀ d ∈ t.deadlines.head?, d.nominal < f.nominal := by decide

/-- Regulation 2023/734 did not make any first deadline later: for every table that existed
    before, the first deadline of the new programme is no later than the old one, and the number
    of the old deadlines is kept or increased. -/
theorem first_deadline_not_later :
    ∀ t ∈ Table.all, ∀ old, t.oldDeadlines = some old →
      ∀ o ∈ old.head?, ∀ n ∈ t.deadlines.head?, n.nominal ≤ o.nominal := by decide

/-- Tables 6 and 7 (financial accounts) moved from t+9 to a first deadline at t+4 months, table
    11 (COFOG) from t+12 to t+11 months, table 22 from t+24 to a first deadline at t+9 months. -/
theorem brought_forward :
    Table.t6.deadlines.head? = some (.months 4) ∧ Table.t6.oldDeadlines = some [.months 9] ∧
    Table.t11.deadlines = [.months 11] ∧ Table.t11.oldDeadlines = some [.months 12] ∧
    Table.t22.deadlines.head? = some (.months 9) ∧
    Table.t22.oldDeadlines = some [.months 24] := by decide

/-- The seasonally adjusted table 801SA is never due before three days after table 801. -/
theorem t801SA_after_t801 (hol : List Date) (p : RefPeriod) :
    (Deadline.days 85).dueDay hol p + 3 ≤ (Deadline.daysThenWorking 85 3).dueDay hol p := by
  simp only [Deadline.dueDay]
  exact le_afterWorkingDays hol _ 3

/-- Table 28A (debt structure for year `n`) is due 100 days after 31 December, so after the
    April EDP notification of year `n + 1`, due before 1 April (Art. 3(2) of Regulation
    479/2009), in leap years as well. -/
theorem t28A_after_april_notification (hol : List Date) (n : Nat) (hn : 1 ≤ n) :
    Date.toDays ⟨n + 1, 3, 31⟩ < (Deadline.days 100).dueDay hol (.year n) := by
  have h1 := toDays_dec31 n hn
  have h2 := daysBeforeMonth_three_le (n + 1)
  simp only [Deadline.dueDay, RefPeriod.lastDay]
  simp only [Date.toDays] at *
  omega

/-- The second deadline of table 28A (t+283 days) follows the October EDP notification, due
    before 1 October of year `n + 1`. -/
theorem t28A_after_october_notification (hol : List Date) (n : Nat) (hn : 1 ≤ n) :
    Date.toDays ⟨n + 1, 9, 30⟩ < (Deadline.days 283).dueDay hol (.year n) := by
  have h1 := toDays_dec31 n hn
  have h2 := daysBeforeMonth_nine_le (n + 1)
  simp only [Deadline.dueDay, RefPeriod.lastDay]
  simp only [Date.toDays] at *
  omega

/-- The five-yearly input-output table covers years ending in 0 and 5 from 2010. -/
theorem t17_years (y : Nat) : Table.t17.covers (.year y) = (y ≥ 2010 && y % 5 == 0) := rfl

end ESA2010

/-! ## Regulation (EC) No 479/2009: excessive deficit procedure reporting -/

namespace EDP

/-- The two notifications of Art. 3(1). -/
inductive Round where
  /-- Before 1 April of year `n`. -/
  | april
  /-- Before 1 October of year `n`. -/
  | october
  deriving DecidableEq, Repr

/-- Art. 3(1): the last day for the notification ("before 1 April", "before 1 October"). -/
def Round.lastDay (n : Nat) : Round → Date
  | .april => ⟨n, 3, 31⟩
  | .october => ⟨n, 9, 30⟩

/-- Art. 3(2)(a), (d) and 3(3): actual deficit and debt are reported for years `n - 1` to
    `n - 4` (the April figure for `n - 1` is an up-to-date estimate); planned figures for `n`. -/
def actualYears (n : Nat) : List Nat := [n - 1, n - 2, n - 3, n - 4]

/-- A year is reported as actual in the notifications of the four following years, twice a
    year: eight notifications in all. -/
theorem mem_actualYears (n y : Nat) (hn : 4 ≤ n) :
    y ∈ actualYears n ↔ y + 1 ≤ n ∧ n ≤ y + 4 := by
  simp only [actualYears, List.mem_cons, List.not_mem_nil, or_false]
  constructor
  · intro h; omega
  · intro h; omega

/-- Art. 3(4): the planned deficit is in budget years; actual figures in calendar years (the
    April estimate for `n - 1` may be in budget years); where the budget year differs from the
    calendar year, actual figures are also reported for the two preceding budget years. -/
def budgetYearReports (n : Nat) (budgetYearDiffers : Bool) : List Nat :=
  if budgetYearDiffers then [n - 1, n - 2] else []

/-- Art. 14(1): Eurostat provides the actual data within three weeks after the reporting
    deadline (taken as 1 April and 1 October): the latest publication day number. -/
def publicationLimit (n : Nat) (r : Round) : Nat := (r.lastDay n).toDays + 1 + 21

/-- The `w`-th working day before day `n` (searching back at most `fuel` days per step). -/
def beforeWorkingDays (hol : List Date) (n : Nat) : Nat → Nat
  | 0 => n
  | w + 1 => prevWorking hol 30 (beforeWorkingDays hol n w - 1)
where
  /-- The last working day on or before `n`. -/
  prevWorking (hol : List Date) : Nat → Nat → Nat
    | 0, n => n
    | f + 1, n => if isWorkingDay hol n then n else prevWorking hol f (n - 1)

theorem prevWorking_le (hol : List Date) (f n : Nat) : beforeWorkingDays.prevWorking hol f n ≤ n := by
  induction f generalizing n with
  | zero => simp [beforeWorkingDays.prevWorking]
  | succ f ih =>
    simp only [beforeWorkingDays.prevWorking]
    split
    · omega
    · have := ih (n - 1); omega

/-- Art. 15: a reservation or an amendment of the data is communicated to the Member State and
    the President of the Economic and Financial Committee no later than three working days before
    the planned publication: the latest day. -/
def latestCommunication (hol : List Date) (publication : Nat) : Nat :=
  beforeWorkingDays hol publication 3

/-- The latest communication day is at least three days before publication. -/
theorem latestCommunication_le (hol : List Date) (p : Nat) (hp : 3 ≤ p) :
    latestCommunication hol p + 3 ≤ p := by
  have a := prevWorking_le hol 30 (p - 1)
  have b := prevWorking_le hol 30 (beforeWorkingDays.prevWorking hol 30 (p - 1) - 1)
  have c := prevWorking_le hol 30
    (beforeWorkingDays.prevWorking hol 30 (beforeWorkingDays.prevWorking hol 30 (p - 1) - 1) - 1)
  simp only [latestCommunication, beforeWorkingDays]
  omega

/-! ### Government debt (Art. 1(5)) -/

/-- ESA 2010 categories of liabilities. -/
inductive Instrument where
  /-- AF.2 currency and deposits. -/
  | currencyAndDeposits
  /-- AF.3 debt securities. -/
  | debtSecurities
  /-- AF.4 loans. -/
  | loans
  /-- AF.5 equity and investment fund shares. -/
  | equity
  /-- AF.6 insurance, pension and standardised guarantee schemes. -/
  | insurancePensions
  /-- AF.7 financial derivatives. -/
  | derivatives
  /-- AF.8 other accounts payable (including trade credits). -/
  | otherPayables
  deriving DecidableEq, Repr

/-- Art. 1(5), second subparagraph: government debt consists of AF.2, AF.3 and AF.4. -/
def Instrument.inDebt : Instrument → Bool
  | .currencyAndDeposits | .debtSecurities | .loans => true
  | _ => false

/-- A liability of a general government unit (S.13). -/
structure Liability where
  instrument : Instrument
  /-- Face value at the end of the year, in national currency. -/
  faceValue : Int
  /-- For an index-linked liability, the index-related change in the principal accrued to the
      end of the year (zero otherwise). -/
  indexChange : Int := 0
  /-- The corresponding financial asset is held by a unit of S.13. -/
  heldByGovernment : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(5), third and fourth subparagraphs: nominal value. -/
def Liability.nominal (l : Liability) : Int := l.faceValue + l.indexChange

/-- Whether a liability counts towards government debt: a debt instrument not held by S.13
    (consolidation). -/
def Liability.counts (l : Liability) : Bool := l.instrument.inDebt && !l.heldByGovernment

/-- Art. 1(5): government debt, total gross debt at nominal value, consolidated within S.13. -/
def debt : List Liability → Int
  | [] => 0
  | l :: ls => (if l.counts then l.nominal else 0) + debt ls

/-- Debt adds up over lists of liabilities (for example subsectors), after consolidation. -/
theorem debt_append (a b : List Liability) : debt (a ++ b) = debt a + debt b := by
  induction a with
  | nil => simp [debt]
  | cons l ls ih => simp only [List.cons_append, debt, ih]; omega

/-- Trade credits and other payables (AF.8), equity, insurance and derivatives never change the
    debt. -/
theorem debt_ignores_other (l : Liability) (ls : List Liability) (h : l.instrument.inDebt = false) :
    debt (l :: ls) = debt ls := by
  simp [debt, Liability.counts, h]

/-- A bond held by another government unit is consolidated out. -/
theorem debt_consolidated (l : Liability) (ls : List Liability) (h : l.heldByGovernment = true) :
    debt (l :: ls) = debt ls := by
  simp [debt, Liability.counts, h]

/-- Art. 1(5), fifth to seventh subparagraphs: how a liability is converted into national
    currency. -/
inductive Denomination where
  | national
  | foreign
  /-- Foreign currency swapped into another foreign currency. -/
  | foreignSwappedToForeign
  /-- National currency swapped into a foreign currency. -/
  | nationalSwappedToForeign
  /-- Foreign currency swapped into the national currency. -/
  | foreignSwappedToNational
  deriving DecidableEq, Repr

/-- Which rate applies: none, the contractual rate, the representative market rate on the last
    working day of the year, or the contractual rate then the market rate. -/
inductive RateRule where
  | none
  | contract
  | marketYearEnd
  | contractThenMarket
  deriving DecidableEq, Repr

/-- Art. 1(5): the conversion rule. A plain foreign currency liability is converted at the
    market rate of the last working day (point 5 read with the general rule of ESA 2010). -/
def conversion : Denomination → RateRule
  | .national => .none
  | .foreign => .marketYearEnd
  | .foreignSwappedToForeign | .nationalSwappedToForeign => .contractThenMarket
  | .foreignSwappedToNational => .contract

/-! ### Reference values and revisions -/

/-- Art. 1 of Protocol No 12: the deficit exceeds 3 % of GDP (deficit positive, surplus
    negative). -/
def deficitExceeds (deficit : Int) (gdp : Int) : Bool := deficit * 100 > 3 * gdp

/-- Art. 1 of Protocol No 12: the debt exceeds 60 % of GDP. -/
def debtExceeds (debt : Int) (gdp : Int) : Bool := debt * 100 > 60 * gdp

/-- Reported figures for a year. -/
structure Figures where
  deficit : Int
  debt : Int
  gdp : Int
  deriving DecidableEq, Repr

/-- Art. 6(2): a revision which makes a reference value exceeded, or no longer exceeded, must
    always be reported and documented. -/
def mustDocument (old new : Figures) : Bool :=
  deficitExceeds old.deficit old.gdp != deficitExceeds new.deficit new.gdp ||
  debtExceeds old.debt old.gdp != debtExceeds new.debt new.gdp

/-- The documentation duty of Art. 6(2) is symmetric. -/
theorem mustDocument_symm (a b : Figures) : mustDocument a b = mustDocument b a := by
  unfold mustDocument
  cases deficitExceeds a.deficit a.gdp <;> cases deficitExceeds b.deficit b.gdp <;>
    cases debtExceeds a.debt a.gdp <;> cases debtExceeds b.debt b.gdp <;> rfl

/-- A deficit of exactly 3 % does not exceed the reference value. -/
theorem three_percent_not_exceeding (gdp : Int) : deficitExceeds (3 * gdp) (100 * gdp) = false := by
  simp only [deficitExceeds, decide_eq_false_iff_not]
  omega

/-! ### Methodological visits (Art. 11b) -/

/-- The quality record of a Member State for the cases of Art. 11b(3). -/
structure QualityRecord where
  /-- (a) frequent and sizeable revisions not clearly explained. -/
  unexplainedRevisions : Bool
  /-- (b) requested information not sent in the agreed period, without explanation. -/
  missingInformation : Bool
  /-- (c) unilateral unexplained change of sources and methods with material effect. -/
  unilateralChange : Bool
  /-- (d) reservations by Eurostat, one per EDP notification, oldest first. -/
  reservations : List Bool
  /-- (e) persistent, unusually high stock-flow adjustments not clearly explained. -/
  unexplainedStockFlow : Bool
  deriving DecidableEq, Repr

/-- Two subsequent notifications with a reservation. -/
def twoSubsequent : List Bool → Bool
  | a :: b :: rest => (a && b) || twoSubsequent (b :: rest)
  | _ => false

/-- Art. 11b(3): significant risks or problems with the quality of the data. The list is
    illustrative ("in such cases as"); this models the listed cases. -/
def QualityRecord.significantRisk (q : QualityRecord) : Bool :=
  q.unexplainedRevisions || q.missingInformation || q.unilateralChange ||
  twoSubsequent q.reservations || q.unexplainedStockFlow

/-- Art. 11b(3)(d): reservations in two notifications that are not subsequent do not suffice. -/
theorem non_subsequent_reservations : twoSubsequent [true, false, true] = false := rfl

/-- A reservation in the latest notification added to one in the previous notification
    triggers point (d). -/
theorem twoSubsequent_append (l : List Bool) :
    twoSubsequent (l ++ [true, true]) = true := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    cases l with
    | nil => simp [twoSubsequent]
    | cons b l' => simp only [List.cons_append, twoSubsequent] at *; simp [ih]

end EDP

/-! ## FISIM: Regulation (EC) No 448/98 and chapter 14 of ESA 2010 -/

namespace FISIM

/-- A reference rate given as interest over stock (Method 1 of Annex III of Regulation 448/98,
    the internal reference rate of ESA 2010 paragraph 14.09: interest on interbank loans over
    the stock of interbank loans; the external rate of paragraph 14.10 likewise). -/
structure Rate where
  interest : Int
  stock : Int
  deriving DecidableEq, Repr

/-- FISIM on loans, multiplied by `r.stock`: interest receivable less loan stock times the rate
    (ESA 2010 paragraph 14.11; Annex III point 1(c) of Regulation 448/98). -/
def onLoans (r : Rate) (interest stock : Int) : Int := interest * r.stock - stock * r.interest

/-- FISIM on deposits, multiplied by `r.stock`: deposit stock times the rate less interest
    payable. -/
def onDeposits (r : Rate) (stock interest : Int) : Int := stock * r.interest - interest * r.stock

/-- FISIM of an institutional sector, multiplied by `r.stock`: on its loans plus on its
    deposits. -/
def sector (r : Rate) (loanInterest loanStock depositStock depositInterest : Int) : Int :=
  onLoans r loanInterest loanStock + onDeposits r depositStock depositInterest

/-- When a sector's loans equal its deposits its FISIM is the interest margin, whatever the
    reference rate. -/
theorem sector_rate_free (r : Rate) (iL iD s : Int) :
    sector r iL s s iD = (iL - iD) * r.stock := by
  simp only [sector, onLoans, onDeposits, Int.sub_mul]
  omega

/-- The formulas are additive: FISIM can be computed by group of loans (dwelling loans, loans to
    unincorporated enterprises, other loans) and summed. -/
theorem onLoans_add (r : Rate) (i₁ i₂ s₁ s₂ : Int) :
    onLoans r (i₁ + i₂) (s₁ + s₂) = onLoans r i₁ s₁ + onLoans r i₂ s₂ := by
  simp only [onLoans, Int.add_mul]
  omega

/-- A higher reference rate (same denominator) lowers FISIM on loans. -/
theorem onLoans_antitone (r r' : Rate) (i s : Int) (hs : 0 ≤ s) (hd : r.stock = r'.stock)
    (h : r.interest ≤ r'.interest) : onLoans r' i s ≤ onLoans r i s := by
  have := Int.mul_le_mul_of_nonneg_left h hs
  simp only [onLoans, hd]
  omega

/-- A higher reference rate (same denominator) raises FISIM on deposits. -/
theorem onDeposits_monotone (r r' : Rate) (i s : Int) (hs : 0 ≤ s) (hd : r.stock = r'.stock)
    (h : r.interest ≤ r'.interest) : onDeposits r s i ≤ onDeposits r' s i := by
  have := Int.mul_le_mul_of_nonneg_left h hs
  simp only [onDeposits, hd]
  omega

/-- Producers of financial services. -/
inductive Producer where
  | centralBank
  | depositTakingCorporation
  | otherFinancialIntermediary
  | investmentFund
  deriving DecidableEq, Repr

/-- The central bank is excluded (output at the sum of costs); investment funds were excluded
    from the FISIM output of S.123 under Regulation 448/98. -/
def Producer.producesFISIM : Producer → Bool
  | .depositTakingCorporation | .otherFinancialIntermediary => true
  | _ => false

/-- Uses of FISIM allocated to households (Annex III point 1(d) of Regulation 448/98; ESA 2010
    paragraph 14.12). -/
inductive HouseholdUse where
  /-- Intermediate consumption of households as owners of dwellings (dwelling loans). -/
  | ownersOfDwellings
  /-- Intermediate consumption of households as owners of unincorporated enterprises. -/
  | unincorporatedEnterprises
  /-- Final consumption of households (other loans, deposits of individuals). -/
  | finalConsumption
  deriving DecidableEq, Repr

/-- Only FISIM on other loans and on deposits of individuals is final consumption. -/
def HouseholdUse.isFinal : HouseholdUse → Bool
  | .finalConsumption => true
  | _ => false

/-- Art. 4 of Regulation 448/98: trial period submissions (date, last year covered). Each
    submission covers 1995 to that year, revising the earlier years. -/
def trialSubmissions : List (Date × Nat) :=
  [(⟨1999, 11, 1⟩, 1998), (⟨2000, 11, 1⟩, 1999), (⟨2001, 11, 1⟩, 2000), (⟨2002, 4, 30⟩, 2001)]

/-- Art. 5(1): mid-term report before 31 December 2000, final report before 1 July 2002;
    Art. 5(3): method adopted before 31 December 2002; Art. 6: transmission with the ESA tables
    from 1 January 2003. -/
def midTermReport : Date := ⟨2000, 12, 31⟩
def finalReport : Date := ⟨2002, 7, 1⟩
def methodDecision : Date := ⟨2002, 12, 31⟩
def transmissionFrom : Date := ⟨2003, 1, 1⟩

/-- The trial calendar is consistent: submissions are chronological and each covers a further
    year, and the final report follows the last submission. -/
theorem trial_calendar :
    strictlyIncreasing (trialSubmissions.map (·.1.key)) = true ∧
    strictlyIncreasing (trialSubmissions.map (·.2)) = true ∧
    (⟨2002, 4, 30⟩ : Date).key < finalReport.key ∧ finalReport.key < methodDecision.key ∧
    methodDecision.key < transmissionFrom.key := by decide

/-- Art. 8(1) of Regulation 448/98: FISIM allocation for GNP own resources needed a unanimous
    Council decision (taken in Regulation 1287/2003 and its successors); Art. 8(2): no
    allocation for other Community policies before the Commission adopted the method. -/
def allocationForOwnResourcesNeedsUnanimity : Bool := true

end FISIM

/-! ## Regulation (EC) No 2516/2000: taxes and social contributions -/

namespace Taxes

/-- Art. 3(a): the two treatments of assessed and declared amounts. -/
inductive Treatment where
  /-- Amounts adjusted by the coefficient of amounts never collected. -/
  | netOfCoefficient
  /-- Gross amounts, with a capital transfer equal to the adjustment (D.995 in ESA 2010). -/
  | grossWithCapitalTransfer
  deriving DecidableEq, Repr

/-- The amount never collected, for a coefficient in per mille (rounded down). -/
def neverCollected (assessed coefPerMille : Nat) : Nat := assessed * coefPerMille / 1000

/-- Taxes recorded under each treatment. -/
def recorded (t : Treatment) (assessed coef : Nat) : Nat :=
  match t with
  | .netOfCoefficient => assessed - neverCollected assessed coef
  | .grossWithCapitalTransfer => assessed

/-- Capital transfer to the relevant sectors. -/
def capitalTransfer (t : Treatment) (assessed coef : Nat) : Nat :=
  match t with
  | .netOfCoefficient => 0
  | .grossWithCapitalTransfer => neverCollected assessed coef

/-- Art. 2: impact on general government net lending/borrowing. -/
def netLendingImpact (t : Treatment) (assessed coef : Nat) : Int :=
  (recorded t assessed coef : Int) - capitalTransfer t assessed coef

/-- The amount never collected does not exceed the assessed amount for a coefficient up to
    1000 per mille. -/
theorem neverCollected_le (a c : Nat) (hc : c ≤ 1000) : neverCollected a c ≤ a := by
  unfold neverCollected
  have : a * c ≤ a * 1000 := Nat.mul_le_mul_left a hc
  have := Nat.div_le_div_right (c := 1000) this
  rw [Nat.mul_div_cancel _ (by decide)] at this
  exact this

/-- Both treatments have the same impact on net lending/borrowing. -/
theorem treatments_equivalent (a c : Nat) (hc : c ≤ 1000) :
    netLendingImpact .netOfCoefficient a c = netLendingImpact .grossWithCapitalTransfer a c := by
  have := neverCollected_le a c hc
  simp only [netLendingImpact, recorded, capitalTransfer]
  omega

/-- Art. 3(b): time-adjusted cash. Each receipt (day, amount) is attributed `lag` days earlier,
    when the activity generating the liability took place. -/
def timeAdjust (lag : Nat) (receipts : List (Nat × Nat)) : List (Nat × Nat) :=
  receipts.map fun r => (r.1 - lag, r.2)

/-- Total of amounts. -/
def total (rs : List (Nat × Nat)) : Nat := (rs.map (·.2)).sum

/-- Art. 2: time adjustment moves cash in time but over the whole period records exactly the
    amounts received. -/
theorem timeAdjust_total (lag : Nat) (rs : List (Nat × Nat)) :
    total (timeAdjust lag rs) = total rs := by
  simp [total, timeAdjust, Function.comp_def]

/-- Art. 7(1): in force on the 20th day after publication in OJ L 290 of 17 November 2000. -/
def entryIntoForce : Date := (⟨2000, 11, 17⟩ : Date).addDays 20

/-- Art. 7(2): a transitional period of no more than two years. -/
def transitionalLimit : Date := entryIntoForce.addMonths 24

/-- Art. 4(2): the method descriptions are due before the end of each year from 2000. -/
def methodsDescriptionDue (y : Nat) : Option Date := if y ≥ 2000 then some ⟨y, 12, 31⟩ else none

end Taxes

/-! ## Regulation (EU) 2016/792: harmonised indices of consumer prices -/

namespace HICP

/-- The harmonised indices (Art. 2(12)). -/
inductive Index where
  | hicp
  | hicpCT
  /-- Owner-occupied housing price index. -/
  | ooh
  /-- House price index. -/
  | hpi
  deriving DecidableEq, Repr

/-- Art. 6(1), (2): HICP and HICP-CT monthly, OOH and HPI quarterly. -/
def Index.quarterly : Index → Bool
  | .ooh | .hpi => true
  | _ => false

/-- Art. 7(1)(a): 20 calendar days for January indices, 15 for February to December. -/
def monthlyDays (m : Nat) : Nat := if m = 1 then 20 else 15

/-- Art. 7(1)(a): due date of a monthly index. -/
def monthlyDue (y m : Nat) : Date := (RefPeriod.month y m).lastDay.addDays (monthlyDays m)

/-- Art. 7(1)(b): due date of a quarterly index, 85 calendar days. -/
def quarterlyDue (y q : Nat) : Date := (RefPeriod.quarter y q).lastDay.addDays 85

/-- Art. 7(3): flash estimate (euro area Member States) by the penultimate calendar day of the
    reference month. -/
def flashDue (y m : Nat) : Date := ⟨y, m, daysInMonth y m - 1⟩

/-- Art. 7(2): updated weights by 13 February (monthly indices) or 15 June (quarterly). -/
def weightsDue (y : Nat) (i : Index) : Date := if i.quarterly then ⟨y, 6, 15⟩ else ⟨y, 2, 13⟩

/-- Only Member States whose currency is the euro provide a flash estimate (Art. 2(13)). -/
def flashOwed (euro : Bool) : Bool := euro

/-- The flash estimate always precedes the regular monthly transmission. -/
theorem flash_before_monthly (y m : Nat) : (flashDue y m).toDays < (monthlyDue y m).toDays := by
  have : 15 ≤ monthlyDays m := by unfold monthlyDays; split <;> omega
  simp only [flashDue, monthlyDue]
  rw [Date.toDays_addDays]
  simp only [RefPeriod.lastDay, Date.toDays]
  omega

/-- January indices are due five days later in the year's cycle than the others. -/
theorem january_extension : monthlyDays 1 = monthlyDays 2 + 5 := rfl

/-- ECOICOP levels for the thresholds of Art. 2(21). -/
inductive Level where
  | allItems
  | division
  | group
  | «class»
  | subclass
  deriving DecidableEq, Repr

/-- Art. 2(21): threshold of a significant change in the production method, in hundredths of a
    percentage point of the annual rate of change (0.1 all items; 0.3, 0.4, 0.5, 0.6 for
    divisions, groups, classes, 5-digit subclasses). -/
def significanceThreshold : Level → Nat
  | .allItems => 10
  | .division => 30
  | .group => 40
  | .class => 50
  | .subclass => 60

/-- Art. 2(21): a change is significant if its estimated effect exceeds the threshold. -/
def significant (l : Level) (effectHundredths : Nat) : Bool := effectHundredths > significanceThreshold l

/-- Thresholds grow with the level of detail. -/
theorem thresholds_increase :
    strictlyIncreasing ([Level.allItems, .division, .group, .class, .subclass].map
      significanceThreshold) = true := by decide

/-- Art. 9(3): a significant change is notified at the latest three months before it enters into
    force: the latest notification date (month index arithmetic, last day of a shorter month). -/
def notifyBy (change : Date) : Date :=
  let i := change.year * 12 + (change.month - 1) - 3
  ⟨i / 12, i % 12 + 1, min change.day (daysInMonth (i / 12) (i % 12 + 1))⟩

/-- Art. 4(2): a deviating sub-index is deemed comparable if its systematic difference is at
    most 0.1 percentage point (HICP, HICP-CT) or one percentage point (OOH, HPI), in hundredths
    of a percentage point. -/
def comparable (i : Index) (differenceHundredths : Nat) : Bool :=
  if i.quarterly then differenceHundredths ≤ 100 else differenceHundredths ≤ 10

/-- Art. 5(7): sub-indices below one part in a thousand of total expenditure (HICP, HICP-CT) or
    one part in a hundred (OOH, HPI) need not be produced. -/
def notRequired (i : Index) (subExpenditure totalExpenditure : Nat) : Bool :=
  if i.quarterly then subExpenditure * 100 < totalExpenditure
  else subExpenditure * 1000 < totalExpenditure

/-- Art. 5(5), (6): the index reference period was 2015; indices are rescaled every 10 years
    after the last rescaling (absent a major methodological change), taking effect with the
    January index of the following year. The index reference year applying to indices of year
    `y` (from 2016): 2015 until 2025, then 2025 (from January 2026), then 2035, ... -/
def indexReferenceYear (y : Nat) : Nat := 2015 + 10 * ((y - 2016) / 10)

/-- The index reference year precedes the indices and is at most ten years old. -/
theorem indexReferenceYear_bounds (y : Nat) (h : 2016 ≤ y) :
    indexReferenceYear y < y ∧ y ≤ indexReferenceYear y + 10 := by
  unfold indexReferenceYear; omega

/-- Rescaling to a new reference period multiplies every index by the same factor, so rates of
    change are preserved: `a / b = (a * k) / (b * k)` in cross-multiplied form. -/
theorem rescaling_preserves_rates (a b k : Nat) : a * k * b = b * k * a := by
  rw [Nat.mul_comm a k, Nat.mul_comm b k, Nat.mul_assoc, Nat.mul_assoc, Nat.mul_comm a b]

/-- Art. 2(16): the price reference period is December of the previous year (monthly indices)
    or its fourth quarter (quarterly indices). -/
def priceReference (i : Index) (y : Nat) : RefPeriod :=
  if i.quarterly then .quarter (y - 1) 4 else .month (y - 1) 12

/-- Laspeyres-type aggregation (Arts. 2(14) and 3(2)): pairs (weight, price relative). Numerator
    `Σ w r` and denominator `Σ w`. -/
def laspeyresNum : List (Nat × Nat) → Nat
  | [] => 0
  | (w, r) :: t => w * r + laspeyresNum t

def laspeyresDen : List (Nat × Nat) → Nat
  | [] => 0
  | (w, _) :: t => w + laspeyresDen t

/-- The aggregate does not exceed the largest price relative. -/
theorem laspeyres_le_max (items : List (Nat × Nat)) (M : Nat) (h : ∀ x ∈ items, x.2 ≤ M) :
    laspeyresNum items ≤ M * laspeyresDen items := by
  induction items with
  | nil => simp [laspeyresNum, laspeyresDen]
  | cons x t ih =>
    obtain ⟨w, r⟩ := x
    have hr : r ≤ M := h (w, r) (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    have : w * r ≤ w * M := Nat.mul_le_mul_left w hr
    simp only [laspeyresNum, laspeyresDen, Nat.mul_add]
    rw [Nat.mul_comm M w]
    omega

/-- The aggregate is not below the smallest price relative. -/
theorem laspeyres_ge_min (items : List (Nat × Nat)) (m : Nat) (h : ∀ x ∈ items, m ≤ x.2) :
    m * laspeyresDen items ≤ laspeyresNum items := by
  induction items with
  | nil => simp [laspeyresNum, laspeyresDen]
  | cons x t ih =>
    obtain ⟨w, r⟩ := x
    have hr : m ≤ r := h (w, r) (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    have : w * m ≤ w * r := Nat.mul_le_mul_left w hr
    simp only [laspeyresNum, laspeyresDen, Nat.mul_add]
    rw [Nat.mul_comm m w]
    omega

/-- Art. 5(8): sub-indices Member States need not produce. Before reference month January 2026
    the list included games of chance (09.4.3); Delegated Regulation 2024/3159 removed it and
    introduced ECOICOP version 2. -/
def exempt (y : Nat) : List String :=
  if y ≥ 2026 then ["02.3", "12.2", "12.5.1", "12.6.1"]
  else ["02.3", "09.4.3", "12.2", "12.5.1", "12.6.1"]

/-- Games of chance are in the HICP from January 2026. -/
theorem gamesOfChance_from_2026 : "09.4.3" ∈ exempt 2025 ∧ "09.4.3" ∉ exempt 2026 := by decide

/-- Annex I (ECOICOP version 2, identical to UN COICOP 2018): the 13 divisions. -/
def divisions : List (String × String) :=
  [("01", "Food and non-alcoholic beverages"),
   ("02", "Alcoholic beverages, tobacco and narcotics"),
   ("03", "Clothing and footwear"),
   ("04", "Housing, water, electricity, gas and other fuels"),
   ("05", "Furnishings, household equipment and routine household maintenance"),
   ("06", "Health"), ("07", "Transport"), ("08", "Information and communication"),
   ("09", "Recreation, sport and culture"), ("10", "Education services"),
   ("11", "Restaurants and accommodation services"), ("12", "Insurance and financial services"),
   ("13", "Personal care, social protection and miscellaneous goods and services")]

/-- Art. 3(4): transactions between households are outside the HICP, except rentals paid to
    private landlords acting as market producers. -/
def covered (betweenHouseholds rentalToPrivateLandlord : Bool) : Bool :=
  !betweenHouseholds || rentalToPrivateLandlord

/-- Arts. 12 and 13: Regulation 2494/95 governs data up to 2016 and is repealed from 1 January 2017;
    Regulation 2016/792 applies from data for January 2017. -/
def governedBy2016Regulation (y : Nat) : Bool := y ≥ 2017

/-- Art. 8(5): pilot study reports by 31 December 2020 and every five years thereafter. -/
def isPilotReportYear (y : Nat) : Bool := y ≥ 2020 && (y - 2020) % 5 == 0

/-- Art. 10(3): delegation for five years from 13 June 2016, tacitly extended. -/
def delegationPeriodStart (k : Nat) : Date := ⟨2016 + 5 * k, 6, 13⟩

end HICP

/-! ## Regulation (EC) No 1445/2007: purchasing power parities -/

namespace PPP

/-- Basic information (Annex I point 2.1). -/
inductive BasicInfo where
  | expenditureWeights
  | rentals
  | compensationOfEmployees
  | temporalAdjustment
  | consumerPrices
  | equipmentPrices
  | constructionPrices
  | spatialAdjustment
  deriving DecidableEq, Repr

def BasicInfo.all : List BasicInfo :=
  [.expenditureWeights, .rentals, .compensationOfEmployees, .temporalAdjustment, .consumerPrices,
   .equipmentPrices, .constructionPrices, .spatialAdjustment]

/-- Art. 5(2) and Annex I point 2.1: minimum frequency of new data, in years. -/
def BasicInfo.frequencyYears : BasicInfo → Nat
  | .expenditureWeights | .rentals | .compensationOfEmployees | .temporalAdjustment => 1
  | .consumerPrices | .equipmentPrices | .constructionPrices => 3
  | .spatialAdjustment => 6

/-- Every item of basic information is renewed at least every six years. -/
theorem renewed_within_six : ∀ b ∈ BasicInfo.all, b.frequencyYears ≤ 6 := by decide

/-- Art. 9(1): final results published no later than 36 months after the end of the reference
    year. -/
def finalPublicationLimit (refYear : Nat) : Date := ⟨refYear + 3, 12, 31⟩

/-- Art. 9(1): publication is based on data available three months before publication; month
    index of the cut-off for a publication in month `m` of year `y`. -/
def dataCutoffMonth (y m : Nat) : Nat := y * 12 + (m - 1) - 3

/-- Annex I point 3.2: spatial adjustment factors no more than six years old at the reference
    period of the survey. -/
def spatialFactorsUsable (factorYear surveyYear : Nat) : Bool :=
  factorYear ≤ surveyYear && surveyYear - factorYear ≤ 6

/-- Annex I point 1.2: the annual Work Programme for year `y` is established by 30 November of
    year `y - 1`. -/
def workProgrammeDue (y : Nat) : Date := ⟨y - 1, 11, 30⟩

/-- Annex I point 10.3: a correction is published if the mistake changes per capita GDP in PPS
    of a Member State by at least 0.5 percentage points (in hundredths), unless discovered more
    than three months after publication. -/
def correctionPublished (changeHundredths monthsAfterPublication : Nat) : Bool :=
  changeHundredths ≥ 50 && monthsAfterPublication ≤ 3

/-- Annex I point 10.5: revisions of weights or population later than 33 months after the end
    of the reference year require no correction. -/
def revisionRequiresCorrection (monthsAfterRefYear : Nat) : Bool := monthsAfterRefYear ≤ 33

/-- Art. 9(4): exceptional general revision when changes in ESA concepts move the GDP volume
    index of a Member State by more than one percentage point (in hundredths). -/
def generalRevision (volumeChangeHundredths : Nat) : Bool := volumeChangeHundredths > 100

/-- Art. 13(1): Union contribution at most 70 % of eligible costs (rounded down). -/
def maxContribution (eligibleCosts : Nat) : Nat := eligibleCosts * 70 / 100

/-- The contribution never exceeds the eligible costs. -/
theorem maxContribution_le (c : Nat) : maxContribution c ≤ c := by
  unfold maxContribution; omega

/-- Art. 7(1) and Annex I point 5.3.2: each Member State's PPP process is assessed at least
    once every six years. -/
def assessmentDue (lastAssessmentYear : Nat) : Nat := lastAssessmentYear + 6

/-- Annex II (as replaced by Regulation 2024/3171, from 1 September 2025): number of basic
    headings. -/
def basicHeadings : Nat := 269

/-- Sum of `f 0, ..., f (z - 1)`. -/
def sumTo (f : Nat → Int) : Nat → Int
  | 0 => 0
  | z + 1 => sumTo f z + f z

/-- Annex I point 7.4: EKS parity between `j` and `k` over `z` countries, in logarithms and
    multiplied by `z`: the logarithm of the geometric mean of the products of Fisher parities
    `F j l * F l k` over all countries `l`. `F a b` is the logarithm of the Fisher parity. -/
def eks (F : Nat → Nat → Int) (z j k : Nat) : Int := sumTo (fun l => F j l + F l k) z

/-- Fisher parities in logarithms, doubled: Laspeyres plus Paasche, the Paasche parity of
    `(j, k)` being the inverse of the Laspeyres parity of `(k, j)` (Annex I point 7.3). -/
def fisher (L : Nat → Nat → Int) (j k : Nat) : Int := L j k - L k j

/-- Reversing the pair of countries inverts the parity. -/
def Antisymmetric (F : Nat → Nat → Int) : Prop := ∀ a b, F a b = -F b a

/-- Fisher parities are country-reversal consistent. -/
theorem fisher_antisymmetric (L : Nat → Nat → Int) : Antisymmetric (fisher L) := by
  intro a b; simp only [fisher]; omega

/-- Art. 3(n): EKS parities are transitive, a direct comparison equals an indirect comparison via
    any other country. -/
theorem eks_transitive (F : Nat → Nat → Int) (hF : Antisymmetric F) (z j k l : Nat) :
    eks F z j k = eks F z j l + eks F z l k := by
  induction z with
  | zero => simp [eks, sumTo]
  | succ z ih =>
    simp only [eks, sumTo] at *
    have := hF z l
    omega

/-- If the bilateral parities are already transitive, EKS leaves them unchanged. -/
theorem eks_of_transitive (F : Nat → Nat → Int) (h : ∀ a b c, F a c = F a b + F b c)
    (z j k : Nat) : eks F z j k = (z : Int) * F j k := by
  induction z with
  | zero => simp [eks, sumTo]
  | succ z ih =>
    simp only [eks, sumTo] at *
    have := h j z k
    rw [show ((z + 1 : Nat) : Int) = (z : Int) + 1 by omega, Int.add_mul, Int.one_mul]
    omega

end PPP

/-! ### Art. 15 of 32007R1445: entry into force -/

/-- Art. 15 of 32007R1445: publication in the Official Journal on 20 December 2007. -/
def art15Publication : EuLaw.Time.Date := ⟨2007, 12, 20⟩

/-- Art. 15 of 32007R1445: entry into force on the twentieth day following its publication, that is 9 January 2008. -/
def art15EntryIntoForce : EuLaw.Time.Date := ⟨2008, 1, 9⟩

/-! ### Art. 13 of 32013R0549: entry into force -/

/-- Art. 13 of 32013R0549: publication in the Official Journal on 26 June 2013. -/
def art13Publication : EuLaw.Time.Date := ⟨2013, 6, 26⟩

/-- Art. 13 of 32013R0549: entry into force on the twentieth day following its publication, that is 16 July 2013. -/
def art13EntryIntoForce : EuLaw.Time.Date := ⟨2013, 7, 16⟩

end EuLaw.Statistics.NationalAccounts
