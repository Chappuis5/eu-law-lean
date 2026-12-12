import EuLawLean.Statistics.NACE

/-!
# EU labour market statistics on businesses (Regulation (EU) 2025/941)

Source: <https://eur-lex.europa.eu/eli/reg/2025/941/oj>, OJ L, 20 May 2025.
CELEX 32025R0941, original text in force on 12 December 2026. No consolidation,
amendment or change to the Annex found. This is the ordinary Member State schedule,
subject to specific derogations under Art. 11. It does not infer a grant from a request.

The unit of a data return is a group of detailed topics sharing a timetable. In particular
the annual weights are separate from the quarterly indices. The reference period, stage
and effective Eurostat list determine whether a return is due. A data deadline also covers
the corresponding metadata. Quality reports have their own annual or four-year cycle.

Technical context: Implementing Regulations (EU)
[2025/1526](https://eur-lex.europa.eu/eli/reg_impl/2025/1526/oj) (earnings),
[2025/2295](https://eur-lex.europa.eu/eli/reg_impl/2025/2295/oj) (gap, indices, vacancies),
[2026/2401](https://eur-lex.europa.eu/eli/reg_impl/2026/2401/oj) (cost structure) and
[2026/1315](https://eur-lex.europa.eu/eli/reg_impl/2026/1315/oj) (quality reports).
The model does not reproduce variable codes, precision targets, optional back series,
national lists, individual derogations or the contents of the old returns.
-/

namespace EuLaw.Statistics.LabourMarket

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Scope and reference periods -/

/-- Art. 15, first paragraph: twentieth day after OJ publication. -/
def inForce : Date := entryIntoForce ⟨2025, 5, 20⟩ (some .twentiethDay)

/-- Art. 15, second paragraph: general application, distinct from the Annex start dates. -/
def appliesFrom : Date := ⟨2026, 1, 1⟩

/-- Art. 2(28): exact percentage gap from the two mean gross hourly earnings, in the
same unit. Return the signed numerator and positive denominator, without rounding.
A zero male mean leaves the percentage undefined. -/
def gapPercent (men women : Nat) : Option (Int × Nat) :=
  if men = 0 then none else some (100 * ((men : Int) - women), men)

/-- Art. 2(28): an exact negative gap is possible. Natural-number subtraction would lose it. -/
theorem negative_gap (men women : Nat) (hm : 0 < men) (hw : men < women) :
    ∃ n : Int, gapPercent men women = some (n, men) ∧ n < 0 := by
  refine ⟨100 * ((men : Int) - women), ?_, by omega⟩
  simp [gapPercent, Nat.ne_of_gt hm]

/-- Art. 3(1), (4): survey samples are distinguished from other statistical collections.
The last two fields of a survey describe the sampling units and their source. -/
inductive Source where
  | survey (representative businessUnits fromNationalBusinessRegister : Bool)
  | otherStatisticalCollection | administrative | privateHolder | other
  deriving DecidableEq, Repr

/-- Art. 3(4): representativeness for every survey, national statistical business register
for samples of enterprises or local units. -/
def Source.sampleOK : Source → Bool
  | .survey representative businesses register => representative && (!businesses || register)
  | _ => true

/-- Art. 3(1)-(2), (4) and Art. 7(1)-(3): checks on the combination used for ordinary
returns. Require the Art. 12(1) criteria of Regulation 223/2009, including accuracy,
and full coverage of the Art. 6 population. Innovation does not waive these checks. -/
def sourcesOK (sources : List Source) (fullCoverage : Bool)
    (met : List EuropeanStatistics.QualityCriterion) : Bool :=
  !sources.isEmpty && sources.all Source.sampleOK && fullCoverage &&
    EuropeanStatistics.QualityCriterion.all.all (fun c => met.contains c)

/-- Art. 3(4): combining sources cannot cure the wrong sampling frame for businesses. -/
theorem wrong_frame (sources : List Source) (full : Bool)
    (met : List EuropeanStatistics.QualityCriterion)
    (h : Source.survey true true false ∈ sources) : sourcesOK sources full met = false := by
  apply Bool.eq_false_iff.mpr
  intro ok
  simp only [sourcesOK, Bool.and_eq_true] at ok
  have bad := List.all_eq_true.mp ok.1.1.2 _ h
  contradiction

/-- Art. 4(1)(a)-(c): two earnings topics, two labour cost topics and one demand topic. -/
inductive Topic where
  | earnings | payGap | costStructure | costIndex | jobVacancies
  deriving DecidableEq, Repr

/-- Art. 4(1)-(2), Annex. Earnings includes pay, employer and employee characteristics,
working periods and survey items. The gap return includes hourly pay differences and headcounts.
Cost structure includes costs, hours worked and paid, employees and local units. -/
inductive Series where
  | earnings | payGap | costStructure
  | hourlyIndex | totalCostIndex | hoursIndex | annualWeights
  | vacantPosts | occupiedPosts
  deriving DecidableEq, Repr

/-- Art. 4(1)-(2), Annex: both post counts belong to the same job vacancies return. -/
def Series.topic : Series → Topic
  | .earnings => .earnings
  | .payGap => .payGap
  | .costStructure => .costStructure
  | .hourlyIndex | .totalCostIndex | .hoursIndex | .annualWeights => .costIndex
  | .vacantPosts | .occupiedPosts => .jobVacancies

/-- Art. 6(1)-(4): the reporting population is tested at enterprise or local-unit level.
For employee records the local unit is the employee's own unit (Art. 6(3), last subparagraph). -/
inductive UnitKind where
  | enterprise | localUnit
  deriving DecidableEq, Repr

/-- Art. 6(2)-(4): section of the relevant activity (main activity for Art. 6(2)),
employees of the unit and of its enterprise. The flag is for data deemed confidential
under national law relating to defence or national security. -/
structure UnitData where
  kind : UnitKind
  resident : Bool
  section21 : NACE.Section21
  employees : Nat
  enterpriseEmployees : Nat
  confidential : Bool

/-- Art. 6(2)-(4): NACE Rev. 2.1 excludes sections A, U and V. Section P's confidentiality
exception is specific to earnings. For costs under Art. 6(4) count the parent enterprise's
employees, with no separate local minimum. For Art. 6(2) the State chooses the unit basis. -/
def inPopulation (t : Topic) (u : UnitData) : Bool :=
  u.resident && ![NACE.Section21.A, .U, .V].contains u.section21 &&
  match t with
  | .costIndex | .jobVacancies => u.employees ≥ 1
  | .earnings | .payGap =>
    u.kind == .localUnit && u.employees ≥ 1 && !(u.section21 == .P && u.confidential)
  | .costStructure => u.kind == .localUnit && u.enterpriseEmployees ≥ 10

/-- Art. 6(3): all employees of a qualifying local unit enter the earnings and gap populations. -/
def employeeCovered (employer : UnitData) : Bool := inPopulation .earnings employer

/-- Art. 6(3): the same employer test determines both employee populations. -/
theorem payGap_employee (u : UnitData) : inPopulation .payGap u = employeeCovered u := rfl

/-- Art. 6(2)-(3): for the same local unit and relevant NACE section (its main activity
for the index), the index has no earnings confidentiality exclusion. -/
theorem earnings_implies_index (u : UnitData) (h : employeeCovered u = true) :
    inPopulation .costIndex u = true := by
  simp only [employeeCovered, inPopulation, Bool.and_eq_true] at h ⊢
  exact ⟨h.1, h.2.1.2⟩

/-- Art. 4(2), Annex: calendar quarters, with no fifth quarter or partial quarter. -/
inductive Quarter where
  | q1 | q2 | q3 | q4
  deriving DecidableEq, Repr

/-- Art. 4(2), Annex: earnings refers to a calendar year AND a representative month
within that year. The year end anchors the single joint return. -/
inductive Reference where
  | year (y : Nat)
  | quarter (y : Nat) (q : Quarter)
  deriving DecidableEq, Repr

/-- Art. 4(2), Annex, note 1: the reference year, even when the deadline falls next year. -/
def Reference.yearNo : Reference → Nat
  | .year y | .quarter y _ => y

/-- Art. 4(2), Annex, note 1: T is the end of the calendar period. -/
def Reference.last : Reference → Date
  | .quarter y .q1 => ⟨y, 3, 31⟩
  | .quarter y .q2 => ⟨y, 6, 30⟩
  | .quarter y .q3 => ⟨y, 9, 30⟩
  | .quarter y .q4 | .year y => ⟨y, 12, 31⟩

/-- Art. 4(2), Annex and Art. 11(1): the three periodicities in use. -/
inductive Frequency where
  | quarterly | annual | fourYearly
  deriving DecidableEq, Repr

/-- Art. 4(2), Annex: the annual weights differ from the other cost index series. -/
def Series.frequency : Series → Frequency
  | .earnings | .costStructure => .fourYearly
  | .payGap | .annualWeights => .annual
  | .hourlyIndex | .totalCostIndex | .hoursIndex | .vacantPosts | .occupiedPosts => .quarterly

/-- Art. 4(2), Annex, pp. 14-16: read the index block's "first quarter of 2027" as
starting the quarterly series in Q1 and the annual weights in calendar 2027. The weights
row has no separate first year. See 2025/2295, Annex I, point 2.1(b) (whole year). -/
def Topic.firstYear : Topic → Nat
  | .earnings => 2026
  | .costStructure => 2028
  | .payGap | .costIndex | .jobVacancies => 2027

/-- Art. 4(2), Annex: check both the shape of the period and the cycle from its first year. -/
def scheduled (s : Series) (r : Reference) : Bool :=
  s.topic.firstYear ≤ r.yearNo &&
  match s.frequency, r with
  | .fourYearly, .year y => (y - s.topic.firstYear) % 4 == 0
  | .annual, .year _ | .quarterly, .quarter .. => true
  | _, _ => false

/-- Art. 4(2), Annex: the two four-yearly surveys cannot be due for the same year. -/
theorem surveys_disjoint (y : Nat) (h : scheduled .earnings (.year y) = true) :
    scheduled .costStructure (.year y) = false := by
  simp [scheduled, Series.topic, Topic.firstYear, Reference.yearNo, Series.frequency] at h ⊢
  intro hy
  have h28 : 2028 ≤ y := of_decide_eq_true hy
  have := h.2
  omega

/-! ## Early estimates -/

/-- Art. 5(1)-(2): annual employee counts from the available EU labour force survey.
Use exact cross-products on counts expressed in the same unit, without percentage rounding. -/
structure Counts where
  national : Nat
  union : Nat
  euroArea : Nat
  deriving Repr

/-- Art. 5(1)(a)-(b): the last three annual observations assessed by Eurostat. -/
structure Assessment where
  euroMember : Bool
  oldest : Counts
  middle : Counts
  latest : Counts
  deriving Repr

/-- Art. 5(1): more than 3% every year against the SAME denominator population.
The totals are assumed to be positive and the counts consistent. -/
def Assessment.above (a : Assessment) (total : Counts → Nat) : Bool :=
  [a.oldest, a.middle, a.latest].all fun c => 100 * c.national > 3 * total c

/-- Art. 5(1)-(2): either the Union route or, only for euro area members, the euro route. -/
def qualifies (a : Assessment) : Bool :=
  a.above Counts.union || (a.euroMember && a.above Counts.euroArea)

/-- Art. 5(1): the euro area denominator cannot qualify a non-member. -/
theorem outside_euro_area (a : Assessment) (h : a.euroMember = false) :
    qualifies a = a.above Counts.union := by
  simp [qualifies, h]

/-- Art. 5(1)(a): one observation at or below 3% defeats the Union route. -/
theorem union_needs_every_year (a : Assessment) (c : Counts)
    (hc : c ∈ [a.oldest, a.middle, a.latest]) (h : 100 * c.national ≤ 3 * c.union) :
    a.above Counts.union = false := by
  apply Bool.eq_false_iff.mpr
  intro ha
  have above := List.all_eq_true.mp ha c hc
  simp only [decide_eq_true_eq] at above
  omega

/-- Art. 5(3): if the list changes, Eurostat must notify within six months after
the assessment period ends. This is not a data deadline under the Annex. -/
def notificationDeadline (hol : List Date) (assessmentEnd : Date) : Date :=
  periodEndDate hol assessmentEnd (.months 6)

/-- Art. 5(3): a notified change of the State's overall status. A downward notice assumes
a fall below the applicable thresholds. Equality alone does not establish such a fall.
The actual notification date, not the assessment or its deadline, starts the transition. -/
inductive Notice where
  | above (notified : Date)
  | below (notified : Date)
  deriving Repr

/-- Art. 5(3): joining is mandatory from Q1 of year +3. Cessation is permitted from Q1
of year +1. A false result removes the obligation without prohibiting voluntary supply. -/
def Notice.update (referenceYear : Nat) (before : Bool) : Notice → Bool
  | .above d => if referenceYear ≥ d.year + 3 then true else before
  | .below d => if referenceYear ≥ d.year + 1 then false else before

/-- Art. 5(1)-(3): apply actual list changes in notification order to the initial assessment.
The caller supplies the relevant Member State's history, not a fresh rolling test each quarter. -/
structure Roster where
  initial : Assessment
  notices : List Notice

/-- Art. 5(3): the effective requirement is constant throughout a reference year. -/
def Roster.required (state : Roster) (y : Nat) : Bool :=
  state.notices.foldl (Notice.update y) (qualifies state.initial)

/-- Art. 5(3): a new obligation does not affect the notification year or the next two. -/
theorem joining_iff (d : Date) (y : Nat) :
    Notice.update y false (.above d) = true ↔ d.year + 3 ≤ y := by
  simp [Notice.update]

/-- Art. 5(3): a State leaving the list still owes returns for the notification year. -/
theorem leaving_iff (d : Date) (y : Nat) :
    Notice.update y true (.below d) = true ↔ y ≤ d.year := by
  simp [Notice.update]
  omega

/-! ## The data and metadata return -/

/-- Art. 4(1)-(2), Annex: final includes the single ordinary return for non-quarterly data. -/
inductive Stage where
  | early | finalData
  deriving DecidableEq, Repr

/-- Art. 4(2), Annex, note 3: the quarterly indices of total costs and hours are voluntary. -/
def Series.voluntary (s : Series) : Bool := s == .totalCostIndex || s == .hoursIndex

/-- Art. 4(2), Annex: lags from the end of T. No early stage for annual weights, the
two four-year surveys or the annual gap. The common quarterly index timetable includes
the voluntary rows, which never become mandatory under Art. 5. -/
def lag : Series → Stage → Option Period
  | .earnings, .finalData => some (.months 16)
  | .payGap, .finalData => some (.months 13)
  | .costStructure, .finalData => some (.months 18)
  | .annualWeights, .finalData => some (.days 155)
  | .vacantPosts, .finalData | .occupiedPosts, .finalData => some (.days 70)
  | .hourlyIndex, .finalData | .totalCostIndex, .finalData | .hoursIndex, .finalData =>
    some (.days 65)
  | s, .early => if s.frequency == .quarterly then some (.days 45) else none

/-- Art. 4(1)-(2), Art. 5(1)-(3): mandatory returns under the ordinary regime.
In particular, being off the early list does not exempt a State from final returns. -/
def required (state : Roster) (s : Series) (r : Reference) (stage : Stage) : Bool :=
  scheduled s r && !s.voluntary &&
  match stage with
  | .early => s.frequency == .quarterly && state.required r.yearNo
  | .finalData => true

/-- Art. 4(1), Art. 5 and 2025/2295 Annex I, point 2.2(a)-(b): adjustments for early data. -/
inductive Adjustment where
  | unadjusted | seasonal | calendar | calendarAndSeasonal
  deriving DecidableEq, Repr

/-- Art. 5 and 2025/2295 Annex I, point 2.2: early estimates cover the total of the
in-scope NACE sections. Individual sections and intermediate aggregates are optional,
as is the combined calendar and seasonal adjustment for the labour cost index. -/
def earlySeriesRequired (state : Roster) (s : Series) (r : Reference)
    (allSections : Bool) (adj : Adjustment) : Bool :=
  required state s r .early && allSections &&
  match s with
  | .vacantPosts | .occupiedPosts => adj == .unadjusted || adj == .seasonal
  | .hourlyIndex => adj == .unadjusted || adj == .calendar
  | _ => false

/-- Art. 4(1)-(2), Art. 5: exhaustive characterisation of compulsory early series. -/
theorem early_iff (state : Roster) (s : Series) (r : Reference) :
    required state s r .early = true ↔
      scheduled s r = true ∧ state.required r.yearNo = true ∧
        (s = .hourlyIndex ∨ s = .vacantPosts ∨ s = .occupiedPosts) := by
  cases s <;> simp [required, Series.voluntary, Series.frequency]

/-- Art. 4(1)-(2), Art. 5: a compulsory early estimate never replaces the final return. -/
theorem early_requires_final (state : Roster) (s : Series) (r : Reference)
    (h : required state s r .early = true) : required state s r .finalData = true := by
  simp only [required, Bool.and_eq_true] at h ⊢
  exact ⟨h.1, trivial⟩

/-- Art. 4(1)(c)(i), Art. 5 and Annex: both post counts have exactly the same scope. -/
theorem posts_together (state : Roster) (r : Reference) (stage : Stage) :
    required state .occupiedPosts r stage = required state .vacantPosts r stage := by
  cases stage <;> rfl

/-- Art. 4(1)(c)(i), Annex: every State owes final vacancy data from Q1 2027. -/
theorem final_posts_iff (state : Roster) (y : Nat) (q : Quarter) :
    required state .vacantPosts (.quarter y q) .finalData = true ↔ 2027 ≤ y := by
  simp [required, scheduled, Series.voluntary, Series.topic, Topic.firstYear,
        Reference.yearNo, Series.frequency]
  exact ⟨of_decide_eq_true, fun h => decide_eq_true h⟩

/-- Art. 4(2), Annex, notes 1 and 2: the ordinary end of day or a strict noon CET cutoff. -/
structure Deadline where
  day : Date
  beforeNoonCET : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2), Annex, note 2: on a shifted Monday, 12:00 CET itself is too late.
Times on that date are supplied as minutes since midnight CET. -/
def Deadline.onTime (d : Deadline) (sent : Date) (minute : Fin 1440) : Bool :=
  sent < d.day || (sent == d.day && (!d.beforeNoonCET || minute.val < 720))

/-- Art. 4(2), Annex, notes 1-2: calculate nominal T + n first, including weekends.
Under Art. 1 of Regulation 1182/71 the specific following-Monday rule takes precedence
even if that Monday is listed as a holiday. For an original weekday deadline we retain
the general public-holiday rule of Art. 3(4) of that Regulation, without a noon cutoff. -/
def dataDeadline (hol : List Date) (last : Date) (p : Period) : Deadline :=
  let n := p.lastDay last
  match weekdayOfDays n with
  | .saturday => ⟨Date.ofDays (n + 2), true⟩
  | .sunday => ⟨Date.ofDays (n + 1), true⟩
  | _ => ⟨periodEndDate hol last p, false⟩

/-- Art. 4(2), Annex, notes 1-2: the special cutoff is used exactly on weekend rollover. -/
theorem noon_iff (hol : List Date) (last : Date) (p : Period) :
    (dataDeadline hol last p).beforeNoonCET = true ↔ isWeekend (p.lastDay last) = true := by
  rw [isWeekend_iff]
  cases hw : weekdayOfDays (p.lastDay last) <;> simp [dataDeadline, hw]

/-- Art. 4(2), Annex, notes 1-2: neither form of adjustment brings the deadline forward. -/
theorem no_shortening (hol : List Date) (last : Date) (p : Period) :
    p.lastDay last ≤ (dataDeadline hol last p).day.toDays := by
  have h := lastDay_le_periodEnd hol last p
  cases hw : weekdayOfDays (p.lastDay last) <;>
    simp [dataDeadline, hw, periodEndDate, h]

/-- Art. 4(2), Annex, note 2: in the absence of public holidays a weekend costs at
most two days. This also bounds the ordinary adjustment in Regulation 1182/71. -/
private theorem weekend_bound (n : Nat) : nextWorkingDay [] n ≤ n + 2 := by
  obtain ⟨j, hj, hw⟩ := exists_weekday n
  apply Nat.le_of_not_gt
  intro h
  have hn := nextWorkingDay_min [] (show n ≤ n + j by omega) (by omega)
  simp [isWorkingDay, hw, isHoliday] at hn

/-- Art. 4(2), Annex, notes 1-2: strict chronological order for all three quarterly
lags, even across weekends. No unspecified weekday public holidays are assumed. -/
theorem quarterly_order (last : Date) :
    (dataDeadline [] last (.days 45)).day < (dataDeadline [] last (.days 65)).day ∧
    (dataDeadline [] last (.days 65)).day < (dataDeadline [] last (.days 70)).day := by
  have bound (n : Nat) (hn : 45 ≤ n) :
      (dataDeadline [] last (.days n)).day.toDays ≤ last.toDays + n + 2 := by
    have h₁ := weekend_bound (last.toDays + n)
    have h₂ := weekend_bound (last.toDays + 1)
    have h₃ := weekend_bound (nextWorkingDay [] (last.toDays + 1) + 1)
    have hp : periodEnd [] last (.days n) ≤ last.toDays + n + 2 := by
      unfold periodEnd secondWorkingDay
      simp only [Period.lastDay]
      split <;> omega
    cases hw : weekdayOfDays (last.toDays + n) <;>
      simp [dataDeadline, Period.lastDay, hw, periodEndDate, hp]
  have earlier (a b : Nat) (ha : 45 ≤ a) (hab : a + 2 < b) :
      (dataDeadline [] last (.days a)).day < (dataDeadline [] last (.days b)).day := by
    have lower := no_shortening [] last (.days b)
    simp only [Period.lastDay] at lower
    exact Nat.lt_of_le_of_lt (bound a ha) (by omega)
  exact ⟨earlier 45 65 (by decide) (by decide), earlier 65 70 (by decide) (by decide)⟩

/-- Art. 4(2), (5)-(7)(d): a single deadline for pre-checked data and accompanying
metadata in the specified technical format via the single entry point to Eurostat.
Only the earnings structure return contains microdata for employees and local units. -/
structure Return where
  deadline : Deadline
  microdata : Bool
  deriving DecidableEq, Repr

/-- Art. 2(14)-(15), (26) and Art. 4(5)-(7): format of the submitted observations.
Microdata cover both employees and local units. -/
inductive Form where
  | microdata (employees localUnits directIdentifiers : Bool)
  | aggregates
  deriving DecidableEq, Repr

/-- Art. 4(5)-(7): pre-check, technical format, single entry point, metadata with the
data, and the proper form. This checks the package separately from timeliness. -/
def Return.accepts (ret : Return) (form : Form)
    (preChecked formatOK singleEntry metadata : Bool) : Bool :=
  preChecked && formatOK && singleEntry && metadata &&
  if ret.microdata then form == .microdata true true false else form == .aggregates

/-- Art. 2(14) and Art. 4(5): direct identifiers cannot be supplied in either form. -/
theorem rejects_identifiers (ret : Return) (employees units a b c d : Bool) :
    ret.accepts (.microdata employees units true) a b c d = false := by
  cases employees <;> cases units <;> cases ret with
  | mk deadline micro => cases micro <;> simp [Return.accepts] <;> rfl

/-- Art. 4(1)-(2), (5)-(7), Art. 5 and Annex: no mandatory return outside the period,
for a voluntary series, or for an early estimate not owed by this State. -/
def due (hol : List Date) (state : Roster) (s : Series) (r : Reference)
    (stage : Stage) : Option Return :=
  if required state s r stage then
    (lag s stage).map fun p => ⟨dataDeadline hol r.last p, s.topic == .earnings⟩
  else none

/-- Art. 4(1)-(2), Art. 5: the timetable supplies a deadline for every mandatory stage. -/
theorem due_iff (hol : List Date) (state : Roster) (s : Series) (r : Reference)
    (stage : Stage) :
    (due hol state s r stage).isSome = true ↔ required state s r stage = true := by
  cases stage <;> cases s <;>
    simp [due, lag, required, Series.frequency, Series.voluntary]

/-- Art. 4(2), Art. 5 and Annex: 45 days for both vacancy variables (unadjusted and
seasonally adjusted across all covered sections, 2025/2295 Annex I, point 2.2(a))
is conditional on the effective list. The 70-day deadline is independent of it. -/
theorem vacancy_deadlines (hol : List Date) (state : Roster) (y : Nat) (q : Quarter)
    (h : 2027 ≤ y) (s : Series) (hs : s = .vacantPosts ∨ s = .occupiedPosts) :
    let r := Reference.quarter y q
    (due hol state s r .early =
      if state.required y then some ⟨dataDeadline hol r.last (.days 45), false⟩ else none) ∧
    due hol state s r .finalData = some ⟨dataDeadline hol r.last (.days 70), false⟩ := by
  rcases hs with rfl | rfl <;>
    simp [due, required, scheduled, Series.voluntary, Series.topic, Topic.firstYear,
          Reference.yearNo, Series.frequency, lag, h,
          show (Topic.jobVacancies == Topic.earnings) = false by decide]

/-! ## Quality reporting, derogations and transition -/

/-- Art. 3(5), Art. 7(4)-(5), 2026/1315 Annex II: separate sources and methods reports.
For the index and vacancies each report covers all four quarters of the calendar year. -/
def Topic.qualityMonths : Topic → Nat
  | .earnings => 21
  | .payGap => 18
  | .costStructure => 23
  | .costIndex => 9
  | .jobVacancies => 8

/-- Art. 7(4)-(5), 2026/1315 Annex II: no special weekend noon rule for these reports. -/
def qualityDue (hol : List Date) (t : Topic) (y : Nat) : Option Date :=
  let cycle := match t with
    | .earnings | .costStructure => 4
    | _ => 1
  if t.firstYear ≤ y ∧ (y - t.firstYear) % cycle = 0 then
    some (periodEndDate hol ⟨y, 12, 31⟩ (.months t.qualityMonths))
  else none

/-- Art. 7(6): notify Eurostat as soon as possible. This is the outer limit for changes. -/
def qualityChangeLimit (hol : List Date) (change : Date) : Date :=
  periodEndDate hol change (.months 3)

/-- Art. 11(1): outer limit for a reasoned request based on major changes to the national
system. Use entry into force of the relevant basic, delegated or implementing act. -/
def requestDeadline (hol : List Date) (entry : Date) : Date :=
  periodEndDate hol entry (.months 3)

/-- Art. 11(1): the initial duration ceiling depends on the data, not just the topic. -/
def Frequency.maxYears : Frequency → Nat
  | .quarterly => 1
  | .annual => 2
  | .fourYearly => 4

/-- Art. 11(2): latest date for a reasoned extension request, six calendar months
before expiry. Read the period backwards from the last day of validity, clipping a
missing date to month end. No forward weekend roll for a retroactive period
(Regulation 1182/71, Art. 3(2)(c), (4)). Input is a valid expiry under this act. -/
def extensionRequestBy (expiry : Date) : Date :=
  let index := expiry.year * 12 + (expiry.month - 1) - 6
  let y := index / 12
  let m := index % 12 + 1
  ⟨y, m, min expiry.day (daysInMonth y m)⟩

/-- Art. 11(1)-(2): necessary duration and continuity conditions, measured in whole months.
Previously covered statistics, metadata and quality requirements must continue. A further
grant requires continuing justification and a reasoned request at least six months before
expiry. No power to grant a derogation is exercised by this predicate. -/
def durationAllowed (s : Series) (initial extra : Nat) (uninterrupted : Bool) : Bool :=
  uninterrupted && 0 < initial && initial ≤ 12 * s.frequency.maxYears && extra ≤ 12

/-- Art. 11(1)-(2): even an extended quarterly derogation cannot exceed two years. -/
theorem quarterly_limit (s : Series) (h : s.frequency = .quarterly) (n ext : Nat)
    (ok : durationAllowed s n ext true = true) : n + ext ≤ 24 := by
  simp [durationAllowed, h, Frequency.maxYears] at ok
  omega

/-- Art. 14(1): distinguish the three former legal bases. -/
inductive FormerAct where
  | structures530_1999 | index450_2003 | vacancies453_2008
  deriving DecidableEq, Repr

/-- Art. 14(1): the repeals take effect in two steps. -/
def FormerAct.repeal : FormerAct → Date
  | .structures530_1999 => ⟨2026, 1, 1⟩
  | .index450_2003 | .vacancies453_2008 => ⟨2027, 1, 1⟩

/-- Art. 14(1): given an existing data, metadata or quality-report obligation, does it
survive repeal? For a nonempty interval it suffices that its FIRST day precede repeal,
regardless of the last day or the date of transmission. No new old-law duty is created. -/
def survives (act : FormerAct) (firstDay : Date) : Bool := firstDay < act.repeal

/-- Art. 14(1): a period starting on the repeal date itself has no saved obligation. -/
theorem no_survival_at_repeal (act : FormerAct) : survives act act.repeal = false := by
  simp [survives, show ¬ act.repeal < act.repeal from Nat.lt_irrefl _]

/-- Art. 14(2): redirect references from each repeal date. The saving for actual returns
in Art. 14(1) is independent of this rule of construction. -/
def referenceIsToNewAct (act : FormerAct) (asOf : Date) : Bool := act.repeal ≤ asOf

/-! ### Art. 13 of 32025R0941: committee procedure -/

/-- Art. 13(1) of 32025R0941: the Commission is assisted by the European Statistical System Committee established by Regulation (EC) No 223/2009, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art13Committee : String := "the European Statistical System Committee established by Regulation (EC) No 223/2009"

/-- Art. 13(2) of 32025R0941: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art13ExaminationProcedure : Bool := true

/-- Art. 13(2) of 32025R0941: no provision that a missing opinion bars adoption. -/
def art13NoOpinionBars : Bool := false

end EuLaw.Statistics.LabourMarket
