import EuLawLean.Social.WorkingTime
import EuLawLean.Social.DrivingTime
import EuLawLean.Time.Calendar

/-!
# Directive 2002/15/EC: working time in mobile road transport

Source: Directive 2002/15/EC of the European Parliament and of the Council of 11 March 2002 on
the organisation of the working time of persons performing mobile road transport activities,
OJ L 80, 23.3.2002, p. 35, ELI <http://data.europa.eu/eli/dir/2002/15/oj>, text retrieved from
CELLAR on 11 December 2026 (<http://publications.europa.eu/resource/celex/32002L0015>). CELLAR
lists a single consolidated version, 02002L0015-20020323 (the date of publication), but does not
serve it (HTTP 404), so the original text was used. The Directive has not been amended.

References to other acts in the text are read as follows:
* Regulation (EEC) No 3820/85 (Arts. 2(1), 2(4), 4(a), 5(1), 6): Art. 28 of Regulation (EC)
  No 561/2006 repeals it and replaces it by Regulation 561/2006, modelled in
  `EuLaw.Social.DrivingTime`. Regulation 561/2006 itself refers back to this Directive: its
  Art. 4(e) defines "other work" as all working time under Art. 3(a) of this Directive except
  driving, and its Art. 6(2) requires that weekly driving does not result in the maximum weekly
  working time of this Directive being exceeded.
* Directive 93/104/EC (Arts. 2(2), 2(3)): Art. 27(2) of Directive 2003/88/EC, modelled in
  `EuLaw.Social.WorkingTime`, says that references to it are read as references to Directive
  2003/88/EC. Art. 20(1) of Directive 2003/88 disapplies its Arts. 3, 4, 5 and 8 for mobile
  workers (who keep a right to adequate rest).

Checked figures:
* Art. 2(1): mobile workers of undertakings established in a Member State, in road transport
  activities covered by Regulation 561/2006 or, failing that, by the AETR Agreement; self-employed
  drivers from 23 March 2009.
* Art. 3(a) to (e): working time, periods of availability, workstation, mobile worker,
  self-employed driver (six criteria; drivers who do not meet them are treated as mobile
  workers). Art. 3(g): a week runs from 00.00 on Monday to 24.00 on Sunday. Art. 3(h): night time
  is a period of at least four hours, defined by national law, between 00.00 and 07.00.
* Art. 4(a): average weekly working time at most 48 hours; the maximum weekly working time may
  be 60 hours only if an average of 48 hours over four months is not exceeded. Art. 4(b): working
  time for different employers is added up.
* Art. 5(1): no more than six consecutive hours of work without a break; a break of at least 30
  minutes if working hours total between six and nine hours, of at least 45 minutes above nine
  hours. Art. 5(2): breaks may be split into periods of at least 15 minutes each.
* Art. 7(1): if night work is performed, the daily working time does not exceed ten hours in each
  24-hour period. Art. 7(2): Commission assessment by 23 March 2007.
* Art. 8(1): derogations from Arts. 4 and 7 by collective agreement (or by law after
  consultation). Art. 8(2): the reference period for the 48-hour average may not exceed six
  months.
* Art. 9(b): working time is recorded, records are kept for at least two years after the end of
  the period covered, the employer records the working time of mobile workers and gives copies on
  request.
* Art. 14(1): transposition by 23 March 2005. Art. 15: entry into force on the day of publication
  (23 March 2002).

## Model

A log is a sequence of entries (a task of Art. 3 and a duration in minutes), starting at minute
`start` counted from 00.00 on Monday of week 0, as in `EuLaw.Social.DrivingTime`. Each task is
classified by Art. 3 as working time, period of availability, break or rest, or (for
self-employed drivers) excluded general administrative work. The checker reports infringements
of Arts. 4, 5, 7 and 9; Art. 6 (rest periods) is checked by the rest rules of Regulation
561/2006 on the log converted to tachograph activities.

## Assumptions

* Art. 3(a) and (b): a waiting period is a period of availability only if the worker is not
  required to remain at the workstation and its foreseeable duration is known in advance;
  any other waiting period is working time (the "in particular" example of Art. 3(a)(1), second
  indent: waiting for loading or unloading of unknown duration). Accompanying a vehicle on a
  ferry or train, waiting at frontiers and waiting due to traffic prohibitions are waiting
  periods with `requiredAtWorkstation = false`, so they are availability when their duration is
  known in advance. The time of a team driver sitting next to the driver or on the couchette
  while the vehicle moves is always availability (second indent of Art. 3(b), which has no
  advance-knowledge condition).
* Art. 3(a)(2): general administrative work not directly linked to the specific transport
  operation is excluded from the working time of self-employed drivers only; for mobile workers
  it is working time (they are at the workstation, at the disposal of the employer, exercising
  their functions).
* Art. 3(a), final subparagraph: national rules that compensate or limit periods of availability
  do not make them working time; they are not modelled.
* Art. 4(a): weekly working time is measured per calendar week (Art. 3(g)); the 60-hour maximum
  applies to each week; the average is checked over reference periods of `refWeeks` calendar
  weeks (four months: 17 weeks, as in `WorkingTime.RefPeriod.fourMonths`; six months under
  Art. 8(2): 26 weeks), fixed (consecutive blocks from the first week of the log) or rolling.
  Partial first and last weeks count with the work they contain. A log shorter than the
  reference period gets no average check, only the weekly maximum. Art. 4(b): the weekly minutes
  worked for other employers (`otherEmployers`) are added to the weekly totals only; they do not
  enter the daily checks of Arts. 5 and 7. Paid leave and sick leave are
  not neutralised (the Directive has no rule like Art. 16(b) of Directive 2003/88); a schedule
  should record them as rest.
* Art. 8: a derogation from Art. 4 may lengthen the reference period up to six months and may
  raise the 60-hour weekly maximum, but never the 48-hour average (Art. 8(2) keeps "the average
  maximum weekly working time of forty-eight hours"); a derogation from Art. 7 may set a
  different night-work limit. Art. 10: Member States may set stricter limits and shorter
  reference periods. Parameters outside these bounds are reported as a national rule that
  breaches the Directive.
* Art. 5(1): exactly six hours of work need no break; more than six and up to nine hours need
  30 minutes; more than nine hours need 45 minutes. The working hours are totalled per working
  day, the working time between two daily rests, and a daily rest is a rest of at least nine
  hours (reduced daily rest, Art. 4(g) of Regulation 561/2006, applied through Art. 6). A pause
  of at least 15 minutes (Art. 5(2)) counts towards the break only if it interrupts working time,
  that is, if it lies between two periods of work of the same working day; shorter pauses do not
  count. For the six-consecutive-hours rule, any pause of at least 15 minutes ends the run of
  consecutive work; periods of availability (and excluded work) neither count as work nor end
  the run, since Art. 3(b) distinguishes them from breaks.
* Art. 7(1): night work is any working time inside the national night window of a calendar day.
  A working day with night work complies if the working time in the 24 hours from the start of
  the working day (the end of the previous daily rest) is at most ten hours. The compensation for
  night work (second indent) is left to national law and not modelled.
* Art. 9(b): records may be destroyed only after two years from the last day of the period
  covered (`Date.addMonths 24`, with end-of-month clamping).

Not modelled: Art. 1 (purpose), Art. 2(1) third subparagraph (Commission report and proposal on
self-employed drivers, whose outcome is not modelled: the second subparagraph is applied as it
stands), Art. 4(a) third sentence (precedence of the fourth and fifth subparagraphs of
Art. 6(1) of Regulation 3820/85 and of the AETR Agreement, which were not read), the
non-regression clause of Art. 10, Arts. 11 to 13 and 16, the reference requirement of Art. 14(1) second
subparagraph and Art. 14(2).
-/

namespace EuLaw.Social.RoadTransportWorkingTime

open EuLaw.Time (Date)

/-! ## Limits, in minutes -/

/-- Art. 4(a): average weekly working time, 48 hours (the same figure as Art. 6(b) of Directive
    2003/88). -/
def averageLimit : Nat := WorkingTime.weeklyMax
/-- Art. 4(a): maximum weekly working time, 60 hours. -/
def weeklyMaximum : Nat := 3600
/-- Art. 5(1): six consecutive hours. -/
def maxConsecutive : Nat := 360
/-- Art. 5(1): nine hours of work. -/
def nineHours : Nat := 540
/-- Art. 5(1): break of 30 minutes. -/
def shortBreak : Nat := 30
/-- Art. 5(1): break of 45 minutes. -/
def longBreak : Nat := 45
/-- Art. 5(2): each part of a split break, 15 minutes. -/
def breakPart : Nat := 15
/-- Art. 7(1): ten hours of working time in a 24-hour period with night work. -/
def nightDailyLimit : Nat := 600
/-- One day. -/
def day : Nat := 1440
/-- Art. 3(g): a week, Monday 00.00 to Sunday 24.00. -/
def week : Nat := 10080
/-- Art. 3(h): night time lasts at least four hours. -/
def minNightTime : Nat := 240
/-- Art. 3(h): night time ends at 07.00 at the latest. -/
def nightWindowEnd : Nat := 420
/-- Art. 6 with Art. 4(g) of Regulation 561/2006: a daily rest lasts at least nine hours. -/
def dailyRest : Nat := DrivingTime.reducedDailyRest

/-! ## Dates -/

/-- Art. 15: entry into force on the day of publication, OJ L 80 of 23 March 2002. -/
def entryIntoForce : Date := ⟨2002, 3, 23⟩
/-- Art. 14(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2005, 3, 23⟩
/-- Art. 7(2): the Commission assesses the night-work rules by this date. -/
def nightWorkAssessment : Date := ⟨2007, 3, 23⟩
/-- Art. 2(1), second subparagraph: the Directive applies to self-employed drivers from this
    date. -/
def selfEmployedFrom : Date := ⟨2009, 3, 23⟩

/-! ## Art. 2 and Art. 3(d), (e), (f): scope -/

/-- Art. 3(e): the six criteria of a self-employed driver. -/
structure SelfEmployedCriteria where
  /-- Main occupation: carriage of passengers or goods by road for hire or reward, under a
      Community licence or another professional authorisation. -/
  mainOccupation : Bool
  /-- Entitled to work for himself. -/
  worksForHimself : Bool
  /-- Not tied to an employer by an employment contract or another hierarchical relationship. -/
  noEmployer : Bool
  /-- Free to organise the relevant working activities. -/
  freeToOrganise : Bool
  /-- Income depends directly on the profits made. -/
  incomeFromProfits : Bool
  /-- Free to have commercial relations with several customers. -/
  severalCustomers : Bool
  deriving DecidableEq, Repr

/-- Art. 3(e): all six criteria are met. -/
def SelfEmployedCriteria.met (c : SelfEmployedCriteria) : Bool :=
  c.mainOccupation && c.worksForHimself && c.noEmployer && c.freeToOrganise &&
  c.incomeFromProfits && c.severalCustomers

/-- A person performing mobile road transport activities (Art. 3(f)). -/
inductive Person where
  /-- Art. 3(d): a member of the travelling staff, trainees and apprentices included, of an
      undertaking operating road transport services. -/
  | employed (trainee : Bool := false)
  /-- A driver presenting himself as self-employed, with the facts of Art. 3(e). -/
  | driver (c : SelfEmployedCriteria)
  deriving DecidableEq, Repr

/-- Status under the Directive. -/
inductive Status where
  | mobileWorker
  | selfEmployed
  deriving DecidableEq, Repr

/-- Art. 3(e), last subparagraph: a driver who does not meet the criteria has the obligations
    and rights of a mobile worker. -/
def Person.status : Person → Status
  | .employed _ => .mobileWorker
  | .driver c => if c.met then .selfEmployed else .mobileWorker

/-- The facts that decide the scope. -/
structure Situation where
  person : Person
  /-- Art. 2(1): the undertaking is established in a Member State. -/
  establishedInMemberState : Bool
  /-- Art. 2(1): the activity is covered by Regulation 561/2006 or, failing that, the AETR
      Agreement. -/
  coveredActivity : Bool
  date : Date
  deriving DecidableEq, Repr

/-- Art. 2(1): the Directive applies. -/
def inScope (s : Situation) : Bool :=
  s.establishedInMemberState && s.coveredActivity &&
  (s.person.status == .mobileWorker || decide (selfEmployedFrom ≤ s.date))

/-- The working-time regime of a person. -/
inductive Regime where
  /-- This Directive, supplementing Regulation 561/2006 (Art. 2(4)) and taking precedence over
      Directive 2003/88 where more specific (Art. 2(3)). -/
  | roadTransport
  /-- Art. 2(2): Directive 2003/88 (with its Art. 20(1) for mobile workers). -/
  | workingTimeDirective
  /-- Self-employed drivers outside the scope: neither Directive (recitals 7 and 8). -/
  | noWorkingTimeRules
  deriving DecidableEq, Repr

/-- Arts. 2(1) to (3): the regime that applies. -/
def regime (s : Situation) : Regime :=
  if inScope s then .roadTransport
  else match s.person.status with
    | .mobileWorker => .workingTimeDirective
    | .selfEmployed => .noWorkingTimeRules

/-- Art. 2(2) with Art. 20(1) of Directive 2003/88: among Arts. 3 to 8 of Directive 2003/88
    (those modelled in `WorkingTime`), the ones that apply to a mobile worker outside this
    Directive (48-hour average and annual leave); Art. 20(1) adds a right to adequate rest, and
    the other provisions of Directive 2003/88 (recital 7 mentions health assessment of night
    workers) are not covered by this list. -/
def wtdArticlesForMobileWorkers : List Nat := [6, 7]

/-- Art. 6: rest periods are those of Regulation 561/2006, for apprentices and trainees as for
    other mobile workers. -/
def restRulesApply (_trainee : Bool) : Bool := true

/-! ## Art. 3(a), (b): working time and periods of availability -/

/-- What the person is doing. -/
inductive Task where
  /-- Art. 3(a)(1)(i). -/
  | driving
  /-- Art. 3(a)(1)(ii). -/
  | loadingUnloading
  /-- Art. 3(a)(1)(iii). -/
  | assistingPassengers
  /-- Art. 3(a)(1)(iv). -/
  | cleaningMaintenance
  /-- Art. 3(a)(1)(v): safety of vehicle, cargo and passengers, legal obligations of the
      operation (police, customs, immigration formalities). -/
  | safetyOrFormalities
  /-- Any other road transport activity (the list of Art. 3(a)(1) is not exhaustive). -/
  | otherTransportActivity
  /-- Art. 3(a)(2): general administrative work not directly linked to the transport operation. -/
  | generalAdmin
  /-- Waiting: whether the person must stay at the workstation ready to take up normal work, and
      whether the foreseeable duration is known in advance (Art. 3(a)(1) second indent,
      Art. 3(b) first indent; ferry, train, frontier and traffic prohibitions included). -/
  | waiting (requiredAtWorkstation durationKnown : Bool)
  /-- Art. 3(b), second indent: team driving, beside the driver or on the couchette while the
      vehicle is in motion. -/
  | teamPassenger
  /-- A break (Art. 5) or rest (Art. 6), told apart by length. -/
  | pause
  deriving DecidableEq, Repr

/-- The categories of Art. 3. -/
inductive Category where
  | workingTime
  | availability
  | breakOrRest
  /-- Art. 3(a)(2): not working time of a self-employed driver. -/
  | excluded
  deriving DecidableEq, Repr

/-- Art. 3(a) and (b): the category of a task. -/
def Task.category (selfEmployed : Bool) : Task → Category
  | .driving | .loadingUnloading | .assistingPassengers | .cleaningMaintenance
  | .safetyOrFormalities | .otherTransportActivity => .workingTime
  | .generalAdmin => if selfEmployed then .excluded else .workingTime
  | .waiting atWorkstation known => if !atWorkstation && known then .availability else .workingTime
  | .teamPassenger => .availability
  | .pause => .breakOrRest

/-- Art. 3(a): the task is working time. -/
def Task.isWorkingTime (selfEmployed : Bool) (t : Task) : Bool :=
  decide (t.category selfEmployed = .workingTime)

/-- The tachograph activity (Regulation 561/2006, Art. 4(e) and Art. 6(5)) recording a task.
    Excluded work of self-employed drivers is not rest; it is recorded under the availability sign
    here, which only matters for the rest checks, where only rest and non-rest count. -/
def Task.activity (selfEmployed : Bool) (t : Task) : DrivingTime.Activity :=
  match t with
  | .driving => .driving
  | .pause => .rest
  | _ => if t.isWorkingTime selfEmployed then .otherWork else .availability

/-- The task recorded by a tachograph activity. -/
def Task.ofActivity : DrivingTime.Activity → Task
  | .driving => .driving
  | .otherWork => .otherTransportActivity
  | .availability => .waiting false true
  | .rest => .pause

/-! ## Logs -/

/-- One entry of the log. -/
structure Entry where
  task : Task
  /-- Minutes. -/
  duration : Nat
  /-- For rests: where they are taken (used by the rest rules of Regulation 561/2006). -/
  place : DrivingTime.Place := .accommodation
  deriving DecidableEq, Repr

/-- Driving for `m` minutes. -/
def drive (m : Nat) : Entry := ⟨.driving, m, .accommodation⟩
/-- Other road transport work for `m` minutes. -/
def work (m : Nat) : Entry := ⟨.otherTransportActivity, m, .accommodation⟩
/-- Loading or unloading for `m` minutes. -/
def load (m : Nat) : Entry := ⟨.loadingUnloading, m, .accommodation⟩
/-- A period of availability for `m` minutes (duration known in advance, not required at the
    workstation). -/
def avail (m : Nat) : Entry := ⟨.waiting false true, m, .accommodation⟩
/-- Waiting for `m` minutes. -/
def wait (atWorkstation known : Bool) (m : Nat) : Entry := ⟨.waiting atWorkstation known, m, .accommodation⟩
/-- General administrative work for `m` minutes. -/
def admin (m : Nat) : Entry := ⟨.generalAdmin, m, .accommodation⟩
/-- A break or rest for `m` minutes. -/
def pause (m : Nat) (place : DrivingTime.Place := .accommodation) : Entry := ⟨.pause, m, place⟩

/-- A log of activities. -/
structure Log where
  /-- Minute at which the log starts, from 00.00 on Monday of week 0. -/
  start : Nat := 0
  entries : List Entry

/-- Each entry with its start minute. -/
def timeline : Nat → List Entry → List (Nat × Entry)
  | _, [] => []
  | t, e :: es => (t, e) :: timeline (t + e.duration) es

/-- Minute at which the entries end. -/
def endOf : Nat → List Entry → Nat
  | t, [] => t
  | t, e :: es => endOf (t + e.duration) es

/-- Working minutes of an entry. -/
def Entry.working (se : Bool) (e : Entry) : Nat := if e.task.isWorkingTime se then e.duration else 0

/-- Working minutes of an entry starting at `s.1`, inside `[lo, hi)`. -/
def workingIn (se : Bool) (lo hi : Nat) (s : Nat × Entry) : Nat :=
  if s.2.task.isWorkingTime se then WorkingTime.overlap lo hi s.1 s.2.duration else 0

/-- Art. 5(2): a pause long enough to count as (part of) a break. -/
def Entry.isBreakPart (e : Entry) : Bool := e.task = .pause ∧ breakPart ≤ e.duration

/-- Art. 6: a daily rest ends the working day. -/
def Entry.isDailyRest (e : Entry) : Bool := e.task = .pause ∧ dailyRest ≤ e.duration

/-! ## Parameters and infringements -/

/-- National choices and the person's situation. -/
structure Params where
  /-- Art. 3(e): the person is a self-employed driver. -/
  selfEmployed : Bool := false
  /-- Art. 4(a): weekly maximum (60 hours; Art. 10 allows less, Art. 8(1) more). -/
  weeklyLimit : Nat := weeklyMaximum
  /-- Art. 4(a): reference period for the 48-hour average, in calendar weeks. -/
  refWeeks : Nat := WorkingTime.RefPeriod.fourMonths.weeks
  /-- Rolling (`true`) or fixed reference periods. -/
  rolling : Bool := true
  /-- Art. 8(1): a derogation from Art. 4 is in place. -/
  art4Derogation : Bool := false
  /-- Art. 3(h): national night time, minutes after midnight. -/
  nightStart : Nat := 0
  nightEnd : Nat := 240
  /-- Art. 7(1): daily working time with night work (ten hours; Art. 8(1) derogation). -/
  nightLimit : Nat := nightDailyLimit
  /-- Art. 8(1): a derogation from Art. 7 is in place. -/
  art7Derogation : Bool := false
  /-- Art. 4(b): weekly minutes worked for other employers, from the first week of the log. -/
  otherEmployers : List Nat := []
  /-- Art. 9(a): the mobile worker has been informed of the national and internal rules. -/
  informed : Bool := true
  /-- Art. 9(b): the working time is recorded. -/
  recorded : Bool := true
  deriving Repr

/-- Art. 8(2): the longest reference period, in weeks: four months (17 weeks), or six months
    (26 weeks) under a derogation; never the 12 months of Art. 19 of Directive 2003/88. -/
def maxRefWeeks (derogation : Bool) : Nat :=
  if derogation then WorkingTime.RefPeriod.sixMonths.weeks else WorkingTime.RefPeriod.fourMonths.weeks

/-- Arts. 3(h), 4, 7, 8 and 10: the national parameters are within what the Directive allows. -/
def Params.valid (p : Params) : Bool :=
  (decide (p.weeklyLimit ≤ weeklyMaximum) || p.art4Derogation) &&
  decide (0 < p.refWeeks ∧ p.refWeeks ≤ maxRefWeeks p.art4Derogation) &&
  decide (p.nightStart + minNightTime ≤ p.nightEnd ∧ p.nightEnd ≤ nightWindowEnd) &&
  (decide (p.nightLimit ≤ nightDailyLimit) || p.art7Derogation)

/-- An infringement; times are minutes from the origin, weeks are calendar week numbers. -/
inductive Infringement where
  /-- Arts. 3(h), 4, 7, 8: a national parameter outside the Directive. -/
  | nationalRule
  /-- Art. 4(a): more than the weekly maximum in week `w`. -/
  | weeklyMax (w minutes : Nat)
  /-- Art. 4(a): average above 48 hours over the reference period starting with week `w`. -/
  | average (w minutes : Nat)
  /-- Art. 5(1): the work entry starting at `t` brings consecutive work to `minutes`. -/
  | consecutive (t minutes : Nat)
  /-- Art. 5(1): the working day starting at `t` has too short a break. -/
  | breakTotal (t worked breaks : Nat)
  /-- Art. 7(1): the working day starting at `t`, with night work, has `minutes` of working time
      in its first 24 hours. -/
  | nightWork (t minutes : Nat)
  /-- Art. 9(a). -/
  | notInformed
  /-- Art. 9(b). -/
  | notRecorded
  deriving DecidableEq, Repr

/-! ## Art. 4: weekly working time -/

/-- Art. 4(b): working time for different employers is added up, week by week. -/
def combine : List Nat → List Nat → List Nat
  | a :: as, b :: bs => (a + b) :: combine as bs
  | as, [] => as
  | [], bs => bs

/-- Number of calendar weeks (Art. 3(g)) touched by `[start, finish)`. -/
def weekCount (start finish : Nat) : Nat := (finish + week - 1) / week - start / week

/-- Art. 3(g), Art. 4: working minutes per calendar week, from the week containing `start`. -/
def weeklyTotals (se : Bool) (log : Log) : List Nat :=
  let tl := timeline log.start log.entries
  (List.range (weekCount log.start (endOf log.start log.entries))).map fun i =>
    let w := log.start / week + i
    (tl.map (workingIn se (w * week) ((w + 1) * week))).sum

/-- Art. 4(a): weeks above the weekly maximum. -/
def maxGo (limit : Nat) : Nat → List Nat → List Infringement
  | _, [] => []
  | w, m :: ms => (if limit < m then [.weeklyMax w m] else []) ++ maxGo limit (w + 1) ms

/-- Art. 4(a): reference periods of `k` weeks with an average above 48 hours (checked exactly by
    `WorkingTime.averageOk`, without neutral periods). -/
def averageInfringements (w0 : Nat) (rolling : Bool) (k : Nat) (ws : List Nat) :
    List Infringement :=
  (WorkingTime.windows rolling k ws.length).filterMap fun i =>
    let s := ((ws.drop i).take k).sum
    if WorkingTime.averageOk s 0 k then none else some (.average (w0 + i) s)

/-- Art. 4(a) infringements on weekly totals starting with week `w0`. -/
def art4Infringements (limit w0 : Nat) (rolling : Bool) (k : Nat) (ws : List Nat) :
    List Infringement :=
  maxGo limit w0 ws ++ averageInfringements w0 rolling k ws

/-! ## Art. 5: breaks -/

/-- Art. 5(1): the break a working day of `worked` minutes needs. -/
def requiredBreak (worked : Nat) : Nat :=
  if nineHours < worked then longBreak else if maxConsecutive < worked then shortBreak else 0

/-- Art. 5(1): `breaks` minutes of break suffice for `worked` minutes of work. -/
def breakOk (worked breaks : Nat) : Bool := decide (requiredBreak worked ≤ breaks)

/-- Art. 5(1), first sentence: work entries that bring consecutive work above six hours. `run` is
    the work since the last pause of at least 15 minutes. -/
def consecutiveGo (se : Bool) : Nat → Nat → List Entry → List Infringement
  | _, _, [] => []
  | run, t, e :: es =>
    if e.task.isWorkingTime se then
      (if maxConsecutive < run + e.duration then [.consecutive t (run + e.duration)] else []) ++
        consecutiveGo se (run + e.duration) (t + e.duration) es
    else if e.isBreakPart then consecutiveGo se 0 (t + e.duration) es
    else consecutiveGo se run (t + e.duration) es

/-- Art. 3(h), (i): minutes of `[s, s + len)` inside the night window `[ns, ne)` of a day. -/
def nightOverlap (ns ne s len : Nat) : Nat :=
  ((List.range' (s / day) (len / day + 2)).map fun k =>
    WorkingTime.overlap (k * day + ns) (k * day + ne) s len).sum

/-- Running state of a working day. -/
structure DayState where
  start : Nat
  worked : Nat := 0
  /-- Pauses of at least 15 minutes that interrupted work. -/
  breaks : Nat := 0
  /-- Pauses of at least 15 minutes since the last work. -/
  pending : Nat := 0
  /-- Art. 3(i): night work has been performed. -/
  night : Bool := false

/-- A working day: working time between two daily rests. -/
structure WorkDay where
  start : Nat
  worked : Nat
  breaks : Nat
  night : Bool
  deriving DecidableEq, Repr

/-- The day so far. -/
def DayState.close (s : DayState) : WorkDay := ⟨s.start, s.worked, s.breaks, s.night⟩

/-- Splits the log into working days at each daily rest. -/
def daysGo (se : Bool) (ns ne : Nat) : DayState → Nat → List Entry → List WorkDay
  | s, _, [] => [s.close]
  | s, t, e :: es =>
    if e.task.isWorkingTime se then
      daysGo se ns ne
        { s with worked := s.worked + e.duration,
                 breaks := if s.worked = 0 then s.breaks else s.breaks + s.pending,
                 pending := 0,
                 night := s.night || decide (0 < nightOverlap ns ne t e.duration) }
        (t + e.duration) es
    else if e.isDailyRest then
      s.close :: daysGo se ns ne { start := t + e.duration } (t + e.duration) es
    else if e.isBreakPart then
      daysGo se ns ne { s with pending := s.pending + e.duration } (t + e.duration) es
    else daysGo se ns ne s (t + e.duration) es

/-- Art. 5(1), second sentence: working days without enough break. -/
def breakInfringements (ds : List WorkDay) : List Infringement :=
  ds.filterMap fun d =>
    if breakOk d.worked d.breaks then none else some (.breakTotal d.start d.worked d.breaks)

/-! ## Art. 7: night work -/

/-- Art. 7(1): working days with night work and more than the limit in their first 24 hours. -/
def nightInfringements (se : Bool) (limit : Nat) (tl : List (Nat × Entry)) (ds : List WorkDay) :
    List Infringement :=
  ds.filterMap fun d =>
    let m := (tl.map (workingIn se d.start (d.start + day))).sum
    if d.night && decide (limit < m) then some (.nightWork d.start m) else none

/-! ## The checker -/

/-- All infringements of Arts. 4, 5, 7, 8 and 9 in a log. -/
def infringements (p : Params) (log : Log) : List Infringement :=
  let se := p.selfEmployed
  let tl := timeline log.start log.entries
  let ds := daysGo se p.nightStart p.nightEnd { start := log.start } log.start log.entries
  (if p.valid then [] else [.nationalRule]) ++
  (if p.informed || se then [] else [.notInformed]) ++
  (if p.recorded then [] else [.notRecorded]) ++
  art4Infringements p.weeklyLimit (log.start / week) p.rolling p.refWeeks
    (combine (weeklyTotals se log) p.otherEmployers) ++
  consecutiveGo se 0 log.start log.entries ++
  breakInfringements ds ++
  nightInfringements se p.nightLimit tl ds

/-- The log complies with Arts. 4, 5, 7 and 9. -/
def compliant (p : Params) (log : Log) : Bool := (infringements p log).isEmpty

/-! ## Art. 6: rest periods under Regulation 561/2006 -/

/-- An entry as a tachograph interval. -/
def Entry.toInterval (se : Bool) (e : Entry) : DrivingTime.Interval :=
  { activity := e.task.activity se, duration := e.duration, place := e.place }

/-- The log as a tachograph log. -/
def toTachograph (se : Bool) (log : Log) : DrivingTime.Log :=
  { start := log.start, intervals := log.entries.map (Entry.toInterval se) }

/-- Art. 6: infringements of the rest rules of Art. 8 of Regulation 561/2006. -/
def restInfringements (ctx : DrivingTime.Context) (p : Params) (log : Log) :
    List DrivingTime.Infringement :=
  DrivingTime.restInfringements ctx (toTachograph p.selfEmployed log)

/-! ## Art. 9: information and records; Art. 14(3): the transport chain -/

/-- Art. 9(b): records are kept at least until this date (two years after the end of the period
    covered). -/
def retainUntil (periodEnd : Date) : Date := periodEnd.addMonths 24

/-- Art. 9(b): records of a period ending on `periodEnd` may be destroyed on `today`. -/
def mayDestroy (periodEnd today : Date) : Bool := decide (retainUntil periodEnd < today)

/-- Art. 9(b): the employer is responsible for recording (for mobile workers); for
    self-employed drivers the Directive leaves it to the Member State. -/
def employerRecords : Status → Bool
  | .mobileWorker => true
  | .selfEmployed => false

/-- Art. 9(b): the employer provides copies of the records on request of a mobile worker. -/
def copiesOnRequest : Status → Bool := employerRecords

/-- Art. 14(3): the parties whose compliance Member States must ensure. -/
inductive ChainParty where
  | consignor
  | freightForwarder
  | primeContractor
  | subcontractor
  | employer
  deriving DecidableEq, Repr

/-- Art. 14(3): every party of the transport chain must comply. -/
def mustComply (_ : ChainParty) : Bool := true

/-! ## Theorems: scope (Arts. 2 and 3) -/

/-- Art. 3(e), last subparagraph: a driver failing any criterion is a mobile worker. -/
theorem false_selfEmployed (c : SelfEmployedCriteria) (h : c.met = false) :
    (Person.driver c).status = .mobileWorker := by
  simp [Person.status, h]

/-- Art. 2(1): mobile workers of established undertakings in covered activities are in scope
    whatever the date. -/
theorem mobileWorker_inScope (s : Situation) (h : s.person.status = .mobileWorker)
    (he : s.establishedInMemberState = true) (hc : s.coveredActivity = true) :
    inScope s = true := by
  simp [inScope, h, he, hc]

/-- Art. 2(1), second subparagraph: a self-employed driver is in scope exactly from 23 March
    2009. -/
theorem selfEmployed_inScope (s : Situation) (h : s.person.status = .selfEmployed)
    (he : s.establishedInMemberState = true) (hc : s.coveredActivity = true) :
    inScope s = true ↔ selfEmployedFrom ≤ s.date := by
  simp [inScope, h, he, hc]

/-- Art. 2(2): a mobile worker outside the scope falls under Directive 2003/88. -/
theorem excluded_mobileWorker (s : Situation) (h : s.person.status = .mobileWorker)
    (hs : inScope s = false) : regime s = .workingTimeDirective := by
  simp [regime, hs, h]

/-! ## Theorems: working time and availability (Art. 3(a), (b)) -/

/-- Art. 3(a), final subparagraph: a period of availability is never working time. -/
theorem availability_not_workingTime (se : Bool) (t : Task)
    (h : t.category se = .availability) : t.isWorkingTime se = false := by
  simp [Task.isWorkingTime, h]

/-- Art. 3(a), final subparagraph: breaks and rests are never working time. -/
theorem pause_not_workingTime (se : Bool) : Task.pause.isWorkingTime se = false := rfl

/-- Art. 3(b): waiting not at the workstation with a duration known in advance (ferry, train,
    frontier, traffic prohibition) is availability, and team driving time beside the driver is
    availability. -/
theorem availability_cases (se : Bool) :
    (Task.waiting false true).category se = .availability ∧
    Task.teamPassenger.category se = .availability := ⟨rfl, rfl⟩

/-- Art. 3(a)(1), second indent: waiting whose duration is not known in advance, or at the
    workstation ready to take up work, is working time. -/
theorem waiting_working (se a k : Bool) (h : a = true ∨ k = false) :
    (Task.waiting a k).isWorkingTime se = true := by
  revert h; cases a <;> cases k <;> cases se <;> decide

/-- Art. 3(a)(2): general administrative work is working time for a mobile worker, not for a
    self-employed driver. -/
theorem generalAdmin_cases :
    Task.generalAdmin.isWorkingTime false = true ∧ Task.generalAdmin.isWorkingTime true = false :=
  ⟨rfl, rfl⟩

/-- Regulation 561/2006, Art. 4(e): a task is recorded as driving or other work exactly when it
    is working time under Art. 3(a) of the Directive. -/
theorem activity_working (se : Bool) (t : Task) :
    (t.activity se = .driving ∨ t.activity se = .otherWork) ↔ t.isWorkingTime se = true := by
  cases t with
  | waiting a k => cases a <;> cases k <;> cases se <;> decide
  | _ => cases se <;> decide

/-- The tachograph signs map back to the right categories. -/
theorem ofActivity_category (se : Bool) :
    (Task.ofActivity .driving).category se = .workingTime ∧
    (Task.ofActivity .otherWork).category se = .workingTime ∧
    (Task.ofActivity .availability).category se = .availability ∧
    (Task.ofActivity .rest).category se = .breakOrRest := ⟨rfl, rfl, rfl, rfl⟩

/-! ## Theorems: Art. 4 -/

theorem sum_le_mul_length (c : Nat) : ∀ (l : List Nat), (∀ m ∈ l, m ≤ c) → l.sum ≤ c * l.length
  | [], _ => by simp
  | a :: l, h => by
    have ha := h a (by simp)
    have hl := sum_le_mul_length c l (fun m hm => h m (by simp [hm]))
    simp only [List.sum_cons, List.length_cons, Nat.mul_succ]
    omega

theorem maxGo_nil (limit : Nat) : ∀ (w : Nat) (ws : List Nat), (∀ m ∈ ws, m ≤ limit) →
    maxGo limit w ws = []
  | _, [], _ => rfl
  | w, m :: ms, h => by
    have hm := h m (by simp)
    have := maxGo_nil limit (w + 1) ms (fun x hx => h x (by simp [hx]))
    simp only [maxGo, this, List.append_nil, ite_eq_right_iff]
    intro hlt; omega

/-- Art. 4(a): weekly totals within the weekly maximum, whose average over every reference
    period is at most 48 hours, are lawful. -/
theorem art4_lawful (limit w0 : Nat) (rolling : Bool) (k : Nat) (ws : List Nat)
    (hmax : ∀ m ∈ ws, m ≤ limit)
    (havg : ∀ i ∈ WorkingTime.windows rolling k ws.length,
      ((ws.drop i).take k).sum ≤ averageLimit * k) :
    art4Infringements limit w0 rolling k ws = [] := by
  unfold art4Infringements averageInfringements
  rw [maxGo_nil limit w0 ws hmax, List.nil_append, List.filterMap_eq_nil_iff]
  intro i hi
  have h := (WorkingTime.averageOk_iff _ k).2 (havg i hi)
  simp [h]

/-- Art. 4(a): if no week exceeds 48 hours, Art. 4 is complied with, whatever the reference
    period and whatever weekly maximum of at least 48 hours applies. -/
theorem art4_lawful_of_le48 (limit w0 : Nat) (rolling : Bool) (k : Nat) (ws : List Nat)
    (hl : averageLimit ≤ limit) (h : ∀ m ∈ ws, m ≤ averageLimit) :
    art4Infringements limit w0 rolling k ws = [] := by
  refine art4_lawful limit w0 rolling k ws (fun m hm => Nat.le_trans (h m hm) hl) ?_
  intro i _
  have hs := sum_le_mul_length averageLimit ((ws.drop i).take k)
    (fun m hm => h m (List.mem_of_mem_drop (List.mem_of_mem_take hm)))
  have hlen : ((ws.drop i).take k).length ≤ k := by simp [List.length_take]; omega
  exact Nat.le_trans hs (Nat.mul_le_mul_left _ hlen)

theorem maxGo_mono (limit : Nat) {ws' ws : List Nat}
    (h : WorkingTime.Forall2 (· ≤ ·) ws' ws) :
    ∀ w, maxGo limit w ws = [] → maxGo limit w ws' = [] := by
  induction h with
  | nil => intro _ _; rfl
  | cons hab _ ih =>
    intro w hw
    simp only [maxGo, List.append_eq_nil_iff, ite_eq_right_iff] at hw ⊢
    refine ⟨?_, ih _ hw.2⟩
    intro hlt
    exact absurd (Nat.lt_of_lt_of_le hlt hab) (fun h' => by simpa using hw.1 h')

/-- Art. 4(a), monotonicity: less work in every week never creates an infringement. -/
theorem art4_mono (limit w0 : Nat) (rolling : Bool) (k : Nat) {ws' ws : List Nat}
    (h : WorkingTime.Forall2 (· ≤ ·) ws' ws) :
    art4Infringements limit w0 rolling k ws = [] → art4Infringements limit w0 rolling k ws' = [] := by
  unfold art4Infringements averageInfringements
  simp only [List.append_eq_nil_iff, List.filterMap_eq_nil_iff]
  intro ⟨h1, h2⟩
  refine ⟨maxGo_mono limit h w0 h1, ?_⟩
  rw [h.length]
  intro i hi
  have hi' := h2 i hi
  have hs := WorkingTime.sum_map_le (fun a : Nat => a) (fun b : Nat => b) (fun _ _ hab => hab)
    ((h.drop i).take k)
  simp only [List.map_id'] at hs
  split at hi'
  · rename_i hok
    have := WorkingTime.averageOk_mono 0 k hs hok
    simp [this]
  · simp at hi'

/-- Art. 4(a), counterexample: 17 weeks of 60 hours each respect the weekly maximum but not the
    48-hour average over four months. -/
theorem sixty_hours_every_week :
    maxGo weeklyMaximum 0 (List.replicate 17 3600) = [] ∧
    art4Infringements weeklyMaximum 0 true 17 (List.replicate 17 3600) ≠ [] := by
  decide

/-- Art. 4(b), counterexample: two employers, each 30 hours a week for 17 weeks, are each within
    the limits, but the sum is not. -/
theorem two_employers :
    art4Infringements weeklyMaximum 0 true 17 (List.replicate 17 1800) = [] ∧
    art4Infringements weeklyMaximum 0 true 17
      (combine (List.replicate 17 1800) (List.replicate 17 1800)) ≠ [] := by
  decide

/-- Art. 4(a) and Art. 8(2): one 60-hour week is lawful when the other 16 weeks average no more
    than 47.25 hours (60 + 16 × 47.25 = 17 × 48). -/
theorem one_long_week :
    art4Infringements weeklyMaximum 0 false 17 (3600 :: List.replicate 16 2835) = [] := by
  decide

/-! ## Theorems: Art. 5 -/

/-- Art. 5(1): more work never needs a shorter break. -/
theorem requiredBreak_mono {w w' : Nat} (h : w' ≤ w) : requiredBreak w' ≤ requiredBreak w := by
  unfold requiredBreak nineHours maxConsecutive longBreak shortBreak
  split <;> split <;> (try split) <;> (try split) <;> omega

/-- Art. 5(1), monotonicity of the break rule: a break that suffices for a day still suffices
    with less work or more break time. -/
theorem breakOk_mono {w w' b b' : Nat} (hw : w' ≤ w) (hb : b ≤ b') :
    breakOk w b = true → breakOk w' b' = true := by
  unfold breakOk
  simp only [decide_eq_true_eq]
  have := requiredBreak_mono hw
  omega

/-- Art. 5(1): the thresholds. Exactly six hours need no break, up to nine hours need 30
    minutes, more need 45 minutes. -/
theorem requiredBreak_values :
    requiredBreak 360 = 0 ∧ requiredBreak 361 = 30 ∧ requiredBreak 540 = 30 ∧
    requiredBreak 541 = 45 := by decide

/-- Working minutes of a list of entries. -/
def totalWorking (se : Bool) (l : List Entry) : Nat := (l.map (Entry.working se)).sum

theorem isBreakPart_not_working {e : Entry} (se : Bool) (h : e.isBreakPart = true) :
    e.task.isWorkingTime se = false := by
  simp only [Entry.isBreakPart, decide_eq_true_eq] at h
  rw [h.1]; rfl

/-- A block with at most six hours of work followed by a pause of at least 15 minutes raises no
    Art. 5(1) consecutive-work infringement and restarts the count. -/
theorem consecutiveGo_segment (se : Bool) (seg more : List Entry) (r : Entry)
    (hr : r.isBreakPart = true) :
    ∀ (run t : Nat), run + totalWorking se seg ≤ maxConsecutive →
      ∃ t', consecutiveGo se run t (seg ++ r :: more) = consecutiveGo se 0 t' more := by
  induction seg with
  | nil =>
    intro run t _
    refine ⟨t + r.duration, ?_⟩
    simp [consecutiveGo, isBreakPart_not_working se hr, hr]
  | cons e seg ih =>
    intro run t h
    have hsum : totalWorking se (e :: seg) = e.working se + totalWorking se seg := by
      simp [totalWorking]
    by_cases hw : e.task.isWorkingTime se = true
    · have he : e.working se = e.duration := by simp [Entry.working, hw]
      obtain ⟨t', ht'⟩ := ih (run + e.duration) (t + e.duration) (by omega)
      refine ⟨t', ?_⟩
      have hno : ¬ maxConsecutive < run + e.duration := by
        have : 0 ≤ totalWorking se seg := Nat.zero_le _
        omega
      simp only [List.cons_append, consecutiveGo, hw, ite_true, hno, ite_false, List.nil_append]
      exact ht'
    · have he : e.working se = 0 := by simp [Entry.working, hw]
      simp only [List.cons_append, consecutiveGo, hw]
      by_cases hb : e.isBreakPart = true
      · obtain ⟨t', ht'⟩ := ih 0 (t + e.duration) (by omega)
        exact ⟨t', by simp only [hb, ite_true]; exact ht'⟩
      · obtain ⟨t', ht'⟩ := ih run (t + e.duration) (by omega)
        exact ⟨t', by simp only [hb]; exact ht'⟩

/-- Art. 5(1), first sentence, soundness on simple forms: blocks of at most six hours of work,
    each followed by a pause of 15 minutes, never breach the six-consecutive-hours rule. -/
theorem consecutive_blocks (se : Bool) (start : Nat) (segs : List (List Entry))
    (h : ∀ seg ∈ segs, totalWorking se seg ≤ maxConsecutive) :
    consecutiveGo se 0 start (segs.flatMap (· ++ [pause breakPart])) = [] := by
  induction segs generalizing start with
  | nil => simp [consecutiveGo]
  | cons seg segs ih =>
    obtain ⟨t', ht'⟩ := consecutiveGo_segment se seg (segs.flatMap (· ++ [pause breakPart]))
      (pause breakPart) (by decide) 0 start (by simpa using h seg (by simp))
    simp only [List.flatMap_cons, List.append_assoc, List.singleton_append]
    rw [ht']
    exact ih t' (fun s hs => h s (by simp [hs]))

/-- Art. 5(1), counterexample: 45 minutes of break in total are not enough when they are taken
    too early; the six-consecutive-hours rule still bites. -/
theorem break_position_matters :
    let log : Log := { entries := [work 30, pause 45, drive 420, pause 660] }
    breakInfringements (daysGo false 0 240 { start := 0 } 0 log.entries) = [] ∧
    consecutiveGo false 0 0 log.entries = [.consecutive 75 420] := by
  decide

/-- Art. 5(1), counterexample to monotonicity: doing less work can create a break infringement.
    With 10 minutes of work after the second pause, the 15-minute pause interrupts working time
    and completes the 45-minute break; without that work it no longer interrupts anything and
    ten hours need 45 minutes. -/
theorem less_work_can_breach_art5 :
    let more : List Entry := [drive 300, pause 30, drive 300, pause 15, work 10, pause 660]
    let less : List Entry := [drive 300, pause 30, drive 300, pause 15, pause 10, pause 660]
    breakInfringements (daysGo false 0 240 { start := 0 } 0 more) = [] ∧
    breakInfringements (daysGo false 0 240 { start := 0 } 0 less) = [.breakTotal 0 600 30] := by
  decide

/-- Art. 5 and Art. 3(b): a period of availability is not a break. Five hours of driving, one
    hour of availability and two hours of driving (seven hours of work) breach both rules of
    Art. 5(1); the same day with the hour as a break complies. -/
theorem availability_not_break :
    let withAvail : List Entry := [drive 300, avail 60, drive 120, pause 660]
    let withBreak : List Entry := [drive 300, pause 60, drive 120, pause 660]
    breakInfringements (daysGo false 0 240 { start := 0 } 0 withAvail) = [.breakTotal 0 420 0] ∧
    consecutiveGo false 0 0 withAvail = [.consecutive 360 420] ∧
    breakInfringements (daysGo false 0 240 { start := 0 } 0 withBreak) = [] ∧
    consecutiveGo false 0 0 withBreak = [] := by
  decide

/-! ## Theorems: Art. 7 -/

/-- Art. 7(1): the same eleven hours of work comply by day and infringe when they include night
    work (night time 00.00 to 04.00). Day: 06.00 to 17.45; night: 02.00 to 13.45. -/
theorem night_limit :
    let day : List Entry := [drive 270, pause 45, drive 240, pause 15, work 150]
    nightInfringements false nightDailyLimit (timeline 360 day)
      (daysGo false 0 240 { start := 360 } 360 day) = [] ∧
    nightInfringements false nightDailyLimit (timeline 120 day)
      (daysGo false 0 240 { start := 120 } 120 day) = [.nightWork 120 660] := by
  decide

/-! ## Theorems: links with Directive 2003/88 and Regulation 561/2006 -/

/-- The limits line up: the 48 hours are those of Art. 6(b) of Directive 2003/88; the 45-minute
    break and its 15-minute parts match Art. 7 of Regulation 561/2006; the week of Art. 3(g) is
    the week of Art. 4(i) of Regulation 561/2006; the 56 hours of driving of Art. 6(2) of that
    Regulation fit under the 60-hour maximum. -/
theorem limits_link :
    averageLimit = WorkingTime.weeklyMax ∧ longBreak = DrivingTime.fullBreak ∧
    breakPart = DrivingTime.firstBreakPart ∧ week = DrivingTime.weekLength ∧
    week = WorkingTime.week ∧ DrivingTime.weeklyDrivingLimit < weeklyMaximum := by decide

/-- Art. 8(2): even with a derogation the reference period is at most six months (26 weeks),
    shorter than the 12 months that Art. 19 of Directive 2003/88 allows. -/
theorem refPeriod_bound (d : Bool) :
    maxRefWeeks d ≤ 26 ∧ maxRefWeeks d < WorkingTime.RefPeriod.twelveMonths.weeks := by
  cases d <;> decide

theorem timeline_map (se : Bool) : ∀ (t : Nat) (l : List Entry),
    DrivingTime.timeline t (l.map (Entry.toInterval se)) =
      (timeline t l).map (fun s => (s.1, s.2.toInterval se))
  | _, [] => rfl
  | t, e :: es => by
    simp only [List.map_cons, DrivingTime.timeline, timeline]
    exact congrArg _ (timeline_map se (t + e.duration) es)

theorem drivingIn_le_workingIn (se : Bool) (lo hi : Nat) (s : Nat × Entry) :
    DrivingTime.drivingIn DrivingTime.Interval.driving lo hi (s.1, s.2.toInterval se) ≤
      workingIn se lo hi s := by
  obtain ⟨t, e⟩ := s
  unfold DrivingTime.drivingIn workingIn WorkingTime.overlap
  rw [show (e.toInterval se).duration = e.duration from rfl]
  by_cases hw : e.task.isWorkingTime se = true
  · simp only [hw, ite_true]
    split <;> omega
  · have hd : (e.toInterval se).driving = 0 := by
      have : e.task.activity se ≠ .driving := fun h =>
        hw ((activity_working se e.task).1 (Or.inl h))
      simp [DrivingTime.Interval.driving, Entry.toInterval, this]
    simp [hd]

/-- Regulation 561/2006, Art. 6(2), second limb: weekly driving never exceeds weekly working
    time, so a week within the Art. 4(a) maximum also keeps driving within it. -/
theorem sum_map_le_of_le {α : Type} (f g : α → Nat) (h : ∀ x, f x ≤ g x) :
    ∀ (l : List α), (l.map f).sum ≤ (l.map g).sum
  | [] => Nat.le_refl _
  | x :: l => by
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (h x) (sum_map_le_of_le f g h l)

/-- Regulation 561/2006, Art. 6(2), second limb: weekly driving never exceeds weekly working
    time, so a week within the Art. 4(a) maximum also keeps driving within it. -/
theorem weekDriving_le_working (se : Bool) (log : Log) (w : Nat) :
    DrivingTime.weekDriving DrivingTime.Interval.driving
        (DrivingTime.timeline log.start (toTachograph se log).intervals) w ≤
      ((timeline log.start log.entries).map (workingIn se (w * week) ((w + 1) * week))).sum := by
  have hw : DrivingTime.weekLength = week := rfl
  unfold DrivingTime.weekDriving toTachograph
  rw [timeline_map, List.map_map, hw]
  exact sum_map_le_of_le _ _ (fun s => drivingIn_le_workingIn se _ _ s) _

/-- Art. 16 of 32002L0015: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art16Addressees : List String := ["Member States"]

end EuLaw.Social.RoadTransportWorkingTime
