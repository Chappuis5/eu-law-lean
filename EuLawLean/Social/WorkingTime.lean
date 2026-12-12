import EuLawLean.Time.Calendar
/-!
# Directive 2003/88/EC: working time

Source: Directive 2003/88/EC of 4 November 2003 concerning certain aspects of the organisation
of working time, OJ L 299, 18.11.2003, p. 9, text retrieved from CELLAR on 10 December 2026
(<http://publications.europa.eu/resource/celex/32003L0088>). The Directive has never been
amended: the only consolidated version is 02003L0088-20031118. Pending, not modelled: the
Commission's consultations of the social partners on a right to disconnect and fair telework
(second stage launched 25 July 2025) and on a Quality Jobs Act (second stage launched 20 July
2026, until 28 September 2026); no legislative proposal amending the Directive had been adopted
by the Commission at 10 December 2026 as far as could be verified.

Checked figures:
* Art. 3: minimum daily rest of 11 consecutive hours per 24-hour period.
* Art. 4: where the working day is longer than six hours, a rest break, whose details (including
  duration) are laid down by collective agreement or national legislation.
* Art. 5: per each seven-day period, a minimum uninterrupted rest of 24 hours plus the 11 hours'
  daily rest; 24 hours may be applied if objective, technical or work organisation conditions so
  justify. Art. 16(a): reference period of at most 14 days.
* Art. 6(b): the average working time for each seven-day period, including overtime, does not
  exceed 48 hours. Art. 16(b): reference period of at most four months; paid annual leave and
  sick leave are not included or are neutral. Arts. 17(3), 18 and 19: derogations up to six
  months, and up to 12 months by collective agreement for objective or technical reasons.
  Art. 22(1): the individual opt-out from Art. 6.
* Art. 7: paid annual leave of at least four weeks; no allowance in lieu except where the
  employment relationship is terminated (Art. 7(2)).
* Art. 8: normal hours of night workers do not exceed an average of eight hours in any 24-hour
  period (a); night workers with special hazards or heavy strain do not work more than eight
  hours in any 24-hour period during which they perform night work (b). Art. 16(c): the
  reference period is set by the Member State; the minimum weekly rest of 24 hours falling in it
  is not included in the calculation of the average.

Case law of the Court of Justice:
* C-303/98 SIMAP and C-151/02 Jaeger: on-call time with physical presence at the workplace is
  working time in its entirety, inactive periods included.
* C-518/15 Matzak, C-344/19 Radiotelevizija Slovenija and C-580/19 Stadt Offenbach: stand-by
  time elsewhere is working time where the constraints imposed (for example an 8-minute response
  time in Matzak) very significantly affect the worker's ability to manage his free time; this
  overall assessment is an input here. C-107/19 Dopravní podnik: a break during which the worker
  must be ready to respond within two minutes is working time.
* C-306/16 Maio Marques da Rosa: the weekly rest can fall on any day of each seven-day period.
  C-477/21 MÁV-START: the daily rest is granted in addition to the weekly rest, never absorbed by
  it (hence the 35 hours modelled for Art. 5).
* C-55/18 CCOO: Member States must require employers to set up an objective, reliable and
  accessible system for recording each worker's daily working time.
* C-214/10 KHS: a national rule limiting the carry-over of leave not taken because of long-term
  sickness to 15 months after the end of the reference year is compatible with Art. 7; the
  carry-over period must substantially exceed the reference period. C-337/10 Neidel: nine months
  is too short. C-684/16 Max-Planck and C-619/16 Kreuziger: leave not taken lapses only if the
  employer has, diligently and transparently, enabled and encouraged the worker to take it.

## Model

A schedule is a sequence of periods (work, on-call at the workplace, stand-by with or without
significant constraints, rest, paid leave, sick leave), each with a duration in minutes, from
minute `start`. Seven-day periods run from `start`.

## Assumptions

* Art. 3: for each start of a working block whose following 24 hours are in the schedule, those
  24 hours contain a non-working run of at least 11 hours (rolling window from each start of
  work). Leave periods count as non-working time.
* Art. 4: a working day is the working time between two non-working runs of at least 11 hours;
  a non-working run of at least `minBreak` minutes inside the day is a break. `minBreak` is set
  by national law or collective agreement (default 1 minute: the Directive sets no duration).
* Art. 5: each full seven-day period contains a non-working run of at least 35 hours (24 if
  justified), counting only the part inside the period. With the 14-day reference period, each
  full 14-day period contains runs that give at least two such rests, a run counting once per
  full 35 hours.
* Art. 6: the reference period is a number of full weeks (four months: 17 weeks; six months: 26;
  12 months: 52), fixed (consecutive blocks from `start`) or rolling. Neutralisation: leave
  periods are recorded as calendar time and removed from the length of the reference period;
  the average is compared with 48 hours by cross-multiplication, without rounding.
* Art. 8: the night worker status (Art. 2(4)) is an input; the night-work average uses
  consecutive reference periods of `nightRefDays` days from `start`, removing 24 hours per full
  seven days (Art. 16(c)); Art. 8(b) is checked per working day (as for Art. 4).

Not modelled: Art. 2 definitions of night time, Arts. 9 to 13 (health assessment, patterns of
work), the derogations of Arts. 14 to 21 other than the reference periods, and the conditions
attached to the opt-out of Art. 22(1)(a) to (e).
-/

namespace EuLaw.Social.WorkingTime

/-! ## Limits, in minutes -/

/-- Art. 3: 11 hours. -/
def dailyRest : Nat := 660
/-- Art. 4: six hours. -/
def breakThreshold : Nat := 360
/-- Art. 5: 24 hours plus the 11 hours of daily rest. -/
def weeklyRest : Nat := 2100
/-- Art. 5, second subparagraph: 24 hours. -/
def weeklyRestJustified : Nat := 1440
/-- Art. 6(b): 48 hours. -/
def weeklyMax : Nat := 2880
/-- Art. 8: eight hours. -/
def nightMax : Nat := 480
/-- One day. -/
def day : Nat := 1440
/-- Seven days. -/
def week : Nat := 10080

/-! ## Schedules -/

/-- What the worker is doing. -/
inductive Kind where
  | work
  /-- On call with physical presence at the workplace (SIMAP, Jaeger). -/
  | onCallAtWorkplace
  /-- Stand-by elsewhere; `true` if the constraints very significantly affect the worker's
      ability to manage free time (Matzak, C-344/19, C-580/19). -/
  | standby (significantConstraints : Bool)
  | rest
  | paidLeave
  | sickLeave
  deriving DecidableEq, Repr

/-- Art. 2(1) as interpreted by the Court: working time. -/
def Kind.isWorkingTime : Kind → Bool
  | .work => true
  | .onCallAtWorkplace => true
  | .standby c => c
  | _ => false

/-- Art. 16(b): periods neutral in the average. -/
def Kind.isNeutral : Kind → Bool
  | .paidLeave => true
  | .sickLeave => true
  | _ => false

/-- One period of the schedule. -/
structure Period where
  kind : Kind
  /-- Minutes. -/
  duration : Nat
  deriving DecidableEq, Repr

/-- Working time for `m` minutes. -/
def work (m : Nat) : Period := ⟨.work, m⟩
/-- Rest for `m` minutes. -/
def rest (m : Nat) : Period := ⟨.rest, m⟩
/-- On call at the workplace for `m` minutes. -/
def onCall (m : Nat) : Period := ⟨.onCallAtWorkplace, m⟩
/-- Stand-by for `m` minutes. -/
def standby (constrained : Bool) (m : Nat) : Period := ⟨.standby constrained, m⟩
/-- Paid leave for `m` minutes. -/
def leave (m : Nat) : Period := ⟨.paidLeave, m⟩
/-- Sick leave for `m` minutes. -/
def sick (m : Nat) : Period := ⟨.sickLeave, m⟩

/-- A worker's schedule. -/
structure Schedule where
  start : Nat := 0
  periods : List Period

/-- Each period with its start minute. -/
def timeline : Nat → List Period → List (Nat × Period)
  | _, [] => []
  | t, p :: ps => (t, p) :: timeline (t + p.duration) ps

/-- Minute at which the periods end. -/
def endOf : Nat → List Period → Nat
  | t, [] => t
  | t, p :: ps => endOf (t + p.duration) ps

/-- A run of working (`true`) or non-working time: kind, start, length. -/
abbrev Run := Bool × Nat × Nat

/-- Merges adjacent periods into runs of working and non-working time. -/
def runs : List (Nat × Period) → List Run
  | [] => []
  | (t, p) :: rest =>
    match runs rest with
    | (b, _, len) :: more =>
      if b = p.kind.isWorkingTime then (b, t, p.duration + len) :: more
      else (p.kind.isWorkingTime, t, p.duration) :: (b, t + p.duration, len) :: more
    | [] => [(p.kind.isWorkingTime, t, p.duration)]

/-- The part of `[s, s + len)` inside `[lo, hi)`. -/
def overlap (lo hi s len : Nat) : Nat := min (s + len) hi - max s lo

/-- Minutes of a period selected by `f` inside `[lo, hi)`. -/
def minutesIn (f : Kind → Bool) (lo hi : Nat) (s : Nat × Period) : Nat :=
  if f s.2.kind then overlap lo hi s.1 s.2.duration else 0

/-- Longest non-working run inside `[lo, hi)`. -/
def longestRest (rs : List Run) (lo hi : Nat) : Nat :=
  rs.foldl (fun m r => if r.1 then m else max m (overlap lo hi r.2.1 r.2.2)) 0

/-! ## Parameters and infringements -/

/-- Art. 19: maximum reference periods for Art. 6, in full weeks. -/
inductive RefPeriod where
  /-- Art. 16(b): four months. -/
  | fourMonths
  /-- Arts. 17(3), 18, 19 first subparagraph: six months. -/
  | sixMonths
  /-- Art. 19 second subparagraph: 12 months, by collective agreement. -/
  | twelveMonths
  deriving DecidableEq, Repr

/-- Full weeks in the reference period, rounded down (17 weeks = 119 days ≤ four months). -/
def RefPeriod.weeks : RefPeriod → Nat
  | .fourMonths => 17
  | .sixMonths => 26
  | .twelveMonths => 52

/-- National choices and the worker's situation. -/
structure Params where
  /-- Art. 4: minimum break set by national law or collective agreement. -/
  minBreak : Nat := 1
  /-- Art. 5, second subparagraph: objective reasons justify 24 hours. -/
  weeklyRestJustified : Bool := false
  /-- Art. 16(a): 14-day reference period for Art. 5. -/
  weeklyRef14 : Bool := false
  /-- Art. 6 reference period. -/
  refPeriod : RefPeriod := .fourMonths
  /-- Art. 6: rolling (`true`) or fixed reference periods. -/
  rolling : Bool := true
  /-- Art. 22: the worker has agreed to work more than 48 hours. -/
  optOut : Bool := false
  /-- Art. 2(4): night worker. -/
  nightWorker : Bool := false
  /-- Art. 8(b): special hazards or heavy physical or mental strain. -/
  heavyStrain : Bool := false
  /-- Art. 16(c): reference period for the night-work average, in days. -/
  nightRefDays : Nat := 7
  /-- C-55/18 CCOO: an objective, reliable and accessible recording system exists. -/
  recording : Bool := true
  deriving Repr

/-- An infringement; times are minutes from the origin. -/
inductive Infringement where
  /-- Art. 3: the 24 hours after `t` contain no 11-hour rest (longest rest in minutes). -/
  | dailyRest (t longest : Nat)
  /-- Art. 4: working day starting at `t` with `worked` minutes and no break. -/
  | noBreak (t worked : Nat)
  /-- Art. 5: no weekly rest in the seven-day (or 14-day) period starting at `t`. -/
  | weeklyRest (t : Nat)
  /-- Art. 6: average above 48 hours in the reference period starting at `t`. -/
  | averageWeekly (t worked neutral : Nat)
  /-- Art. 8(a): night-work average above eight hours in the period starting at `t`. -/
  | nightAverage (t worked : Nat)
  /-- Art. 8(b): more than eight hours in the working day starting at `t`. -/
  | nightHeavy (t worked : Nat)
  /-- C-55/18 CCOO: no recording system. -/
  | noRecording
  deriving DecidableEq, Repr

/-! ## Art. 3: daily rest -/

/-- Starts of working runs. -/
def workStarts (rs : List Run) : List Nat := (rs.filter (·.1)).map (·.2.1)

/-- Art. 3 infringements. -/
def dailyRestInfringements (rs : List Run) (finish : Nat) : List Infringement :=
  (workStarts rs).filterMap fun t =>
    if t + day ≤ finish ∧ longestRest rs t (t + day) < dailyRest then
      some (.dailyRest t (longestRest rs t (t + day)))
    else none

/-! ## Art. 4 and Art. 8(b): working days -/

/-- A working day: start, working minutes, whether it has a break. -/
structure WorkDay where
  start : Nat
  worked : Nat
  hasBreak : Bool
  deriving DecidableEq, Repr

/-- Splits the runs into working days at each non-working run of at least 11 hours. -/
def workDays (minBreak : Nat) : Option WorkDay → List Run → List WorkDay
  | cur, [] => cur.toList
  | cur, (b, t, len) :: rs =>
    if b then
      let d := match cur with
        | some d => { d with worked := d.worked + len }
        | none => ⟨t, len, false⟩
      workDays minBreak (some d) rs
    else if dailyRest ≤ len then cur.toList ++ workDays minBreak none rs
    else
      workDays minBreak (cur.map fun d => { d with hasBreak := d.hasBreak || decide (minBreak ≤ len) }) rs

/-- Art. 4 infringements. -/
def breakInfringements (ds : List WorkDay) : List Infringement :=
  ds.filterMap fun d =>
    if breakThreshold < d.worked ∧ d.hasBreak = false then some (.noBreak d.start d.worked) else none

/-! ## Art. 5: weekly rest -/

/-- Art. 5 infringements. -/
def weeklyRestInfringements (p : Params) (rs : List Run) (start finish : Nat) :
    List Infringement :=
  let min := if p.weeklyRestJustified then weeklyRestJustified else weeklyRest
  let len := if p.weeklyRef14 then 2 * week else week
  (List.range ((finish - start) / len)).filterMap fun i =>
    let lo := start + i * len
    let hi := lo + len
    let ok := if p.weeklyRef14 then
        2 ≤ rs.foldl (fun n r => if r.1 then n else n + overlap lo hi r.2.1 r.2.2 / min) 0
      else min ≤ longestRest rs lo hi
    if ok then none else some (.weeklyRest lo)

/-! ## Art. 6: average weekly working time -/

/-- Working and neutral minutes of one seven-day period. -/
structure WeekData where
  worked : Nat
  neutral : Nat
  deriving DecidableEq, Repr

/-- Art. 6(b) with Art. 16(b): `worked` minutes over `k` weeks with `neutral` minutes of leave
    give an average of at most 48 hours per seven days. Exact: `worked / (k × week − neutral)
    ≤ 48 hours / week`, cross-multiplied. -/
def averageOk (worked neutral k : Nat) : Bool := worked * week ≤ weeklyMax * (k * week - neutral)

/-- The average per seven days, in minutes, rounded down (for display). -/
def average (worked neutral k : Nat) : Nat := worked * week / (k * week - neutral)

/-- The seven-day periods of a schedule (full periods only). -/
def weekData (start finish : Nat) (tl : List (Nat × Period)) : List WeekData :=
  (List.range ((finish - start) / week)).map fun i =>
    let lo := start + i * week
    ⟨(tl.map (minutesIn Kind.isWorkingTime lo (lo + week))).sum,
     (tl.map (minutesIn Kind.isNeutral lo (lo + week))).sum⟩

/-- Starts (week indices) of the reference periods of `k` weeks among `n` weeks. -/
def windows (rolling : Bool) (k n : Nat) : List Nat :=
  if rolling then List.range (n + 1 - k) else (List.range (n / k)).map (· * k)

/-- Art. 6 infringements on weekly data. -/
def averageInfringements (start : Nat) (rolling : Bool) (k : Nat) (ws : List WeekData) :
    List Infringement :=
  (windows rolling k ws.length).filterMap fun i =>
    let w := ((ws.drop i).take k).map (·.worked) |>.sum
    let n := ((ws.drop i).take k).map (·.neutral) |>.sum
    if averageOk w n k then none else some (.averageWeekly (start + i * week) w n)

/-! ## Art. 8(a): night work -/

/-- Art. 8(a) with Art. 16(c): `worked` minutes over `days` days, removing 24 hours per full
    seven days, average at most 8 hours per 24 hours. -/
def nightOk (worked days : Nat) : Bool := worked * day ≤ nightMax * (days * day - days / 7 * day)

/-- Art. 8 infringements. -/
def nightInfringements (p : Params) (start finish : Nat) (tl : List (Nat × Period))
    (ds : List WorkDay) : List Infringement :=
  if p.nightWorker = false then [] else
  let len := p.nightRefDays * day
  ((List.range (if len = 0 then 0 else (finish - start) / len)).filterMap fun i =>
    let lo := start + i * len
    let w := (tl.map (minutesIn Kind.isWorkingTime lo (lo + len))).sum
    if nightOk w p.nightRefDays then none else some (.nightAverage lo w)) ++
  (if p.heavyStrain then
    ds.filterMap fun d => if nightMax < d.worked then some (.nightHeavy d.start d.worked) else none
  else [])

/-! ## The checker -/

/-- All infringements of a schedule. -/
def infringements (p : Params) (s : Schedule) : List Infringement :=
  let tl := timeline s.start s.periods
  let finish := endOf s.start s.periods
  let rs := runs tl
  let ds := workDays p.minBreak none rs
  (if p.recording then [] else [.noRecording]) ++
  dailyRestInfringements rs finish ++
  breakInfringements ds ++
  weeklyRestInfringements p rs s.start finish ++
  (if p.optOut then [] else
    averageInfringements s.start p.rolling p.refPeriod.weeks (weekData s.start finish tl)) ++
  nightInfringements p s.start finish tl ds

/-- The schedule complies with Arts. 3 to 6 and 8 (and the CCOO recording obligation). -/
def compliant (p : Params) (s : Schedule) : Bool := (infringements p s).isEmpty

/-! ## Art. 7: annual leave -/

/-- Art. 7(1): at least four weeks of paid annual leave, in days, for a worker working
    `daysPerWeek` days a week (pro rata for part-time work). -/
def minimumLeaveDays (daysPerWeek : Nat) : Nat := 4 * daysPerWeek

/-- Art. 7(2): an allowance in lieu is allowed only on termination of the employment. -/
def allowanceInLieuAllowed (terminated : Bool) : Bool := terminated

/-- Verdict on a national limit to the carry-over of leave not taken because of sickness. -/
inductive CarryOver where
  /-- C-214/10 KHS: 15 months or more. -/
  | compatible
  /-- Not substantially longer than the 12-month reference period (C-214/10, para. 38;
      C-337/10 Neidel: nine months). -/
  | incompatible
  /-- 13 or 14 months: not decided by the Court. -/
  | unsettled
  deriving DecidableEq, Repr

/-- Carry-over period, in months after the end of the leave year. -/
def carryOver (months : Nat) : CarryOver :=
  if 15 ≤ months then .compatible else if months ≤ 12 then .incompatible else .unsettled

/-- Leave not taken at the end of a leave year. -/
structure UntakenLeave where
  /-- C-684/16, C-619/16: the employer enabled, encouraged and informed the worker. -/
  employerEnabled : Bool
  /-- The worker could not take the leave because of sickness (C-350/06 Schultz-Hoff). -/
  sick : Bool
  /-- Months since the end of the leave year. -/
  monthsElapsed : Nat
  /-- National carry-over limit for sick workers, in months after the end of the leave year. -/
  nationalLimit : Option Nat
  deriving Repr

/-- Whether untaken leave has lapsed. -/
def lapsed (u : UntakenLeave) : Bool :=
  if u.sick then
    match u.nationalLimit with
    | some m => carryOver m = .compatible ∧ m ≤ u.monthsElapsed
    | none => false
  else u.employerEnabled

/-! ## Theorems -/

/-- C-303/98 SIMAP, C-151/02 Jaeger: on-call time at the workplace is working time, whatever
    the share of inactivity. -/
theorem onCall_working : Kind.isWorkingTime .onCallAtWorkplace = true := rfl

/-- C-518/15 Matzak: stand-by with constraints very significantly affecting free time is
    working time; without such constraints it is rest. -/
theorem standby_working (c : Bool) : (Kind.standby c).isWorkingTime = c := rfl

/-- Without leave, the average is at most 48 hours iff the total is at most 48 hours times the
    number of weeks. -/
theorem averageOk_iff (worked k : Nat) : averageOk worked 0 k = true ↔ worked ≤ weeklyMax * k := by
  unfold averageOk
  simp only [Nat.sub_zero, decide_eq_true_eq]
  rw [← Nat.mul_assoc]
  exact ⟨fun h => Nat.le_of_mul_le_mul_right h (by decide), fun h => Nat.mul_le_mul_right _ h⟩

/-- When the check passes, the displayed (rounded down) average is at most 48 hours. -/
theorem average_le (worked neutral k : Nat) (h : averageOk worked neutral k = true) :
    average worked neutral k ≤ weeklyMax := by
  unfold averageOk at h
  unfold average
  have h' : worked * week ≤ (k * week - neutral) * weeklyMax := by
    simp only [decide_eq_true_eq] at h; rw [Nat.mul_comm (k * week - neutral)]; exact h
  exact Nat.div_le_of_le_mul h'

/-- Art. 6(b): less work over the same reference period, with the same neutral time, keeps the
    average within 48 hours. -/
theorem averageOk_mono {w w' : Nat} (n k : Nat) (h : w' ≤ w) :
    averageOk w n k = true → averageOk w' n k = true := by
  unfold averageOk
  simp only [decide_eq_true_eq]
  intro hw
  exact Nat.le_trans (Nat.mul_le_mul_right _ h) hw

/-- Pointwise relation between two lists. -/
inductive Forall2 {α β : Type} (R : α → β → Prop) : List α → List β → Prop
  | nil : Forall2 R [] []
  | cons {a b l₁ l₂} : R a b → Forall2 R l₁ l₂ → Forall2 R (a :: l₁) (b :: l₂)

theorem Forall2.length {α β : Type} {R : α → β → Prop} {l' : List α} {l : List β}
    (h : Forall2 R l' l) : l'.length = l.length := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [ih]

theorem Forall2.drop {α β : Type} {R : α → β → Prop} {l' : List α} {l : List β}
    (h : Forall2 R l' l) : ∀ n, Forall2 R (l'.drop n) (l.drop n) := by
  induction h with
  | nil => intro n; cases n <;> exact .nil
  | cons hab h ih =>
    intro n
    cases n with
    | zero => exact .cons hab h
    | succ n => exact ih n

theorem Forall2.take {α β : Type} {R : α → β → Prop} {l' : List α} {l : List β}
    (h : Forall2 R l' l) : ∀ n, Forall2 R (l'.take n) (l.take n) := by
  induction h with
  | nil => intro n; cases n <;> exact .nil
  | cons hab _ ih =>
    intro n
    cases n with
    | zero => exact .nil
    | succ n => exact .cons hab (ih n)

theorem sum_map_le {α β : Type} {R : α → β → Prop} (f : α → Nat) (g : β → Nat)
    (hfg : ∀ a b, R a b → f a ≤ g b) {l' : List α} {l : List β} (h : Forall2 R l' l) :
    (l'.map f).sum ≤ (l.map g).sum := by
  induction h with
  | nil => simp
  | cons hab _ ih => simp only [List.map_cons, List.sum_cons]; have := hfg _ _ hab; omega

theorem sum_map_eq {α β : Type} {R : α → β → Prop} (f : α → Nat) (g : β → Nat)
    (hfg : ∀ a b, R a b → f a = g b) {l' : List α} {l : List β} (h : Forall2 R l' l) :
    (l'.map f).sum = (l.map g).sum := by
  induction h with
  | nil => simp
  | cons hab _ ih => simp only [List.map_cons, List.sum_cons]; rw [hfg _ _ hab, ih]

/-- Weekly data compared: less work, same neutral time. -/
def WeekLe (a b : WeekData) : Prop := a.worked ≤ b.worked ∧ a.neutral = b.neutral

/-- Art. 6, monotonicity: less work in every week (same leave) never creates an infringement of
    the 48-hour average. -/
theorem averageInfringements_mono (start : Nat) (rolling : Bool) (k : Nat)
    {ws' ws : List WeekData} (h : Forall2 WeekLe ws' ws) :
    averageInfringements start rolling k ws = [] → averageInfringements start rolling k ws' = [] := by
  unfold averageInfringements
  rw [h.length]
  simp only [List.filterMap_eq_nil_iff]
  intro hall i hi
  have hi' := hall i hi
  have hd := (h.drop i).take k
  have hw := sum_map_le (fun a : WeekData => a.worked) (fun b : WeekData => b.worked)
    (fun _ _ hab => hab.1) hd
  have hn := sum_map_eq (fun a : WeekData => a.neutral) (fun b : WeekData => b.neutral)
    (fun _ _ hab => hab.2) hd
  split at hi'
  · rename_i hok
    rw [hn]
    split
    · rfl
    · rename_i hno; exact absurd (averageOk_mono _ _ hw hok) hno
  · simp at hi'

/-- `p'` is `p`, or `p` is working time and `p'` is the same period as rest. -/
def Lighter (p' p : Period) : Prop :=
  p' = p ∨ (p.kind.isWorkingTime = true ∧ p' = { p with kind := .rest })

theorem Lighter.duration {p' p : Period} (h : Lighter p' p) : p'.duration = p.duration := by
  rcases h with h | ⟨_, h⟩ <;> subst h <;> rfl

theorem timeline_lighter {l' l : List Period} (h : Forall2 Lighter l' l) (t : Nat) :
    Forall2 (fun s' s => s'.1 = s.1 ∧ Lighter s'.2 s.2) (timeline t l') (timeline t l) := by
  induction h generalizing t with
  | nil => exact .nil
  | cons hw _ ih =>
    simp only [timeline, hw.duration]
    exact .cons ⟨rfl, hw⟩ (ih _)

theorem endOf_lighter {l' l : List Period} (h : Forall2 Lighter l' l) (t : Nat) :
    endOf t l' = endOf t l := by
  induction h generalizing t with
  | nil => rfl
  | cons hw _ ih => simp only [endOf, hw.duration, ih]

theorem weekData_lighter {l' l : List Period} (h : Forall2 Lighter l' l) (start finish : Nat) :
    Forall2 WeekLe (weekData start finish (timeline start l'))
      (weekData start finish (timeline start l)) := by
  unfold weekData
  generalize List.range ((finish - start) / week) = is
  induction is with
  | nil => exact .nil
  | cons i is ih =>
    refine .cons ⟨?_, ?_⟩ ih
    · refine sum_map_le _ _ ?_ (timeline_lighter h start)
      intro s' s ⟨h1, h2⟩
      rcases h2 with e | ⟨hw, e⟩
      · rw [Prod.ext h1 e]; exact Nat.le_refl _
      · simp [minutesIn, e, Kind.isWorkingTime]
    · refine sum_map_eq _ _ ?_ (timeline_lighter h start)
      intro s' s ⟨h1, h2⟩
      rcases h2 with e | ⟨hw, e⟩
      · rw [Prod.ext h1 e]
      · have : s.2.kind.isNeutral = false := by
          revert hw; cases s.2.kind <;> simp [Kind.isWorkingTime, Kind.isNeutral]
        simp only [minutesIn, e, this]; rfl

/-- Art. 6, monotonicity on schedules: turning working periods into rest (same timeline) never
    creates an infringement of the 48-hour average. -/
theorem average_schedule_mono (p : Params) (s s' : Schedule) (hs : s'.start = s.start)
    (h : Forall2 Lighter s'.periods s.periods) :
    averageInfringements s.start p.rolling p.refPeriod.weeks
        (weekData s.start (endOf s.start s.periods) (timeline s.start s.periods)) = [] →
      averageInfringements s'.start p.rolling p.refPeriod.weeks
        (weekData s'.start (endOf s'.start s'.periods) (timeline s'.start s'.periods)) = [] := by
  rw [hs, endOf_lighter h]
  exact averageInfringements_mono _ _ _ (weekData_lighter h _ _)

/-- Art. 8(a): less night work never breaks the average. -/
theorem nightOk_mono {w w' : Nat} (d : Nat) (h : w' ≤ w) : nightOk w d = true → nightOk w' d = true := by
  unfold nightOk
  simp only [decide_eq_true_eq]
  intro hw
  exact Nat.le_trans (Nat.mul_le_mul_right _ h) hw

/-- Art. 8(a): over one week, a night worker may work 48 hours (6 × 8 hours, the weekly rest day
    being excluded), not more. -/
theorem night_week : nightOk 2880 7 = true ∧ nightOk 2881 7 = false := by decide

/-- C-214/10 KHS and C-337/10 Neidel. -/
theorem carryOver_cases : carryOver 15 = .compatible ∧ carryOver 9 = .incompatible ∧
    carryOver 12 = .incompatible ∧ carryOver 14 = .unsettled := by decide

/-- C-684/16 Max-Planck: leave of a worker who was not enabled to take it never lapses, unless
    the worker was sick and a compatible carry-over period has elapsed. -/
theorem not_enabled_no_lapse (u : UntakenLeave) (h : u.employerEnabled = false)
    (hs : u.sick = false) : lapsed u = false := by
  simp [lapsed, h, hs]

/-- Art. 19: the reference periods only lengthen with the derogations. -/
theorem refPeriods_ordered :
    RefPeriod.fourMonths.weeks ≤ RefPeriod.sixMonths.weeks ∧
    RefPeriod.sixMonths.weeks ≤ RefPeriod.twelveMonths.weeks ∧
    RefPeriod.fourMonths.weeks * 7 ≤ 120 := by decide

/-! ### Art. 28 of 32003L0088: entry into force -/

/-- Art. 28 of 32003L0088: entry into force on 2 August 2004, that is 2 August 2004. -/
def art28EntryIntoForce : EuLaw.Time.Date := ⟨2004, 8, 2⟩

/-- Art. 29 of 32003L0088: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art29Addressees : List String := ["Member States"]

end EuLaw.Social.WorkingTime
