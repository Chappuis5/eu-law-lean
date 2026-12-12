import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Old energy acts: summer time (Dir. 2000/84), crude oil registration (Reg. 2964/95), Euratom
# investment notification (Reg. 2587/1999), Euratom Arbitration Committee (Reg. 7/63) and the
# 1983 and 1984 energy strategy measures (Regs. 625/83 and 1890/84)

Sources (texts retrieved from CELLAR on 10 December 2026):

* Directive 2000/84/EC of the European Parliament and of the Council of 19 January 2001 on
  summer-time arrangements, OJ L 31, 2.2.2001, p. 21, <http://publications.europa.eu/resource/celex/32000L0084>;
  Commission communications under its Art. 4, the latest being C/2026/1660 of 18 March 2026
  (schedule for 2027 to 2031) and 52021XC0427(01) (2022 to 2026).
* Council Regulation (EC) No 2964/95 of 20 December 1995 introducing registration for crude oil
  imports and deliveries in the Community, OJ L 310, 22.12.1995, p. 5,
  <http://publications.europa.eu/resource/celex/31995R2964>.
* Council Regulation (Euratom) No 2587/1999 of 2 December 1999 defining the investment projects
  to be communicated to the Commission in accordance with Article 41 of the Euratom Treaty,
  OJ L 315, 9.12.1999, p. 1, <http://publications.europa.eu/resource/celex/31999R2587>.
* Regulation No 7/63/Euratom of the Council of 3 December 1963 on rules of procedure of the
  Arbitration Committee provided for in Article 18 of the Euratom Treaty, OJ 180, 10.12.1963,
  p. 2849, <http://publications.europa.eu/resource/celex/31963R0007>.
* Council Regulation (EEC) No 625/83 of 15 March 1983 establishing specific measures of
  Community interest relating to energy strategy, OJ L 73, 19.3.1983, p. 8,
  <http://publications.europa.eu/resource/celex/31983R0625>.
* Council Regulation (EEC) No 1890/84 of 26 June 1984 introducing special measures of Community
  interest relating to energy strategy, OJ L 177, 4.7.1984, p. 7,
  <http://publications.europa.eu/resource/celex/31984R1890>.

## Legal status on 10 December 2026

CELLAR flags all six acts in force (end of validity 9999-12-31), with no amending or repealing
act and no consolidated version.

* **Dir. 2000/84** is in force and applied: clocks change on the last Sunday of March and of
  October at 01:00 UTC. The Commission proposal to discontinue seasonal changes of time,
  COM(2018) 639 (procedure 2018/0332(COD)), is pending: the European Parliament adopted its
  first-reading position on 26 March 2019, the Council never reached a general approach, a 2025
  Polish Presidency idea of a two-year trial of permanent summer time failed, and the Commission
  launched an impact study in February 2026, expected by the end of 2026 (Council document
  10045/26 of 3 June 2026). The proposal is described only, not modelled. Art. 5 (report by
  31 December 2007) and Art. 7 (transposition by 31 December 2001) are spent.
* **Reg. 2964/95** is in force; the Commission still publishes crude oil import costs based on
  it.
* **Reg. 2587/1999** is in force (it repealed Regulation No 4 of 1958, Art. 4). A 2003
  Commission proposal to amend it, COM(2003) 370, was never adopted.
* **Reg. 7/63** is formally in force and never amended. Its references to Arts. 73 and 15(5) of
  the 1959 Rules of Procedure of the Court are obsolete (those Rules were replaced in 1991 and
  2012). Whether the Committee was ever constituted could not be verified; no award of it is
  known.
* **Regs. 625/83 and 1890/84** are spent though not repealed: each established a one-off
  measure "in 1983" (resp. "in 1984") for Germany and the United Kingdom, funded from the
  budget of that year, implemented by Commission decisions of 1983 to 1985 (CELLAR lists
  83/122, 83/123, 84/6, 84/7, 84/431 under 625/83 and 84/510, 84/511, 85/534, 85/535 under
  1890/84). They were the energy-related part of the UK budget compensation of the early 1980s
  (625/83 Art. 1 refers to Reg. 2744/80 as amended by 624/83).

## Arithmetic and assumptions

* Instants are minutes since 00:00 UTC of 1 January of year 1 (`Date.toDays * 1440 + minute`).
  Greenwich Mean Time in Arts. 2 and 3 of Dir. 2000/84 is read as UTC, as the Commission
  communications do.
* A Member State's standard time is given as a whole number of minutes ahead of UTC (0 for
  Ireland and Portugal, 60 for CET, 120 for EET); the Directive does not fix standard time.
* Amounts are natural numbers (million ECU or EUR, barrels, cents); rates are whole
  percentages; shares are rounded down.
* Periods set by these Council acts follow Reg. 1182/71 (`EuLaw.Time.Reg1182_71`).
-/

namespace EuLaw.Energy

open EuLaw.Time

/-- The same day `n` months earlier (the last day of a shorter month), for time limits that run
    backwards ("not later than three months before"). -/
def monthsBefore (d : Date) (n : Nat) : Date :=
  let idx := d.year * 12 + (d.month - 1) - n
  ⟨idx / 12, idx % 12 + 1, min d.day (daysInMonth (idx / 12) (idx % 12 + 1))⟩

/-! ## Directive 2000/84/EC on summer-time arrangements -/

namespace SummerTime

/-- The last day of month `m` of year `y`. -/
def lastDayOfMonth (y m : Nat) : Date := ⟨y, m, daysInMonth y m⟩

/-- Number of days to go back from the last day of the month to reach a Sunday (day numbers
    `n` with `n % 7 = 6` are Sundays). -/
def backToSunday (y m : Nat) : Nat := ((lastDayOfMonth y m).toDays + 1) % 7

/-- The last Sunday of month `m` of year `y`. -/
def lastSunday (y m : Nat) : Date := ⟨y, m, daysInMonth y m - backToSunday y m⟩

/-- Art. 2: start date of the summer-time period, the last Sunday in March. -/
def startDate (y : Nat) : Date := lastSunday y 3

/-- Art. 3: end date of the summer-time period, the last Sunday in October. -/
def endDate (y : Nat) : Date := lastSunday y 10

/-- Minutes since the epoch of a date and a time of day (minutes after 00:00 UTC). -/
def instant (d : Date) (minute : Nat) : Nat := d.toDays * 1440 + minute

/-- Art. 2: summer time begins at 1.00 a.m. GMT on the start date. -/
def startInstant (y : Nat) : Nat := instant (startDate y) 60

/-- Art. 3: summer time ends at 1.00 a.m. GMT on the end date. -/
def endInstant (y : Nat) : Nat := instant (endDate y) 60

/-- Arts. 2 and 3 apply "from 2002 onwards"; before that Directive 97/44/EC applied. -/
def firstYear : Nat := 2002

/-- The calendar year of an instant (UTC). -/
def yearOf (t : Nat) : Nat := (Date.ofDays (t / 1440)).year

/-- Art. 1: whether an instant falls in the summer-time period, during which clocks are put
    forward by 60 minutes. -/
def inSummerTime (t : Nat) : Bool :=
  let y := yearOf t
  decide (firstYear ≤ y) && decide (startInstant y ≤ t) && decide (t < endInstant y)

/-- Art. 6: the Directive does not apply to the overseas territories of the Member States. -/
inductive Territory where
  | european
  | overseas
  deriving DecidableEq, Repr

/-- Arts. 1 and 6: reading of the clock at instant `t` (minutes since the epoch, local) in a
    territory whose standard time is `std` minutes ahead of UTC. For overseas territories the
    Directive imposes nothing, so only standard time is assumed. -/
def localClock (terr : Territory) (std t : Nat) : Nat :=
  t + std + (if terr = .european ∧ inSummerTime t then 60 else 0)

/-- Art. 4: the Commission publishes a timetable every five years for the following five years,
    first with the Directive (OJ C 35, 2.2.2001, for 2002 to 2006). Index of the timetable that
    covers year `y`. -/
def timetableIndex (y : Nat) : Nat := (y - firstYear) / 5

/-- Art. 4: first year covered by timetable `k` (2002, 2007, ..., 2027). -/
def timetableFirstYear (k : Nat) : Nat := firstYear + 5 * k

/-- Art. 4: year in which timetable `k` is published (2001, 2006, ..., 2026). -/
def timetablePublicationYear (k : Nat) : Nat := timetableFirstYear k - 1

/-- Art. 5: the Commission report was due by 31 December 2007, on the basis of information from
    the Member States by 30 April 2007 (both spent). -/
def reportDeadline : Date := ⟨2007, 12, 31⟩
def memberStateInformationDeadline : Date := ⟨2007, 4, 30⟩

/-- Art. 7: transposition deadline. -/
def transpositionDeadline : Date := ⟨2001, 12, 31⟩

/-! ### Theorems -/

theorem daysInMonth_three (y : Nat) : daysInMonth y 3 = 31 := by
  unfold daysInMonth; simp

theorem daysInMonth_ten (y : Nat) : daysInMonth y 10 = 31 := by
  unfold daysInMonth; simp

theorem backToSunday_lt (y m : Nat) : backToSunday y m < 7 := Nat.mod_lt _ (by decide)

/-- Day number of the last Sunday of a month of at least seven days. -/
theorem lastSunday_toDays_mod (y m : Nat) (h : 7 ≤ daysInMonth y m) :
    (lastSunday y m).toDays % 7 = 6 := by
  simp only [lastSunday, backToSunday, lastDayOfMonth, Date.toDays]
  generalize daysBeforeYear y + daysBeforeMonth y m = B
  generalize daysInMonth y m = D at *
  omega

/-- The last Sunday of a month is a Sunday. -/
theorem lastSunday_weekday (y m : Nat) (h : 7 ≤ daysInMonth y m) :
    (lastSunday y m).weekday = .sunday := by
  have hm := lastSunday_toDays_mod y m h
  simp only [Date.weekday, weekdayOfDays, hm]

/-- Arts. 2 and 3: in every year, summer time starts and ends on a Sunday. -/
theorem startDate_sunday (y : Nat) : (startDate y).weekday = .sunday :=
  lastSunday_weekday y 3 (by rw [daysInMonth_three]; decide)

theorem endDate_sunday (y : Nat) : (endDate y).weekday = .sunday :=
  lastSunday_weekday y 10 (by rw [daysInMonth_ten]; decide)

/-- The switch dates fall in the last seven days of March (25 to 31) and of October. -/
theorem startDate_day (y : Nat) : 25 ≤ (startDate y).day ∧ (startDate y).day ≤ 31 := by
  have := backToSunday_lt y 3
  simp only [startDate, lastSunday, daysInMonth_three]; omega

theorem endDate_day (y : Nat) : 25 ≤ (endDate y).day ∧ (endDate y).day ≤ 31 := by
  have := backToSunday_lt y 10
  simp only [endDate, lastSunday, daysInMonth_ten]; omega

@[simp] theorem startDate_year (y : Nat) : (startDate y).year = y := rfl
@[simp] theorem endDate_year (y : Nat) : (endDate y).year = y := rfl

/-- The switch dates are existing calendar dates. -/
theorem startDate_valid {y : Nat} (hy : 1 ≤ y) : (startDate y).Valid := by
  have := startDate_day y
  refine ⟨hy, by simp [startDate, lastSunday], by simp [startDate, lastSunday], by omega, ?_⟩
  show (startDate y).day ≤ daysInMonth y 3
  rw [daysInMonth_three]; omega

theorem endDate_valid {y : Nat} (hy : 1 ≤ y) : (endDate y).Valid := by
  have := endDate_day y
  refine ⟨hy, by simp [endDate, lastSunday], by simp [endDate, lastSunday], by omega, ?_⟩
  show (endDate y).day ≤ daysInMonth y 10
  rw [daysInMonth_ten]; omega

/-- It is the last Sunday: no later day of the month is a Sunday. -/
theorem no_later_sunday (y m d : Nat) (h7 : 7 ≤ daysInMonth y m)
    (h1 : (lastSunday y m).day < d) (h2 : d ≤ daysInMonth y m) :
    (Date.mk y m d).toDays % 7 ≠ 6 := by
  have hs := lastSunday_toDays_mod y m h7
  simp only [lastSunday, backToSunday, lastDayOfMonth, Date.toDays] at hs h1 ⊢
  generalize daysBeforeYear y + daysBeforeMonth y m = B at *
  generalize daysInMonth y m = D at *
  omega

theorem daysBeforeMonth_ten (y : Nat) : daysBeforeMonth y 10 = daysBeforeMonth y 3 + 214 := by
  simp [daysBeforeMonth, daysInMonth]

/-- The summer-time period lasts exactly 30 or 31 weeks (210 or 217 days). -/
theorem summer_length (y : Nat) :
    (endDate y).toDays - (startDate y).toDays = 210 ∨
    (endDate y).toDays - (startDate y).toDays = 217 := by
  have hs := lastSunday_toDays_mod y 3 (by rw [daysInMonth_three]; decide)
  have he := lastSunday_toDays_mod y 10 (by rw [daysInMonth_ten]; decide)
  have k1 := backToSunday_lt y 3
  have k2 := backToSunday_lt y 10
  have d10 := daysBeforeMonth_ten y
  simp only [startDate, endDate, lastSunday, Date.toDays, daysInMonth_three,
    daysInMonth_ten] at hs he ⊢
  generalize backToSunday y 3 = a at *
  generalize backToSunday y 10 = b at *
  omega

/-- Summer time starts before it ends, in every year. -/
theorem startInstant_lt_endInstant (y : Nat) : startInstant y < endInstant y := by
  have := summer_length y
  unfold startInstant endInstant instant
  omega

theorem yearOf_instant {d : Date} (hd : d.Valid) (m : Nat) (hm : m < 1440) :
    yearOf (instant d m) = d.year := by
  unfold yearOf instant
  have : (d.toDays * 1440 + m) / 1440 = d.toDays := by omega
  rw [this, Date.ofDays_toDays hd]

theorem inSummerTime_instant {d : Date} (hd : d.Valid) (m : Nat) (hm : m < 1440) :
    inSummerTime (instant d m) = (decide (firstYear ≤ d.year) &&
      decide (startInstant d.year ≤ instant d m) && decide (instant d m < endInstant d.year)) := by
  unfold inSummerTime; rw [yearOf_instant hd m hm]

/-- Art. 2: at 01:00 UTC on the last Sunday of March summer time is in force ... -/
theorem inSummerTime_start {y : Nat} (hy : firstYear ≤ y) : inSummerTime (startInstant y) = true := by
  have hv : (startDate y).Valid := startDate_valid (by unfold firstYear at hy; omega)
  have hl := startInstant_lt_endInstant y
  have h := inSummerTime_instant hv 60 (by decide)
  simp only [startDate_year] at h
  simp only [startInstant] at h hl ⊢
  simp [h, hy, hl]

/-- ... and one minute before, it is not. -/
theorem not_inSummerTime_before_start {y : Nat} (hy : firstYear ≤ y) :
    inSummerTime (startInstant y - 1) = false := by
  have hv : (startDate y).Valid := startDate_valid (by unfold firstYear at hy; omega)
  have e : startInstant y - 1 = instant (startDate y) 59 := by
    unfold startInstant instant; omega
  have h := inSummerTime_instant hv 59 (by decide)
  simp only [startDate_year] at h
  rw [e, h]
  simp [startInstant, instant]

/-- Art. 3: one minute before 01:00 UTC on the last Sunday of October summer time is in force
    ... -/
theorem inSummerTime_before_end {y : Nat} (hy : firstYear ≤ y) :
    inSummerTime (endInstant y - 1) = true := by
  have hv : (endDate y).Valid := endDate_valid (by unfold firstYear at hy; omega)
  have hl := summer_length y
  have e : endInstant y - 1 = instant (endDate y) 59 := by
    unfold endInstant instant; omega
  have h := inSummerTime_instant hv 59 (by decide)
  simp only [endDate_year] at h
  rw [e, h]
  simp only [hy, decide_true, Bool.true_and, Bool.and_eq_true]
  unfold startInstant endInstant instant
  exact ⟨decide_eq_true (by omega), decide_eq_true (by omega)⟩

/-- ... and at 01:00 UTC it has ended. -/
theorem not_inSummerTime_end {y : Nat} (hy : firstYear ≤ y) :
    inSummerTime (endInstant y) = false := by
  have hv : (endDate y).Valid := endDate_valid (by unfold firstYear at hy; omega)
  have h := inSummerTime_instant hv 60 (by decide)
  simp only [endDate_year] at h
  simp only [endInstant] at h ⊢
  simp [h]

/-- Art. 2 read with Art. 1: in spring, every continental clock jumps forward one hour (61
    minutes elapse on the clock in one real minute). -/
theorem spring_forward {y : Nat} (hy : firstYear ≤ y) (std : Nat) :
    localClock .european std (startInstant y) =
      localClock .european std (startInstant y - 1) + 61 := by
  have h1 := inSummerTime_start hy
  have h2 := not_inSummerTime_before_start hy
  have : 1 ≤ startInstant y := by unfold startInstant instant; omega
  simp only [localClock, h1, h2]; simp; omega

/-- Art. 3 read with Art. 1: in autumn, every continental clock goes back one hour. -/
theorem autumn_back {y : Nat} (hy : firstYear ≤ y) (std : Nat) :
    localClock .european std (endInstant y - 1) =
      localClock .european std (endInstant y) + 59 := by
  have h1 := inSummerTime_before_end hy
  have h2 := not_inSummerTime_end hy
  have : 1 ≤ endInstant y := by unfold endInstant instant; omega
  simp only [localClock, h1, h2]; simp; omega

/-- Arts. 2 and 3 ("in every Member State" at the same GMT instant): the difference between
    the clocks of two continental Member States never changes during the year, so the switch
    is simultaneous everywhere (02:00 CET, 01:00 WET, 03:00 EET in spring). -/
theorem offset_constant (s₁ s₂ t : Nat) :
    localClock .european s₁ t + s₂ = localClock .european s₂ t + s₁ := by
  unfold localClock; omega

/-- Art. 6: overseas territories never change their clocks under the Directive. -/
theorem overseas_standard (std t : Nat) : localClock .overseas std t = t + std := by
  simp [localClock]

/-- Art. 4: every year from 2002 is covered by exactly one timetable, published the year before
    its first year. -/
theorem timetable_covers (y : Nat) (hy : firstYear ≤ y) :
    timetableFirstYear (timetableIndex y) ≤ y ∧ y < timetableFirstYear (timetableIndex y) + 5 := by
  unfold timetableFirstYear timetableIndex; omega

/-- Art. 8: the Directive entered into force on the day of its publication, OJ L 31 of
    2 February 2001. -/
def inForce : Date := ⟨2001, 2, 2⟩

/-- Art. 8: in force before the first summer-time period it governs (25 March 2001). -/
theorem inForce_before_2001_start : inForce < startDate 2001 := by decide

/-- Art. 9: the Directive is addressed to the Member States; it binds them, not clock users,
    and Art. 6 leaves the overseas territories outside the change of time. -/
def addressedToMemberStates : Bool := true

end SummerTime

/-! ## Regulation (EC) No 2964/95: registration of crude oil imports and deliveries -/

namespace CrudeOil

open EuLaw.Time.Reg1182_71

/-- Art. 4(2) and (3): where a quantity of crude oil comes from. -/
inductive Origin where
  /-- Entry into the customs territory from a third country. -/
  | thirdCountry
  /-- Delivery from another Member State. -/
  | otherMemberState
  /-- Oil extracted from the seabed over which a Member State exercises exclusive rights
      (Art. 4(3): not an import when it enters the customs territory). -/
  | memberStateSeabed
  deriving DecidableEq, Repr

/-- One quantity of crude oil at a specific price (Art. 4(1)) with the characteristics of
    Art. 5. -/
structure Cargo where
  origin : Origin
  /-- Entered for transit only (excluded by Art. 4(2)). -/
  transit : Bool := false
  /-- Imported or delivered on behalf of a company situated outside the importing country, for
      refining under contract and export in its entirety as refined products (excluded by
      Art. 4(2)). -/
  processingForExport : Bool := false
  /-- Reporting undertaking. -/
  company : Nat
  /-- Designation of the crude oil (Art. 5, first indent). -/
  crude : String
  /-- API gravity, in tenths of a degree. -/
  apiTenths : Nat
  /-- Quantity in barrels. -/
  barrels : Nat
  /-- Cif price paid per barrel, in cents. -/
  cifCents : Nat
  /-- Sulphur content, in hundredths of a percent. -/
  sulphurBp : Nat
  deriving Repr

/-- Arts. 1 and 4: whether the cargo must be reported to the Member State of establishment. -/
def reportable (c : Cargo) : Bool :=
  !c.transit && !c.processingForExport && c.origin != .memberStateSeabed

/-- Art. 6: each report covers a period not exceeding one month (in days, at most the length of
    the calendar month in which it starts; here: at most 31 days). -/
def reportingPeriodValid (days : Nat) : Bool := 1 ≤ days && days ≤ 31

/-- Art. 7: Member States forward the aggregated data "within one month of the end of each
    month"; computed under Reg. 1182/71 from the last day of the month. -/
def forwardDeadline (hol : List Date) (y m : Nat) : Date :=
  periodEndDate hol (SummerTime.lastDayOfMonth y m) (.months 1)

/-- Volume-weighted sum of a characteristic. -/
def weighted (f : Cargo → Nat) (l : List Cargo) : Nat := (l.map (fun c => f c * c.barrels)).sum

/-- Total barrels. -/
def totalBarrels (l : List Cargo) : Nat := (l.map Cargo.barrels).sum

/-- Volume-weighted average, rounded down (0 for no barrels). Art. 7 says "average" without
    fixing the weighting; volume weighting is assumed. -/
def average (f : Cargo → Nat) (l : List Cargo) : Nat := weighted f l / totalBarrels l

/-- Art. 7: the aggregate a Member State forwards for one type of crude oil. -/
structure Aggregate where
  crude : String
  avgApiTenths : Nat
  barrels : Nat
  avgCifCents : Nat
  companies : Nat
  avgSulphurBp : Nat
  deriving Repr, DecidableEq

/-- Art. 7: aggregation of the reportable cargoes of one crude type. -/
def aggregate (crude : String) (l : List Cargo) : Aggregate :=
  let l := l.filter (fun c => reportable c && c.crude == crude)
  { crude, avgApiTenths := average Cargo.apiTenths l, barrels := totalBarrels l,
    avgCifCents := average Cargo.cifCents l,
    companies := (l.map Cargo.company).eraseDups.length,
    avgSulphurBp := average Cargo.sulphurBp l }

/-- Art. 9(1): information may be distributed only in a form that refers to at least three
    undertakings. -/
def publishable (a : Aggregate) : Bool := 3 ≤ a.companies

theorem weighted_le (f : Cargo → Nat) (c : Nat) :
    ∀ l : List Cargo, (∀ x ∈ l, f x ≤ c) → weighted f l ≤ c * totalBarrels l
  | [], _ => by simp [weighted, totalBarrels]
  | x :: l, h => by
    have ih := weighted_le f c l (fun y hy => h y (List.mem_cons_of_mem _ hy))
    have hx : f x * x.barrels ≤ c * x.barrels := Nat.mul_le_mul_right _ (h x (by simp))
    simp only [weighted, totalBarrels, List.map_cons, List.sum_cons, Nat.mul_add] at ih ⊢
    omega

theorem le_weighted (f : Cargo → Nat) (c : Nat) :
    ∀ l : List Cargo, (∀ x ∈ l, c ≤ f x) → c * totalBarrels l ≤ weighted f l
  | [], _ => by simp [weighted, totalBarrels]
  | x :: l, h => by
    have ih := le_weighted f c l (fun y hy => h y (List.mem_cons_of_mem _ hy))
    have hx : c * x.barrels ≤ f x * x.barrels := Nat.mul_le_mul_right _ (h x (by simp))
    simp only [weighted, totalBarrels, List.map_cons, List.sum_cons, Nat.mul_add] at ih ⊢
    omega

/-- Art. 7: the average cif price never exceeds the highest price paid ... -/
theorem average_le (f : Cargo → Nat) (c : Nat) (l : List Cargo) (h : ∀ x ∈ l, f x ≤ c) :
    average f l ≤ c := by
  unfold average
  exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm]; exact weighted_le f c l h)

/-- ... nor falls below the lowest, when some barrels are reported. -/
theorem le_average (f : Cargo → Nat) (c : Nat) (l : List Cargo) (h : ∀ x ∈ l, c ≤ f x)
    (hpos : 0 < totalBarrels l) : c ≤ average f l := by
  unfold average
  exact (Nat.le_div_iff_mul_le hpos).2 (le_weighted f c l h)

/-- Art. 4(3): oil from a Member State's own seabed is never reportable as such. -/
theorem seabed_not_reportable (c : Cargo) (h : c.origin = .memberStateSeabed) :
    reportable c = false := by
  simp [reportable, h]

/-- Art. 7 read with Reg. 1182/71: the forwarding deadline is a working day. -/
theorem forwardDeadline_working (hol : List Date) (y m : Nat) :
    isWorkingDay hol (forwardDeadline hol y m).toDays = true := by
  unfold forwardDeadline periodEndDate
  rw [Date.toDays_ofDays]; exact periodEnd_isWorking _ _ _

end CrudeOil

/-! ## Regulation (Euratom) No 2587/1999: investment projects under Art. 41 Euratom -/

namespace Investment

/-- Column I of the Annex: the sectors of Annex II to the Euratom Treaty. -/
inductive Sector where
  | uraniumMining | oreConcentration | chemicalRefining | fuelPreparation | fuelElements
  | uf6 | enrichment | reprocessing | moderators | zirconium | reactors | wasteProcessing
  | semiIndustrial
  deriving DecidableEq, Repr

/-- Annex, column II: threshold for new installations (EUR million). -/
def newThreshold : Sector → Nat
  | .uraniumMining | .oreConcentration | .chemicalRefining => 40
  | .fuelPreparation | .fuelElements | .uf6 => 20
  | .enrichment | .reprocessing => 140
  | .moderators => 40
  | .zirconium => 20
  | .reactors => 100
  | .wasteProcessing => 50
  | .semiIndustrial => 20

/-- Annex, column III: threshold for replacements and conversions, and for decommissioning
    (EUR million). -/
def replacementThreshold : Sector → Nat
  | .uraniumMining | .oreConcentration | .chemicalRefining => 20
  | .fuelPreparation | .fuelElements | .uf6 => 10
  | .enrichment | .reprocessing => 70
  | .moderators => 20
  | .zirconium => 10
  | .reactors => 40
  | .wasteProcessing => 20
  | .semiIndustrial => 10

/-- Art. 1: aims of an investment project ((a) to (f) of Art. 1(1); decommissioning, Art. 1(2)
    and (3)). -/
inductive Aim where
  | createCapacity | maintainCapacity | increaseCapacity | increaseProductivity
  | improveQuality | wasteFacility | decommissioning
  deriving DecidableEq, Repr

/-- New installation, or replacement or conversion. -/
inductive Kind where
  | newInstallation
  | replacementOrConversion
  deriving DecidableEq, Repr

structure Project where
  sector : Sector
  aim : Aim
  kind : Kind
  /-- Art. 2: all expenditure arising directly from the project, whenever incurred (EUR). -/
  expenditure : List Nat
  deriving Repr

/-- Art. 2: the cost counts all direct expenditure irrespective of its timing. -/
def Project.cost (p : Project) : Nat := p.expenditure.sum

/-- What the undertaking must or may do. -/
inductive Outcome where
  /-- Art. 1(1): communication with the details of Art. 3, discussed under Art. 43 Euratom. -/
  | communication
  /-- Art. 1(2): decommissioning above column III, declaration of essential characteristics,
      no Art. 43 procedure. -/
  | declaration
  /-- Art. 1(3) and (4): voluntary notification (decommissioning, or reactors, below the
      thresholds). -/
  | voluntary
  /-- Below the thresholds, nothing. -/
  | none
  deriving DecidableEq, Repr

/-- The applicable threshold in EUR. -/
def threshold (p : Project) : Nat :=
  1000000 * (if p.aim = .decommissioning ∨ p.kind = .replacementOrConversion
    then replacementThreshold p.sector else newThreshold p.sector)

/-- Art. 1: classification of a project ("exceeds": strictly above the threshold). -/
def outcome (p : Project) : Outcome :=
  if p.aim = .decommissioning then
    if p.cost > threshold p then .declaration else .voluntary
  else if p.cost > threshold p then .communication
  else if p.sector = .reactors then .voluntary
  else .none

/-- Art. 42 Euratom: the communication is due "not later than three months" before the first
    contracts with suppliers or, with own resources, before the work begins. Latest date, the
    same day three months earlier (or the last day of a shorter month). -/
def latestCommunication (d : Date) : Date := monthsBefore d 3

/-- Art. 5: in force on publication, 9 December 1999, applicable three months later. -/
def entryIntoForce : Date := ⟨1999, 12, 9⟩
def applicationDate : Date := entryIntoForce.addMonths 3

/-- Column III never exceeds column II: replacements are caught at least as early as new
    installations. -/
theorem replacement_le_new (s : Sector) : replacementThreshold s ≤ newThreshold s := by
  cases s <;> decide

/-- Column III is exactly half of column II, except for reactors (40 / 100) and waste
    processing (20 / 50). -/
theorem replacement_half (s : Sector) (h1 : s ≠ .reactors) (h2 : s ≠ .wasteProcessing) :
    2 * replacementThreshold s = newThreshold s := by
  cases s <;> simp_all [replacementThreshold, newThreshold]

/-- Mandatory communication is monotone in the cost: a costlier version of a communicable
    project is also communicable. -/
theorem communication_mono (p q : Project) (hs : p.sector = q.sector) (ha : p.aim = q.aim)
    (hk : p.kind = q.kind) (hc : p.cost ≤ q.cost) (h : outcome p = .communication) :
    outcome q = .communication := by
  have ht : threshold p = threshold q := by simp [threshold, hs, ha, hk]
  unfold outcome at h ⊢
  rw [← ha, ← ht]
  by_cases hd : p.aim = .decommissioning
  · simp only [hd, ↓reduceIte] at h; split at h <;> cases h
  · simp only [hd, ↓reduceIte] at h ⊢
    split at h
    · have : q.cost > threshold p := by omega
      simp only [this, ↓reduceIte]
    · split at h <;> cases h

/-- Decommissioning never triggers the Art. 43 discussion. -/
theorem decommissioning_no_communication (p : Project) (h : p.aim = .decommissioning) :
    outcome p ≠ .communication := by
  unfold outcome; simp only [h, ↓reduceIte]; split <;> simp

/-- Only reactor projects (and decommissioning) can be notified voluntarily below the
    thresholds; for other sectors there is nothing to do. -/
theorem below_threshold_other (p : Project) (ha : p.aim ≠ .decommissioning)
    (hs : p.sector ≠ .reactors) (hc : p.cost ≤ threshold p) : outcome p = .none := by
  have : ¬ p.cost > threshold p := by omega
  unfold outcome; simp only [ha, this, hs, ↓reduceIte]

/-- Art. 3: the content of a communication under Art. 1(1). It must include, and is limited
    to, the details needed for the discussion of Art. 43 Euratom, in particular (a) to (d). -/
structure Communication where
  /-- Art. 3(a): type of products or activity and production or storage capacity. -/
  productsAndCapacity : Bool
  /-- Art. 3(b): total expenditure directly chargeable to the project. -/
  totalExpenditure : Bool
  /-- Art. 3(c): the time likely to be needed to carry out the project. -/
  duration : Bool
  /-- Art. 3(d): prospects for supplies to and operation of the installation. -/
  supplyAndOperation : Bool
  /-- Details beyond what the Art. 43 Euratom discussion needs. -/
  extraneousDetails : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3: "shall include and be limited to": all four items, nothing beyond. -/
def Communication.ok (c : Communication) : Bool :=
  c.productsAndCapacity && c.totalExpenditure && c.duration && c.supplyAndOperation &&
    !c.extraneousDetails

/-- Art. 3: a communication without the expenditure figure is incomplete. -/
theorem communication_needs_expenditure (c : Communication) (h : c.totalExpenditure = false) :
    c.ok = false := by
  simp [Communication.ok, h]

/-- Art. 3: a communication carrying details beyond Art. 43 Euratom is not one Art. 3 allows to
    be required. -/
theorem communication_limited (c : Communication) (h : c.extraneousDetails = true) :
    c.ok = false := by
  simp [Communication.ok, h]

/-- Art. 4: the regulations defining notifiable investment projects: Regulation No 4 of 1958 was
    repealed by this Regulation, which alone applies. -/
inductive Instrument where
  | euratomReg4_1958
  | reg2587_1999
  deriving DecidableEq, Repr

/-- Art. 4: whether an instrument still applies. -/
def Instrument.applies : Instrument → Bool
  | .euratomReg4_1958 => false
  | .reg2587_1999 => true

end Investment

/-! ## Regulation No 7/63/Euratom: rules of procedure of the Arbitration Committee -/

namespace Arbitration

open EuLaw.Time.Reg1182_71

/-- Art. 1(1): a Chairman, two Vice-Chairmen and twelve other members. -/
def chairPosts : Nat := 3
def otherPosts : Nat := 12
def members : Nat := chairPosts + otherPosts

/-- Art. 1(1): term of office, in years (renewable, Art. 1(6)). -/
def termYears : Nat := 6

/-- Art. 1(2): the Court submits 18 candidates for Chairman and Vice-Chairmen and 36 for the
    other posts. -/
def chairCandidates : Nat := 18
def otherCandidates : Nat := 36

/-- Art. 1(4): a candidate is proposed with an absolute majority of the members of the Court in
    the first ballot, or a simple majority (more votes for than against) in the second.
    Assumption: "absolute majority" counts all members of the Court, "simple majority" the votes
    cast. -/
def proposed (courtMembers ballot votesFor votesAgainst : Nat) : Bool :=
  if ballot = 1 then 2 * votesFor > courtMembers
  else ballot = 2 && votesFor > votesAgainst

/-- Art. 1(3): the President of the Court informs the governments two months in advance of the
    date on which the list is drawn up: latest date of that information. -/
def informGovernmentsBy (listDate : Date) : Date := monthsBefore listDate 2

/-- Art. 1(5): acceptance within thirty days from appointment (Reg. 1182/71); otherwise the
    appointment is deemed never made. -/
def acceptanceDeadline (hol : List Date) (appointment : Date) : Date :=
  periodEndDate hol appointment (.days 30)

/-- Art. 1(5): whether an appointment stands. `reply` is the date of acceptance, if any. -/
def appointmentStands (hol : List Date) (appointment : Date) (reply : Option Date) : Bool :=
  match reply with
  | some d => d ≤ acceptanceDeadline hol appointment
  | none => false

/-- Art. 5(2): deprivation of office needs the unanimous opinion of the Judges and
    Advocates-General. -/
def deprived (inFavour total : Nat) : Bool := 0 < total && inFavour == total

/-- Arts. 10(1) and 11(1): composition of an arbitration board. -/
inductive Format where
  /-- Art. 10(1): the Chairman or a Vice-Chairman, and one member chosen by each party. -/
  | standard
  /-- Art. 11(1): one sole arbitrator chosen ad personam by special agreement. -/
  | sole
  /-- Art. 11(1): a Chairman and four members, two nominated by each party. -/
  | five
  deriving DecidableEq, Repr

/-- Number of arbitrators on the board. -/
def Format.size : Format → Nat
  | .standard => 3
  | .sole => 1
  | .five => 5

/-- Arbitrators nominated by each party. -/
def Format.perParty : Format → Nat
  | .standard => 1
  | .sole => 0
  | .five => 2

/-- Art. 10(2): latest date to name the arbitrators: one month from the chairman's notice at
    most, extendable once "for a like period" on a reasoned request. Failing that, the President
    of the Court appoints (Art. 10(2), fourth subparagraph). -/
def namingDeadline (notice : Date) (extended : Bool) : Date :=
  notice.addMonths (if extended then 2 else 1)

/-- Art. 10(3): replacement of an arbitrator prevented from sitting, within one month. -/
def replacementDeadline (event : Date) : Date := event.addMonths 1

/-- Art. 12: who chose the language. Only the proprietor of the patent, provisionally protected
    right, utility model or application chooses; another official language may be authorised at
    the request of a party, but never at the request of the Commission. -/
inductive Party where
  | proprietor
  | applicant
  | commission
  deriving DecidableEq, Repr

def mayRequestOtherLanguage : Party → Bool
  | .commission => false
  | _ => true

/-- Art. 21: decisions by majority vote of the board. -/
def decided (f : Format) (votesFor : Nat) : Bool := 2 * votesFor > f.size

/-- Art. 18 Euratom: appeal to the Court of Justice, with suspensory effect, within one month of
    notification of the decision. -/
def appealDeadline (notification : Date) : Date := notification.addMonths 1

/-- Art. 25: proceedings before the Committee are free of charge (court fee). -/
def courtFee : Nat := 0

/-- The Committee has 15 members. -/
theorem members_eq : members = 15 := rfl

/-- Art. 1(2): the Court proposes six candidates per Chairman or Vice-Chairman post and three
    per other post. -/
theorem candidates_per_post :
    chairCandidates = 6 * chairPosts ∧ otherCandidates = 3 * otherPosts := ⟨rfl, rfl⟩

/-- Arts. 10 and 11: every board has an odd number of arbitrators ... -/
theorem size_odd (f : Format) : f.size % 2 = 1 := by cases f <;> rfl

/-- ... so a vote of the full board can never be tied: either the proposal or its opposite has
    a majority (Art. 21). -/
theorem no_tie (f : Format) (v : Nat) (hv : v ≤ f.size) :
    decided f v = true ∨ decided f (f.size - v) = true := by
  have := size_odd f
  simp only [decided, decide_eq_true_eq]; omega

/-- Equality of arms: both parties nominate the same number of arbitrators, and the chair (who is
    not nominated by a party) always completes the board. -/
theorem board_balance (f : Format) : f.size = 2 * f.perParty + 1 := by cases f <;> rfl

/-- Art. 1(5): with no reply, the appointment is deemed never made. -/
theorem silence_no_appointment (hol : List Date) (a : Date) :
    appointmentStands hol a none = false := rfl

/-- Art. 12: the Commission can never obtain a change of procedural language. -/
theorem commission_no_language : mayRequestOtherLanguage .commission = false := rfl

end Arbitration

/-! ## Regulations (EEC) No 625/83 and No 1890/84: energy strategy measures -/

namespace EnergyStrategy

/-- The two Council regulations. -/
inductive Scheme where
  /-- Reg. 625/83, specific measures "in 1983". -/
  | reg625_83
  /-- Reg. 1890/84, special measures "in 1984". -/
  | reg1890_84
  deriving DecidableEq, Repr

/-- Art. 1: year of the measures. -/
def Scheme.year : Scheme → Nat
  | .reg625_83 => 1983
  | .reg1890_84 => 1984

/-- Art. 11: in force on the day of publication (OJ L 73, 19.3.1983; OJ L 177, 4.7.1984). -/
def Scheme.entryIntoForce : Scheme → Date
  | .reg625_83 => ⟨1983, 3, 19⟩
  | .reg1890_84 => ⟨1984, 7, 4⟩

/-- Art. 1: estimated contribution in favour of the United Kingdom (million ECU). -/
def Scheme.uk : Scheme → Nat
  | .reg625_83 => 400
  | .reg1890_84 => 255

/-- Art. 1: estimated contribution in favour of the Federal Republic of Germany (million ECU).
    For 625/83 subject to adjustment under the conclusions of 26 October 1982. -/
def Scheme.germany : Scheme → Nat
  | .reg625_83 => 210
  | .reg1890_84 => 201

def Scheme.total (s : Scheme) : Nat := s.uk + s.germany

/-- Art. 4(3): ceiling of the Community contribution, as a percentage of the (for 625/83:
    annual) public expenditure for the project. -/
def Scheme.capPct : Scheme → Nat
  | .reg625_83 => 70
  | .reg1890_84 => 60

/-- Art. 4(3): maximum contribution for a project with the given public expenditure. -/
def maxContribution (s : Scheme) (publicExpenditure : Nat) : Nat :=
  publicExpenditure * s.capPct / 100

/-- Art. 2(1): the seven eligible fields (identical in both regulations). -/
inductive Field where
  | interconnection | nonConventionalThermalRD | electricityProduction | oilGasProduction
  | oilGasStorage | solidFuelTechnologies | supplySecurity
  deriving DecidableEq, Repr

/-- Art. 3: eligibility of a project. 625/83 Art. 3(1)(b) also requires a demonstrated
    Community interest; 1890/84 drops that criterion from Art. 3 (it remains an assessment item
    under Art. 2(2)). Art. 3(2): demonstration and research projects need dissemination
    arrangements. -/
structure Project where
  publicFunding : Bool
  energyPolicyObjectives : Bool
  communityInterest : Bool
  compatibleWithOtherPolicies : Bool
  noDistortion : Bool
  demonstrationOrResearch : Bool := false
  disseminationArranged : Bool := true
  /-- 1890/84 Art. 4(4): start and completion dates. -/
  initiated : Date := ⟨1984, 1, 1⟩
  completed : Option Date := none
  deriving Repr

def eligible (s : Scheme) (p : Project) : Bool :=
  p.publicFunding && p.energyPolicyObjectives && p.compatibleWithOtherPolicies && p.noDistortion
    && (!p.demonstrationOrResearch || p.disseminationArranged)
    && (match s with
        | .reg625_83 => p.communityInterest
        | .reg1890_84 =>
            -- Art. 4(4): initiated after 1 January 1983, not completed before entry into force.
            decide (Date.toDays ⟨1983, 1, 1⟩ < p.initiated.toDays) &&
            (match p.completed with
             | none => true
             | some c => decide (Scheme.reg1890_84.entryIntoForce.toDays ≤ c.toDays)))

/-- Art. 5(2): advance payment(s) for a contribution `c`.
    625/83: 90 % on the decision.
    1890/84: if the project has started, the Community share of the amount already committed
    (`committedShare`), capped at 90 %; otherwise 50 % on the decision and a further 40 % once
    half the expenditure has been made (`halfSpent`). -/
def advance (s : Scheme) (c : Nat) (started : Bool) (committedShare : Nat) (halfSpent : Bool) :
    Nat :=
  match s with
  | .reg625_83 => c * 90 / 100
  | .reg1890_84 =>
      if started then min committedShare (c * 90 / 100)
      else c * 50 / 100 + (if halfSpent then c * 40 / 100 else 0)

/-- Art. 5(3): the balance paid once the advance is used up and on-the-spot checks are done. -/
def balance (s : Scheme) (c : Nat) (started : Bool) (committedShare : Nat) (halfSpent : Bool) :
    Nat :=
  c - advance s c started committedShare halfSpent

/-- Art. 6(1): supporting documents kept for three years from the transfer of the balance. -/
def retentionEnd (balanceTransfer : Date) : Date := balanceTransfer.addMonths 36

/-- 625/83 Art. 8(3) (management committee): a decision not in accordance with the opinion is
    communicated to the Council within one month and its application deferred by at most two
    months from that communication; the Council may decide otherwise within two months.
    1890/84 Art. 8(3) (advisory committee): decisions apply immediately. Latest date on which a
    contested 625/83 decision becomes applicable. -/
def contestedApplication (s : Scheme) (decision communication : Date) : Date :=
  match s with
  | .reg625_83 => communication.addMonths 2
  | .reg1890_84 => decision

/-- Art. 10: reports every six months from entry into force: the `k`-th report date. -/
def reportDue (s : Scheme) (k : Nat) : Date := s.entryIntoForce.addMonths (6 * k)

/-- The totals: 610 million ECU in 1983, 456 million ECU in 1984. -/
theorem totals : Scheme.reg625_83.total = 610 ∧ Scheme.reg1890_84.total = 456 := ⟨rfl, rfl⟩

/-- Art. 4(3): the Community never finances a project in full, and the 1984 ceiling is lower. -/
theorem cap_lt_full (s : Scheme) : s.capPct < 100 := by cases s <;> decide

theorem cap_1984_lower : Scheme.reg1890_84.capPct < Scheme.reg625_83.capPct := by decide

theorem maxContribution_le (s : Scheme) (e : Nat) : maxContribution s e ≤ e := by
  unfold maxContribution
  have := cap_lt_full s
  exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm 100]; exact Nat.mul_le_mul_left _ (by omega))

/-- Art. 5: the advance never exceeds 90 % of the contribution. -/
theorem advance_le_ninety (s : Scheme) (c cs : Nat) (st hs : Bool) :
    advance s c st cs hs ≤ c * 90 / 100 := by
  cases s
  · simp [advance]
  · simp only [advance]
    split
    · exact Nat.min_le_right _ _
    · split <;> omega

/-- Art. 5: advance plus balance is exactly the contribution, so a 10 % balance at least always
    remains for the final check. -/
theorem advance_add_balance (s : Scheme) (c cs : Nat) (st hs : Bool) :
    advance s c st cs hs + balance s c st cs hs = c := by
  have h1 := advance_le_ninety s c cs st hs
  have h2 : c * 90 / 100 ≤ c := by omega
  unfold balance; omega

/-- 1890/84 Art. 4(4): a project initiated on or before 1 January 1983 is never eligible. -/
theorem early_project_ineligible (p : Project) (h : p.initiated.toDays ≤ Date.toDays ⟨1983, 1, 1⟩) :
    eligible .reg1890_84 p = false := by
  have : ¬ (Date.toDays ⟨1983, 1, 1⟩ < p.initiated.toDays) := by omega
  simp [eligible, this]

/-- Spent: both schemes were established for a single year, long before 2026. -/
theorem spent (s : Scheme) : s.year < 2026 := by cases s <;> decide

end EnergyStrategy

/-! ### Art. 11 of 31995R2964: entry into force -/

/-- Art. 11 of 31995R2964: publication in the Official Journal on 22 December 1995. -/
def art11Publication : EuLaw.Time.Date := ⟨1995, 12, 22⟩

/-- Art. 11 of 31995R2964: entry into force on the day of its publication, that is 22 December 1995. -/
def art11EntryIntoForce : EuLaw.Time.Date := ⟨1995, 12, 22⟩

end EuLaw.Energy
