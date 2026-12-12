import EuLawLean.Time.Calendar
import EuLawLean.Social.WorkingTime

/-!
# Directive 94/33/EC: protection of young people at work

Source: Council Directive 94/33/EC of 22 June 1994 on the protection of young people at work,
OJ L 216, 20.8.1994, p. 12, ELI <http://data.europa.eu/eli/dir/1994/33/oj>, CELEX 31994L0033.
Version used: the consolidated text 01994L0033-20190726
(<https://eur-lex.europa.eu/eli/dir/1994/33/2019-07-26/eng>), retrieved from CELLAR on 11
December 2026 (<http://publications.europa.eu/resource/celex/01994L0033-20190726>), which incorporates
Directive 2007/30/EC (M1: Art. 17a, implementation report), Directive 2014/27/EU (M2: Annex,
references to Regulation 1272/2008) and Regulation (EU) 2019/1243 (M3: Arts. 15 and 15a,
delegated acts). No later amendment is listed by CELLAR.

Checked figures and rules:
* Art. 1(1): the minimum working or employment age is not lower than the age at which compulsory
  full-time schooling ends, and in any event not lower than 15.
* Art. 2(1): persons under 18 with an employment contract or relationship. Art. 2(2): Member
  States may exclude occasional or short-term (a) domestic service in a private household or
  (b) harmless work in a family undertaking.
* Art. 3: (b) child: a young person under 15 or still subject to compulsory full-time
  schooling; (c) adolescent: at least 15 and under 18 and no longer subject to it; (d) light
  work; (e), (f) working time and rest period.
* Art. 4(1): work by children is prohibited. Art. 4(2): Member States may lift the prohibition
  for (a) Art. 5 activities, (b) children of at least 14 under a combined work/training or
  in-plant work-experience scheme, (c) light work from 14, or from 13 for a limited number of
  hours in categories determined by national law. Art. 4(3): working conditions of such light
  work set nationally.
* Art. 5(1): cultural, artistic, sports or advertising performances need prior individual
  authorisation; Art. 5(3): from 13, a general authorisation by law; Art. 5(4): existing
  authorisation systems for modelling agencies may be retained.
* Art. 6: risk assessment before young people begin work and on any major change, covering the
  five points (a) to (e); free health assessment where it shows a risk; information of young
  people and of the legal representatives of children; protective and preventive services.
* Art. 7(2): prohibited work (a) to (e) and the Annex; Art. 7(3): derogation for adolescents
  where indispensable for vocational training, under supervision of a competent person.
* Art. 8(1), for children working under Art. 4(2)(b) or (c): (a) 8 hours a day and 40 a week
  under a work/training or work-experience scheme; (b) 2 hours on a school day and 12 a week in
  term time, never more than 7 hours a day (8 from age 15, at the option of the Member State);
  (c) 7 hours a day and 35 a week during a period of at least a week when school is not
  operating (8 and 40 from age 15, at the option of the Member State); (d) 7 hours and 35 for
  light work by children no longer in compulsory schooling. Art. 8(2): adolescents, 8 hours a
  day and 40 a week. Art. 8(3): training time counts as working time. Art. 8(4): with several
  employers, working days and working time are cumulative. Art. 8(5): derogations from
  Art. 8(1)(a) and 8(2) only.
* Art. 9(1): no work by children between 20:00 and 06:00; adolescents, 22:00 to 06:00 or 23:00
  to 07:00 (Member State choice). Art. 9(2)(a): authorisation in specific areas of activity,
  but by Art. 9(2)(b) work stays prohibited from midnight to 04:00, save in shipping or
  fisheries, armed forces or police, hospitals and cultural, artistic, sports or advertising
  activities. Art. 9(3): free health assessment before night work.
* Art. 10(1): daily rest of 14 consecutive hours for children and 12 for adolescents per
  24-hour period. Art. 10(2): two days per seven-day period, consecutive if possible, reducible
  to 36 consecutive hours for technical or organisational reasons. Art. 10(3): interruption for
  split or short work. Art. 10(4): derogations for adolescents in the sectors (a) to (f).
* Art. 11: a period free of any work in the school holidays, as far as possible.
* Art. 12: a break of at least 30 minutes where daily working time is more than four and a half
  hours.
* Art. 13: force majeure derogation from Arts. 8(2), 9(1)(b), 10(1)(b) and, for adolescents,
  Art. 12, for temporary work that must be done immediately, if no adult is available and with
  equivalent compensatory rest within three weeks.
* Art. 15a(2): delegation for five years from 26 July 2019, tacitly extended for identical
  periods; report nine months and opposition three months before the end of each period.
  Art. 15a(6): two months for objections, extendable by two months.
* Art. 17(1): transposition by 22 June 1996; Art. 17(1)(b): United Kingdom transitional
  derogation for four years from that date.

No judgment of the Court of Justice is relied on.

## Model

Time is counted in minutes from midnight of day 0 (minute 0), with the schedule types of
`EuLaw.Social.WorkingTime`: a schedule is a list of periods (work, on-call, stand-by, rest,
leave) starting at minute 0. A person's status is either a child in one of the Art. 8(1)
regimes (or an Art. 5 performer) or an adolescent. National choices and derogations are
parameters. The checker is a conjunction of `List.all` tests whose requirements (limits,
banned windows, rest minima, break duty) are gathered in `Reqs`, so that comparisons between
statuses reduce to comparisons of requirements (`check_mono`).

## Assumptions

* Art. 8: "a day" is a calendar day (midnight to midnight); "a week" is each period of seven
  days from day 0, the last one possibly incomplete. The weekly limit of Art. 8(1)(b) applies to
  term-time weeks; the term-time regime applies to the whole schedule given.
* Art. 8(3), (4): training time is recorded as work; several employers are handled by summing
  their schedules (`dayWorkAll`, `weekWorkAll`); the rest, night and break checks run on the
  combined schedule of the young person.
* Art. 8(1)(b), (c): "may be raised" is a Member State option (`raise15Term`, `raise15Holiday`).
  Art. 8(1)(d): no uplift, and none is needed: a child out of compulsory schooling is under 15
  (`child_out_of_school_under15`).
* Arts. 8(1), 9(1)(a), 10(1)(a), 10(2) first indent and 11 apply to children working under
  Art. 4(2)(b) or (c); an Art. 5 performer has no hour, night or rest limit from the Directive
  (Art. 5(2) leaves the working conditions to the Member States), but Art. 12 applies.
* Art. 9: the ban is a window of minutes per day; a schedule complies if no working time falls
  in it. Art. 9(2)(b), second subparagraph: read as allowing, in the listed cases, work in the
  whole Art. 9(1)(b) period, the midnight to 04:00 core included, whether or not Art. 9(2)(a) is
  also used. The conditions (objective grounds, compensatory rest, Art. 1 objectives) are inputs
  folded into the authorisation flag.
* Art. 10(1): "for each 24-hour period" is checked, as in `WorkingTime` for Art. 3 of Directive
  2003/88, on the 24 hours after each start of work that lie within the schedule. Art. 10(2):
  "two days" is 48 hours; each complete seven-day period from day 0 is checked; if consecutive
  rest is not possible (`consecutiveImpossible`), rest runs counting one day per full 24 hours
  are summed. Art. 10(3): where the Member State allows interruption, the total rest in the
  period is counted instead of the longest run. "In principle include Sunday" is not modelled.
* Art. 12: daily working time is the working time of a working day as split by
  `WorkingTime.workDays` (between non-working runs of at least 11 hours); a break is a
  non-working run of at least 30 minutes inside it.
* Art. 13: "within the following three weeks" is 21 days.
* Art. 7(2), second subparagraph: work in the Annex is treated as prohibited work (it
  illustrates points (b) to (e)).
* Art. 5(4): work through a modelling agency authorised under a retained national system is
  an alternative to the individual authorisation of Art. 5(1).
* Art. 11: "a period free of any work" is read as at least one holiday day without any work;
  the Directive sets no length. "As far as possible" is an input.
* Arts. 15a and 17: dates are computed by calendar months (`Date.addMonths`), without the
  rules of Regulation 1182/71 on the start and end of periods: the first delegation period
  ends on 26 July 2024, the report is due on 26 October 2023 and the opposition deadline is
  26 April 2024; the United Kingdom period ended on 22 June 2000.

Not modelled: Art. 9(3) health assessment before night work, Art. 14 (penalties), Art. 15
(scope of the delegated power), Art. 16 (non-reduction), Art. 17(2), (3) and Art. 17a
(references and reports), Art. 18 (addressees), and the national content of the derogations.
-/

namespace EuLaw.Social.YoungWorkers

open EuLaw.Time

/-! ## Persons (Arts. 1 to 3) -/

/-- A person in employment, as far as the Directive is concerned. -/
structure Person where
  age : Nat
  /-- Still subject to compulsory full-time schooling under national law (Art. 3(b), (c)). -/
  compulsorySchooling : Bool
  /-- Art. 2(1): an employment contract or relationship. -/
  employed : Bool := true
  deriving DecidableEq, Repr

/-- Art. 2(1), Art. 3(a): young person, under 18 and employed. -/
def Person.isYoung (p : Person) : Bool := p.employed && decide (p.age < 18)

/-- Art. 3(b): child, a young person under 15 or still in compulsory full-time schooling. -/
def Person.isChild (p : Person) : Bool := p.isYoung && (decide (p.age < 15) || p.compulsorySchooling)

/-- Art. 3(c): adolescent, a young person of at least 15 no longer in compulsory schooling. -/
def Person.isAdolescent (p : Person) : Bool :=
  p.isYoung && decide (15 ≤ p.age) && !p.compulsorySchooling

/-- Art. 3(b), (c): every young person is a child or an adolescent. -/
theorem young_iff (p : Person) :
    p.isYoung = true ↔ p.isChild = true ∨ p.isAdolescent = true := by
  unfold Person.isChild Person.isAdolescent
  cases p.isYoung <;> cases p.compulsorySchooling <;> simp <;> omega

/-- Art. 3(b), (c): nobody is both a child and an adolescent. -/
theorem not_child_and_adolescent (p : Person) :
    ¬ (p.isChild = true ∧ p.isAdolescent = true) := by
  unfold Person.isChild Person.isAdolescent
  cases p.isYoung <;> cases p.compulsorySchooling <;> simp <;> omega

/-- Art. 3(b): a 16-year-old still in compulsory schooling is a child, not an adolescent. -/
theorem schoolchild_16 : (Person.mk 16 true true).isChild = true ∧
    (Person.mk 16 true true).isAdolescent = false := by decide

/-- Art. 3(b), (c): a child no longer in compulsory schooling is under 15 (so the Art. 8(1)(d)
    regime never meets the age-15 uplifts). -/
theorem child_out_of_school_under15 (p : Person) (hc : p.isChild = true)
    (hs : p.compulsorySchooling = false) : p.age < 15 := by
  unfold Person.isChild at hc
  rw [hs] at hc
  simp at hc
  exact hc.2

/-- Art. 1(1): minimum working age, given the age at which compulsory full-time schooling ends;
    never below 15. -/
def minimumWorkingAge (schoolLeavingAge : Nat) : Nat := max schoolLeavingAge 15

/-- Art. 1(1): the minimum working age is at least 15 and at least the school-leaving age. -/
theorem minimumWorkingAge_ge (a : Nat) :
    15 ≤ minimumWorkingAge a ∧ a ≤ minimumWorkingAge a := by
  unfold minimumWorkingAge; omega

/-- Art. 2(2): kinds of work a Member State may exclude. -/
inductive ExcludableWork where
  /-- Art. 2(2)(a): domestic service in a private household. -/
  | domesticService
  /-- Art. 2(2)(b): work not harmful, damaging or dangerous in a family undertaking. -/
  | harmlessFamilyWork
  deriving DecidableEq, Repr

/-- Art. 2: the Directive applies to the engagement of `p`, unless the Member State excluded
    occasional or short-term work of an Art. 2(2) kind. -/
def inScope (p : Person) (memberStateExcludes : Bool) (occasionalOrShortTerm : Bool)
    (kind : Option ExcludableWork) : Bool :=
  p.isYoung && !(memberStateExcludes && occasionalOrShortTerm && kind.isSome)

/-! ## Work by children (Arts. 4 and 5) -/

/-- Arts. 4 and 5: what a child is engaged to do. -/
inductive ChildActivity where
  /-- Art. 5(1): performance in cultural, artistic, sports or advertising activities. -/
  | performance
  /-- Art. 4(2)(b): combined work/training scheme or in-plant work-experience scheme. -/
  | workTraining
  /-- Art. 4(2)(c): light work (Art. 3(d)); `nationalCategory13` if the work is in a category
      that national law opens to children of 13. -/
  | lightWork (nationalCategory13 : Bool)
  /-- Any other work. -/
  | other
  deriving DecidableEq, Repr

/-- Member State choices under Arts. 4(2) and 5. -/
structure ChildOptions where
  /-- Art. 4(2)(a). -/
  performances : Bool := true
  /-- Art. 4(2)(b). -/
  workTraining : Bool := true
  /-- Art. 4(2)(c). -/
  lightWork : Bool := true
  /-- Art. 5(3): general authorisation by law from 13. -/
  generalAuthorisation13 : Bool := false
  /-- Art. 5(4): an existing authorisation system for modelling agencies. -/
  modellingSystem : Bool := false
  deriving Repr

/-- Arts. 4(2) and 5(1), (4): facts of a child's engagement. -/
structure ChildEngagement where
  activity : ChildActivity
  /-- Art. 5(1): prior authorisation by the competent authority in the individual case. -/
  individualAuthorisation : Bool := false
  /-- Art. 5(4): through a modelling agency authorised under the national system. -/
  modellingAgency : Bool := false
  /-- Art. 4(2)(b): the conditions of the competent authority are met. -/
  schemeConditionsMet : Bool := true
  /-- Art. 3(d)(i), (ii): the work is light work. -/
  isLight : Bool := true
  deriving Repr

/-- Art. 4: work by a child aged `age` is permitted only within an Art. 4(2) exception. -/
def childWorkPermitted (o : ChildOptions) (age : Nat) (e : ChildEngagement) : Bool :=
  match e.activity with
  | .performance =>
    o.performances && (e.individualAuthorisation || (o.generalAuthorisation13 && decide (13 ≤ age)) ||
      (o.modellingSystem && e.modellingAgency))
  | .workTraining => o.workTraining && decide (14 ≤ age) && e.schemeConditionsMet
  | .lightWork cat13 =>
    o.lightWork && e.isLight && (decide (14 ≤ age) || (decide (13 ≤ age) && cat13))
  | .other => false

/-- Art. 4(1): work outside the Art. 4(2) exceptions is always prohibited. -/
theorem other_prohibited (o : ChildOptions) (age : Nat) (e : ChildEngagement)
    (h : e.activity = .other) : childWorkPermitted o age e = false := by
  simp [childWorkPermitted, h]

/-- Art. 4(1): a Member State that uses no option prohibits all work by children. -/
theorem no_options_prohibited (age : Nat) (e : ChildEngagement) :
    childWorkPermitted { performances := false, workTraining := false, lightWork := false }
      age e = false := by
  unfold childWorkPermitted; cases e.activity <;> simp

/-- Arts. 4(2), 5: under 13, only an Art. 5 performance (or modelling) can be permitted. -/
theorem under13_only_performances (o : ChildOptions) (age : Nat) (e : ChildEngagement)
    (ha : age < 13) (h : childWorkPermitted o age e = true) : e.activity = .performance := by
  unfold childWorkPermitted at h
  cases hact : e.activity with
  | performance => rfl
  | workTraining => rw [hact] at h; simp at h; omega
  | lightWork c => rw [hact] at h; simp at h; omega
  | other => rw [hact] at h; simp at h

/-! ## Employer obligations and prohibited work (Arts. 6 and 7) -/

/-- Art. 6(2)(a) to (e): the points the risk assessment must address. -/
inductive AssessmentPoint where
  | workplaceLayout | exposureToAgents | workEquipment | organisationOfWork | training
  deriving DecidableEq, Repr

/-- All five points of Art. 6(2). -/
def allPoints : List AssessmentPoint :=
  [.workplaceLayout, .exposureToAgents, .workEquipment, .organisationOfWork, .training]

/-- Art. 6(2): what an employer did. -/
structure EmployerConduct where
  /-- Art. 6(2): assessment made before the young person began work. -/
  assessedBeforeStart : Bool
  /-- Art. 6(2): a major change in working conditions occurred. -/
  majorChange : Bool := false
  /-- Art. 6(2): assessment renewed after that change. -/
  reassessedAfterChange : Bool := false
  /-- Art. 6(2): points the assessment addressed. -/
  points : List AssessmentPoint
  /-- Art. 6(2), third subparagraph: the assessment shows a risk. -/
  riskFound : Bool := false
  /-- Free assessment and monitoring of health at regular intervals. -/
  freeHealthMonitoring : Bool := false
  /-- Art. 6(3): young people informed of risks and measures. -/
  informedYoungPerson : Bool
  /-- Art. 6(3): legal representatives of a child informed. -/
  informedRepresentatives : Bool
  /-- Art. 6(4): protective and preventive services involved. -/
  servicesInvolved : Bool
  deriving Repr

/-- Art. 6: the employer's obligations are met; `child` adds the duty to inform the legal
    representatives. -/
def employerDutiesMet (child : Bool) (c : EmployerConduct) : Bool :=
  c.assessedBeforeStart && (!c.majorChange || c.reassessedAfterChange) &&
  allPoints.all (c.points.contains ·) &&
  (!c.riskFound || c.freeHealthMonitoring) &&
  c.informedYoungPerson && (!child || c.informedRepresentatives) && c.servicesInvolved

/-- Art. 7(2) and the Annex: kinds of prohibited work. -/
inductive Hazard where
  /-- Art. 7(2)(a): objectively beyond physical or psychological capacity. -/
  | beyondCapacity
  /-- Art. 7(2)(b): harmful exposure to toxic, carcinogenic or similar agents. -/
  | harmfulAgents
  /-- Art. 7(2)(c): harmful exposure to radiation. -/
  | radiation
  /-- Art. 7(2)(d): accident risks young persons cannot recognise or avoid. -/
  | accidentRisk
  /-- Art. 7(2)(e): extreme cold or heat, noise or vibration. -/
  | extremeConditions
  /-- Annex, point I: agents. -/
  | annexAgent
  /-- Annex, point II: processes and work. -/
  | annexProcess
  deriving DecidableEq, Repr

/-- Art. 7(3): conditions of the vocational training derogation. -/
structure TrainingDerogation where
  /-- Authorised by national legislative or regulatory provision. -/
  authorised : Bool
  /-- Indispensable for the adolescent's vocational training. -/
  indispensable : Bool
  /-- Supervised by a competent person (Art. 7 of Directive 89/391/EEC). -/
  supervised : Bool
  /-- The protection of Directive 89/391/EEC is guaranteed. -/
  frameworkProtection : Bool
  deriving Repr

/-- Art. 7: a young person may be employed in work with these hazards. -/
def hazardousWorkPermitted (adolescent : Bool) (hazards : List Hazard)
    (d : TrainingDerogation) : Bool :=
  hazards.isEmpty ||
    (adolescent && d.authorised && d.indispensable && d.supervised && d.frameworkProtection)

/-- Art. 7(2), (3): a child may never be employed in hazardous work. -/
theorem child_no_hazardous (h : Hazard) (hs : List Hazard) (d : TrainingDerogation) :
    hazardousWorkPermitted false (h :: hs) d = false := rfl

/-! ## Time units -/

/-- Helper for Arts. 8 to 10: one day, in minutes. -/
def day : Nat := 1440
/-- Helper for Arts. 8 and 10: seven days, in minutes. -/
def week : Nat := 10080
/-- Helper for Arts. 8 to 10: one hour, in minutes. -/
def hour : Nat := 60

/-! ## Statuses, sectors and parameters -/

/-- Art. 8(1): the regime of a child's work. -/
inductive ChildRegime where
  /-- Art. 8(1)(a): combined work/training or in-plant work-experience scheme. -/
  | workTraining
  /-- Art. 8(1)(b): term time, outside school hours; `schoolDays` are the day indices of
      school days. -/
  | termTime (schoolDays : List Nat)
  /-- Art. 8(1)(c): a period of at least a week when school is not operating. -/
  | holiday
  /-- Art. 8(1)(d): light work by a child no longer in compulsory schooling. -/
  | lightWorkAfterSchool
  /-- Art. 5: performance in cultural, artistic, sports or advertising activities. -/
  | performance
  deriving DecidableEq, Repr

/-- The status of the young person for Arts. 8 to 13. -/
inductive Status where
  | child (r : ChildRegime)
  | adolescent
  deriving DecidableEq, Repr

/-- Sectors relevant to Arts. 9(2)(b) and 10(4). -/
inductive Sector where
  | shippingOrFisheries
  | armedForcesOrPolice
  | hospitals
  | agriculture
  | tourismOrHoreca
  /-- Art. 10(4)(f): activities with periods of work split up over the day. -/
  | splitWork
  | cultural
  | other
  deriving DecidableEq, Repr

/-- Art. 9(2)(b), second subparagraph: cases where adolescents may work in the night period. -/
def Sector.nightDerogable : Sector → Bool
  | .shippingOrFisheries | .armedForcesOrPolice | .hospitals | .cultural => true
  | _ => false

/-- Art. 10(4)(a) to (f): cases where the adolescents' rest rules may be derogated from. -/
def Sector.restDerogable : Sector → Bool
  | .shippingOrFisheries | .armedForcesOrPolice | .hospitals | .agriculture | .tourismOrHoreca
  | .splitWork => true
  | _ => false

/-- Art. 9(1)(b): the Member State's choice of night period for adolescents. -/
inductive NightOption where
  | tenToSix
  | elevenToSeven
  deriving DecidableEq, Repr

/-- Art. 13: facts of a force majeure situation (Art. 5(4) of Directive 89/391/EEC). -/
structure ForceMajeure where
  temporary : Bool
  mustBePerformedImmediately : Bool
  noAdultAvailable : Bool
  /-- Days until equivalent compensatory rest is granted. -/
  compensatoryRestWithinDays : Nat
  deriving DecidableEq, Repr

/-- Art. 13: the conditions are met ("within the following three weeks": 21 days). -/
def ForceMajeure.valid (f : ForceMajeure) : Bool :=
  f.temporary && f.mustBePerformedImmediately && f.noAdultAvailable &&
    decide (f.compensatoryRestWithinDays ≤ 21)

/-- Art. 8(1), (5) and Arts. 9 to 10: national choices, derogations and the situation of the work. -/
structure Params where
  /-- Art. 8(1)(b): term-time daily cap raised to eight hours from 15. -/
  raise15Term : Bool := false
  /-- Art. 8(1)(c): holiday limits raised to 8 and 40 hours from 15. -/
  raise15Holiday : Bool := false
  /-- Art. 8(5): derogation from Art. 8(1)(a) and 8(2). -/
  hoursDerogation : Bool := false
  /-- Art. 9(1)(b). -/
  nightOption : NightOption := .tenToSix
  /-- Art. 9(2)(a): night work authorised in the area of activity (the 00:00 to 04:00 core
      remains). -/
  nightAreas : Bool := false
  /-- Art. 9(2)(b), second subparagraph: night work authorised in a listed case. -/
  nightSectorAuthorised : Bool := false
  /-- Art. 10(2), second subparagraph: technical or organisational reasons. -/
  weeklyRestReduced : Bool := false
  /-- Art. 10(2): consecutive weekly rest days not possible. -/
  consecutiveImpossible : Bool := false
  /-- Art. 10(3): interruption of rest for split or short work. -/
  restInterrupted : Bool := false
  /-- Art. 10(4): rest derogation authorised. -/
  restDerogationAuthorised : Bool := false
  /-- Art. 13: force majeure derogations authorised by the Member State. -/
  forceMajeureAuthorised : Bool := false
  /-- Art. 13: the force majeure situation, if any. -/
  forceMajeure : Option ForceMajeure := none
  sector : Sector := .other
  deriving Repr

/-- Art. 13: the force majeure derogation is available. -/
def Params.forceMajeureApplies (p : Params) : Bool :=
  p.forceMajeureAuthorised && match p.forceMajeure with
    | some f => f.valid
    | none => false

/-! ## Requirements (Arts. 8 to 10 and 12) -/

/-- Daily working time limit in minutes on day `d` (`none`: no limit set by the Directive). -/
def dailyLimit (p : Params) (age : Nat) : Status → Nat → Option Nat
  | .child .workTraining, _ => if p.hoursDerogation then none else some (8 * hour)
  | .child (.termTime sd), d =>
    if sd.contains d then some (2 * hour)
    else if p.raise15Term && decide (15 ≤ age) then some (8 * hour) else some (7 * hour)
  | .child .holiday, _ => if p.raise15Holiday && decide (15 ≤ age) then some (8 * hour) else some (7 * hour)
  | .child .lightWorkAfterSchool, _ => some (7 * hour)
  | .child .performance, _ => none
  | .adolescent, _ => if p.hoursDerogation || p.forceMajeureApplies then none else some (8 * hour)

/-- Art. 8(1) and (2): weekly working time limit in minutes. -/
def weeklyLimit (p : Params) (age : Nat) : Status → Option Nat
  | .child .workTraining => if p.hoursDerogation then none else some (40 * hour)
  | .child (.termTime _) => some (12 * hour)
  | .child .holiday => if p.raise15Holiday && decide (15 ≤ age) then some (40 * hour) else some (35 * hour)
  | .child .lightWorkAfterSchool => some (35 * hour)
  | .child .performance => none
  | .adolescent => if p.hoursDerogation || p.forceMajeureApplies then none else some (40 * hour)

/-- The Art. 9 night window ending at minute `e` of day `d`, `len` minutes long (on day 0 it is
    cut at midnight, the start of the schedule). -/
def window (d e len : Nat) : Nat × Nat := (d * day + e - len, d * day + e)

/-- Art. 9: banned windows for day `d` (each night ends on day `d`). -/
def nightWindows (p : Params) : Status → Nat → List (Nat × Nat)
  | .child .performance, _ => []
  | .child _, d => [window d (6 * hour) (10 * hour)]
  | .adolescent, d =>
    if p.forceMajeureApplies || (p.nightSectorAuthorised && p.sector.nightDerogable) then []
    else if p.nightAreas then [window d (4 * hour) (4 * hour)]
    else match p.nightOption with
      | .tenToSix => [window d (6 * hour) (8 * hour)]
      | .elevenToSeven => [window d (7 * hour) (8 * hour)]

/-- Art. 10(1): minimum daily rest, in minutes. -/
def dailyRestMin (p : Params) : Status → Option Nat
  | .child .performance => none
  | .child _ => some (14 * hour)
  | .adolescent =>
    if p.forceMajeureApplies || (p.restDerogationAuthorised && p.sector.restDerogable) then none
    else some (12 * hour)

/-- Art. 10(2): minimum weekly rest, in minutes (not affected by Art. 13). -/
def weeklyRestMin (p : Params) : Status → Option Nat
  | .child .performance => none
  | .child _ => some (if p.weeklyRestReduced then 36 * hour else 2 * day)
  | .adolescent =>
    if p.restDerogationAuthorised && p.sector.restDerogable then none
    else some (if p.weeklyRestReduced then 36 * hour else 2 * day)

/-- Art. 12, with Art. 13 for adolescents: the break duty applies. -/
def breakDuty (p : Params) : Status → Bool
  | .adolescent => !p.forceMajeureApplies
  | .child _ => true

/-- Arts. 8 to 10 and 12: the requirements of a status, as data. -/
structure Reqs where
  daily : Nat → Option Nat
  weekly : Option Nat
  night : Nat → List (Nat × Nat)
  dailyRest : Option Nat
  weeklyRest : Option Nat
  breaks : Bool

/-- Arts. 8 to 10 and 12: the requirements for a young person of age `age` with status `st`. -/
def reqs (p : Params) (age : Nat) (st : Status) : Reqs :=
  ⟨dailyLimit p age st, weeklyLimit p age st, nightWindows p st, dailyRestMin p st,
   weeklyRestMin p st, breakDuty p st⟩

/-! ## Measuring a schedule -/

/-- Helper for Arts. 8 to 12: a young person's schedule from midnight of day 0. -/
abbrev Schedule := List WorkingTime.Period

/-- Helper for Arts. 8 to 12: the periods with their start minute. -/
def tl (s : Schedule) : List (Nat × WorkingTime.Period) := WorkingTime.timeline 0 s

/-- Helper for Arts. 8 to 12: end of the schedule. -/
def finish (s : Schedule) : Nat := WorkingTime.endOf 0 s

/-- Helper for Arts. 8 to 12: runs of working and non-working time. -/
def runsOf (s : Schedule) : List WorkingTime.Run := WorkingTime.runs (tl s)

/-- Helper for Art. 8: working minutes in `[lo, hi)`. -/
def workIn (s : Schedule) (lo hi : Nat) : Nat :=
  ((tl s).map (WorkingTime.minutesIn WorkingTime.Kind.isWorkingTime lo hi)).sum

/-- Art. 8(1)(a), (b): working time on calendar day `d`. -/
def dayWork (s : Schedule) (d : Nat) : Nat := workIn s (d * day) (d * day + day)

/-- Art. 8(1)(a), (b) and (2): working time in week `w`. -/
def weekWork (s : Schedule) (w : Nat) : Nat := workIn s (w * week) (w * week + week)

/-- Art. 8(4): working time with several employers is cumulative. -/
def dayWorkAll (ss : List Schedule) (d : Nat) : Nat := (ss.map (dayWork · d)).sum

/-- Art. 8(4), weekly. -/
def weekWorkAll (ss : List Schedule) (w : Nat) : Nat := (ss.map (weekWork · w)).sum

/-- Helper for Arts. 8 to 12: calendar days touched by the schedule. -/
def numDays (s : Schedule) : Nat := (finish s + day - 1) / day

/-- Helper for Arts. 8 and 10: weeks touched by the schedule. -/
def numWeeks (s : Schedule) : Nat := (finish s + week - 1) / week

/-- Helper for Arts. 8 and 9: working minutes of the runs inside `[lo, hi)`. -/
def runWorkIn (rs : List WorkingTime.Run) (w : Nat × Nat) : Nat :=
  (rs.map fun r => if r.1 then WorkingTime.overlap w.1 w.2 r.2.1 r.2.2 else 0).sum

/-- Helper for Art. 10: rest minutes of the runs inside `[lo, hi)`. -/
def runRestIn (rs : List WorkingTime.Run) (lo hi : Nat) : Nat :=
  (rs.map fun r => if r.1 then 0 else WorkingTime.overlap lo hi r.2.1 r.2.2).sum

/-- Helper for Art. 10(1)(b): full days of rest in `[lo, hi)`, each run counting one day per full 24 hours. -/
def restDaysIn (rs : List WorkingTime.Run) (lo hi : Nat) : Nat :=
  (rs.map fun r => if r.1 then 0 else WorkingTime.overlap lo hi r.2.1 r.2.2 / day).sum

/-- Helper for Art. 8: a limit is respected (`none`: no limit). -/
def within (lim : Option Nat) (x : Nat) : Bool :=
  match lim with
  | none => true
  | some l => decide (x ≤ l)

/-- Helper for Art. 10: a minimum is reached (`none`: no minimum). -/
def reaches (min : Option Nat) (x : Nat) : Bool :=
  match min with
  | none => true
  | some m => decide (m ≤ x)

/-! ## The checks -/

/-- Art. 8: daily limits, with Art. 8(4) cumulation over the employers' schedules. -/
def hoursDailyOk (r : Reqs) (ss : List Schedule) (n : Nat) : Bool :=
  (List.range n).all fun d => within (r.daily d) (dayWorkAll ss d)

/-- Art. 8: weekly limits. -/
def hoursWeeklyOk (r : Reqs) (ss : List Schedule) (n : Nat) : Bool :=
  (List.range n).all fun w => within r.weekly (weekWorkAll ss w)

/-- Art. 9: no working time in a banned window. -/
def nightOk (r : Reqs) (s : Schedule) : Bool :=
  (List.range (numDays s + 1)).all fun d => (r.night d).all fun w => runWorkIn (runsOf s) w = 0

/-- Art. 10(1) with Art. 10(3): rest in the 24 hours after each start of work. -/
def dailyRestOk (p : Params) (r : Reqs) (s : Schedule) : Bool :=
  (WorkingTime.workStarts (runsOf s)).all fun t =>
    !decide (t + day ≤ finish s) ||
      reaches r.dailyRest (if p.restInterrupted then runRestIn (runsOf s) t (t + day)
        else WorkingTime.longestRest (runsOf s) t (t + day))

/-- Art. 10(2) with Art. 10(3): rest in each complete seven-day period. -/
def weeklyRestOk (p : Params) (r : Reqs) (s : Schedule) : Bool :=
  (List.range (finish s / week)).all fun i =>
    let lo := i * week
    let hi := lo + week
    if p.restInterrupted then reaches r.weeklyRest (runRestIn (runsOf s) lo hi)
    else if p.consecutiveImpossible then
      reaches r.weeklyRest (WorkingTime.longestRest (runsOf s) lo hi) ||
        (r.weeklyRest.isSome && decide (2 ≤ restDaysIn (runsOf s) lo hi))
    else reaches r.weeklyRest (WorkingTime.longestRest (runsOf s) lo hi)

/-- Art. 12: four and a half hours. -/
def breakThreshold : Nat := 270
/-- Art. 12: 30 minutes. -/
def minBreak : Nat := 30

/-- Art. 12: each working day of more than four and a half hours has a break of 30 minutes. -/
def breaksOk (r : Reqs) (s : Schedule) : Bool :=
  !r.breaks || (WorkingTime.workDays minBreak none (runsOf s)).all fun d =>
    !decide (breakThreshold < d.worked) || d.hasBreak

/-- Arts. 8 to 10 and 12 for given requirements. -/
def check (p : Params) (r : Reqs) (s : Schedule) : Bool :=
  hoursDailyOk r [s] (numDays s) && hoursWeeklyOk r [s] (numWeeks s) && nightOk r s &&
  dailyRestOk p r s && weeklyRestOk p r s && breaksOk r s

/-- The schedule of a young person of age `age` and status `st` complies with Arts. 8 to 10,
    12 and 13. -/
def compliant (p : Params) (age : Nat) (st : Status) (s : Schedule) : Bool :=
  check p (reqs p age st) s

/-- Art. 8(4): several employers, combined schedule `s` for the rest, night and break checks. -/
def compliantCumulative (p : Params) (age : Nat) (st : Status) (ss : List Schedule)
    (s : Schedule) : Bool :=
  let r := reqs p age st
  let n := (ss.map numDays).foldl max 0
  let m := (ss.map numWeeks).foldl max 0
  hoursDailyOk r ss n && hoursWeeklyOk r ss m && nightOk r s && dailyRestOk p r s &&
    weeklyRestOk p r s && breaksOk r s

/-! ## Art. 11: annual rest -/

/-- Art. 11: for a child in compulsory schooling working under Art. 4(2)(b) or (c), the school
    holidays include a period free of any work, as far as possible; `holidayWork` gives the
    minutes worked on each holiday day. -/
def annualRestOk (possible : Bool) (holidayWork : List Nat) : Bool :=
  !possible || holidayWork.contains 0

/-! ## Dates (Arts. 15a and 17) -/

/-- Art. 17(1)(a): transposition deadline. -/
def transpositionDeadline : Date := ⟨1996, 6, 22⟩

/-- Art. 17(1)(b): end of the United Kingdom's four-year transitional period. -/
def ukTransitionEnd : Date := transpositionDeadline.addMonths 48

/-- Art. 15a(2): start of the delegation (Regulation 2019/1243). -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 15a(2): end of the `k`-th five-year period (from 0), tacit extensions assumed. -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 15a(2): the Commission's report is due nine months before the end of the period. -/
def delegationReportDue (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 9)

/-- Art. 15a(2): last day for the Parliament or Council to oppose the extension. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 3)

/-- Art. 15a(6): end of the objection period after notification, two months extendable by
    two. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-! ## Soundness: compliant schedules respect the limits -/

/-- Art. 8: a compliant schedule never exceeds the daily limit of the status on any day it
    covers. -/
theorem compliant_daily (p : Params) (age : Nat) (st : Status) (s : Schedule)
    (h : compliant p age st s = true) (d : Nat) (hd : d < numDays s) (l : Nat)
    (hl : dailyLimit p age st d = some l) : dayWork s d ≤ l := by
  unfold compliant check hoursDailyOk at h
  simp only [Bool.and_eq_true, List.all_eq_true, List.mem_range] at h
  have := h.1.1.1.1.1 d hd
  simp only [reqs, hl, within, dayWorkAll, List.map, List.sum_cons, List.sum_nil,
    Nat.add_zero] at this
  exact of_decide_eq_true this

/-- Art. 8: a compliant schedule never exceeds the weekly limit of the status. -/
theorem compliant_weekly (p : Params) (age : Nat) (st : Status) (s : Schedule)
    (h : compliant p age st s = true) (w : Nat) (hw : w < numWeeks s) (l : Nat)
    (hl : weeklyLimit p age st = some l) : weekWork s w ≤ l := by
  unfold compliant check hoursWeeklyOk at h
  simp only [Bool.and_eq_true, List.all_eq_true, List.mem_range] at h
  have := h.1.1.1.1.2 w hw
  simp only [reqs, hl, within, weekWorkAll, List.map, List.sum_cons, List.sum_nil,
    Nat.add_zero] at this
  exact of_decide_eq_true this

/-- Art. 8(2): a compliant adolescent works at most eight hours a day, absent the Art. 8(5)
    and Art. 13 derogations. -/
theorem adolescent_eight_hours (p : Params) (age : Nat) (s : Schedule)
    (hder : p.hoursDerogation = false) (hfm : p.forceMajeureApplies = false)
    (h : compliant p age .adolescent s = true) (d : Nat) (hd : d < numDays s) :
    dayWork s d ≤ 480 :=
  compliant_daily p age .adolescent s h d hd 480 (by simp [dailyLimit, hder, hfm, hour])

/-- Art. 8(1)(b): a compliant child works at most two hours on a school day in term time. -/
theorem schoolday_two_hours (p : Params) (age : Nat) (sd : List Nat) (s : Schedule)
    (h : compliant p age (.child (.termTime sd)) s = true) (d : Nat) (hd : d < numDays s)
    (hs : sd.contains d = true) : dayWork s d ≤ 120 :=
  compliant_daily p age _ s h d hd 120 (by
    have hm : d ∈ sd := by simpa using hs
    simp [dailyLimit, hm, hour])

/-! ## Monotonicity -/

/-- Helper for Art. 8: `a` is a limit at least as permissive as `b`. -/
def LimitWeaker (a b : Option Nat) : Prop :=
  match a, b with
  | none, _ => True
  | some x, some y => y ≤ x
  | some _, none => False

/-- Helper for Art. 10: `a` is a minimum at least as permissive as `b`. -/
def MinWeaker (a b : Option Nat) : Prop :=
  match a, b with
  | none, _ => True
  | some x, some y => x ≤ y
  | some _, none => False

/-- Helper for Arts. 8 to 10 and 12: requirements `r'` are no stricter than `r`. -/
structure Reqs.Weaker (r' r : Reqs) : Prop where
  daily : ∀ d, LimitWeaker (r'.daily d) (r.daily d)
  weekly : LimitWeaker r'.weekly r.weekly
  night : ∀ d, ∀ w' ∈ r'.night d, ∃ w ∈ r.night d, w.1 ≤ w'.1 ∧ w'.2 ≤ w.2
  dailyRest : MinWeaker r'.dailyRest r.dailyRest
  weeklyRest : MinWeaker r'.weeklyRest r.weeklyRest
  breaks : r'.breaks = true → r.breaks = true

/-- Helper for Art. 8: a weaker limit accepts whatever a stricter one accepts. -/
theorem within_mono {a b : Option Nat} (h : LimitWeaker a b) (x : Nat) :
    within b x = true → within a x = true := by
  cases a <;> cases b <;> simp_all [LimitWeaker, within] <;> omega

/-- Helper for Art. 10: a weaker minimum is reached whenever a stricter one is. -/
theorem reaches_mono {a b : Option Nat} (h : MinWeaker a b) (x : Nat) :
    reaches b x = true → reaches a x = true := by
  cases a <;> cases b <;> simp_all [MinWeaker, reaches] <;> omega

/-- Helper for Art. 10(1)(b): monotonicity of the weekly rest alternative. -/
theorem weeklyAlt_mono {a b : Option Nat} (h : MinWeaker a b) (x y : Nat) :
    (reaches b x || (b.isSome && decide (2 ≤ y))) = true →
      (reaches a x || (a.isSome && decide (2 ≤ y))) = true := by
  cases a <;> cases b <;> simp_all [MinWeaker, reaches] <;> omega

/-- Helper for Art. 8: a narrower window catches no more working time. -/
theorem overlap_mono (lo hi lo' hi' s len : Nat) (hl : lo ≤ lo') (hh : hi' ≤ hi) :
    WorkingTime.overlap lo' hi' s len ≤ WorkingTime.overlap lo hi s len := by
  unfold WorkingTime.overlap; omega

/-- Helper for Art. 8: a narrower window counts no more working time in the runs. -/
theorem runWorkIn_mono (rs : List WorkingTime.Run) (w w' : Nat × Nat) (hl : w.1 ≤ w'.1)
    (hh : w'.2 ≤ w.2) : runWorkIn rs w' ≤ runWorkIn rs w := by
  induction rs with
  | nil => simp [runWorkIn]
  | cons r rs ih =>
    simp only [runWorkIn, List.map_cons, List.sum_cons] at ih ⊢
    have := overlap_mono w.1 w.2 w'.1 w'.2 r.2.1 r.2.2 hl hh
    split <;> omega

/-- Helper for Arts. 8 to 12: weaker requirements accept every schedule that stricter ones accept. -/
theorem check_mono (p : Params) {r' r : Reqs} (hw : r'.Weaker r) (s : Schedule)
    (h : check p r s = true) : check p r' s = true := by
  unfold check hoursDailyOk hoursWeeklyOk nightOk dailyRestOk weeklyRestOk breaksOk at *
  simp only [Bool.and_eq_true, List.all_eq_true, List.mem_range] at h ⊢
  obtain ⟨⟨⟨⟨⟨hd, hwk⟩, hn⟩, hdr⟩, hwr⟩, hb⟩ := h
  refine ⟨⟨⟨⟨⟨fun d hd' => within_mono (hw.daily d) _ (hd d hd'),
    fun i hi => within_mono hw.weekly _ (hwk i hi)⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩
  · intro d hd' w' hw'
    obtain ⟨w, hwm, hl, hh⟩ := hw.night d w' hw'
    have := hn d hd' w hwm
    have := runWorkIn_mono (runsOf s) w w' hl hh
    simp only [decide_eq_true_eq] at *
    omega
  · intro t ht
    have := hdr t ht
    simp only [Bool.or_eq_true] at this ⊢
    rcases this with h1 | h1
    · exact Or.inl h1
    · exact Or.inr (reaches_mono hw.dailyRest _ h1)
  · intro i hi
    have := hwr i hi
    cases hri : p.restInterrupted <;> cases hci : p.consecutiveImpossible <;>
      simp only [hri, hci, Bool.false_eq_true, ite_false, ite_true] at this ⊢
    · exact reaches_mono hw.weeklyRest _ this
    · exact weeklyAlt_mono hw.weeklyRest _ _ this
    · exact reaches_mono hw.weeklyRest _ this
    · exact reaches_mono hw.weeklyRest _ this
  · simp only [Bool.or_eq_true, Bool.not_eq_true'] at hb ⊢
    rcases hb with h1 | h1
    · cases hb' : r'.breaks
      · exact Or.inl rfl
      · exact absurd (hw.breaks hb') (by simp [h1])
    · exact Or.inr h1

/-- Art. 8: in every child regime, the daily limit is at most the adolescents' eight hours. -/
theorem child_daily_le_eight (p : Params) (age : Nat) (r : ChildRegime) (d l : Nat)
    (h : dailyLimit p age (.child r) d = some l) : l ≤ 8 * hour := by
  cases r <;> simp only [dailyLimit] at h <;> (repeat' split at h) <;>
    simp_all [hour] <;> omega

/-- Art. 8: in every child regime, the weekly limit is at most the adolescents' 40 hours. -/
theorem child_weekly_le_forty (p : Params) (age : Nat) (r : ChildRegime) (l : Nat)
    (h : weeklyLimit p age (.child r) = some l) : l ≤ 40 * hour := by
  cases r <;> simp only [weeklyLimit] at h <;> (repeat' split at h) <;>
    simp_all [hour] <;> omega

/-- Arts. 8 to 10 and 12: the adolescents' requirements are no stricter than those of a child
    in any regime under Art. 4(2)(b) or (c), where the Member State chose the 22:00 to 06:00
    night period (Art. 9(1)(b)) and no Art. 8(5) derogation applies. -/
theorem adolescent_weaker (p : Params) (age age' : Nat) (r : ChildRegime)
    (hr : r ≠ .performance) (hn : p.nightOption = .tenToSix) (hder : p.hoursDerogation = false) :
    (reqs p age' .adolescent).Weaker (reqs p age (.child r)) := by
  have hnw : ∀ d, nightWindows p (.child r) d = [window d (6 * hour) (10 * hour)] := by
    intro d; cases r <;> simp_all [nightWindows]
  constructor
  · intro d
    simp only [reqs]
    cases hl : dailyLimit p age (.child r) d with
    | none =>
      cases r <;> simp_all [dailyLimit] <;> (repeat' split at hl) <;> simp_all
    | some l =>
      have := child_daily_le_eight p age r d l hl
      simp only [dailyLimit, hder, Bool.false_or]
      split <;> simp [LimitWeaker] <;> simp_all [hour]
  · simp only [reqs]
    cases hl : weeklyLimit p age (.child r) with
    | none =>
      cases r <;> simp_all [weeklyLimit] <;> (repeat' split at hl) <;> simp_all
    | some l =>
      have := child_weekly_le_forty p age r l hl
      simp only [weeklyLimit, hder, Bool.false_or]
      split <;> simp [LimitWeaker] <;> simp_all [hour]
  · intro d w' hw'
    refine ⟨window d (6 * hour) (10 * hour), by simp [reqs, hnw], ?_⟩
    simp only [reqs, nightWindows, hn] at hw'
    split at hw'
    · simp at hw'
    · split at hw' <;> simp_all [window, day, hour] <;> omega
  · simp only [reqs]
    cases r <;> simp only [dailyRestMin] <;> (try exact absurd rfl hr) <;> split <;>
      simp [MinWeaker, hour]
  · simp only [reqs]
    cases r <;> simp only [weeklyRestMin] <;> (try exact absurd rfl hr) <;> split <;>
      simp [MinWeaker]
  · intro _; cases r <;> rfl

/-- Arts. 8 to 10 and 12: a schedule that complies for a child under Art. 4(2)(b) or (c)
    complies for an adolescent of any age, where the Member State chose 22:00 to 06:00 and
    no Art. 8(5) derogation applies. -/
theorem child_compliant_adolescent (p : Params) (age age' : Nat) (r : ChildRegime)
    (hr : r ≠ .performance) (hn : p.nightOption = .tenToSix) (hder : p.hoursDerogation = false)
    (s : Schedule) (h : compliant p age (.child r) s = true) :
    compliant p age' .adolescent s = true :=
  check_mono p (adolescent_weaker p age age' r hr hn hder) s h

/-- Helper for Art. 8: `LimitWeaker` is reflexive. -/
theorem limitWeaker_refl (a : Option Nat) : LimitWeaker a a := by
  cases a <;> simp [LimitWeaker]

/-- The age-15 uplift of Art. 8(1)(b), (c) never tightens a limit as age grows. -/
theorem uplift_mono (b : Bool) {x y age age' : Nat} (hxy : y ≤ x) (ha : age ≤ age') :
    LimitWeaker (if (b && decide (15 ≤ age')) = true then some x else some y)
      (if (b && decide (15 ≤ age)) = true then some x else some y) := by
  cases b <;> by_cases h : 15 ≤ age <;> by_cases h' : 15 ≤ age' <;>
    simp [h, h', LimitWeaker, hxy] <;> omega

/-- Art. 8(1)(b), (c): within a regime, the daily limit never becomes stricter with age. -/
theorem dailyLimit_age_mono (p : Params) (st : Status) (d : Nat) {age age' : Nat}
    (ha : age ≤ age') : LimitWeaker (dailyLimit p age' st d) (dailyLimit p age st d) := by
  cases st with
  | adolescent => exact limitWeaker_refl _
  | child r =>
    cases r with
    | workTraining => exact limitWeaker_refl _
    | termTime sd =>
      simp only [dailyLimit]
      split
      · exact limitWeaker_refl _
      · exact uplift_mono _ (by decide) ha
    | holiday => exact uplift_mono _ (by decide) ha
    | lightWorkAfterSchool => exact limitWeaker_refl _
    | performance => exact limitWeaker_refl _

/-- Art. 8(1)(c): within a regime, the weekly limit never becomes stricter with age. -/
theorem weeklyLimit_age_mono (p : Params) (st : Status) {age age' : Nat} (ha : age ≤ age') :
    LimitWeaker (weeklyLimit p age' st) (weeklyLimit p age st) := by
  cases st with
  | adolescent => exact limitWeaker_refl _
  | child r =>
    cases r with
    | holiday => exact uplift_mono _ (by decide) ha
    | _ => exact limitWeaker_refl _

/-- Art. 10(1): children need more daily rest than adolescents (14 against 12 hours). -/
theorem dailyRest_child_ge (p : Params) (r : ChildRegime) (hr : r ≠ .performance) :
    MinWeaker (dailyRestMin p .adolescent) (dailyRestMin p (.child r)) :=
  (adolescent_weaker { p with nightOption := .tenToSix, hoursDerogation := false } 0 0 r hr
    rfl rfl).dailyRest

/-- Art. 13 reaches neither children nor the weekly rest of Art. 10(2). -/
theorem forceMajeure_scope (p : Params) (f : Option ForceMajeure) (age : Nat) (r : ChildRegime)
    (st : Status) :
    let q := { p with forceMajeureAuthorised := true, forceMajeure := f }
    (∀ d, dailyLimit q age (.child r) d = dailyLimit p age (.child r) d) ∧
    weeklyLimit q age (.child r) = weeklyLimit p age (.child r) ∧
    nightWindows q (.child r) = nightWindows p (.child r) ∧
    dailyRestMin q (.child r) = dailyRestMin p (.child r) ∧
    weeklyRestMin q st = weeklyRestMin p st := by
  refine ⟨fun d => ?_, ?_, ?_, ?_, ?_⟩ <;> cases r <;> (try cases st) <;> rfl

/-- Art. 5(2): the Directive sets no hour, night or rest limit for a child performer. -/
theorem performer_no_limits (p : Params) (age d : Nat) :
    dailyLimit p age (.child .performance) d = none ∧
    weeklyLimit p age (.child .performance) = none ∧
    nightWindows p (.child .performance) d = [] ∧
    dailyRestMin p (.child .performance) = none ∧
    weeklyRestMin p (.child .performance) = none := ⟨rfl, rfl, rfl, rfl, rfl⟩

/-! ## Comparison with adult workers (Directive 2003/88/EC) -/

/-- Art. 10(1) against Art. 3 of Directive 2003/88: 14 and 12 hours of daily rest against 11. -/
theorem dailyRest_vs_adults :
    WorkingTime.dailyRest < 12 * hour ∧ 12 * hour < 14 * hour := by decide

/-- Arts. 8(2), 10(2), 12 against Arts. 4 to 6 of Directive 2003/88: a 40-hour week against
    48 hours, a weekly rest of at least 36 hours against 35, a break after four and a half hours
    against six. -/
theorem limits_vs_adults :
    40 * hour < WorkingTime.weeklyMax ∧ WorkingTime.weeklyRest < 36 * hour ∧
    breakThreshold < WorkingTime.breakThreshold := by decide

/-! ## Counterexamples -/

/-- Art. 9(1)(b): with the 23:00 to 07:00 option the windows do not nest: an adolescent may
    not work from 06:30 to 07:00, a child may. -/
def earlyShift : Schedule :=
  [WorkingTime.rest 390, WorkingTime.work 30, WorkingTime.rest 2000]

/-- Art. 9(1)(b): under the 23:00 to 07:00 option, the 06:30 shift complies for a 14-year-old
    child on holiday but not for a 16-year-old adolescent. -/
theorem night_windows_not_nested :
    compliant {} 14 (.child .holiday) earlyShift = true ∧
    compliant { nightOption := .elevenToSeven } 16 .adolescent earlyShift = false := by decide

/-- Art. 3(b), Art. 8: a 16-year-old still in compulsory schooling (a child) may work seven
    hours on a term-time day off school, a 15-year-old adolescent eight: the protection follows
    schooling, not age alone. -/
theorem older_child_stricter :
    dailyLimit {} 16 (.child (.termTime [])) 0 = some 420 ∧
    dailyLimit {} 15 .adolescent 0 = some 480 := by decide

/-- Art. 8(1)(a), (b): a 14-year-old on a work/training scheme may work eight hours a day, a
    15-year-old child on a school day two: limits are not monotone in age across regimes. -/
theorem younger_more_hours :
    dailyLimit {} 14 (.child .workTraining) 0 = some 480 ∧
    dailyLimit {} 15 (.child (.termTime [0])) 0 = some 120 := by decide

/-- Art. 8(4): five hours a day with each of two employers complies with each employer taken
    alone, but not cumulatively. -/
def fiveHours : Schedule := [WorkingTime.work 300, WorkingTime.rest 1140]

/-- Art. 8(4): one five-hour job respects the adolescents' daily limit; two the same day do
    not. -/
theorem cumulation_matters :
    hoursDailyOk (reqs {} 16 .adolescent) [fiveHours] 1 = true ∧
    hoursDailyOk (reqs {} 16 .adolescent) [fiveHours, fiveHours] 1 = false := by decide

/-- Art. 18 of 31994L0033: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art18Addressees : List String := ["Member States"]

end EuLaw.Social.YoungWorkers
