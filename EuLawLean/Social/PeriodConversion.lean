import EuLawLean.Social.SocialSecurity

/-!
# Conversion of periods: Art. 13 of Regulation (EC) No 987/2009

Source: Regulation (EC) No 987/2009 laying down the procedure for implementing Regulation (EC)
No 883/2004, <https://eur-lex.europa.eu/eli/reg/2009/987/oj>, Art. 13, in the consolidated text
`02009R0987-20261101` retrieved from CELLAR on 12 December 2026 (the version resulting from
Regulation (EU) No 465/2012, not amended since).

Periods of insurance are counted in days, weeks, months, quarters or years depending on the
legislation. To aggregate them under Art. 6 of Regulation (EC) No 883/2004, an institution
converts the periods communicated by the institution of another Member State into its own unit.

## What is modelled

1. Art. 13(1)(b): the table for schemes based on five, six or seven days (days in a week, a
   month, a quarter, hours in a day, maximum of days in a calendar year), and the conversion
   between days and the other units, in both directions.
2. Art. 13(1)(c): three months or 13 weeks are one quarter; one year is four quarters, 12 months
   or 52 weeks; weeks and months are converted into each other through the days of the six-day
   scheme.
3. Art. 13(1)(e): a fraction of a unit gives the next higher integer unit.
4. Art. 13(2): the conversion of the periods of one calendar year never exceeds the maximum of
   days of the table, 52 weeks, 12 months or four quarters, and a full year stays a full year.
5. Art. 13(3): one single operation for periods communicated as an aggregate, or one conversion
   for each year.
6. Art. 13(4): periods in days always come with the scheme (five, six or seven days): the type
   `PeriodUnit.days` carries it.

Assumptions (also stated at each definition):
* Between two schemes based on days, the table has no direct entry. The conversion uses the
  proportion of the monthly column (22 : 26 : 30), which is also that of the quarterly and annual
  columns. The weekly column (5 : 6 : 7) is slightly different and would map a full year of one
  scheme above the annual maximum of another (`weekly_ratio_exceeds`).
* Days and years are converted with the annual maximum of the table (264, 312 or 360 days),
  which is what 12 months give.
* Art. 13(2), second subparagraph: the "maximum annual amount of periods" of each legislation is
  taken to be the maximum of the table (or 52 weeks, 12 months, four quarters, one year).
* The hours column is recorded but schemes counting in hours are not converted.

Not modelled: Art. 13(1)(d) (periods expressed in fractions, which need non-integer inputs) and
the choice of the basis of the conversion in Art. 13(1)(a) (the period communicated by the
institution of the Member State under whose legislation it was completed is the input).
-/

namespace EuLaw.Social.PeriodConversion

open EuLaw.Social.SocialSecurity

/-! ## The table of Art. 13(1)(b) -/

/-- Art. 13(1)(b) and (4): the scheme on which periods expressed in days are based. -/
inductive DayScheme where
  | five
  | six
  | seven
  deriving DecidableEq, Repr

/-- Art. 13(1)(b), column "1 week corresponds to". -/
def DayScheme.perWeek : DayScheme → Nat
  | .five => 5
  | .six => 6
  | .seven => 7

/-- Art. 13(1)(b), column "1 month corresponds to". -/
def DayScheme.perMonth : DayScheme → Nat
  | .five => 22
  | .six => 26
  | .seven => 30

/-- Art. 13(1)(b), column "1 quarter corresponds to". -/
def DayScheme.perQuarter : DayScheme → Nat
  | .five => 66
  | .six => 78
  | .seven => 90

/-- Art. 13(1)(b), column "Maximum of days in one calendar year". -/
def DayScheme.perYear : DayScheme → Nat
  | .five => 264
  | .six => 312
  | .seven => 360

/-- Art. 13(1)(b), column "1 day corresponds to", in hours. -/
def DayScheme.hoursPerDay : DayScheme → Nat
  | .five => 9
  | .six => 8
  | .seven => 6

/-- Art. 13(1)(b): the table is consistent: a quarter is three months and the annual maximum is
    twelve months, in each scheme. -/
theorem table_consistent (s : DayScheme) :
    s.perQuarter = 3 * s.perMonth ∧ s.perYear = 12 * s.perMonth ∧ s.perYear = 4 * s.perQuarter := by
  cases s <;> decide

/-- Art. 13(1)(b): only in the six-day scheme do 52 weeks make the annual maximum (260 days
    against 264 in the five-day scheme, 364 against 360 in the seven-day scheme), which is the
    scheme that Art. 13(1)(c)(iii) uses to convert weeks and months. -/
theorem weeks_fill_year_iff (s : DayScheme) : 52 * s.perWeek = s.perYear ↔ s = .six := by
  cases s <;> decide

/-! ## Units and rates -/

/-- The unit in which a legislation expresses periods. -/
inductive PeriodUnit where
  /-- Art. 13(4): days, with the scheme on which they are based. -/
  | days (s : DayScheme)
  | weeks
  | months
  | quarters
  | years
  deriving DecidableEq, Repr

/-- The rate of a conversion as a fraction: `n` units of the first argument are
    `n * rate.1 / rate.2` units of the second. Art. 13(1)(b) for days (between two day schemes:
    proportion of the monthly column, an assumption), Art. 13(1)(c)(i) and (ii) for quarters and
    years, Art. 13(1)(c)(iii) for weeks and months (through the six-day scheme: a week is 6
    days, a month 26 days). -/
def rate : PeriodUnit → PeriodUnit → Nat × Nat
  | .days s, .days t => (t.perMonth, s.perMonth)
  | .days s, .weeks => (1, s.perWeek)
  | .days s, .months => (1, s.perMonth)
  | .days s, .quarters => (1, s.perQuarter)
  | .days s, .years => (1, s.perYear)
  | .weeks, .days s => (s.perWeek, 1)
  | .months, .days s => (s.perMonth, 1)
  | .quarters, .days s => (s.perQuarter, 1)
  | .years, .days s => (s.perYear, 1)
  | .weeks, .weeks => (1, 1)
  | .weeks, .months => (6, 26)
  | .weeks, .quarters => (1, 13)
  | .weeks, .years => (1, 52)
  | .months, .weeks => (26, 6)
  | .months, .months => (1, 1)
  | .months, .quarters => (1, 3)
  | .months, .years => (1, 12)
  | .quarters, .weeks => (13, 1)
  | .quarters, .months => (3, 1)
  | .quarters, .quarters => (1, 1)
  | .quarters, .years => (1, 4)
  | .years, .weeks => (52, 1)
  | .years, .months => (12, 1)
  | .years, .quarters => (4, 1)
  | .years, .years => (1, 1)

/-- Art. 13(1)(e): division giving the next higher integer when the result is a fraction. -/
def ceilDiv (a b : Nat) : Nat := (a + b - 1) / b

/-- Art. 13(1): `n` units of `source` converted into the unit `target`, rounded up to the next
    integer unit (point (e)). -/
def convert (source target : PeriodUnit) (n : Nat) : Nat :=
  ceilDiv (n * (rate source target).1) (rate source target).2

/-- Art. 13(2): the maximum of periods in one calendar year: the last column of the table for
    days, 52 weeks, 12 months, four quarters. -/
def annualMax : PeriodUnit → Nat
  | .days s => s.perYear
  | .weeks => 52
  | .months => 12
  | .quarters => 4
  | .years => 1

/-- Art. 13(1) and (2): the conversion of the periods completed during one calendar year. It
    never exceeds the annual maximum of the target unit (first subparagraph), and periods that
    correspond to the annual maximum of the source give the annual maximum of the target (second
    subparagraph). -/
def convertYear (source target : PeriodUnit) (n : Nat) : Nat :=
  if annualMax source ≤ n then annualMax target
  else min (convert source target n) (annualMax target)

/-- Art. 13(3): periods communicated as an aggregate are converted in one single operation. -/
def convertAggregate (source target : PeriodUnit) (n : Nat) : Nat := convert source target n

/-- Art. 13(3): periods communicated on a year-by-year basis are converted for each year. -/
def convertYearly (source target : PeriodUnit) (years : List Nat) : Nat :=
  total (years.map (convertYear source target))

/-! ## Theorems -/

/-- Every rate of the table has a positive denominator. -/
theorem rate_den_pos (a b : PeriodUnit) : 0 < (rate a b).2 := by
  cases a with
  | days s =>
    cases b with
    | days t => cases s <;> cases t <;> decide
    | _ => cases s <;> decide
  | _ =>
    cases b with
    | days t => cases t <;> decide
    | _ => decide

/-- Art. 13(1)(e): rounding up never gives less than the exact quotient. -/
theorem le_ceilDiv_mul (a b : Nat) (hb : 0 < b) : a ≤ ceilDiv a b * b := by
  unfold ceilDiv
  have h := Nat.lt_mul_div_succ (a + b - 1) hb
  rw [Nat.mul_add, Nat.mul_one, Nat.mul_comm] at h
  omega

/-- Art. 13(1)(e): and exceeds it by less than one unit. -/
theorem ceilDiv_mul_lt (a b : Nat) (hb : 0 < b) : ceilDiv a b * b < a + b := by
  unfold ceilDiv
  have h := Nat.div_mul_le_self (a + b - 1) b
  omega

/-- Art. 13(1)(e): the conversion never loses a fraction of a unit: converted back at the same
    rate, the result is at least the periods communicated. -/
theorem convert_not_less (s t : PeriodUnit) (n : Nat) :
    n * (rate s t).1 ≤ convert s t n * (rate s t).2 :=
  le_ceilDiv_mul _ _ (rate_den_pos s t)

/-- Art. 13(1)(c)(i): three months are one quarter, and so are 13 weeks. -/
theorem quarter_equivalences :
    convert .months .quarters 3 = 1 ∧ convert .weeks .quarters 13 = 1 ∧
      convert .quarters .months 1 = 3 ∧ convert .quarters .weeks 1 = 13 := by
  decide

/-- Art. 13(1)(c)(ii): one year is four quarters, 12 months or 52 weeks, and vice versa. -/
theorem year_equivalences :
    convert .years .quarters 1 = 4 ∧ convert .years .months 1 = 12 ∧
      convert .years .weeks 1 = 52 ∧ convert .quarters .years 4 = 1 ∧
      convert .months .years 12 = 1 ∧ convert .weeks .years 52 = 1 := by
  decide

/-- Art. 13(1)(b): in each scheme, the days of one week, one month and one quarter convert to
    exactly one week, one month and one quarter. -/
theorem table_units (s : DayScheme) :
    convert (.days s) .weeks s.perWeek = 1 ∧ convert (.days s) .months s.perMonth = 1 ∧
      convert (.days s) .quarters s.perQuarter = 1 := by
  cases s <;> decide

/-- Art. 13(1)(e): a single day already counts as one week, one month or one quarter. -/
theorem one_day_counts (s : DayScheme) :
    convert (.days s) .weeks 1 = 1 ∧ convert (.days s) .months 1 = 1 ∧
      convert (.days s) .quarters 1 = 1 := by
  cases s <;> decide

/-- Art. 13(2), first subparagraph: the conversion of one calendar year never exceeds the annual
    maximum of the target unit. -/
theorem convertYear_le_max (s t : PeriodUnit) (n : Nat) : convertYear s t n ≤ annualMax t := by
  unfold convertYear
  split
  · exact Nat.le_refl _
  · exact Nat.min_le_right _ _

/-- Art. 13(2), second subparagraph: a full year under one legislation is a full year under the
    other. -/
theorem full_year_stays_full (s t : PeriodUnit) (n : Nat) (h : annualMax s ≤ n) :
    convertYear s t n = annualMax t := by
  simp [convertYear, h]

/-- The assumption on day schemes: with the proportion of the monthly column, the annual maximum
    of one scheme converts exactly to the annual maximum of the other, without the cap of
    Art. 13(2). -/
theorem day_schemes_full_year (s t : DayScheme) :
    convert (.days s) (.days t) s.perYear = t.perYear := by
  cases s <;> cases t <;> decide

/-- The other candidate, the proportion of the weekly column: a full year of a five-day scheme
    (264 days) would give 317 days in a six-day scheme and 370 days in a seven-day scheme, above
    the annual maxima of 312 and 360. -/
theorem weekly_ratio_exceeds :
    ceilDiv (264 * 6) 5 = 317 ∧ 312 < 317 ∧ ceilDiv (264 * 7) 5 = 370 ∧ 360 < 370 := by
  decide

/-- Art. 13(1)(c)(iii) and (e): converting weeks into months and back does not return the
    periods communicated: 30 weeks are 7 months, and 7 months are 31 weeks. Each conversion
    rounds up, which is why the basis must be the period communicated by the institution under
    whose legislation it was completed (Art. 13(1)(a)). -/
theorem round_trip_not_identity :
    convert .weeks .months 30 = 7 ∧ convert .months .weeks 7 = 31 := by
  decide

/-- Art. 13(3): an aggregate conversion is the plain conversion of the total. -/
theorem aggregate_eq (s t : PeriodUnit) (n : Nat) :
    convertAggregate s t n = convert s t n := rfl

/-- Art. 13(2) and (3): converted year by year, `k` calendar years never give more than `k`
    annual maxima. -/
theorem convertYearly_le (s t : PeriodUnit) (years : List Nat) :
    convertYearly s t years ≤ years.length * annualMax t := by
  unfold convertYearly
  induction years with
  | nil => simp [total]
  | cons y ys ih =>
    simp only [List.map_cons, total, List.length_cons, Nat.add_mul, Nat.one_mul]
    have := convertYear_le_max s t y
    omega

end EuLaw.Social.PeriodConversion
