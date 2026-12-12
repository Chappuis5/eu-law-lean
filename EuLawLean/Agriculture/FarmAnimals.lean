import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Agriculture.LayingHens

/-!
# Protection of animals kept for farming purposes, Directive 98/58/EC

Council Directive 98/58/EC of 20 July 1998 concerning the protection of animals kept for farming
purposes (OJ L 221, 8.8.1998, p. 23), ELI <http://data.europa.eu/eli/dir/1998/58/oj>,
consolidated version 01998L0058-20191214,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:01998L0058-20191214>, retrieved from
CELLAR in December 2026. Amendments checked: M1 Regulation (EC) No 806/2003 (committee, Art. 9:
Standing Committee on the Food Chain and Animal Health, Arts. 5 and 7 of Decision 1999/468/EC,
three months), M2 Regulation (EU) 2017/625 with its corrigendum OJ L 137, 24.5.2017, p. 40
(Art. 2(3) "competent authorities", new Art. 6(2) annual report; the consolidated text marks the
deletion of Art. 6(1), of Art. 6(3)(a) and of the passage after Art. 6(3)(b), and contains no
Art. 7). CELLAR records no amending act after the consolidated version. No judgment of the Court
of Justice is linked to the act by CELLAR and none is cited. Pending proposals were not checked
against their text; none is modelled.

This is the general farming directive to which the species directives refer; the laying hens
module (`EuLaw.Agriculture.LayingHens`) is reused for the interplay of Art. 1(3).

## Checked figures and rules
* Art. 1(1): minimum standards for animals bred or kept for farming purposes. Art. 1(2): not
  applicable to (a) animals living in the wild, (b) animals intended for competitions, shows,
  cultural or sporting events or activities, (c) experimental or laboratory animals, (d) any
  invertebrate animal. Art. 1(3): without prejudice to specific Community rules, in particular
  Directives 88/166/EEC, 91/629/EEC and 91/630/EEC, which continue to apply.
* Art. 2(1): "animal" is any animal (including fish, reptiles or amphibians) bred or kept for the
  production of food, wool, skin or fur or for other farming purposes. Art. 2(2): owner or keeper
  is any natural or legal person responsible for or in charge of animals, permanently or
  temporarily. Art. 2(3) (M2): competent authorities as defined in Art. 3(3) of Regulation
  2017/625.
* Art. 3: owners or keepers take all reasonable steps to ensure the welfare of animals under
  their care and that they are not caused any unnecessary pain, suffering or injury.
* Art. 4: the conditions for animals other than fish, reptiles or amphibians comply with the
  Annex.
* Art. 5(2): a Commission report every five years, the first five years after entry into force.
  Art. 5(3): the Council acts by qualified majority on the proposals.
* Art. 6(1): deleted by M2 (the inspections by Member States are now governed by Regulation
  2017/625, not modelled here). Art. 6(2) (M2): annual report by 31 August each year for the
  previous year on the inspections carried out by the competent authority, with an analysis of
  the most serious findings of non-compliance and a national action plan. Art. 6(3): Commission
  proposals before 1 July 1999 (point (b): format, content and frequency of the reports).
* Art. 7: absent from the consolidated text (deleted by M2).
* Art. 8(1): Commission report on third-country welfare standards before 30 June 1999.
* Art. 9(2): regulatory procedure, period of Art. 5(6) of Decision 1999/468/EC set at three
  months.
* Art. 10(1): transposition not later than 31 December 1999; Art. 10(2): after 31 December 1999
  Member States may maintain or apply stricter national provisions, in compliance with the
  Treaty, and inform the Commission.
* Art. 11: entry into force on the day of publication (8 August 1998).
* Annex 1: sufficient staff with appropriate ability, knowledge and professional competence.
* Annex 2: animals in husbandry systems in which their welfare depends on frequent human
  attention are inspected at least once a day; others at intervals sufficient to avoid any
  suffering. Annex 3: adequate lighting for inspection at any time. Annex 4: ill or injured
  animals cared for without delay, veterinary advice as soon as possible if they do not respond,
  isolation where necessary.
* Annex 5: record of any medicinal treatment and of the number of mortalities found at each
  inspection; equivalent information kept for other purposes suffices. Annex 6: records retained
  for at least three years and made available to the competent authority on inspection or
  request.
* Annex 7: freedom of movement not restricted so as to cause unnecessary suffering or injury;
  continuously or regularly tethered or confined animals get space appropriate to their needs.
* Annex 8 to 11: harmless, cleanable materials; no sharp edges; air circulation, dust,
  temperature, humidity and gases within non-harmful limits; no permanent darkness, a rest period
  from artificial lighting, artificial lighting where natural light is insufficient.
  Annex 12: protection of animals not kept in buildings where necessary and possible.
* Annex 13: automated or mechanical equipment essential for health and well-being inspected at
  least once daily; defects rectified immediately or the animals safeguarded; where health
  depends on artificial ventilation, a backup system and an alarm system, the alarm tested
  regularly.
* Annex 14 to 17: wholesome and sufficient diet, no harmful feeding; feed at appropriate
  intervals; water; equipment minimising contamination and competition. Annex 18: no other
  substance unless therapeutic, prophylactic or zootechnical (Art. 1(2)(c) of Directive 96/22),
  or shown not to be detrimental.
* Annex 19: mutilations: pending specific provisions, national provisions apply, without
  prejudice to Directive 91/630/EEC.
* Annex 20: breeding procedures causing or likely to cause suffering or injury are prohibited,
  except procedures likely to cause minimal or momentary suffering or injury, or interventions
  not causing lasting injury, where allowed by national provisions. Annex 21: no animal kept
  unless it can reasonably be expected, from genotype or phenotype, to be kept without
  detrimental effect on its health or welfare.

## Assumptions
* "At least once a day" (Annex 2 and 13) is read as at least one inspection on every calendar
  day, not within every 24-hour window. Days are counted as `Date.toDays`.
* The three-year retention period (Annex 6) runs from the date of the record entry; the end is
  computed with `Date.addMonths` (36 months).
* An animal falls within Art. 1(2)(b) if it is intended for any of the listed events, even if it
  is also bred for farming; the exclusions are cumulative bars, not a balancing test.
* "After 31 December 1999" in Art. 10(2) is read as from 1 January 2000.
* The Art. 5(2) report falls on the anniversary of entry into force (8 August of 2003, 2008, ...).
* Qualitative duties (reasonable steps, sufficient staff, appropriate space, harmless limits,
  wholesome diet, regular alarm tests) are Boolean inputs; only the frequencies, the retention
  period, the scope and the deadlines are computed.
-/

namespace EuLaw.Agriculture.FarmAnimals

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal

/-! ## Dates -/

/-- Art. 11 and title: adopted on 20 July 1998. -/
def adopted : Date := ⟨1998, 7, 20⟩

/-- Art. 11: published in OJ L 221 of 8 August 1998. -/
def published : Date := ⟨1998, 8, 8⟩

/-- Art. 11: entry into force on the day of publication. -/
def inForce : Date := entryIntoForce published (some .dayOfPublication)

/-- Art. 8(1): Commission report "before 30 June 1999". -/
def art8ReportBefore : Date := ⟨1999, 6, 30⟩

/-- Art. 6(3): Commission proposals "before 1 July 1999". -/
def art6ProposalsBefore : Date := ⟨1999, 7, 1⟩

/-- Art. 10(1): transposition not later than 31 December 1999. -/
def transpositionDeadline : Date := ⟨1999, 12, 31⟩

/-- Art. 10(2): stricter national provisions may be maintained or applied after 31 December 1999
    (from 1 January 2000, see Assumptions). -/
def stricterFrom : Date := ⟨2000, 1, 1⟩

/-- Art. 9(2), second subparagraph: the period of Art. 5(6) of Decision 1999/468/EC, in months. -/
def committeePeriodMonths : Nat := 3

/-- Art. 11: the Directive entered into force on its publication date. -/
theorem inForce_eq : inForce = published := by decide

/-- Arts. 6, 8, 10 and 11: the dates are in order. -/
theorem dates_in_order :
    adopted.toDays < published.toDays ∧
    published.toDays < art8ReportBefore.toDays ∧
    art8ReportBefore.toDays < art6ProposalsBefore.toDays ∧
    art6ProposalsBefore.toDays < transpositionDeadline.toDays ∧
    transpositionDeadline.toDays + 1 = stricterFrom.toDays := by decide

/-- Art. 10(1): a national measure in force on `d` meets the transposition deadline. -/
def transposedInTime (d : Date) : Bool := decide (d.toDays ≤ transpositionDeadline.toDays)

/-- Art. 10(2): on `d` a Member State may maintain or apply stricter provisions (subject to the
    Treaty and to informing the Commission). -/
def mayApplyStricter (d : Date) : Bool := decide (stricterFrom.toDays ≤ d.toDays)

/-- Art. 10(1) and (2): no day is both within the transposition period and in the stricter-rules
    period. -/
theorem transposition_stricter_disjoint (d : Date) :
    ¬ (transposedInTime d = true ∧ mayApplyStricter d = true) := by
  have h := dates_in_order.2.2.2.2
  simp only [transposedInTime, mayApplyStricter, decide_eq_true_eq]
  omega

/-- Art. 5(2): the `k`-th five-yearly Commission report (`k = 1` is five years after entry into
    force). -/
def commissionReportDue (k : Nat) : Date := inForce.addMonths (60 * k)

/-- Art. 5(2): no report falls before entry into force. -/
theorem inForce_le_commissionReportDue (k : Nat) :
    inForce.toDays ≤ (commissionReportDue k).toDays :=
  Date.toDays_le_addMonths (by decide) _

/-- Art. 5(2): the first two reports fall on 8 August 2003 and 8 August 2008. -/
theorem commissionReportDue_first :
    commissionReportDue 1 = ⟨2003, 8, 8⟩ ∧ commissionReportDue 2 = ⟨2008, 8, 8⟩ := by decide

/-- Art. 6(2): the annual report for inspection year `y` is due by 31 August of year `y + 1`. -/
def annualReportDue (y : Nat) : Date := ⟨y + 1, 8, 31⟩

/-- Art. 6(2): the report is due after the end of the year it covers. -/
theorem annualReportDue_after_year (y : Nat) (hy : 1 ≤ y) :
    (⟨y, 12, 31⟩ : Date).toDays < (annualReportDue y).toDays := by
  have h1 := daysBeforeYear_succ y hy
  have h2 := daysBeforeMonth_twelve y
  have h3 : daysInMonth y 12 = 31 := by simp [daysInMonth]
  simp only [annualReportDue, Date.toDays]
  rw [h1]
  omega

/-- Art. 6(2): the content of the annual report. -/
structure AnnualReport where
  /-- Covers the inspections carried out by the competent authority in the previous year. -/
  coversInspections : Bool
  /-- Accompanied by an analysis of the most serious findings of non-compliance. -/
  seriousFindingsAnalysis : Bool
  /-- Accompanied by a national action plan to prevent or decrease their occurrence. -/
  nationalActionPlan : Bool
  /-- Date of submission to the Commission. -/
  submitted : Date
  deriving DecidableEq, Repr

/-- Art. 6(2): a report for year `y` is complete and submitted by 31 August of the next year. -/
def AnnualReport.compliant (r : AnnualReport) (y : Nat) : Bool :=
  r.coversInspections && r.seriousFindingsAnalysis && r.nationalActionPlan &&
    decide (r.submitted.toDays ≤ (annualReportDue y).toDays)

/-! ## Scope and definitions (Arts. 1 and 2) -/

/-- Art. 2(1) and Art. 4: the zoological classes the Directive distinguishes. -/
inductive Taxon where
  /-- A mammal. -/
  | mammal
  /-- A bird. -/
  | bird
  /-- A fish (an "animal" under Art. 2(1), outside the Annex under Art. 4). -/
  | fish
  /-- A reptile (same treatment as fish). -/
  | reptile
  /-- An amphibian (same treatment as fish). -/
  | amphibian
  /-- An invertebrate (excluded by Art. 1(2)(d)). -/
  | invertebrate
  deriving DecidableEq, Repr

/-- Art. 4: fish, reptiles and amphibians are outside the Annex. -/
def Taxon.annexExempt : Taxon → Bool
  | .fish | .reptile | .amphibian => true
  | _ => false

/-- Art. 2(1): the purposes for which an animal may be bred or kept. -/
inductive Purpose where
  /-- Production of food. -/
  | food
  /-- Production of wool. -/
  | wool
  /-- Production of skin. -/
  | skin
  /-- Production of fur. -/
  | fur
  /-- Other farming purposes. -/
  | otherFarming
  /-- Not a farming purpose (companion animal, hobby). -/
  | nonFarming
  deriving DecidableEq, Repr

/-- Art. 2(1): the purposes that are farming purposes. -/
def Purpose.isFarming : Purpose → Bool
  | .nonFarming => false
  | _ => true

/-- Arts. 1 and 2(1): an animal and the facts relevant to scope. -/
structure Animal where
  /-- Zoological class. -/
  taxon : Taxon
  /-- Purpose for which the animal is bred or kept. -/
  purpose : Purpose
  /-- Art. 1(2)(a): living in the wild. -/
  wild : Bool
  /-- Art. 1(2)(b): intended for competitions, shows, cultural or sporting events or activities. -/
  forEvents : Bool
  /-- Art. 1(2)(c): an experimental or laboratory animal. -/
  experimental : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1): an "animal" within the meaning of the Directive. -/
def Animal.isFarmAnimal (a : Animal) : Bool := a.purpose.isFarming

/-- Art. 1(2): the animal falls under one of the four exclusions. -/
def Animal.excluded (a : Animal) : Bool :=
  a.wild || a.forEvents || a.experimental || decide (a.taxon = .invertebrate)

/-- Arts. 1 and 2(1): the Directive (in particular Art. 3) applies to the animal. -/
def Animal.inScope (a : Animal) : Bool := a.isFarmAnimal && !a.excluded

/-- Art. 4: the Annex conditions apply to the animal. -/
def Animal.annexApplies (a : Animal) : Bool := a.inScope && !a.taxon.annexExempt

/-- Art. 4: the Annex applies only to animals in scope. -/
theorem annexApplies_inScope {a : Animal} (h : a.annexApplies = true) : a.inScope = true := by
  simp only [Animal.annexApplies, Bool.and_eq_true] at h
  exact h.1

/-- Art. 1(2)(d): invertebrates are never in scope. -/
theorem invertebrate_excluded (a : Animal) (h : a.taxon = .invertebrate) : a.inScope = false := by
  simp [Animal.inScope, Animal.excluded, h]

/-- Art. 1(2)(a) to (c): each exclusion takes the animal out of scope whatever its purpose. -/
theorem exclusions_bar (a : Animal) (h : a.wild = true ∨ a.forEvents = true ∨
    a.experimental = true) : a.inScope = false := by
  rcases h with h | h | h <;> simp [Animal.inScope, Animal.excluded, h]

/-- Arts. 2(1) and 4: a farmed fish is covered by Art. 3 but not by the Annex. -/
theorem fish_art3_not_annex (a : Animal) (_hs : a.inScope = true) (ht : a.taxon = .fish) :
    a.annexApplies = false := by
  simp [Animal.annexApplies, ht, Taxon.annexExempt]

/-- Art. 4: a farmed mammal or bird in scope is covered by the Annex. -/
theorem warmBlooded_annex (a : Animal) (hs : a.inScope = true)
    (ht : a.taxon = .mammal ∨ a.taxon = .bird) : a.annexApplies = true := by
  rcases ht with ht | ht <;> simp [Animal.annexApplies, hs, ht, Taxon.annexExempt]

/-- Art. 1(2)(b): counterexample to "every animal bred for food is in scope": a bull bred for
    meat but intended for a show is excluded. -/
theorem farming_purpose_not_sufficient :
    ∃ a : Animal, a.isFarmAnimal = true ∧ a.inScope = false :=
  ⟨⟨.mammal, .food, false, true, false⟩, by decide, by decide⟩

/-- Art. 2(2): a person in relation to animals. -/
structure Person where
  /-- Responsible for the animals. -/
  responsible : Bool
  /-- In charge of the animals. -/
  inCharge : Bool
  /-- Only on a temporary basis (irrelevant under Art. 2(2)). -/
  temporary : Bool
  deriving DecidableEq, Repr

/-- Art. 2(2): owner or keeper, whether on a permanent or temporary basis. -/
def Person.isOwnerOrKeeper (p : Person) : Bool := p.responsible || p.inCharge

/-- Art. 2(2): temporary charge is enough. -/
theorem temporary_irrelevant (p : Person) :
    Person.isOwnerOrKeeper { p with temporary := true } = p.isOwnerOrKeeper := rfl

/-! ## Art. 1(3): specific rules continue to apply -/

/-- Art. 1(3): the rules applicable to farmed animals. -/
inductive Rule where
  /-- This Directive. -/
  | general
  /-- Directive 88/166/EEC (laying hens), named in Art. 1(3). -/
  | layingHens
  /-- Directive 91/629/EEC (calves), named in Art. 1(3). -/
  | calves
  /-- Directive 91/630/EEC (pigs), named in Art. 1(3). -/
  | pigs
  deriving DecidableEq, Repr

/-- Art. 1(3): the general Directive applies to animals in scope, and the specific rules
    continue to apply alongside it. -/
def applicableRules (a : Animal) (specific : List Rule) : List Rule :=
  (if a.inScope then [.general] else []) ++ specific

/-- Art. 1(3): a specific rule never displaces the general Directive. -/
theorem general_not_displaced (a : Animal) (specific : List Rule) (h : a.inScope = true) :
    Rule.general ∈ applicableRules a specific := by
  simp [applicableRules, h]

/-- Art. 1(3): the specific rules continue to apply. -/
theorem specific_kept (a : Animal) (specific : List Rule) (r : Rule) (h : r ∈ specific) :
    r ∈ applicableRules a specific := by
  simp [applicableRules, h]

/-- Art. 1(3) with Directive 1999/74/EC (which replaced 88/166/EEC): a laying hen kept for eggs
    on a farm is an Annex animal, whichever laying hens regime applies to the establishment. -/
def layingHen : Animal := ⟨.bird, .food, false, false, false⟩

/-- Art. 1(3) and Art. 1(2) of Directive 1999/74/EC: an establishment with fewer than 350 hens is
    outside the laying hens directive but its hens remain under this Directive and its Annex. -/
theorem small_flock_general_only :
    LayingHens.regime ⟨100, false⟩ = .generalFarmingOnly ∧ layingHen.annexApplies = true := by
  decide

/-! ## Art. 3: duty of owners and keepers -/

/-- Art. 3: the conduct of an owner or keeper towards an animal under their care. -/
structure Care where
  /-- All reasonable steps to ensure the welfare of the animal were taken. -/
  reasonableSteps : Bool
  /-- Unnecessary pain, suffering or injury was caused. -/
  unnecessaryHarm : Bool
  deriving DecidableEq, Repr

/-- Art. 3: the owner or keeper complies. -/
def Care.compliant (c : Care) : Bool := c.reasonableSteps && !c.unnecessaryHarm

/-- Art. 3: causing unnecessary pain, suffering or injury is a breach whatever steps were taken. -/
theorem harm_breaches (c : Care) (h : c.unnecessaryHarm = true) : c.compliant = false := by
  simp [Care.compliant, h]

/-! ## Annex 2 and 13: daily inspections -/

/-- Helper for Annex 2 and 13: every day from `start` to `stop` (as `Date.toDays`) has at least
    one entry in `log`. -/
def everyDay (log : List Nat) (start stop : Nat) : Bool :=
  (List.range (stop + 1 - start)).all (fun i => log.contains (start + i))

/-- Helper for Annex 2 and 13: adding inspections never breaks the daily requirement. -/
theorem everyDay_mono {log log' : List Nat} {start stop : Nat} (hsub : ∀ x, x ∈ log → x ∈ log')
    (h : everyDay log start stop = true) : everyDay log' start stop = true := by
  simp only [everyDay, List.all_eq_true, List.contains_iff_mem] at *
  intro i hi
  exact hsub _ (h i hi)

/-- Helper for Annex 2 and 13: a sub-period of a fully inspected period is fully inspected. -/
theorem everyDay_sub {log : List Nat} {a b c d : Nat} (hac : a ≤ c) (hdb : d ≤ b)
    (h : everyDay log a b = true) : everyDay log c d = true := by
  simp only [everyDay, List.all_eq_true, List.contains_iff_mem, List.mem_range] at *
  intro i hi
  have := h (c + i - a) (by omega)
  have e : a + (c + i - a) = c + i := by omega
  rw [e] at this
  exact this

/-- Annex 2: the kind of husbandry system. -/
inductive HusbandrySystem where
  /-- Welfare depends on frequent human attention: daily inspection. -/
  | frequentAttention
  /-- Other systems: intervals sufficient to avoid any suffering. -/
  | other
  deriving DecidableEq, Repr

/-- Annex 2: the inspection log over a period. -/
structure InspectionLog where
  /-- The husbandry system. -/
  system : HusbandrySystem
  /-- Days on which the animals were inspected. -/
  inspections : List Date
  /-- First day of the period. -/
  start : Date
  /-- Last day of the period. -/
  stop : Date
  /-- For other systems: the intervals were sufficient to avoid any suffering. -/
  sufficientIntervals : Bool
  deriving Repr

/-- Annex 2: the inspection frequency is met. -/
def InspectionLog.compliant (l : InspectionLog) : Bool :=
  match l.system with
  | .frequentAttention => everyDay (l.inspections.map Date.toDays) l.start.toDays l.stop.toDays
  | .other => l.sufficientIntervals

/-- Annex 13: automated or mechanical equipment essential for health and well-being. -/
structure Equipment where
  /-- Days on which the equipment was inspected. -/
  inspections : List Date
  /-- First day of the period. -/
  start : Date
  /-- Last day of the period. -/
  stop : Date
  /-- A defect was discovered. -/
  defect : Bool
  /-- The defect was rectified immediately. -/
  rectified : Bool
  /-- If not, appropriate steps were taken to safeguard the animals. -/
  safeguarded : Bool
  /-- Health and well-being depend on an artificial ventilation system. -/
  artificialVentilation : Bool
  /-- An appropriate backup system guarantees sufficient air renewal. -/
  backup : Bool
  /-- An alarm system gives warning of breakdown. -/
  alarm : Bool
  /-- The alarm system is tested regularly. -/
  alarmTested : Bool
  deriving Repr

/-- Annex 13, first subparagraph: daily inspection and treatment of defects. -/
def Equipment.inspectionOk (e : Equipment) : Bool :=
  everyDay (e.inspections.map Date.toDays) e.start.toDays e.stop.toDays &&
    (!e.defect || e.rectified || e.safeguarded)

/-- Annex 13, second subparagraph: backup and tested alarm for artificial ventilation. -/
def Equipment.ventilationOk (e : Equipment) : Bool :=
  !e.artificialVentilation || (e.backup && e.alarm && e.alarmTested)

/-- Annex 13: the equipment requirements are met. -/
def Equipment.compliant (e : Equipment) : Bool := e.inspectionOk && e.ventilationOk

/-- Annex 13: an artificially ventilated house without an alarm fails, however well inspected. -/
theorem no_alarm_fails (e : Equipment) (hv : e.artificialVentilation = true)
    (ha : e.alarm = false) : e.compliant = false := by
  simp [Equipment.compliant, Equipment.ventilationOk, hv, ha]

/-! ## Annex 5 and 6: records -/

/-- Annex 6: minimum retention period, in months (three years). -/
def retentionMonths : Nat := 36

/-- Annex 6: the earliest day on which a record made on `entry` may be discarded. -/
def retentionEnd (entry : Date) : Date := entry.addMonths retentionMonths

/-- Annex 6: the record must still be kept on day `d`. -/
def mustRetain (entry d : Date) : Bool :=
  decide (entry.toDays ≤ d.toDays) && decide (d.toDays < (retentionEnd entry).toDays)

/-- Annex 6: the retention period ends no earlier than the entry. -/
theorem entry_le_retentionEnd {entry : Date} (h : entry.Valid) :
    entry.toDays ≤ (retentionEnd entry).toDays :=
  Date.toDays_le_addMonths h _

/-- Annex 6: once the retention period has ended, the duty to retain does not revive. -/
theorem mustRetain_false_after {entry d d' : Date}
    (h : (retentionEnd entry).toDays ≤ d.toDays) (hd : d.toDays ≤ d'.toDays) :
    mustRetain entry d' = false := by
  simp only [mustRetain, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right
  omega

/-- Annex 5 and 6: the records of a holding. -/
structure Records where
  /-- A record of any medicinal treatment given is maintained. -/
  medicinalTreatments : Bool
  /-- A record of the number of mortalities found at each inspection is maintained. -/
  mortalities : Bool
  /-- Equivalent information is required to be kept for other purposes and is kept. -/
  equivalentElsewhere : Bool
  /-- The records are made available to the competent authority on inspection or request. -/
  madeAvailable : Bool
  deriving DecidableEq, Repr

/-- Annex 5 and 6: the record keeping duties are met. -/
def Records.compliant (r : Records) : Bool :=
  ((r.medicinalTreatments && r.mortalities) || r.equivalentElsewhere) && r.madeAvailable

/-- Annex 5, second subparagraph: equivalent information kept for other purposes suffices. -/
theorem equivalent_suffices (r : Records) (he : r.equivalentElsewhere = true)
    (hm : r.madeAvailable = true) : r.compliant = true := by
  simp [Records.compliant, he, hm]

/-! ## Annex 7 to 12: movement, buildings, animals outdoors -/

/-- Annex 7 to 12: housing conditions. -/
structure Housing where
  /-- Annex 7: freedom of movement not restricted so as to cause unnecessary suffering or
      injury. -/
  movementOk : Bool
  /-- Annex 7: the animal is continuously or regularly tethered or confined. -/
  tetheredOrConfined : Bool
  /-- Annex 7: it is given space appropriate to its physiological and ethological needs. -/
  appropriateSpace : Bool
  /-- Annex 8: materials not harmful and capable of being thoroughly cleaned and disinfected. -/
  materialsOk : Bool
  /-- Annex 9: no sharp edges or protrusions likely to cause injury. -/
  noSharpEdges : Bool
  /-- Annex 10: air circulation, dust, temperature, humidity and gases within harmless
      limits. -/
  climateOk : Bool
  /-- Annex 11 and 12: the animal is kept in a building. -/
  inBuilding : Bool
  /-- Annex 11: kept in permanent darkness. -/
  permanentDarkness : Bool
  /-- Annex 11: given an appropriate rest period from artificial lighting. -/
  restFromArtificialLight : Bool
  /-- Annex 11: natural light is insufficient for the animals' needs. -/
  naturalLightInsufficient : Bool
  /-- Annex 11: appropriate artificial lighting is provided. -/
  artificialLighting : Bool
  /-- Annex 12: protection from adverse weather, predators and health risks, where necessary
      and possible. -/
  outdoorProtection : Bool
  deriving DecidableEq, Repr

/-- Annex 11: lighting in buildings. -/
def Housing.lightingOk (h : Housing) : Bool :=
  !h.permanentDarkness && h.restFromArtificialLight &&
    (!h.naturalLightInsufficient || h.artificialLighting)

/-- Annex 7 to 12: the housing conditions are met. -/
def Housing.compliant (h : Housing) : Bool :=
  h.movementOk && (!h.tetheredOrConfined || h.appropriateSpace) &&
    (if h.inBuilding then h.materialsOk && h.noSharpEdges && h.climateOk && h.lightingOk
     else h.outdoorProtection)

/-! ## Annex 14 to 18: feed, water and other substances -/

/-- Annex 18: why a substance is administered. -/
inductive SubstancePurpose where
  /-- Therapeutic purposes. -/
  | therapeutic
  /-- Prophylactic purposes. -/
  | prophylactic
  /-- Zootechnical treatment (Art. 1(2)(c) of Directive 96/22/EC). -/
  | zootechnical
  /-- Any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- Annex 18: a substance other than feed and water may be administered. -/
def substanceAllowed (p : SubstancePurpose) (shownNotDetrimental : Bool) : Bool :=
  match p with
  | .other => shownNotDetrimental
  | _ => true

/-- Annex 14 to 18: feeding and watering. -/
structure Feeding where
  /-- Annex 14: wholesome diet appropriate to age and species, in sufficient quantity. -/
  wholesomeDiet : Bool
  /-- Annex 14: no food or liquid given in a manner, or containing a substance, which may cause
      unnecessary suffering or injury. -/
  noHarmfulFeeding : Bool
  /-- Annex 15: access to feed at intervals appropriate to physiological needs. -/
  feedIntervals : Bool
  /-- Annex 16: access to a suitable water supply or other means of fluid intake. -/
  water : Bool
  /-- Annex 17: equipment minimising contamination and harmful competition. -/
  equipmentOk : Bool
  /-- Annex 18: other substances administered, with their purpose and whether shown not to be
      detrimental. -/
  substances : List (SubstancePurpose × Bool)
  deriving DecidableEq, Repr

/-- Annex 14 to 18: the feeding conditions are met. -/
def Feeding.compliant (f : Feeding) : Bool :=
  f.wholesomeDiet && f.noHarmfulFeeding && f.feedIntervals && f.water && f.equipmentOk &&
    f.substances.all (fun s => substanceAllowed s.1 s.2)

/-! ## Annex 19 to 21: mutilations and breeding -/

/-- Annex 19: the law governing mutilations. -/
inductive MutilationLaw where
  /-- Directive 91/630/EEC (pigs), to which point 19 is without prejudice. -/
  | pigsDirective
  /-- Relevant national provisions, in accordance with the general rules of the Treaty. -/
  | national
  deriving DecidableEq, Repr

/-- Annex 19: pending specific Union provisions, national provisions govern mutilations, without
    prejudice to Directive 91/630/EEC for pigs. -/
def mutilationLaw (pig : Bool) : MutilationLaw := if pig then .pigsDirective else .national

/-- Annex 20: a natural or artificial breeding procedure. -/
structure BreedingProcedure where
  /-- Causes or is likely to cause suffering or injury. -/
  causesHarm : Bool
  /-- Likely to cause only minimal or momentary suffering or injury, or requires only
      interventions which would not cause lasting injury. -/
  minorOnly : Bool
  /-- Allowed by national provisions. -/
  nationallyAllowed : Bool
  deriving DecidableEq, Repr

/-- Annex 20: the procedure may be practised. -/
def BreedingProcedure.permitted (b : BreedingProcedure) : Bool :=
  !b.causesHarm || (b.minorOnly && b.nationallyAllowed)

/-- Annex 20, second subparagraph: the exception needs national authorisation. -/
theorem minor_needs_national (b : BreedingProcedure) (hc : b.causesHarm = true)
    (hn : b.nationallyAllowed = false) : b.permitted = false := by
  simp [BreedingProcedure.permitted, hc, hn]

/-! ## Annex as a whole (Art. 4) -/

/-- Art. 4 and the Annex: the conditions on a holding for one animal or group. -/
structure Conditions where
  /-- Annex 1: sufficient staff with appropriate ability, knowledge and competence. -/
  staffing : Bool
  /-- Annex 2: inspection log. -/
  inspection : InspectionLog
  /-- Annex 3: adequate lighting for thorough inspection at any time. -/
  inspectionLighting : Bool
  /-- Annex 4: ill or injured animals cared for, veterinary advice, isolation. -/
  sickCare : Bool
  /-- Annex 5 and 6: records. -/
  records : Records
  /-- Annex 7 to 12: housing. -/
  housing : Housing
  /-- Annex 13: essential automated or mechanical equipment (none if the list is empty). -/
  equipment : List Equipment
  /-- Annex 14 to 18: feeding. -/
  feeding : Feeding
  /-- Annex 20: breeding procedures used. -/
  breeding : List BreedingProcedure
  /-- Annex 21: the animal can reasonably be expected to be kept without detrimental effect on
      its health or welfare, given its genotype or phenotype. -/
  suitableGenotype : Bool
  deriving Repr

/-- Art. 4 and the Annex: all Annex conditions are met. -/
def Conditions.annexCompliant (c : Conditions) : Bool :=
  c.staffing && c.inspection.compliant && c.inspectionLighting && c.sickCare &&
    c.records.compliant && c.housing.compliant && c.equipment.all Equipment.compliant &&
    c.feeding.compliant && c.breeding.all BreedingProcedure.permitted && c.suitableGenotype

/-- Art. 4: the holding meets the Directive for an animal: Art. 3 for every animal in scope and
    the Annex where Art. 4 applies; animals out of scope are not governed by it. -/
def compliant (a : Animal) (care : Care) (c : Conditions) : Bool :=
  !a.inScope || (care.compliant && (!a.annexApplies || c.annexCompliant))

/-- Art. 4: for fish, reptiles and amphibians only Art. 3 is checked. -/
theorem fish_only_art3 (a : Animal) (care : Care) (c : Conditions) (hs : a.inScope = true)
    (ht : a.taxon = .fish) : compliant a care c = care.compliant := by
  have := fish_art3_not_annex a hs ht
  simp [compliant, hs, this]

/-- Art. 1(2): an excluded animal is outside the Directive whatever the conditions. -/
theorem excluded_vacuous (a : Animal) (care : Care) (c : Conditions) (h : a.inScope = false) :
    compliant a care c = true := by
  simp [compliant, h]

/-- Annex 2: a daily-attention system inspected on every day of the period meets point 2. -/
theorem daily_log_ok (l : InspectionLog) (hs : l.system = .frequentAttention)
    (h : everyDay (l.inspections.map Date.toDays) l.start.toDays l.stop.toDays = true) :
    l.compliant = true := by
  simp [InspectionLog.compliant, hs, h]

/-- Art. 12 of 31998L0058: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art12Addressees : List String := ["Member States"]

end EuLaw.Agriculture.FarmAnimals
