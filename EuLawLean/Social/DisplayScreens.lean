import EuLawLean.Time.Calendar
import EuLawLean.Social.OccupationalSafety
import EuLawLean.Social.PPEUse

/-!
# Directive 90/270/EEC: work with display screen equipment

Source: Council Directive 90/270/EEC of 29 May 1990 on the minimum safety and health
requirements for work with display screen equipment (fifth individual Directive within the
meaning of Article 16(1) of Directive 89/391/EEC), OJ L 156, 21.6.1990, p. 14,
ELI <http://data.europa.eu/eli/dir/1990/270/oj>, CELEX 31990L0270.
Version used: the consolidated text 01990L0270-20190726
(<https://eur-lex.europa.eu/eli/dir/1990/270/2019-07-26/eng>), retrieved from CELLAR on 11
December 2026 (<http://publications.europa.eu/resource/celex/01990L0270-20190726>). It
incorporates Directive 2007/30/EC (M1: the text after Art. 11(2) is shown as deleted),
Regulation (EU) 2019/1243 (M2: Arts. 10, 10a and 10b, delegated acts) and the corrigenda
OJ L 171, 4.7.1990, p. 30 (C1, Annex point 2(c)) and OJ L 109, 24.4.2019, p. 29 (C2, title).
CELLAR lists no amending act after Regulation 2019/1243. Pending proposals were not checked
against their text; none is modelled.

Checked figures and rules:
* Art. 1(1): fifth individual Directive under Art. 16(1) of Directive 89/391/EEC. Art. 1(2):
  Directive 89/391/EEC is fully applicable, without prejudice to more stringent or specific
  provisions of this Directive. Art. 1(3): the Directive does not apply to (a) drivers' cabs or
  control cabs for vehicles or machinery, (b) computer systems on board a means of transport,
  (c) computer systems mainly intended for public use, (d) "portable" systems not in prolonged
  use at a workstation, (e) calculators, cash registers and any equipment having a small data or
  measurement display required for direct use of the equipment, (f) typewriters of traditional
  design ("typewriter with window").
* Art. 2(a): display screen equipment is an alphanumeric or graphic display screen, regardless
  of the display process. Art. 2(b): workstation (screen, optional keyboard or input device,
  software, accessories, peripherals, document holder, chair, desk, immediate environment).
  Art. 2(c): worker: a worker within Art. 3(a) of Directive 89/391/EEC who habitually uses
  display screen equipment as a significant part of his normal work.
* Art. 3(1): analysis of workstations to evaluate safety and health conditions, particularly
  risks to eyesight, physical problems and problems of mental stress. Art. 3(2): appropriate
  measures to remedy the risks found, taking account of their additional and/or combined effects.
* Art. 4: workstations first put into service after 31 December 1992 meet the minimum
  requirements of the Annex. Art. 5: workstations put into service on or before 31 December 1992
  are adapted not later than four years after that date (31 December 1996).
* Art. 6(1): information on all aspects of safety and health of the workstation, in particular
  the measures under Arts. 3, 7 and 9; workers or their representatives are informed of any
  measure taken under the Directive. Art. 6(2): training in use of the workstation before
  commencing this type of work and whenever the organisation of the workstation is
  substantially modified.
* Art. 7: activities are planned so that daily work on a display screen is periodically
  interrupted by breaks or changes of activity reducing the workload at the screen.
* Art. 8: consultation and participation under Art. 11 of Directive 89/391/EEC, the Annex
  included.
* Art. 9(1): an appropriate eye and eyesight test by a person with the necessary capabilities
  before commencing display screen work, at regular intervals thereafter, and on visual
  difficulties which may be due to display screen work. Art. 9(2): an ophthalmological
  examination if the test shows that it is necessary. Art. 9(3): special corrective appliances
  appropriate for the work if the test or examination shows it necessary and normal corrective
  appliances cannot be used. Art. 9(4): the measures may in no circumstances involve workers in
  additional financial cost. Art. 9(5): protection may be provided as part of a national health
  system.
* Art. 10: delegated acts for strictly technical amendments to the Annex; urgency procedure of
  Art. 10b. Art. 10a(2): delegation for five years from 26 July 2019, tacitly extended for
  identical periods; report nine months and opposition three months before the end of each
  period. Art. 10a(3): revocation takes effect the day following publication or on a later date
  specified. Art. 10a(6): objection period of two months from notification, extendable by two.
  Art. 10b: urgent acts enter into force without delay; on objection the Commission repeals them
  immediately.
* Art. 11(1): transposition by 31 December 1992.
* Annex, preliminary remark: the requirements apply to the extent that the components are
  present at the workstation and the inherent requirements of the task do not preclude it.
  Point 1 (equipment: general comment, screen, keyboard, desk or work surface, chair), point 2
  (environment: space, lighting, reflections and glare, noise, heat, radiation, humidity),
  point 3 (operator/computer interface, points (a) to (e)).

Case law of the Court of Justice (operative parts read in this run, unless a paragraph is cited):
* C-11/99 Dietrich, ruling 1: "graphic display screen" in Art. 2(a) includes screens that
  display film recordings in analogue or digital form. Ruling 2: "control cabs for ...
  machinery" in Art. 1(3)(a) does not extend to processing analogue or digital images with
  technical devices or programmes to produce television broadcasts.
* C-74/95 Criminal proceedings against X, ruling 1: the regular eye tests of Art. 9(1) are to be
  carried out on all workers to whom the Directive applies, and Art. 9(2) entitles workers to an
  ophthalmological examination whenever the test under Art. 9(1) shows that it is necessary
  (para. 35: whichever of the three tests it was). Ruling 2: the obligations of Arts. 4 and 5
  apply to all workstations within Art. 2(b), even if not used by workers within Art. 2(c),
  and workstations must comply with all the minimum requirements of the Annex. Para. 30 (not
  the ruling): the "significant part" of normal work in Art. 2(c) cannot be defined in the
  abstract; it is for the Member States to specify it.
* C-455/00 Commission v Italy: failing to specify the circumstances in which special corrective
  appliances are provided infringes Art. 9(3).
* C-392/21 Inspectoratul General pentru Imigrări, ruling 1: "special corrective appliances" in
  Art. 9(3) include spectacles aimed specifically at the correction and prevention of visual
  difficulties relating to display screen work, and are not limited to appliances used
  exclusively for professional purposes. Ruling 2: the obligation of Art. 9(3) and (4) may be met
  by direct provision of the appliance or by reimbursement of the necessary expenses incurred by
  the worker, but not by a general salary supplement.

## Assumptions

* Art. 1(2): the Directive applies to an activity exactly when Directive 89/391/EEC does
  (`OccupationalSafety.Activity.applies`); the exclusions of Art. 1(3) are a separate,
  equipment-based test.
* Art. 2(c): "habitually ... as a significant part of his normal work" is a Boolean input fixed
  by national law (C-74/95, para. 30). `NationalCriterion` is an illustration of such a
  definition (minutes per day and days per week), not a figure of the Directive.
* Art. 3(1): the three risks named after "particularly" are treated as aspects the analysis must
  at least cover. Art. 3(2): with two or more risks found, their combined effects must have been
  considered. Every element is a Boolean input.
* Arts. 4 and 5: the Annex applies to a workstation first put into service after 31 December
  1992 from the day it is put into service, and to an older one from 31 December 1996 (four
  calendar years computed with `Date.addMonths`); a workstation not used by any Art. 2(c)
  worker is covered (C-74/95, ruling 2).
* Annex: modelled at sentence level, one requirement per sentence, with point 3(b) split into
  ease of use and the ban on checking facilities unknown to workers: 34 requirements (19 in
  point 1, 9 in point 2, 6 in point 3). Point 3 is worded as principles the employer takes into
  account; it is kept in the checklist, whether each principle was met being an input. Each
  requirement depends on one component; the footrest of point 1(e) depends on the chair and is
  met when one is available to anyone who wishes. Whether the task precludes a requirement
  (preliminary remark) is an input.
* Art. 6(2): the Directive sets no time for training after a substantial modification: training
  for a modification taking effect on day `m` is one given after the previous training event
  (start or previous modification) and on or before `m`; training before commencing is one
  given on or before the first day of display screen work.
* Art. 7: the Directive sets no frequency or length of breaks. A daily schedule is a list of
  segments (screen work, break, change of activity away from the screen); a break or change of
  activity of at least `minInterruption` minutes interrupts screen work, and no continuous run of
  screen work may exceed `maxContinuous` minutes. Both figures are national parameters. A change
  of activity is assumed to reduce the workload at the screen (work at the screen is
  `screen`).
* Art. 9(1): "regular intervals" is a national interval in months; a worker is overdue when no
  test was taken in the interval before the day considered. For visual difficulties, a national
  number of days within which the test is carried out. The capability of the tester and the
  appropriateness of the test are not modelled.
* Art. 9(3) and C-392/21: an appliance is special when it is aimed specifically at correcting
  and preventing visual difficulties relating to display screen work; the necessary expenses
  are an input, so a worker's spending above them need not be reimbursed.
* Art. 9(4) and (5): the cost of each measure is split between the employer, a national health
  system and the worker; the worker's share must be zero. Amounts in cents.
* Arts. 10a and 11: dates computed in calendar months (`Date.addMonths`), as for
  Directive 89/656/EEC (`PPEUse`) and Directive 94/33/EC (`YoungWorkers`), whose delegation
  articles were inserted by the same Regulation 2019/1243 with the same dates. Art. 10a(3): a
  later date specified in the revocation decision that falls before the day after publication
  is ignored.

Not modelled: the content of information (Art. 6(1)) and consultation (Art. 8) beyond Boolean
inputs, Art. 11(2) (communication of national texts) and Art. 12 (addressees).
-/

namespace EuLaw.Social.DisplayScreens

open EuLaw.Time

/-! ## Art. 1: scope -/

/-- Art. 1(2): Directive 89/391/EEC is fully applicable in the field of this Directive, which
    applies to an activity when the Framework Directive does (see Assumptions). -/
def appliesTo (a : OccupationalSafety.Activity) : Bool := a.applies

/-- Art. 2(a): the kind of display of a piece of equipment. -/
inductive DisplayKind where
  /-- No display screen. -/
  | none
  /-- Art. 2(a): an alphanumeric display screen. -/
  | alphanumeric
  /-- Art. 2(a): a graphic display screen. -/
  | graphic
  /-- Art. 2(a), C-11/99 ruling 1: a screen displaying film recordings, analogue or digital. -/
  | filmRecordings
  deriving DecidableEq, Repr

/-- Art. 1(3)(a): the kind of cab, if the equipment is in one. -/
inductive CabKind where
  /-- Not in a cab. -/
  | none
  /-- Art. 1(3)(a): a driver's cab or control cab for vehicles or machinery. -/
  | vehicleOrMachinery
  /-- C-11/99 ruling 2: a job processing images to produce television broadcasts. -/
  | broadcastImageProcessing
  deriving DecidableEq, Repr

/-- Art. 1(3)(a): only drivers' cabs and control cabs for vehicles or machinery are excluded;
    television image processing is not a control cab for machinery (C-11/99, ruling 2). -/
def CabKind.excluded : CabKind → Bool
  | .vehicleOrMachinery => true
  | _ => false

/-- The facts about a piece of equipment relevant to Arts. 1(3) and 2(a). -/
structure Equipment where
  /-- Art. 2(a): its display. -/
  display : DisplayKind := .graphic
  /-- Art. 1(3)(a): the cab it is in, if any. -/
  cab : CabKind := .none
  /-- Art. 1(3)(b): a computer system on board a means of transport. -/
  onBoardMeansOfTransport : Bool := false
  /-- Art. 1(3)(c): a computer system mainly intended for public use. -/
  mainlyPublicUse : Bool := false
  /-- Art. 1(3)(d): a portable system. -/
  portable : Bool := false
  /-- Art. 1(3)(d): in prolonged use at a workstation. -/
  prolongedUseAtWorkstation : Bool := true
  /-- Art. 1(3)(e): a calculator, cash register or equipment with a small data or measurement
      display required for direct use of the equipment. -/
  smallDisplayForDirectUse : Bool := false
  /-- Art. 1(3)(f): a typewriter of traditional design ("typewriter with window"). -/
  traditionalTypewriter : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(a): display screen equipment is any alphanumeric or graphic screen, regardless of
    the display process (film recordings included, C-11/99 ruling 1). -/
def Equipment.isDisplayScreen (e : Equipment) : Bool := e.display != .none

/-- Art. 1(3): the excluded categories. -/
inductive Exclusion where
  /-- Art. 1(3)(a). -/
  | cab
  /-- Art. 1(3)(b). -/
  | onBoardTransport
  /-- Art. 1(3)(c). -/
  | publicUse
  /-- Art. 1(3)(d). -/
  | portableNotProlonged
  /-- Art. 1(3)(e). -/
  | smallDisplay
  /-- Art. 1(3)(f). -/
  | typewriter
  deriving DecidableEq, Repr

/-- Art. 1(3): whether the equipment falls in one exclusion. -/
def Equipment.hits (e : Equipment) : Exclusion → Bool
  | .cab => e.cab.excluded
  | .onBoardTransport => e.onBoardMeansOfTransport
  | .publicUse => e.mainlyPublicUse
  | .portableNotProlonged => e.portable && !e.prolongedUseAtWorkstation
  | .smallDisplay => e.smallDisplayForDirectUse
  | .typewriter => e.traditionalTypewriter

/-- Art. 1(3)(a) to (f): the list of exclusions, in the order of the text. -/
def exclusions : List Exclusion :=
  [.cab, .onBoardTransport, .publicUse, .portableNotProlonged, .smallDisplay, .typewriter]

/-- Art. 1(3): the exclusions met by the equipment. -/
def Equipment.exclusionsMet (e : Equipment) : List Exclusion := exclusions.filter e.hits

/-- Arts. 1(3) and 2(a): the equipment is display screen equipment covered by the Directive. -/
def Equipment.covered (e : Equipment) : Bool := e.isDisplayScreen && !(exclusions.any e.hits)

/-- Art. 1(3): every excluded category takes the equipment out of the Directive. -/
theorem excluded_not_covered (e : Equipment) (x : Exclusion) (h : e.hits x = true) :
    e.covered = false := by
  have hx : exclusions.any e.hits = true := by
    rw [List.any_eq_true]
    exact ⟨x, by cases x <;> decide, h⟩
  simp [Equipment.covered, hx]

/-- Art. 1(3)(d): a portable system in prolonged use at a workstation is not excluded by
    point (d). -/
theorem portable_prolonged_not_d (e : Equipment) (h : e.prolongedUseAtWorkstation = true) :
    e.hits .portableNotProlonged = false := by
  simp [Equipment.hits, h]

/-- Art. 2(a) and Art. 1(3)(a), C-11/99: a screen showing film recordings in a television image
    processing job is covered. -/
theorem broadcast_editing_covered :
    ({ display := .filmRecordings, cab := .broadcastImageProcessing } : Equipment).covered =
      true := by decide

/-- Art. 1(3)(e): a cash register is excluded. -/
theorem cash_register_excluded :
    ({ smallDisplayForDirectUse := true } : Equipment).covered = false := by decide

/-! ## Art. 2(c): the display screen worker -/

/-- A person using display screen equipment (Art. 2(c)). -/
structure DSEUser where
  /-- Art. 2(c) with Art. 3(a) of Directive 89/391/EEC: the person. -/
  person : OccupationalSafety.Person
  /-- Art. 2(c): habitually uses the equipment as a significant part of normal work, as
      specified by national law (C-74/95, para. 30). -/
  habitualSignificantUse : Bool
  deriving DecidableEq, Repr

/-- Art. 2(c): worker: a worker within Art. 3(a) of Directive 89/391/EEC who habitually uses
    display screen equipment as a significant part of his normal work. -/
def DSEUser.isWorker (u : DSEUser) : Bool := u.person.isWorker && u.habitualSignificantUse

/-- Art. 2(c): a domestic servant is never a worker within this Directive, however long he
    uses a screen (Art. 3(a) of Directive 89/391/EEC). -/
theorem domestic_never_worker (u : DSEUser) (h : u.person.domesticServant = true) :
    u.isWorker = false := by
  simp [DSEUser.isWorker, OccupationalSafety.domestic_not_worker u.person h]

/-- Art. 2(c), C-74/95 para. 30: an illustration of a national definition of "significant part
    of normal work" by minimum use per day and days per week (not a figure of the Directive). -/
structure NationalCriterion where
  /-- Minimum minutes of screen use per day. -/
  minMinutesPerDay : Nat
  /-- Minimum days of such use per week. -/
  minDaysPerWeek : Nat
  deriving DecidableEq, Repr

/-- Art. 2(c): the national criterion is met by the habitual pattern of use. -/
def NationalCriterion.meets (c : NationalCriterion) (minutesPerDay daysPerWeek : Nat) : Bool :=
  decide (c.minMinutesPerDay ≤ minutesPerDay) && decide (c.minDaysPerWeek ≤ daysPerWeek)

/-- Art. 2(c): more habitual use never takes a worker out of a threshold definition. -/
theorem meets_mono (c : NationalCriterion) {m m' d d' : Nat} (hm : m ≤ m') (hd : d ≤ d')
    (h : c.meets m d = true) : c.meets m' d' = true := by
  simp only [NationalCriterion.meets, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- Art. 1(2), Art. 1(3) and Art. 2(c): the worker-based duties (Arts. 6, 7 and 9) are owed to
    a worker of an activity covered by Directive 89/391/EEC who uses covered equipment. -/
def protectedWorker (a : OccupationalSafety.Activity) (e : Equipment) (u : DSEUser) : Bool :=
  appliesTo a && e.covered && u.isWorker

/-! ## Arts. 3, 6(1) and 8: analysis, information and consultation (Boolean inputs) -/

/-- Art. 3: the analysis of workstations and the measures taken. -/
structure Analysis where
  /-- Art. 3(1): an analysis was performed. -/
  performed : Bool
  /-- Art. 3(1): it covers possible risks to eyesight. -/
  eyesight : Bool
  /-- Art. 3(1): it covers physical problems. -/
  physical : Bool
  /-- Art. 3(1): it covers problems of mental stress. -/
  mentalStress : Bool
  /-- Art. 3(2): number of risks found. -/
  risksFound : Nat
  /-- Art. 3(2): number of those risks remedied by appropriate measures. -/
  risksRemedied : Nat
  /-- Art. 3(2): additional or combined effects taken into account. -/
  combinedEffectsConsidered : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1) and (2): the analysis covers the three named risks and every risk found is
    remedied, taking account of combined effects when there are several (see Assumptions). -/
def Analysis.ok (a : Analysis) : Bool :=
  a.performed && a.eyesight && a.physical && a.mentalStress &&
    decide (a.risksFound ≤ a.risksRemedied) &&
    (decide (a.risksFound ≤ 1) || a.combinedEffectsConsidered)

/-- Art. 3(2): an analysis that leaves a risk unremedied is not compliant. -/
theorem unremedied_not_ok (a : Analysis) (h : a.risksRemedied < a.risksFound) :
    a.ok = false := by
  have : decide (a.risksFound ≤ a.risksRemedied) = false := by
    simp only [decide_eq_false_iff_not]; omega
  simp [Analysis.ok, this]

/-- Arts. 6(1) and 8: information and consultation duties. -/
structure Participation where
  /-- Art. 6(1): informed on all safety and health aspects of the workstation, including the
      measures under Arts. 3, 7 and 9. -/
  informedOnWorkstation : Bool
  /-- Art. 6(1), second subparagraph: workers or representatives informed of every measure. -/
  informedOfMeasures : Bool
  /-- Art. 8: consulted under Art. 11 of Directive 89/391/EEC, the Annex included. -/
  consulted : Bool
  deriving DecidableEq, Repr

/-- Arts. 6(1) and 8: all three duties are met. -/
def Participation.ok (p : Participation) : Bool :=
  p.informedOnWorkstation && p.informedOfMeasures && p.consulted

/-! ## Art. 6(2): training -/

/-- Art. 6(2): some training in `ts` is given after `lo` (if any) and on or before `hi`. -/
def trainedFor (ts : List Date) (lo : Option Date) (hi : Date) : Bool :=
  ts.any fun t => (match lo with
    | none => true
    | some l => decide (l < t)) && decide (t ≤ hi)

/-- Art. 6(2): every substantial modification, in date order, is preceded by a training given
    after the previous event (see Assumptions). -/
def modificationsTrained (ts : List Date) : Date → List Date → Bool
  | _, [] => true
  | prev, m :: ms => trainedFor ts (some prev) m && modificationsTrained ts m ms

/-- Art. 6(2): training before commencing display screen work on `start` and whenever the
    organisation of the workstation is substantially modified (on the days `mods`). -/
def trainingOk (start : Date) (mods trainings : List Date) : Bool :=
  trainedFor trainings none start && modificationsTrained trainings start mods

/-- Helper for Art. 6(2): more trainings never make a training window empty. -/
theorem trainedFor_mono {ts ts' : List Date} (h : ∀ t ∈ ts, t ∈ ts') (lo : Option Date)
    (hi : Date) (hc : trainedFor ts lo hi = true) : trainedFor ts' lo hi = true := by
  simp only [trainedFor, List.any_eq_true] at *
  obtain ⟨t, ht, h2⟩ := hc
  exact ⟨t, h t ht, h2⟩

/-- Helper for Art. 6(2): monotonicity of the modification chain in the trainings given. -/
theorem modificationsTrained_mono {ts ts' : List Date} (h : ∀ t ∈ ts, t ∈ ts') :
    ∀ (prev : Date) (ms : List Date), modificationsTrained ts prev ms = true →
      modificationsTrained ts' prev ms = true
  | _, [] => fun _ => rfl
  | prev, m :: ms => by
    intro hc
    simp only [modificationsTrained, Bool.and_eq_true] at hc ⊢
    exact ⟨trainedFor_mono h _ _ hc.1, modificationsTrained_mono h m ms hc.2⟩

/-- Art. 6(2): giving more training never breaks compliance. -/
theorem trainingOk_mono {start : Date} {mods ts ts' : List Date} (h : ∀ t ∈ ts, t ∈ ts')
    (hc : trainingOk start mods ts = true) : trainingOk start mods ts' = true := by
  simp only [trainingOk, Bool.and_eq_true] at *
  exact ⟨trainedFor_mono h _ _ hc.1, modificationsTrained_mono h _ _ hc.2⟩

/-- Art. 6(2): the training given before commencing does not cover a later substantial
    modification (counterexample to "one training is enough"). -/
theorem initial_training_not_enough :
    trainingOk ⟨2026, 1, 5⟩ [⟨2026, 6, 1⟩] [⟨2026, 1, 5⟩] = false := by decide

/-! ## Art. 7: daily work routine -/

/-- Art. 7: a segment of a working day, with its length in minutes. -/
inductive Segment where
  /-- Work at the display screen. -/
  | screen (minutes : Nat)
  /-- Art. 7: a break. -/
  | pause (minutes : Nat)
  /-- Art. 7: a change of activity away from the screen, reducing the workload at it. -/
  | otherActivity (minutes : Nat)
  deriving DecidableEq, Repr

/-- Art. 7: national parameters for "periodically interrupted" (none is set by the Directive). -/
structure BreakRule where
  /-- Longest continuous screen work allowed, in minutes. -/
  maxContinuous : Nat
  /-- Shortest break or change of activity that counts as an interruption, in minutes. -/
  minInterruption : Nat := 1
  deriving DecidableEq, Repr

/-- Art. 7: the longest continuous run of screen work, from a current run of `cur` minutes;
    a break or change of activity of at least `minI` minutes ends the run. -/
def longestRun (minI : Nat) : Nat → List Segment → Nat
  | cur, [] => cur
  | cur, .screen m :: rest => longestRun minI (cur + m) rest
  | cur, .pause m :: rest =>
    if minI ≤ m then max cur (longestRun minI 0 rest) else longestRun minI cur rest
  | cur, .otherActivity m :: rest =>
    if minI ≤ m then max cur (longestRun minI 0 rest) else longestRun minI cur rest

/-- Art. 7: total screen time of the day, in minutes. -/
def screenTime : List Segment → Nat
  | [] => 0
  | .screen m :: rest => m + screenTime rest
  | .pause _ :: rest => screenTime rest
  | .otherActivity _ :: rest => screenTime rest

/-- Art. 7: daily screen work is periodically interrupted under the national rule. -/
def routineOk (r : BreakRule) (day : List Segment) : Bool :=
  decide (longestRun r.minInterruption 0 day ≤ r.maxContinuous)

/-- Art. 7: a laxer national rule never makes a compliant day non-compliant. -/
theorem routineOk_mono {r r' : BreakRule} (hi : r.minInterruption = r'.minInterruption)
    (hm : r.maxContinuous ≤ r'.maxContinuous) (day : List Segment)
    (h : routineOk r day = true) : routineOk r' day = true := by
  simp only [routineOk, decide_eq_true_eq] at *
  rw [← hi]
  omega

/-- Art. 7: `n` blocks of `k` minutes of screen work, each followed by a break of `p`. -/
def pattern (k p : Nat) : Nat → List Segment
  | 0 => []
  | n + 1 => .screen k :: .pause p :: pattern k p n

/-- Helper for Art. 7: in the pattern, no run is longer than one block. -/
theorem pattern_longest (minI k p : Nat) (h : minI ≤ p) :
    ∀ n, longestRun minI 0 (pattern k p n) ≤ k
  | 0 => Nat.zero_le _
  | n + 1 => by
    simp only [pattern, longestRun, ite_eq_left h, Nat.zero_add]
    exact Nat.max_le.mpr ⟨Nat.le_refl _, pattern_longest minI k p h n⟩

/-- Helper for Art. 7: screen time of the pattern. -/
theorem pattern_screenTime (k p : Nat) : ∀ n, screenTime (pattern k p n) = n * k
  | 0 => by simp [pattern, screenTime]
  | n + 1 => by
    simp only [pattern, screenTime, pattern_screenTime k p n]
    rw [Nat.add_mul, Nat.one_mul]
    omega

/-- Art. 7: the Directive caps continuous screen work only, never total daily screen time:
    for every bound there is a compliant day with more screen time. -/
theorem total_unbounded (r : BreakRule) (hr : 1 ≤ r.maxContinuous) (N : Nat) :
    ∃ day, routineOk r day = true ∧ N ≤ screenTime day := by
  refine ⟨pattern r.maxContinuous r.minInterruption N, ?_, ?_⟩
  · simp only [routineOk, decide_eq_true_eq]
    exact pattern_longest _ _ _ (Nat.le_refl _) N
  · rw [pattern_screenTime]
    have h2 : N * 1 ≤ N * r.maxContinuous := Nat.mul_le_mul_left N hr
    rw [Nat.mul_one] at h2
    exact h2

/-- Art. 7: a change of activity interrupts screen work like a break. -/
theorem change_equals_break (minI m cur : Nat) (rest : List Segment) :
    longestRun minI cur (.otherActivity m :: rest) = longestRun minI cur (.pause m :: rest) := by
  simp only [longestRun]

/-! ## Arts. 4, 5 and the Annex: minimum requirements of workstations -/

/-- Annex: the components a requirement relates to (Art. 2(b)). -/
inductive Component where
  /-- Annex 1(a): the equipment as such. -/
  | equipment
  /-- Annex 1(b): the display screen. -/
  | screen
  /-- Annex 1(c): the keyboard. -/
  | keyboard
  /-- Annex 1(d): the work desk or work surface. -/
  | desk
  /-- Annex 1(d): the document holder. -/
  | documentHolder
  /-- Annex 1(e): the work chair. -/
  | chair
  /-- Annex 2: the immediate work environment. -/
  | environment
  /-- Annex 2(c): windows. -/
  | windows
  /-- Annex 3: software. -/
  | software
  deriving DecidableEq, Repr

/-- Annex: the minimum requirements, one per sentence (see Assumptions). -/
inductive Requirement where
  /-- Annex 1(a): the use of the equipment is not a source of risk. -/
  | equipmentNoRisk
  /-- Annex 1(b): characters well-defined, clearly formed, of adequate size and spacing. -/
  | charactersWellDefined
  /-- Annex 1(b): stable image, no flickering or other instability. -/
  | imageStable
  /-- Annex 1(b): brightness and contrast easily adjustable by the operator and to conditions. -/
  | brightnessContrastAdjustable
  /-- Annex 1(b): the screen swivels and tilts easily and freely. -/
  | screenSwivelTilt
  /-- Annex 1(b): a separate base for the screen or an adjustable table can be used. -/
  | separateBaseOrTable
  /-- Annex 1(b): free of reflective glare and reflections causing discomfort. -/
  | screenNoGlare
  /-- Annex 1(c): the keyboard is tiltable and separate from the screen. -/
  | keyboardTiltableSeparate
  /-- Annex 1(c): sufficient space in front of the keyboard to support hands and arms. -/
  | spaceBeforeKeyboard
  /-- Annex 1(c): matt keyboard surface. -/
  | keyboardMatt
  /-- Annex 1(c): arrangement and characteristics of the keys facilitate use. -/
  | keyboardArrangement
  /-- Annex 1(c): key symbols adequately contrasted and legible. -/
  | keySymbolsLegible
  /-- Annex 1(d): sufficiently large, low-reflectance surface allowing flexible arrangement. -/
  | deskSurface
  /-- Annex 1(d): document holder stable, adjustable and well positioned. -/
  | documentHolderStable
  /-- Annex 1(d): adequate space to find a comfortable position. -/
  | spaceForComfort
  /-- Annex 1(e): the chair is stable and allows freedom of movement and a comfortable
      position. -/
  | chairStable
  /-- Annex 1(e): the seat is adjustable in height. -/
  | seatHeightAdjustable
  /-- Annex 1(e): the seat back is adjustable in height and tilt. -/
  | seatBackAdjustable
  /-- Annex 1(e): a footrest is made available to anyone who wishes for one. -/
  | footrestOnRequest
  /-- Annex 2(a): sufficient space to change position and vary movements. -/
  | spaceToMove
  /-- Annex 2(b): satisfactory lighting and appropriate contrast with the background. -/
  | lightingSatisfactory
  /-- Annex 2(b): glare and reflections from artificial light prevented. -/
  | artificialLightGlare
  /-- Annex 2(c): no direct glare and no distracting reflections from light sources. -/
  | noDirectGlare
  /-- Annex 2(c): windows fitted with adjustable covering. -/
  | windowCovering
  /-- Annex 2(d): noise of the equipment taken into account. -/
  | noiseConsidered
  /-- Annex 2(e): no excess heat causing discomfort. -/
  | noExcessHeat
  /-- Annex 2(f): non-visible radiation reduced to negligible levels. -/
  | radiationNegligible
  /-- Annex 2(g): adequate humidity established and maintained. -/
  | humidityAdequate
  /-- Annex 3(a): software suitable for the task. -/
  | softwareSuitable
  /-- Annex 3(b): software easy to use and adaptable to the operator's level. -/
  | softwareEasyToUse
  /-- Annex 3(b): no quantitative or qualitative checking facility without the workers'
      knowledge. -/
  | noHiddenChecking
  /-- Annex 3(c): systems give feedback to workers on their performance. -/
  | performanceFeedback
  /-- Annex 3(d): format and pace adapted to operators. -/
  | formatAndPace
  /-- Annex 3(e): principles of software ergonomics applied. -/
  | softwareErgonomics
  deriving DecidableEq, Repr

/-- Annex: the component each requirement relates to. -/
def Requirement.component : Requirement → Component
  | .equipmentNoRisk => .equipment
  | .charactersWellDefined | .imageStable | .brightnessContrastAdjustable | .screenSwivelTilt
  | .separateBaseOrTable | .screenNoGlare => .screen
  | .keyboardTiltableSeparate | .spaceBeforeKeyboard | .keyboardMatt | .keyboardArrangement
  | .keySymbolsLegible => .keyboard
  | .deskSurface | .spaceForComfort => .desk
  | .documentHolderStable => .documentHolder
  | .chairStable | .seatHeightAdjustable | .seatBackAdjustable | .footrestOnRequest => .chair
  | .spaceToMove | .lightingSatisfactory | .artificialLightGlare | .noDirectGlare
  | .noiseConsidered | .noExcessHeat | .radiationNegligible | .humidityAdequate => .environment
  | .windowCovering => .windows
  | .softwareSuitable | .softwareEasyToUse | .noHiddenChecking | .performanceFeedback
  | .formatAndPace | .softwareErgonomics => .software

/-- Annex: the point (1 equipment, 2 environment, 3 operator/computer interface). -/
def Requirement.point (r : Requirement) : Nat :=
  match r.component with
  | .environment | .windows => 2
  | .software => 3
  | _ => 1

/-- Annex: all the minimum requirements, in the order of the text. -/
def requirements : List Requirement :=
  [.equipmentNoRisk, .charactersWellDefined, .imageStable, .brightnessContrastAdjustable,
   .screenSwivelTilt, .separateBaseOrTable, .screenNoGlare, .keyboardTiltableSeparate,
   .spaceBeforeKeyboard, .keyboardMatt, .keyboardArrangement, .keySymbolsLegible, .deskSurface,
   .documentHolderStable, .spaceForComfort, .chairStable, .seatHeightAdjustable,
   .seatBackAdjustable, .footrestOnRequest, .spaceToMove, .lightingSatisfactory,
   .artificialLightGlare, .noDirectGlare, .windowCovering, .noiseConsidered, .noExcessHeat,
   .radiationNegligible, .humidityAdequate, .softwareSuitable, .softwareEasyToUse,
   .noHiddenChecking, .performanceFeedback, .formatAndPace, .softwareErgonomics]

/-- Annex: the list is complete. -/
theorem requirements_complete (r : Requirement) : r ∈ requirements := by
  cases r <;> decide

/-- Annex: 34 requirements, 19 in point 1, 9 in point 2 and 6 in point 3. -/
theorem requirements_count :
    requirements.length = 34 ∧ (requirements.filter (·.point == 1)).length = 19 ∧
      (requirements.filter (·.point == 2)).length = 9 ∧
      (requirements.filter (·.point == 3)).length = 6 := by decide

/-- Art. 2(b): a workstation and the date it was first put into service (Arts. 4 and 5). -/
structure Workstation where
  /-- Art. 2(a): its display screen equipment. -/
  equipment : Equipment := {}
  /-- Arts. 4 and 5: the day it was first put into service. -/
  putIntoService : Date
  /-- Art. 2(b): a keyboard. -/
  hasKeyboard : Bool := true
  /-- Art. 2(b): a work desk or work surface. -/
  hasDesk : Bool := true
  /-- Art. 2(b): a document holder. -/
  hasDocumentHolder : Bool := false
  /-- Art. 2(b): a work chair. -/
  hasChair : Bool := true
  /-- Annex 2(c): windows. -/
  hasWindows : Bool := true
  /-- Art. 2(b): software. -/
  hasSoftware : Bool := true
  /-- Art. 2(c): used by a worker within Art. 2(c) (irrelevant, C-74/95 ruling 2). -/
  usedByDSEWorker : Bool := true
  deriving DecidableEq, Repr

/-- Annex, preliminary remark: whether a component is present at the workstation. -/
def Workstation.present (w : Workstation) : Component → Bool
  | .equipment | .screen | .environment => true
  | .keyboard => w.hasKeyboard
  | .desk => w.hasDesk
  | .documentHolder => w.hasDocumentHolder
  | .chair => w.hasChair
  | .windows => w.hasWindows
  | .software => w.hasSoftware

/-- Annex, preliminary remark: a requirement applies if its component is present and the
    inherent requirements of the task do not preclude it (`precluded`). -/
def applicable (w : Workstation) (precluded : Requirement → Bool) (r : Requirement) : Bool :=
  w.present r.component && !precluded r

/-- Arts. 4 and 5 with the Annex: every applicable requirement is met (`met`). -/
def annexCompliant (w : Workstation) (precluded met : Requirement → Bool) : Bool :=
  requirements.all fun r => !applicable w precluded r || met r

/-- Annex: the applicable requirements not met. -/
def gaps (w : Workstation) (precluded met : Requirement → Bool) : List Requirement :=
  requirements.filter fun r => applicable w precluded r && !met r

/-- Annex: meeting more requirements never breaks compliance. -/
theorem annexCompliant_mono (w : Workstation) (p : Requirement → Bool)
    {met met' : Requirement → Bool} (h : ∀ r, met r = true → met' r = true)
    (hc : annexCompliant w p met = true) : annexCompliant w p met' = true := by
  unfold annexCompliant at *
  rw [List.all_eq_true] at *
  intro r hr
  have h1 := hc r hr
  cases ha : applicable w p r
  · simp
  · rw [ha] at h1
    simp only [Bool.not_true, Bool.false_or] at h1
    simp [h r h1]

/-- Annex, preliminary remark: a task that precludes more requirements never adds
    obligations. -/
theorem annexCompliant_precluded_mono (w : Workstation) {p p' : Requirement → Bool}
    (met : Requirement → Bool) (h : ∀ r, p r = true → p' r = true)
    (hc : annexCompliant w p met = true) : annexCompliant w p' met = true := by
  unfold annexCompliant at *
  rw [List.all_eq_true] at *
  intro r hr
  have h1 := hc r hr
  cases hp : p r
  · simp only [applicable, hp, Bool.not_false, Bool.and_true] at h1
    cases hp' : p' r
    · simp [applicable, hp', h1]
    · simp [applicable, hp']
  · simp [applicable, h r hp]

/-- Annex: a workstation meeting every requirement complies. -/
theorem all_met_compliant (w : Workstation) (p : Requirement → Bool) :
    annexCompliant w p (fun _ => true) = true := by
  simp [annexCompliant]

/-- Annex, preliminary remark: the keyboard requirements do not apply where there is no
    keyboard (for example a touch-screen workstation). -/
theorem no_keyboard_no_keyboard_duty (w : Workstation) (h : w.hasKeyboard = false)
    (p : Requirement → Bool) : applicable w p .keyboardMatt = false := by
  simp [applicable, Requirement.component, Workstation.present, h]

/-- Art. 4: the cut-off date, 31 December 1992. -/
def cutoff : Date := ⟨1992, 12, 31⟩

/-- Art. 5: "not later than four years after that date". -/
def adaptationDeadline : Date := cutoff.addMonths 48

/-- Art. 5: the adaptation deadline is 31 December 1996. -/
theorem adaptationDeadline_eq : adaptationDeadline = ⟨1996, 12, 31⟩ := by decide

/-- Arts. 4 and 5: the day from which the Annex applies to a workstation put into service on
    `d`: that day after 1992 (Art. 4), 31 December 1996 otherwise (Art. 5). -/
def annexDeadline (d : Date) : Date := if d ≤ cutoff then adaptationDeadline else d

/-- Arts. 4 and 5: the Annex never applies before the workstation is put into service. -/
theorem putIntoService_le_deadline (d : Date) : d ≤ annexDeadline d := by
  unfold annexDeadline
  split
  · rename_i h
    have hc : cutoff ≤ adaptationDeadline := by decide
    exact Nat.le_trans h hc
  · exact Nat.le_refl _

/-- Arts. 4 and 5: from 31 December 1996 every workstation in service is due. -/
theorem all_due_from_1997 (d asOf : Date) (h1 : adaptationDeadline ≤ asOf) (h2 : d ≤ asOf) :
    annexDeadline d ≤ asOf := by
  unfold annexDeadline
  split
  · exact h1
  · exact h2

/-- Arts. 4 and 5: the deadline is not monotone in the date of putting into service: a
    workstation put into service a day later can be due almost four years earlier. -/
theorem annexDeadline_not_mono :
    (⟨1992, 12, 31⟩ : Date) ≤ ⟨1993, 1, 1⟩ ∧
      annexDeadline ⟨1993, 1, 1⟩ < annexDeadline ⟨1992, 12, 31⟩ := by decide

/-- Arts. 4 and 5: the Annex is due for the workstation on `asOf`. Arts. 4 and 5 apply to all
    workstations, whoever uses them (C-74/95, ruling 2). -/
def annexDue (w : Workstation) (asOf : Date) : Bool :=
  w.equipment.covered && decide (annexDeadline w.putIntoService ≤ asOf)

/-- Arts. 4 and 5, C-74/95 ruling 2: the duty does not depend on use by an Art. 2(c)
    worker. -/
theorem annexDue_indep_user (w : Workstation) (b : Bool) (asOf : Date) :
    annexDue { w with usedByDSEWorker := b } asOf = annexDue w asOf := rfl

/-- Arts. 4 and 5: the workstation breaches the Annex on `asOf`. -/
def annexBreach (w : Workstation) (asOf : Date) (precluded met : Requirement → Bool) : Bool :=
  annexDue w asOf && !annexCompliant w precluded met

/-! ## Art. 9: eyes and eyesight -/

/-- Art. 9(1): the three occasions for an eye and eyesight test. -/
inductive TestOccasion where
  /-- Art. 9(1), first indent: before commencing display screen work. -/
  | beforeCommencing
  /-- Art. 9(1), second indent: at regular intervals thereafter. -/
  | regular
  /-- Art. 9(1), third indent: visual difficulties which may be due to display screen work. -/
  | visualDifficulties
  deriving DecidableEq, Repr

/-- Art. 9(1) to (3): the result of a test or examination. -/
structure TestResult where
  /-- Art. 9(1): the occasion. -/
  occasion : TestOccasion
  /-- Art. 9(2): the test shows an ophthalmological examination is necessary. -/
  examinationNecessary : Bool
  /-- Art. 9(3): the test or examination shows correction is necessary. -/
  correctionNecessary : Bool
  /-- Art. 9(3): normal corrective appliances can be used. -/
  normalAppliancesUsable : Bool
  deriving DecidableEq, Repr

/-- Art. 9(2): entitlement to an ophthalmological examination. -/
def ophthalmologicalEntitled (r : TestResult) : Bool := r.examinationNecessary

/-- Art. 9(2), C-74/95 ruling 1 and para. 35: the entitlement follows from any of the three
    tests. -/
theorem ophthalmological_any_occasion (r : TestResult) (o : TestOccasion) :
    ophthalmologicalEntitled { r with occasion := o } = ophthalmologicalEntitled r := rfl

/-- Art. 9(3): special corrective appliances are owed. -/
def specialAppliancesOwed (r : TestResult) : Bool :=
  r.correctionNecessary && !r.normalAppliancesUsable

/-- Art. 9(3): where normal corrective appliances can be used, none is owed. -/
theorem normal_usable_none_owed (r : TestResult) (h : r.normalAppliancesUsable = true) :
    specialAppliancesOwed r = false := by
  simp [specialAppliancesOwed, h]

/-- Art. 9(3) and C-392/21 ruling 1: a corrective appliance. -/
structure Appliance where
  /-- Spectacles. -/
  spectacles : Bool
  /-- Aimed specifically at correcting and preventing visual difficulties relating to display
      screen work, and appropriate for the work concerned. -/
  forDSEDifficulties : Bool
  /-- Also used outside work. -/
  usedOutsideWork : Bool
  deriving DecidableEq, Repr

/-- Art. 9(3), C-392/21 ruling 1: a special corrective appliance. -/
def Appliance.isSpecial (a : Appliance) : Bool := a.forDSEDifficulties

/-- Art. 9(3), C-392/21 ruling 1: use outside work does not disqualify an appliance. -/
theorem private_use_irrelevant (a : Appliance) (b : Bool) :
    ({ a with usedOutsideWork := b } : Appliance).isSpecial = a.isSpecial := rfl

/-- Art. 9(3), C-392/21 ruling 1: spectacles for display screen difficulties qualify, even when
    worn privately. -/
theorem spectacles_qualify :
    ({ spectacles := true, forDSEDifficulties := true, usedOutsideWork := true } : Appliance).isSpecial
      = true := rfl

/-- Art. 9(3) and (4), C-392/21 ruling 2: how the employer provides the appliance; amounts in
    cents. -/
inductive Provision where
  /-- Direct provision of the appliance. -/
  | direct
  /-- Reimbursement of `reimbursed` against the necessary expenses `necessary`. -/
  | reimbursement (necessary reimbursed : Nat)
  /-- A general salary supplement. -/
  | salarySupplement (amount : Nat)
  deriving DecidableEq, Repr

/-- Art. 9(3) and (4), C-392/21 ruling 2: direct provision, or reimbursement of the necessary
    expenses, discharges the obligation; a general salary supplement never does. -/
def Provision.discharges : Provision → Bool
  | .direct => true
  | .reimbursement n r => decide (n ≤ r)
  | .salarySupplement _ => false

/-- Art. 9(3) and (4), C-392/21 ruling 2: no salary supplement discharges, however large. -/
theorem salarySupplement_never (amount : Nat) :
    (Provision.salarySupplement amount).discharges = false := rfl

/-- Art. 9(4), C-392/21 ruling 2: a partial reimbursement does not discharge. -/
theorem partial_reimbursement_fails (n r : Nat) (h : r < n) :
    (Provision.reimbursement n r).discharges = false := by
  simp only [Provision.discharges, decide_eq_false_iff_not]
  omega

/-- Art. 9(4) and (5): who bears the cost of a measure under Art. 9 (test, examination or
    appliance), in cents. -/
structure MeasureCost where
  /-- Total cost. -/
  total : Nat
  /-- Paid by the employer. -/
  employer : Nat
  /-- Art. 9(5): paid by a national health system. -/
  healthSystem : Nat
  deriving DecidableEq, Repr

/-- Art. 9(4): the share left to the worker. -/
def MeasureCost.workerShare (c : MeasureCost) : Nat := c.total - c.employer - c.healthSystem

/-- Art. 9(4): measures may in no circumstances involve workers in additional cost. -/
def MeasureCost.ok (c : MeasureCost) : Bool := c.workerShare == 0

/-- Art. 9(5): a measure fully paid by a national health system complies with Art. 9(4). -/
theorem health_system_ok (t : Nat) : ({ total := t, employer := 0, healthSystem := t } :
    MeasureCost).ok = true := by
  simp [MeasureCost.ok, MeasureCost.workerShare]

/-- Art. 9(4): any co-payment by the worker breaches the Directive. -/
theorem copayment_breach (c : MeasureCost) (h : c.employer + c.healthSystem < c.total) :
    c.ok = false := by
  simp only [MeasureCost.ok, MeasureCost.workerShare, beq_eq_false_iff_ne, ne_eq]
  omega

/-- Art. 9(1): national parameters (none is set by the Directive). -/
structure EyeRule where
  /-- Art. 9(1), second indent: the regular interval, in months. -/
  intervalMonths : Nat
  /-- Art. 9(1), third indent: days within which a test follows reported difficulties. -/
  difficultyDays : Nat
  deriving DecidableEq, Repr

/-- Art. 9(1): a worker's record. -/
structure EyeRecord where
  /-- First day of display screen work. -/
  start : Date
  /-- Days on which a test was carried out. -/
  tests : List Date
  /-- Days on which visual difficulties possibly due to display screen work were reported. -/
  difficulties : List Date
  deriving DecidableEq, Repr

/-- Helper for Art. 9(1): the latest test on or before `d`. -/
def latestOnOrBefore (tests : List Date) (d : Date) : Option Date :=
  tests.foldl (fun acc t =>
    if t ≤ d then
      match acc with
      | none => some t
      | some a => if a < t then some t else some a
    else acc) none

/-- Art. 9(1), second indent: no test within the regular interval before `asOf`. -/
def regularTestOverdue (intervalMonths : Nat) (tests : List Date) (asOf : Date) : Bool :=
  match latestOnOrBefore tests asOf with
  | none => true
  | some t => decide (t.addMonths intervalMonths < asOf)

/-- Art. 9(1), second indent: a test carried out on the day considered is never overdue. -/
theorem test_today_not_overdue {d : Date} (hd : d.Valid) (i : Nat) :
    regularTestOverdue i [d] d = false := by
  have h1 : latestOnOrBefore [d] d = some d := by
    unfold latestOnOrBefore
    simp only [List.foldl]
    rw [ite_eq_left (show d ≤ d from Nat.le_refl _)]
  unfold regularTestOverdue
  rw [h1]
  simp only [decide_eq_false_iff_not]
  exact Nat.not_lt.mpr (Date.toDays_le_addMonths hd i)

/-- Art. 9(1): compliance on `asOf` with the three indents: a test on or before the first day
    of screen work, no overdue regular test, and a test after each reported difficulty within
    the national number of days. -/
def eyeTestsOk (rule : EyeRule) (rec : EyeRecord) (asOf : Date) : Bool :=
  (decide (asOf < rec.start) ||
    (rec.tests.any (· ≤ rec.start) && !regularTestOverdue rule.intervalMonths rec.tests asOf))
  && rec.difficulties.all fun r =>
    decide (asOf ≤ r.addDays rule.difficultyDays) ||
      rec.tests.any fun t => decide (r ≤ t) && decide (t ≤ r.addDays rule.difficultyDays)

/-! ## Arts. 10, 10a, 10b and 11: delegated acts and dates -/

/-- Art. 11(1): date of adoption (29 May 1990). -/
def adopted : Date := ⟨1990, 5, 29⟩

/-- Art. 11(1): publication, OJ L 156, 21.6.1990. -/
def published : Date := ⟨1990, 6, 21⟩

/-- Art. 11(1): transposition deadline, 31 December 1992. -/
def transpositionDeadline : Date := ⟨1992, 12, 31⟩

/-- Arts. 4 and 11(1): the cut-off for new workstations is the transposition deadline. -/
theorem cutoff_eq_transposition : cutoff = transpositionDeadline := rfl

/-- Arts. 5 and 11(1): the dates are in order. -/
theorem dates_ordered :
    adopted < published ∧ published < transpositionDeadline ∧
      transpositionDeadline < adaptationDeadline := by decide

/-- Art. 10a(2): end of the `k`-th five-year period of the delegation (from 0), as in
    Art. 9a(2) of Directive 89/656/EEC (same start, 26 July 2019). -/
def delegationPeriodEnd (k : Nat) : Date := PPEUse.delegationPeriodEnd k

/-- Art. 10a(2): the Commission's report, nine months before the end of the period. -/
def delegationReportDue (k : Nat) : Date := PPEUse.delegationReportDue k

/-- Art. 10a(2): last day to oppose the tacit extension, three months before the end. -/
def oppositionDeadline (k : Nat) : Date := PPEUse.oppositionDeadline k

/-- Art. 10a(2): the first period ends on 26 July 2024, the report was due on 26 October 2023
    and opposition was possible until 26 April 2024. -/
theorem first_period :
    delegationPeriodEnd 0 = ⟨2024, 7, 26⟩ ∧ delegationReportDue 0 = ⟨2023, 10, 26⟩ ∧
      oppositionDeadline 0 = ⟨2024, 4, 26⟩ := by decide

/-- Art. 10a(2): the second period, after tacit extension, ends on 26 July 2029. -/
theorem second_period : delegationPeriodEnd 1 = ⟨2029, 7, 26⟩ := by decide

/-- Art. 10a(3): a revocation takes effect the day after publication, or on a later date
    specified in the decision. -/
def revocationEffective (pub : Date) (specified : Option Date) : Date :=
  match specified with
  | none => pub.addDays 1
  | some d => if pub.addDays 1 ≤ d then d else pub.addDays 1

/-- Art. 10a(3): a revocation never takes effect on the day of publication. -/
theorem revocation_after_publication (pub : Date) (s : Option Date) :
    pub.addDays 1 ≤ revocationEffective pub s := by
  unfold revocationEffective
  cases s with
  | none => exact Nat.le_refl _
  | some d =>
    simp only
    split
    · assumption
    · exact Nat.le_refl _

/-- Art. 10a(6): end of the objection period, two months from notification, four if
    extended. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  PPEUse.objectionPeriodEnd notified extended

/-- Art. 10a(6): earliest entry into force of an ordinary delegated act, `none` on
    objection. -/
def ordinaryEntry (notified : Date) (extended objected : Bool) (bothNoObjection : Option Date) :
    Option Date :=
  PPEUse.ordinaryEntry notified extended objected bothNoObjection

/-- Art. 10a(6): an objection prevents entry into force. -/
theorem objection_blocks (n : Date) (e : Bool) (b : Option Date) :
    ordinaryEntry n e true b = none := by
  simp [ordinaryEntry, PPEUse.ordinaryEntry]

/-- Art. 10b: an urgent delegated act applies from adoption until an objection is
    notified. -/
def urgentApplies (adoptedOn : Date) (objectionNotified : Option Date) (d : Date) : Bool :=
  PPEUse.urgentApplies adoptedOn objectionNotified d

/-- Art. 10b(2): once an objection is notified, the urgent act no longer applies. -/
theorem urgent_stops (a o d : Date) (h : o ≤ d) : urgentApplies a (some o) d = false :=
  PPEUse.urgent_stops a o d h

/-- Art. 12 of 31990L0270: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art12Addressees : List String := ["Member States"]

end EuLaw.Social.DisplayScreens
