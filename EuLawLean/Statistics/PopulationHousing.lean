import EuLawLean.Statistics.Migration

/-!
# European statistics on population and housing, Regulation (EU) 2025/2458

Source: <https://eur-lex.europa.eu/eli/reg/2025/2458/oj>, OJ L, 12 December 2025,
CELEX 32025R2458. English text checked on 12 December 2026. The corrigendum of
26 January 2026 (32025R2458R(01)) concerns Italian only. No later English amendment found.

Art. 1 establishes the framework for producing and disseminating these statistics. Given
a detailed topic, a reference year or quarterly batch, and a territorial level, this model
returns all applicable transmissions, including their reference units, estimate limits,
voluntary status and dates. There can be several results even at a single level.

The schedule is the baseline under the Annex. National database availability, residence
evidence, decisions on revisions and holiday calendars are inputs. Individual derogations,
technical implementing specifications, statistical estimation, data access, financing
and institutional procedures are outside the schedule. The old migration legislation
and the two readings of its Art. 3 deletion remain in Statistics/Migration.
-/

namespace EuLaw.Statistics.PopulationHousing

open EuLaw.Time
open EuLaw.Time.Reg1182_71 (Period periodEndDate)

/-! ## Scope and population base -/

/-- Art. 4(a) to (g). Living quarters include institutions. -/
inductive StatisticalUnit where
  | person | vitalEvent | family | household | buildingForHabitation | livingQuarters
  | conventionalDwelling
  deriving DecidableEq, Repr

/-- Art. 2(26) to (29) and Art. 3(1), (5). The grid is the statistical grid under
    Regulation 1059/2003, not another step in the NUTS hierarchy. -/
inductive Level where
  | national | nuts3 | lau | grid
  deriving DecidableEq, Repr

/-- Art. 2(2). Evidence for one candidate place. Temporary absences are disregarded
    when identifying the normal place of daily rest. Both backward tests use the twelve
    months ending on and including the reference date. Prospective durations count from
    arrival and concern living there most of the time. -/
structure ResidenceEvidence where
  normalRest : Bool
  livedMostOfWindow : Bool
  arrivedInWindow : Bool
  intendedMonths : Nat
  expectedMonths : Nat
  deriving Repr

/-- Art. 2(2)(a), (b). A recent arrival can qualify without twelve months of history. -/
def usualResidence (e : ResidenceEvidence) : Bool :=
  e.normalRest && (e.livedMostOfWindow ||
    (e.arrivedInWindow && (decide (12 ≤ e.intendedMonths) || decide (12 ≤ e.expectedMonths))))

/-- Art. 2(2)(b). Either intention or expectation suffices, subject to arrival and rest. -/
theorem recentArrival_iff (e : ResidenceEvidence) (hr : e.normalRest = true)
    (hp : e.livedMostOfWindow = false) :
    usualResidence e = true ↔ e.arrivedInWindow = true ∧
      (12 ≤ e.intendedMonths ∨ 12 ≤ e.expectedMonths) := by
  simp [usualResidence, hr, hp]

/-- Art. 3(1) to (5). Membership at each level in the specified unit of the reporting
    Member State. For a usual residence abroad this is false at every level. -/
abbrev Location := Level → Bool

/-- Art. 3(1) to (5). A finding of no usual residence differs from missing evidence.
    A known place has already passed the Art. 2(2) test. -/
inductive Residence where
  | established (place : Location)
  | noResidence
  | unknown

/-- Art. 3(1) to (5). Only absence of a usual residence triggers the location fallback.
    Citizenship, statelessness, birthplace and other links do not enter the test.
    An unresolved case returns none pending assessment under Art. 3(6). -/
def inPopulation (level : Level) (present : Location) : Residence → Option Bool
  | .established place => some (place level)
  | .noResidence => some (present level)
  | .unknown => none

/-- Art. 3(3), (4). Presence cannot override an established residence elsewhere. -/
theorem outside_excluded (level : Level) (home present : Location) (h : home level = false) :
    inPopulation level present (.established home) = some false := by
  simp [inPopulation, h]

/-- Art. 2(4) to (7). Classification relative to the reporting State. -/
inductive Movement where
  | immigration | emigration | internal
  deriving DecidableEq, Repr

/-- Art. 2(4) to (7). Inputs are the old and new usual residences for a move during
    the reference period, at national level and at the level of the individual place.
    Neither a visit nor a move entirely abroad counts for this State. -/
def movement (changedPlace fromState toState : Bool) : Option Movement :=
  if !changedPlace then none
  else match fromState, toState with
    | false, true => some .immigration
    | true, false => some .emigration
    | true, true => some .internal
    | false, false => none

/-- Art. 2(5), (6). Reversing an immigrant's change of residence gives an emigration. -/
theorem reverse_migration (change a b : Bool) :
    movement change a b = some .immigration ↔ movement change b a = some .emigration := by
  cases change <;> cases a <;> cases b <;> decide

/-! ## Reference times and repeal -/

/-- Art. 21, first paragraph. The twentieth day after publication. -/
def entryIntoForce : Date := (⟨2025, 12, 12⟩ : Date).addDays 20

/-- Art. 21, second paragraph, and Art. 20. Application and repeal take effect together. -/
def application : Date := ⟨2028, 1, 1⟩

/-- Art. 20. Only these two acts are repealed. Art. 19 instead amends Regulation 862/2007. -/
inductive RepealedAct where
  | census763 | demography1260
  deriving DecidableEq, Repr

/-- Art. 20, second paragraph. Resolve a reference to either predecessor on a given day. -/
def resolveReference (act : RepealedAct) (onDate : Date) : String :=
  if application ≤ onDate then "32025R2458"
  else match act with
    | .census763 => "32008R0763"
    | .demography1260 => "32013R1260"

/-- Art. 20, first paragraph. For an existing obligation under either repealed act, test
    its inclusive reference interval, not its transmission date. Reject malformed periods.
    A single reference date can be represented by identical endpoints. -/
def savedObligation (first last : Date) : Bool :=
  decide (first.Valid ∧ last.Valid ∧ first ≤ last ∧ first < application)

/-- Art. 20. For valid endpoints the test is equivalent to containing at least one
    pre-repeal day, even when the last day is on or after the repeal. -/
theorem saved_iff_intersects (a b : Date) (ha : a.Valid) (hb : b.Valid) :
    savedObligation a b = true ↔ ∃ d : Date, d.Valid ∧ a ≤ d ∧ d ≤ b ∧ d < application := by
  rw [savedObligation, decide_eq_true_iff]
  constructor
  · rintro ⟨_, _, hab, h⟩
    exact ⟨a, ha, Nat.le_refl _, hab, h⟩
  · rintro ⟨d, _, had, hdb, hd⟩
    exact ⟨ha, hb, Nat.le_trans had hdb, Nat.lt_of_le_of_lt had hd⟩

/-- Art. 20. Every well-formed period straddling the cut-off is protected. -/
theorem straddling_saved (a b : Date) (ha : a.Valid) (hb : b.Valid)
    (h₁ : a < application) (h₂ : application ≤ b) : savedObligation a b = true :=
  (saved_iff_intersects a b ha hb).2
    ⟨a, ha, Nat.le_refl _, Nat.le_trans (Nat.le_of_lt h₁) h₂, h₁⟩

/-! ## Annex, read with Arts. 4 to 7 -/

/-- Art. 5(1)(a) to (c). -/
inductive Domain where
  | demography | housing | familiesAndHouseholds
  deriving DecidableEq, Repr

/-- Art. 2(20), Art. 5(2) and the Annex, column 3, in order. -/
inductive Topic where
  | basic | socioeconomic
  | liveBirths | legalAbortions | deaths | infantDeaths | lateFoetalDeaths
  | partnerships | partners | dissolutions
  | immigrants | emigrants | internalMigration | acquiredCitizenship | lostCitizenship
  | livingQuarters | buildings | energy | occupiedDwellings | occupancyUse
  | families | households | householdSituation
  deriving DecidableEq, Repr

/-- Art. 5(1), (2) and Annex, columns 1 to 3. Partnerships include marriages,
    and dissolutions include divorces as well as terminated registered partnerships. -/
def Topic.domain : Topic → Domain
  | .livingQuarters | .buildings | .energy | .occupiedDwellings | .occupancyUse => .housing
  | .families | .households | .householdSituation => .familiesAndHouseholds
  | _ => .demography

/-- Art. 6(1) to (4) and Annex, columns 4 and 5. Separate the frequency of delivery
    from what is measured. A quarterly batch contains monthly or weekly observations.
    Annual flows refer to a year, annual stocks and both longer cycles to 31 December. -/
inductive Series where
  | quarterlyMonths | quarterlyWeeks | annualFlow | annualStock | multiAnnual | census
  deriving DecidableEq, Repr

/-- Art. 5(2) and Annex notes 1 and 2. A total alone, only age and sex, or
    the ordinary data set (subject to Art. 5(5) specifications). -/
inductive Estimate where
  | total | ageSexOnly | ordinary
  deriving DecidableEq, Repr

/-- Art. 5(2). The minimum breakdown for a person applies even outside demography.
    For other units this provision alone imposes no minimum. Note 2 applies separately. -/
def requiresAgeSex (unit : StatisticalUnit) (estimate : Estimate) : Bool :=
  estimate == .ageSexOnly || (unit == .person && estimate != .total)

/-- Art. 6(4) and Annex, column 6. Keep footnotes attached to individual cells:
    two nine-month deadlines need not be the same during the transition. -/
inductive Lag where
  | days (n : Nat) | months (n : Nat) | note4 (n : Nat) | note5 (n : Nat)
  deriving DecidableEq, Repr

/-- Art. 5(2) and Annex notes 4 and 5. Assume "until 2035" concerns reference
    years before 2035, when the annual energy series starts. Set inclusive to true
    to retain the transitional lag throughout reference year 2035 instead. -/
def Lag.period (lag : Lag) (y : Nat) (inclusive : Bool := false) : Period :=
  let early := decide (y < 2035) || (inclusive && y == 2035)
  match lag with
  | .days n => .days n
  | .months n => .months n
  | .note4 n => .months (if early then 12 else n)
  | .note5 n => .months (if early then 24 else n)

/-- Art. 5(2) and Annex notes 4 and 5. Only reference year 2035 can depend on
    whether the transition includes its endpoint. -/
theorem transition_agreement (lag : Lag) (y : Nat) (h : y ≠ 2035) :
    lag.period y true = lag.period y false := by
  cases lag <;> simp [Lag.period, h]

/-- Art. 5(2) and Annex. Multiple levels in one row all apply, not alternatives. -/
structure Row where
  series : Series
  levels : List Level
  lag : Lag
  estimate : Estimate := .ordinary
  voluntary : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(2), Art. 6(4), Art. 7(1) and Annex notes 1 to 7. The 42 printed lines
    give 44 entries: separate the voluntary socioeconomic grid and voluntary weekly
    deaths from their compulsory neighbours. Note 3 identifies the national six-month
    basic stock. Note 7 is implemented separately from the recurring energy calendar. -/
def Topic.rows : Topic → List Row
  | .basic =>
    [⟨.annualStock, [.national], .days 60, .total, false⟩,
     ⟨.annualStock, [.national], .months 6, .ageSexOnly, false⟩,
     ⟨.annualStock, [.nuts3], .note4 10, .ordinary, false⟩,
     ⟨.annualStock, [.grid], .note5 12, .ageSexOnly, false⟩,
     ⟨.multiAnnual, [.nuts3], .note5 18, .ordinary, false⟩,
     ⟨.multiAnnual, [.lau], .months 24, .ordinary, false⟩,
     ⟨.census, [.nuts3], .note5 18, .ordinary, false⟩,
     ⟨.census, [.lau], .months 24, .ordinary, false⟩]
  | .socioeconomic =>
    [⟨.multiAnnual, [.nuts3], .note5 18, .ordinary, false⟩,
     ⟨.multiAnnual, [.grid], .note5 18, .ordinary, true⟩,
     ⟨.multiAnnual, [.lau], .months 24, .ordinary, false⟩,
     ⟨.census, [.nuts3, .lau], .months 24, .ordinary, false⟩]
  | .liveBirths =>
    [⟨.quarterlyMonths, [.national], .days 60, .total, false⟩,
     ⟨.annualFlow, [.nuts3, .lau], .note4 10, .ordinary, false⟩]
  | .legalAbortions | .lateFoetalDeaths =>
    [⟨.annualFlow, [.national], .months 12, .ordinary, true⟩]
  | .deaths =>
    [⟨.quarterlyMonths, [.national], .days 60, .ageSexOnly, false⟩,
     ⟨.quarterlyWeeks, [.national], .days 60, .ageSexOnly, true⟩,
     ⟨.annualFlow, [.nuts3, .lau], .note4 10, .ordinary, false⟩]
  | .infantDeaths => [⟨.annualFlow, [.national], .note4 9, .ordinary, false⟩]
  | .partnerships | .partners | .dissolutions =>
    [⟨.annualFlow, [.national], .months 12, .ordinary, false⟩]
  | .immigrants =>
    [⟨.quarterlyMonths, [.national], .days 120, .total, false⟩,
     ⟨.annualFlow, [.national], .months 6, .ageSexOnly, false⟩,
     ⟨.annualFlow, [.nuts3], .months 12, .ordinary, false⟩]
  | .emigrants =>
    [⟨.annualFlow, [.national], .months 6, .ageSexOnly, false⟩,
     ⟨.annualFlow, [.nuts3], .months 12, .ordinary, false⟩]
  | .internalMigration => [⟨.annualFlow, [.nuts3], .months 12, .ordinary, false⟩]
  | .acquiredCitizenship => [⟨.annualFlow, [.national], .months 9, .ordinary, false⟩]
  | .lostCitizenship => [⟨.annualFlow, [.national], .note4 9, .ordinary, false⟩]
  | .livingQuarters | .families => [⟨.census, [.nuts3, .lau], .months 24, .ordinary, false⟩]
  | .buildings =>
    [⟨.multiAnnual, [.nuts3, .lau, .grid], .months 24, .ordinary, false⟩,
     ⟨.census, [.nuts3, .lau], .months 24, .ordinary, false⟩]
  | .energy =>
    [⟨.annualStock, [.nuts3], .months 12, .ordinary, false⟩,
     ⟨.multiAnnual, [.nuts3, .grid], .note5 18, .ordinary, false⟩,
     ⟨.census, [.nuts3, .lau], .months 24, .ordinary, false⟩]
  | .occupiedDwellings | .occupancyUse => [⟨.census, [.nuts3], .months 24, .ordinary, false⟩]
  | .households =>
    [⟨.annualStock, [.national], .months 24, .ordinary, false⟩,
     ⟨.multiAnnual, [.nuts3, .lau], .months 24, .ordinary, false⟩]
  | .householdSituation =>
    [⟨.annualStock, [.nuts3], .months 24, .ordinary, false⟩,
     ⟨.census, [.nuts3, .lau], .months 24, .ordinary, false⟩]

/-- Art. 2(31) to (33), Art. 6 and Annex. A year groups year-end stocks and yearly
    flows. Quarterly batches are zero-indexed, so quarter 0 is January to March.
    Grouping observations in a batch does not change their reference periods. -/
inductive Batch where
  | year (y : Nat)
  | quarter (y : Nat) (q : Fin 4)
  deriving DecidableEq, Repr

/-- Art. 6(2) to (5). The year to which the statistics refer, not the year of delivery. -/
def Batch.yearOf : Batch → Nat
  | .year y | .quarter y _ => y

/-- Art. 6(4) and Annex. T is 31 December for annual and longer cycles. For Q we
    take T to be the end of the delivery batch's reference quarter. The Annex does
    not say how to allocate weeks crossing quarter boundaries. -/
def Batch.anchor : Batch → Date
  | .year y => ⟨y, 12, 31⟩
  | .quarter y q => (Migration.RefPeriod.quarter y (q.val + 1)).lastDay

/-- Art. 2(31) to (33) and Annex. A point, an inclusive event period, or a request
    for weeks in a given quarter. No week numbering convention is imposed here. -/
inductive Reference where
  | point (date : Date)
  | period (first last : Date)
  | weeksOf (quarter : Migration.RefPeriod)
  deriving DecidableEq, Repr

/-- Art. 6(4) and Annex, columns 4 and 5. Expand an applicable series into the
    reference dates or periods it describes. A monthly breakdown has three periods
    even though the entire batch shares one transmission date. -/
def references : Series → Batch → List Reference
  | .annualFlow, .year y => [.period ⟨y, 1, 1⟩ ⟨y, 12, 31⟩]
  | .annualStock, .year y | .multiAnnual, .year y | .census, .year y => [.point ⟨y, 12, 31⟩]
  | .quarterlyMonths, .quarter y q =>
    (List.range 3).map fun i =>
      let m := Migration.RefPeriod.month y (3 * q.val + i + 1)
      .period m.firstDay m.lastDay
  | .quarterlyWeeks, .quarter y q => [.weeksOf (.quarter y (q.val + 1))]
  | _, _ => []

/-- Art. 6(2), (3), (5). Census years also carry multi-annual data. -/
def multiAnnualYear (y : Nat) : Bool :=
  decide (2028 ≤ y) && (y % 10 == 1 || y % 10 == 5 || y % 10 == 8)

/-- Art. 6(2), (5). The first census reference date is 31 December 2031. -/
def censusYear (y : Nat) : Bool := decide (2031 ≤ y) && y % 10 == 1

/-- Art. 6(2), (3). No decennial census displaces the multi-annual series. -/
theorem census_also_multi (y : Nat) (h : censusYear y = true) : multiAnnualYear y = true := by
  simp [censusYear] at h
  simp [multiAnnualYear, h.2, show 2028 ≤ y by omega]

/-- Art. 6(1) to (5) and Annex. Calendar test for a series already in the topic's
    rows. Use schedule for actual availability. Only the annual population stocks start in 2027.
    The energy limit of 2035 is confined to the annual row. The separate first
    transmission triggered by database availability is given by firstEnergyDue. -/
def scheduled (topic : Topic) : Series → Batch → Bool
  | .quarterlyMonths, .quarter y _ | .quarterlyWeeks, .quarter y _ => decide (2028 ≤ y)
  | .annualFlow, .year y => decide (2028 ≤ y)
  | .annualStock, .year y =>
    match topic with
    | .basic | .socioeconomic => decide (2027 ≤ y)
    | .energy => decide (2035 ≤ y)
    | _ => decide (2028 ≤ y)
  | .multiAnnual, .year y => multiAnnualYear y
  | .census, .year y => censusYear y
  | _, _ => false

/-- Art. 6(4), (5), Art. 7(1) and Annex. Keep every applicable row, including
    optional components marked as such. Multiple entries may have the same deadline. -/
def schedule (topic : Topic) (b : Batch) (level : Level) : List Row :=
  topic.rows.filter fun r => scheduled topic r.series b && r.levels.contains level

/-- Art. 7(1), Annex note 6. Only mandatory transmissions at the requested level. -/
def required (topic : Topic) (b : Batch) (level : Level) : List Row :=
  (schedule topic b level).filter fun r => !r.voluntary

/-- Art. 6(4), Art. 7(1) and Annex note 6. Exact conditions for a transmission duty. -/
theorem required_iff (t : Topic) (b : Batch) (l : Level) (r : Row) :
    r ∈ required t b l ↔ r ∈ t.rows ∧ scheduled t r.series b = true ∧
      l ∈ r.levels ∧ r.voluntary = false := by
  simp [required, schedule]
  intro _
  exact ⟨fun ⟨v, s, h⟩ => ⟨s, h, v⟩, fun ⟨s, h, v⟩ => ⟨v, s, h⟩⟩

/-- Art. 6(5). Even in the stock transition year there are no quarterly batches. -/
theorem no_early_quarters (t : Topic) (q : Fin 4) (l : Level) (y : Nat) (h : y < 2028) :
    required t (.quarter y q) l = [] := by
  apply List.eq_nil_iff_forall_not_mem.mpr
  intro r hr
  have hs := ((required_iff ..).mp hr).2.1
  cases he : r.series <;> simp [he, scheduled, Nat.not_le.mpr h] at hs

/-- Art. 6(5), Art. 19(4). The annual transmissions agree with the successor coverage
    already used in the migration model, independently of either reading of old Art. 3. -/
theorem migration_handover (y : Nat) :
    scheduled .basic .annualStock (.year y) = Migration.coveredBy2458 .usualResidents y ∧
    scheduled .immigrants .annualFlow (.year y) = Migration.coveredBy2458 .immigrants y ∧
    scheduled .emigrants .annualFlow (.year y) = Migration.coveredBy2458 .emigrants y ∧
    scheduled .acquiredCitizenship .annualFlow (.year y) =
      Migration.coveredBy2458 .acquisitionsOfCitizenship y :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Art. 6(4), Art. 19(4) and Annex. Check the national lags against the migration
    module using the actual mandatory rows, excluding the separate quarterly estimate. -/
theorem migration_lags (y : Nat) (hy : 2028 ≤ y) :
    (required .immigrants (.year y) .national).map (·.lag) =
      (Migration.reg2458DeadlineMonths .immigrants).toList.map Lag.months ∧
    (required .emigrants (.year y) .national).map (·.lag) =
      (Migration.reg2458DeadlineMonths .emigrants).toList.map Lag.months ∧
    (required .acquiredCitizenship (.year y) .national).map (·.lag) =
      (Migration.reg2458DeadlineMonths .acquisitionsOfCitizenship).toList.map Lag.months := by
  simp [required, schedule, Topic.rows, scheduled, hy, Migration.reg2458DeadlineMonths]
  <;> decide

/-! ## Transmission dates and safeguards -/

/-- Art. 7(1) and Annex. Nominal calendar deadlines, before any working-day extension. -/
def dueDates (t : Topic) (b : Batch) (l : Level) (inclusive : Bool := false) : List Date :=
  (required t b l).map fun r =>
    Date.ofDays ((r.lag.period b.yearOf inclusive).lastDay b.anchor)

/-- Art. 7(1) and Annex with Art. 3 of Regulation 1182/71. An alternative calculation
    with weekends, the supplied holidays and the two-working-day minimum. -/
def workingDueDates (holidays : List Date) (t : Topic) (b : Batch) (l : Level)
    (inclusive : Bool := false) : List Date :=
  (required t b l).map fun r =>
    periodEndDate holidays b.anchor (r.lag.period b.yearOf inclusive)

/-- Art. 6(5) and Annex note 7. The first transmission is due within 24 months
    of availability of the national database under Art. 22 of Directive 2024/1275.
    This is a separate trigger, not a way of inferring a reference year or replacing
    all the recurring energy deadlines. No date is inferred without that event. -/
def firstEnergyDue (available : Option Date) : Option Date :=
  available.map (·.addMonths 24)

/-- Art. 5(2), second subparagraph, and Annex note 7. Every energy efficiency
    item transmitted must be available in the national database. -/
def energyWithinDatabase {α : Type} (available : α → Bool) (sent : List α) : Bool :=
  sent.all available

/-- Art. 7(1) and Art. 2(35). Conditions on the initial delivery to Eurostat,
    including verification against the agreed common validation rules. -/
structure Delivery where
  preChecked : Bool
  withMetadata : Bool
  specifiedFormat : Bool
  singleEntryPoint : Bool
  deriving Repr

/-- Art. 7(1). The technical checks are cumulative and distinct from timeliness. -/
def Delivery.compliant (d : Delivery) : Bool :=
  d.preChecked && d.withMetadata && d.specifiedFormat && d.singleEntryPoint

/-- Art. 7(2). Outer calendar limit for a required data set, also for Art. 5(9)
    additional collections. Early publication still requires action without undue delay.
    Absent publication, the ordinary deadline applies. -/
def transmissionLimit (deadline : Date) (publication : Option Date) : Date :=
  match publication with
  | none => deadline
  | some d => if d.addDays 30 < deadline then d.addDays 30 else deadline

/-- Art. 7(2). A national publication can never postpone the original deadline. -/
theorem publication_never_extends (deadline : Date) (publication : Option Date) :
    transmissionLimit deadline publication ≤ deadline := by
  cases publication with
  | none => exact Nat.le_refl _
  | some d =>
    simp only [transmissionLimit]
    split
    · exact Nat.le_of_lt (by assumption)
    · exact Nat.le_refl _

/-- Art. 7(3)(a), (b). A revision of a data set after its initial provision or
    of a relevant series supplied before application. -/
inductive Revision where
  | afterInitial | historicalSeries
  deriving DecidableEq, Repr

/-- Art. 7(3). Both cases require data, metadata and quality reporting within
    fourteen calendar days of revision. Notice of the decision is due without undue delay. -/
def revisionDue (_kind : Revision) (revised : Date) : Date := revised.addDays 14

/-- Art. 3(7) and Annex note 3. Identify the data set supplying the Council figure. -/
def councilSource (t : Topic) (r : Row) : Bool :=
  t == .basic && r.series == .annualStock && r.levels.contains .national && r.lag == .months 6

/-- Art. 3(7) and Art. 7(3). Only compliant point (a) revisions of the designated
    series transmitted strictly before 1 September of the following year qualify. -/
def councilRevision (t : Topic) (r : Row) (y : Nat) (kind : Revision)
    (compliant : Bool) (sent : Date) : Bool :=
  (required t (.year y) .national).contains r && councilSource t r &&
    kind == .afterInitial && compliant && decide (sent < (⟨y + 1, 9, 1⟩ : Date))

/-- Art. 3(7). Eurostat publication deadline for the end-of-year total. -/
def councilPublication (y : Nat) : Date := ⟨y + 1, 9, 30⟩

/-- Art. 10(3). The 18-month standstill for amending country and territory lists
    is triggered strictly above one quarter of the breakdown categories. Inputs
    are counts in the original breakdown and the number affected, respectively. -/
def listStandstill (total affected : Nat) : Bool := decide (total < 4 * affected)

/-- Art. 10(3). Earliest application permitted by this provision alone. -/
def earliestListChange (entry : Date) (total affected : Nat) : Date :=
  if listStandstill total affected then entry.addMonths 18 else entry

/-- Art. 19(6), inserting Art. 10a into Regulation 862/2007. Use the same lists
    for migration statistics from transmissions for reference year 2028. -/
def commonLists (referenceYear : Nat) : Bool := decide (2028 ≤ referenceYear)

/-- Art. 11(6). The reporting cycle is independent of the census and multi-annual years. -/
def qualityReportDue (y : Nat) : Option Date :=
  if 2030 ≤ y ∧ (y % 10 = 0 ∨ y % 10 = 3 ∨ y % 10 = 7) then some ⟨y, 12, 31⟩ else none

/-- Art. 18(1), (2). Necessary ground for an initial or subsequent derogation. -/
inductive Ground where
  | initial (majorAdaptations : Bool)
  | subsequent (sufficientEvidenceAtEnd : Bool)
  deriving Repr

/-- Art. 18(1) to (3). Necessary conditions for a grant, not automatic permission.
    Continuity covers statistics, metadata and quality requirements shared with
    Regulation 1260/2013 or former Art. 3 of Regulation 862/2007. The three-year
    cap applies separately to each grant. -/
def grantConditions (ground : Ground) (months : Nat) (continuity : Bool) : Bool :=
  let justified := match ground with
    | .initial major => major
    | .subsequent evidence => evidence
  justified && decide (0 < months ∧ months ≤ 36) && continuity

/-- Art. 18(3). No duration or evidence can make an interruption permissible. -/
theorem interruption_barred (g : Ground) (n : Nat) : grantConditions g n false = false := by
  simp [grantConditions]

/-- Art. 18(4). Nominal request limits, measured from entry into force of the
    act concerned or back from expiry of an existing derogation respectively. -/
def requestBy (g : Ground) (event : Date) : Date :=
  match g with
  | .initial _ => event.addMonths 3
  | .subsequent _ => Migration.subMonths event 6

/-! ### Art. 17 of 32025R2458: committee procedure -/

/-- Art. 17(1) of 32025R2458: the Commission is assisted by the European Statistical System Committee established by Article 7 of Regulation (EC) No 223/2009, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art17Committee : String := "the European Statistical System Committee established by Article 7 of Regulation (EC) No 223/2009"

/-- Art. 17(2) of 32025R2458: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art17ExaminationProcedure : Bool := true

/-- Art. 17(2) of 32025R2458: no provision that a missing opinion bars adoption. -/
def art17NoOpinionBars : Bool := false

end EuLaw.Statistics.PopulationHousing
