import EuLawLean.Time.Calendar

/-!
# Nuclear safety: the Nuclear Safety Directive, the INSC Regulation and Directive 62/302

Three Euratom acts, texts retrieved from CELLAR on 11 December 2026:

* Council Directive 2009/71/Euratom of 25 June 2009 establishing a Community framework for the
  nuclear safety of nuclear installations, OJ L 172, 2.7.2009, p. 18,
  <https://eur-lex.europa.eu/eli/dir/2009/71/oj>, as amended by Council Directive
  2014/87/Euratom of 8 July 2014, OJ L 219, 25.7.2014, p. 42,
  <https://eur-lex.europa.eu/eli/dir/2014/87/oj>. Consolidated version used:
  02009L0071-20140814.
* Council Regulation (Euratom) 2021/948 of 27 May 2021 establishing a European Instrument for
  International Nuclear Safety Cooperation complementing the Neighbourhood, Development and
  International Cooperation Instrument - Global Europe (INSC), and repealing Regulation
  (Euratom) No 237/2014, OJ L 209, 14.6.2021, p. 79,
  <https://eur-lex.europa.eu/eli/reg/2021/948/oj>. Never amended; no consolidated version.
* EAEC Council Directive of 5 March 1962 on freedom to take skilled employment in the field of
  nuclear energy (62/302/Euratom), OJ 57, 9.7.1962, p. 1650,
  <http://publications.europa.eu/resource/celex/31962L0302>. Never amended.

## Legal status on 11 December 2026

* Directive 2009/71: in force; its only amending act is Directive 2014/87 (SPARQL query of
  11 December 2026: no other amending act, no corrigendum); the consolidation of 14 August 2014
  is current. No pending proposal to amend it.
* Regulation 2021/948: in force, programme period 1 January 2021 to 31 December 2027 (Art. 1).
  Pending, not modelled: Commission proposal COM(2025) 598 of 3 September 2025 for a Council
  Regulation establishing the Instrument for Nuclear Safety Cooperation and Decommissioning for
  2028-2034 and repealing Regulations (Euratom) 2021/100 and 2021/948.
* Directive 62/302: flagged in force, never amended or repealed; Art. 96 Euratom Treaty, its
  legal basis, is unchanged. Its substance is overtaken by the free movement of workers
  (Art. 45 TFEU and Regulation (EU) No 492/2011, which give every Union national access to
  any employment without a work permit), so its own effect today is to confirm that
  result for the nuclear sector; it is not spent in the sense of a time-limited act (its
  duties are continuing). Its references to "Articles 48 and 49 EEC" are read as Art. 45 and 46
  TFEU (Art. 5).

## Provisions modelled

Directive 2009/71: scope and installation kinds (Arts. 2(1), 3(1)); the 2014 definitions of
accident and incident (Art. 3(6), (7)); the national framework (Art. 4(1)); independence and
tasks of the regulator (Art. 5(2), (3)); licence holder duties and non-delegable prime
responsibility (Art. 6); emergency arrangements (Art. 6(e)); transparency (Art. 8(1)(b));
the safety objective and its temporal scope (Art. 8a); defence in depth (Art. 8b(1)); periodic
safety reviews at least every 10 years (Art. 8c(b)); self-assessments and international peer
reviews at least every 10 years, topical peer reviews from 2017 at least every six years, and
the post-accident peer review (Art. 8e); reports (Art. 9(1)); transposition and its exemption
for Member States without nuclear installations (Art. 10(1), (1a)); dates (Art. 11 and
Arts. 2, 3 of Directive 2014/87).

Regulation 2021/948: period and envelope (Arts. 1, 4); specific objectives (Art. 2(2)); MIP
revision (Art. 6(7)); the EUR 5 million and 20 % thresholds of Art. 7(3); provisioning rate and
its three-yearly review (Art. 10(2), (3)); eligibility of persons and entities (Art. 11(1),
(8)); the criteria for cooperating third countries (Art. 12(2)); beneficiaries (Art. 13(1));
evaluation dates through Art. 42 of Regulation (EU) 2021/947 (Art. 14(1)); dates (Art. 20).

Directive 62/302: definition of skilled employment (Art. 2), the Annex list (Art. 3),
automatic authorisation without nationality conditions (Arts. 1, 4).

## Arithmetic and assumptions

* Amounts are natural numbers of euros; percentages are compared without division.
* Periods "at least every N years" are read as: the gap between two consecutive reviews is at
  most N years, and at a given date the latest review is not more than N years old. Dates of
  periodic safety reviews are compared as the same calendar day N years later
  (`Date.addMonths (12 * N)`, a 29 February maps to 28 February); topical peer reviews, which
  the Directive dates by year ("to start in 2017"), are compared by calendar year.
* Art. 8a(2)(a): "after 14 August 2014" is read strictly (a first construction licence granted
  on 14 August 2014 itself is not caught).
* Art. 3(6), (7): read literally, every accident (significant consequences) is also an incident
  (consequences not negligible); the model keeps that literal reading and proves it.
* Art. 6(7) INSC: "revise ... at least four years after their adoption" is read as a revision
  due at the latest four years after adoption (the mid-term revision); the literal alternative
  (no revision before four years) is also given.
* Directive 62/302 Art. 2: "at least five months' practical work" is counted in whole months.

Not modelled: the narrative content of the national framework (only its elements are named),
the committee procedure under Reg. 182/2011, information and visibility (Art. 16 INSC).
-/

namespace EuLaw.Nuclear.Safety

open EuLaw.Time

/-! ## Directive 2009/71/Euratom: dates -/

/-- Publication of Directive 2009/71: OJ L 172, 2 July 2009. -/
def publication2009 : Date := ⟨2009, 7, 2⟩

/-- Art. 11: entry into force on the twentieth day following publication: 22 July 2009. -/
def entryIntoForce2009 : Date := publication2009.addDays 20

/-- Art. 10(1): transposition by 22 July 2011. -/
def transposition2009 : Date := ⟨2011, 7, 22⟩

/-- Publication of Directive 2014/87: OJ L 219, 25 July 2014. -/
def publication2014 : Date := ⟨2014, 7, 25⟩

/-- Art. 3 of Directive 2014/87: entry into force on the twentieth day following publication:
    14 August 2014. -/
def entryIntoForce2014 : Date := publication2014.addDays 20

/-- Art. 2(1) of Directive 2014/87: transposition of the amendments by 15 August 2017. -/
def transposition2014 : Date := ⟨2017, 8, 15⟩

/-- Art. 8a(2)(a): cut-off date for the safety objective, 14 August 2014. -/
def objectiveCutOff : Date := ⟨2014, 8, 14⟩

/-- Art. 9(1): national implementation reports due by 22 July 2014 and by 22 July 2020. -/
def reportDates : List Date := [⟨2014, 7, 22⟩, ⟨2020, 7, 22⟩]

/-- Art. 8e(3): the first topical peer review starts in 2017. -/
def firstTopicalYear : Nat := 2017

/-! ## Scope and definitions (Arts. 2 and 3) -/

/-- Art. 3(1)(a): the kinds of nuclear installation listed. -/
inductive InstallationKind where
  | powerPlant
  | enrichmentPlant
  | fuelFabricationPlant
  | reprocessingPlant
  | researchReactor
  | spentFuelStorage
  /-- Art. 3(1)(b): a storage facility for radioactive waste. -/
  | wasteStorage
  /-- Anything else (a hospital radiotherapy unit, a uranium mine, a disposal facility...). -/
  | other
  deriving DecidableEq, Repr

/-- A facility as seen by the Directive. -/
structure Facility where
  kind : InstallationKind
  /-- Art. 3(1)(b): on the same site as an installation of point (a) and directly related to
      it (relevant for waste storage only). -/
  sameSiteDirectlyRelated : Bool
  /-- Art. 2(1): civilian (not military). -/
  civilian : Bool
  /-- Art. 2(1): subject to a licence. -/
  licensed : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): whether a facility is a "nuclear installation". -/
def Facility.isNuclearInstallation (f : Facility) : Bool :=
  match f.kind with
  | .wasteStorage => f.sameSiteDirectlyRelated
  | .other => false
  | _ => true

/-- Art. 2(1): the Directive applies to any civilian nuclear installation subject to a
    licence. -/
def Facility.inScope (f : Facility) : Bool :=
  f.isNuclearInstallation && f.civilian && f.licensed

/-- Art. 3(1)(b): a stand-alone radioactive waste store (not on the site of an installation of
    point (a)) is outside the Directive (it falls under Directive 2011/70/Euratom). -/
theorem standaloneWasteStore_out (c l : Bool) :
    (Facility.inScope ⟨.wasteStorage, false, c, l⟩) = false := by
  cases c <;> cases l <;> rfl

/-- Art. 2(1): military installations are out of scope whatever their kind. -/
theorem military_out (k : InstallationKind) (s l : Bool) :
    (Facility.inScope ⟨k, s, false, l⟩) = false := by
  cases k <;> cases s <;> cases l <;> rfl

/-- Severity of the consequences or potential consequences of an unintended event, from the
    point of view of radiation protection or nuclear safety. -/
inductive Consequence where
  | negligible
  | notNegligible
  | significant
  deriving DecidableEq, Repr

/-- Rank of a severity. -/
def Consequence.rank : Consequence → Nat
  | .negligible => 0
  | .notNegligible => 1
  | .significant => 2

/-- Art. 3(6): an accident is an unintended event with significant consequences. -/
def isAccident (c : Consequence) : Bool := c == .significant

/-- Art. 3(7): an incident is an unintended event whose consequences are not negligible. -/
def isIncident (c : Consequence) : Bool := c.rank ≥ 1

/-- Art. 3(6), (7) read literally: every accident is also an incident. -/
theorem accident_is_incident (c : Consequence) (h : isAccident c = true) :
    isIncident c = true := by
  cases c <;> simp_all [isAccident, isIncident, Consequence.rank]

/-- Counterexample: not every incident is an accident. -/
theorem incident_not_accident :
    isIncident .notNegligible = true ∧ isAccident .notNegligible = false := by decide

/-! ## Regulator and licence holder (Arts. 4 to 6) -/

/-- Art. 4(1)(a) to (e): elements the national framework must provide for. -/
inductive FrameworkElement where
  | allocationOfResponsibilities
  | safetyRequirements
  | licensingAndProhibitionWithoutLicence
  | regulatoryControl
  | enforcement
  deriving DecidableEq, Repr

/-- The five elements of Art. 4(1). -/
def frameworkElements : List FrameworkElement :=
  [.allocationOfResponsibilities, .safetyRequirements, .licensingAndProhibitionWithoutLicence,
   .regulatoryControl, .enforcement]

/-- Art. 4(1): a national framework is complete when it provides for every element. -/
def frameworkComplete (provided : List FrameworkElement) : Bool :=
  frameworkElements.all (provided.contains ·)

/-- Art. 5(2)(a) to (f): the conditions for effective independence of the regulator. -/
structure Independence where
  /-- (a) functionally separate from bodies promoting or using nuclear energy, no instructions
      sought or taken from them. -/
  functionallySeparate : Bool
  /-- (b) decisions founded on robust and transparent safety requirements. -/
  robustTransparentRequirements : Bool
  /-- (c) dedicated budget allocations, implemented by the regulator itself. -/
  dedicatedBudget : Bool
  /-- (d) appropriate number of qualified staff. -/
  adequateStaff : Bool
  /-- (e) procedures for conflicts of interest. -/
  conflictProcedures : Bool
  /-- (f) provides safety information without clearance from any other body. -/
  publishesWithoutClearance : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2): effective independence requires all six conditions. -/
def Independence.effective (i : Independence) : Bool :=
  i.functionallySeparate && i.robustTransparentRequirements && i.dedicatedBudget &&
    i.adequateStaff && i.conflictProcedures && i.publishesWithoutClearance

/-- Art. 5(2)(a): a regulator inside a body that promotes nuclear energy is never effectively
    independent, whatever its budget and staff. -/
theorem not_separate_not_independent (i : Independence) (h : i.functionallySeparate = false) :
    i.effective = false := by
  simp [Independence.effective, h]

/-- Art. 5(2)(c): nor is a regulator without a budget of its own. -/
theorem no_budget_not_independent (i : Independence) (h : i.dedicatedBudget = false) :
    i.effective = false := by
  simp [Independence.effective, h]

/-- Art. 5(3)(a) to (d): the main regulatory tasks the national framework must entrust. -/
inductive Task where
  | defineRequirements
  | requireCompliance
  | verifyCompliance
  | enforce
  deriving DecidableEq, Repr

/-- Parties that may be involved in the safety of an installation. -/
inductive Party where
  | licenceHolder
  | contractor
  | subcontractor
  | regulator
  deriving DecidableEq, Repr

/-- An arrangement for an activity affecting nuclear safety: who performs it. -/
structure Activity where
  performedBy : Party
  /-- The licence holder has contractually delegated the activity. -/
  delegated : Bool
  deriving DecidableEq, Repr

/-- Art. 6(a): the prime responsibility for nuclear safety rests with the licence holder,
    including for the activities of contractors and subcontractors. -/
def primeResponsible (_ : Activity) : Party := .licenceHolder

/-- Art. 6(a): that responsibility "cannot be delegated": whoever performs an activity and
    whether or not it was delegated, the licence holder stays responsible. -/
theorem responsibility_not_delegable (a : Activity) :
    primeResponsible a = .licenceHolder ∧
      primeResponsible { a with delegated := true, performedBy := .subcontractor } =
        .licenceHolder := ⟨rfl, rfl⟩

/-- Art. 6(e): on-site emergency arrangements, including severe accident management guidelines
    or equivalent arrangements, and points (i) to (iv). -/
structure EmergencyArrangements where
  severeAccidentGuidelines : Bool
  /-- (i) consistent with other procedures and periodically exercised. -/
  exercised : Bool
  /-- (ii) address all operational modes and multi-unit accidents. -/
  multiUnit : Bool
  /-- (iii) arrangements to receive external assistance. -/
  externalAssistance : Bool
  /-- (iv) periodically reviewed and updated. -/
  reviewed : Bool
  deriving DecidableEq, Repr

/-- Art. 6(e): the arrangements comply when every element is present. -/
def EmergencyArrangements.adequate (e : EmergencyArrangements) : Bool :=
  e.severeAccidentGuidelines && e.exercised && e.multiUnit && e.externalAssistance && e.reviewed

/-! ## Transparency (Art. 8) and post-accident peer review (Art. 8e(4)) -/

/-- Recipients of information under Art. 8(1). -/
inductive Recipient where
  | workers
  | generalPublic
  | neighbouringRegulators
  deriving DecidableEq, Repr

/-- Art. 8(1)(a), (b): who must be informed. In normal operation, workers and the public
    (point (a)); after an incident or accident, promptly, also the regulators of other
    Member States in the vicinity (point (b)). -/
def mustInform (c : Consequence) : List Recipient :=
  if isIncident c then [.workers, .generalPublic, .neighbouringRegulators] else [.workers, .generalPublic]

/-- Art. 8(1)(b): neighbouring regulators are informed after every accident. -/
theorem accident_informs_neighbours (c : Consequence) (h : isAccident c = true) :
    (mustInform c).contains .neighbouringRegulators = true := by
  have := accident_is_incident c h
  simp [mustInform, this]

/-- Art. 8e(4): an accident leading to situations requiring off-site emergency measures or
    protective measures for the general public obliges the Member State to invite an
    international peer review without undue delay. -/
def mustInvitePeerReview (c : Consequence) (offSiteOrProtectiveMeasures : Bool) : Bool :=
  isAccident c && offSiteOrProtectiveMeasures

/-- Art. 8e(4): an incident below the accident level never triggers it. -/
theorem incident_no_peer_review (m : Bool) : mustInvitePeerReview .notNegligible m = false := by
  cases m <;> rfl

/-! ## Safety objective (Arts. 8a and 8b) -/

/-- How the Art. 8a(1) objective bears on an installation. -/
inductive ObjectiveStatus where
  /-- Art. 8a(2)(a): binding, first construction licence after 14 August 2014. -/
  | applies
  /-- Art. 8a(2)(b): a reference for reasonably practicable improvements, including in the
      periodic safety reviews. -/
  | reference
  deriving DecidableEq, Repr

/-- Art. 8a(2): status of the objective for an installation whose first construction licence
    was granted on `licence`. -/
def objectiveStatus (licence : Date) : ObjectiveStatus :=
  if objectiveCutOff < licence then .applies else .reference

/-- Art. 8a(2)(a): the cut-off is the entry into force of Directive 2014/87. -/
theorem cutOff_is_entryIntoForce2014 : entryIntoForce2014 = objectiveCutOff := by decide

/-- Art. 8a(2): monotone in time: if the objective applies to a licence, it applies to every
    later one. -/
theorem objective_mono {a b : Date} (h : a ≤ b) (ha : objectiveStatus a = .applies) :
    objectiveStatus b = .applies := by
  unfold objectiveStatus at *
  by_cases h1 : objectiveCutOff < a
  · have : objectiveCutOff < b := Nat.lt_of_lt_of_le h1 h
    simp [this]
  · simp [h1] at ha

/-- Art. 8b(1)(a) to (f): the aims of defence in depth. -/
inductive DefenceLevel where
  | externalHazardsMinimised
  | abnormalOperationPrevented
  | abnormalOperationControlled
  | designBasisAccidentsControlled
  | severeConditionsControlled
  | emergencyOrganisation
  deriving DecidableEq, Repr

/-- The six aims of Art. 8b(1), in the order of the text. -/
def defenceLevels : List DefenceLevel :=
  [.externalHazardsMinimised, .abnormalOperationPrevented, .abnormalOperationControlled,
   .designBasisAccidentsControlled, .severeConditionsControlled, .emergencyOrganisation]

/-- Art. 8b(1): defence in depth, where it applies, must achieve every aim. -/
def defenceInDepthComplete (achieved : List DefenceLevel) : Bool :=
  defenceLevels.all (achieved.contains ·)

/-! ## Periodic reviews (Arts. 8c(b) and 8e) -/

/-- Art. 8c(b): the latest date for the next periodic safety review after one completed on
    `last` (at least every 10 years). -/
def nextPsrDue (last : Date) : Date := last.addMonths 120

/-- Art. 8c(b): a periodic safety review is overdue on `today` if the last one (or, for a new
    installation, the start of operation) is more than 10 years old. -/
def psrOverdue (last today : Date) : Bool := decide (nextPsrDue last < today)

/-- Consecutive gaps of a list of years are at most `n`. -/
def gapsAtMost (n : Nat) : List Nat → Bool
  | a :: b :: l => decide (a ≤ b) && decide (b ≤ a + n) && gapsAtMost n (b :: l)
  | _ => true

/-- A schedule with gaps of at most `n` years also has gaps of at most `m ≥ n` years. -/
theorem gapsAtMost_mono {n m : Nat} (h : n ≤ m) : ∀ l, gapsAtMost n l = true →
    gapsAtMost m l = true
  | [] , _ => rfl
  | [_], _ => rfl
  | a :: b :: l, hl => by
    simp only [gapsAtMost, Bool.and_eq_true, decide_eq_true_eq] at hl ⊢
    exact ⟨⟨hl.1.1, by omega⟩, gapsAtMost_mono h (b :: l) hl.2⟩

/-- Last element of a list of years (0 if empty). -/
def lastYear : List Nat → Nat
  | [] => 0
  | [a] => a
  | _ :: l => lastYear l

/-- Art. 8e(3): the topical peer reviews of a schedule (start years) comply in `year` if the
    first starts in 2017, each next one at most six years after the previous, and the latest
    is not more than six years old. -/
def topicalCompliant (schedule : List Nat) (year : Nat) : Bool :=
  match schedule with
  | [] => decide (year < firstTopicalYear)
  | a :: _ => a == firstTopicalYear && gapsAtMost 6 schedule &&
      decide (year ≤ lastYear schedule + 6)

/-- Art. 8e(1): self-assessments with an invited international peer review, at least once
    every 10 years; compliant in `year` if the latest mission is not more than 10 years old. -/
def selfAssessmentCompliant (missions : List Nat) (year : Nat) : Bool :=
  missions != [] && gapsAtMost 10 missions && decide (year ≤ lastYear missions + 10)

/-- A topical schedule that complies also meets a ten-yearly rhythm: the six-year cycle of
    Art. 8e(3) is the stricter one. -/
theorem topical_gaps_ten (s : List Nat) (y : Nat) (h : topicalCompliant s y = true) :
    gapsAtMost 10 s = true := by
  cases s with
  | nil => rfl
  | cons a l =>
    simp only [topicalCompliant, Bool.and_eq_true] at h
    exact gapsAtMost_mono (by decide) _ h.1.2

/-- Art. 8e(3): with no topical peer review at all, a Member State is in breach from 2017. -/
theorem topical_empty_breach (y : Nat) (h : 2017 ≤ y) : topicalCompliant [] y = false := by
  simp only [topicalCompliant, firstTopicalYear]
  exact decide_eq_false (by omega)

/-! ## Reporting and transposition (Arts. 9 and 10) -/

/-- Art. 9(1): national reports still to be made after `d`. Both dates are past since
    22 July 2020: the Directive provides for no further periodic national report. -/
def reportsDueAfter (d : Date) : List Date := reportDates.filter (fun r => decide (d < r))

/-- Articles of the Directive for the purposes of Art. 10(1a). -/
inductive Article where
  | a4 | a5 | a6 | a7 | a8 | a8a | a8b | a8c | a8d | a8e | a9
  deriving DecidableEq, Repr

/-- All operative articles of Chapters 2 and 2a. -/
def articles : List Article := [.a4, .a5, .a6, .a7, .a8, .a8a, .a8b, .a8c, .a8d, .a8e, .a9]

/-- Art. 10(1a): articles whose transposition and implementation are waived for Member States
    without nuclear installations. -/
def waivable : Article → Bool
  | .a6 | .a8a | .a8b | .a8c | .a8d => true
  | _ => false

/-- Art. 10(1a): whether a Member State must transpose an article. The waiver ends if it
    decides to develop any activity related to licensed nuclear installations. -/
def mustTranspose (hasInstallations developing : Bool) (a : Article) : Bool :=
  hasInstallations || developing || !waivable a

/-- Art. 10(1a): the regulator, transparency and peer review provisions bind every Member
    State, with or without nuclear installations. -/
theorem core_always (h d : Bool) :
    mustTranspose h d .a5 = true ∧ mustTranspose h d .a8 = true ∧
      mustTranspose h d .a8e = true := by
  cases h <;> cases d <;> decide

/-- Art. 10(1a): exactly five articles are waived for a Member State without installations
    that plans none. -/
theorem waived_count :
    (articles.filter (fun a => !mustTranspose false false a)).length = 5 := by decide

/-- Art. 10(1a): a Member State with installations transposes everything. -/
theorem with_installations_all (d : Bool) (a : Article) : mustTranspose true d a = true := by
  simp [mustTranspose]

/-! ## Regulation (Euratom) 2021/948 (INSC) -/

namespace INSC

/-- Publication: OJ L 209, 14 June 2021. -/
def publication : Date := ⟨2021, 6, 14⟩

/-- Art. 20: entry into force on the day following publication: 15 June 2021. -/
def entryIntoForce : Date := publication.addDays 1

/-- Arts. 1 and 20: applies from 1 January 2021, period ending 31 December 2027. -/
def periodStart : Date := ⟨2021, 1, 1⟩
def periodEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 4: financial envelope EUR 300 million in current prices. -/
def envelope : Nat := 300000000

/-- Art. 2(2)(a) to (c): specific objectives. -/
inductive Objective where
  | safetyAndRadiationProtection
  | spentFuelWasteDecommissioning
  | safeguards
  deriving DecidableEq, Repr

/-- Art. 7(3)(a): threshold below which special and support measures need no examination
    procedure: EUR 5 million. -/
def measureThreshold : Nat := 5000000

/-- Art. 7(3)(a): a special or support measure of `funding` euros escapes the examination
    procedure of Art. 15(2) if it does not exceed EUR 5 million. -/
def measureExempt (funding : Nat) : Bool := decide (funding ≤ measureThreshold)

/-- Art. 7(3)(b)(iii): a budget change of an action plan or special measure is a technical
    amendment if it is no more than 20 % of the initial budget and not more than
    EUR 5 million (compared without division: `100 * change ≤ 20 * initial`). -/
def budgetChangeTechnical (initial change : Nat) : Bool :=
  decide (100 * change ≤ 20 * initial) && decide (change ≤ measureThreshold)

/-- Art. 7(3)(b)(iii): above an initial budget of EUR 25 million, the EUR 5 million cap is the
    binding limit; the 20 % limit is never reached first. -/
theorem cap_binding_above_25m (initial change : Nat) (hi : 25000000 ≤ initial) :
    budgetChangeTechnical initial change = decide (change ≤ measureThreshold) := by
  unfold budgetChangeTechnical measureThreshold
  by_cases hc : change ≤ 5000000
  · have : 100 * change ≤ 20 * initial := by omega
    simp [this, hc]
  · simp [hc]

/-- Art. 7(3): the limit is monotone: a smaller change of the same plan is also technical. -/
theorem budgetChange_mono {i c c' : Nat} (h : c' ≤ c) (hc : budgetChangeTechnical i c = true) :
    budgetChangeTechnical i c' = true := by
  simp only [budgetChangeTechnical, Bool.and_eq_true, decide_eq_true_eq] at hc ⊢
  omega

/-- Art. 13(2), last subparagraph: Art. 7(3) does not apply to measures of point (h)
    (equipment for nuclear power plant operators): these always go through the examination
    procedure. -/
def needsExamination (equipmentForOperators : Bool) (funding : Nat) : Bool :=
  equipmentForOperators || !measureExempt funding

/-- Art. 13(2): equipment for operators needs the examination procedure even for small
    amounts. -/
theorem equipment_always_examined (f : Nat) : needsExamination true f = true := rfl

/-- Art. 10(2): provisioning rate of the External Action Guarantee operations to which the
    Instrument contributes: 9 %, in basis points. -/
def provisioningRateBp : Nat := 900

/-- Art. 10(3): provisioning rates are reviewed every three years from the date of application
    (1 January 2021): 1 January 2024 and 1 January 2027 within the period. -/
def provisioningReviews : List Date :=
  [periodStart.addMonths 36, periodStart.addMonths 72]

/-- Art. 6(7), reading adopted: a multiannual indicative programme adopted on `adopted` must be
    revised at the latest four years later. -/
def mipRevisionDeadline (adopted : Date) : Date := adopted.addMonths 48

/-- Art. 6(7), literal alternative reading: a revision on `revision` is permitted only once four
    years have passed. -/
def mipRevisionAllowedLiteral (adopted revision : Date) : Bool :=
  decide (mipRevisionDeadline adopted ≤ revision)

/-- Art. 14(1) with Art. 42(2) of Regulation (EU) 2021/947: mid-term evaluation by
    31 December 2024. The final evaluation (Art. 42(3)) takes place within the mid-term review
    of the next financial period and has no fixed date. -/
def midTermEvaluation : Date := ⟨2024, 12, 31⟩

/-- Where a person or entity comes from, for Art. 11(1). -/
inductive Origin where
  /-- (a) Member States, IPA III beneficiaries, EEA Contracting Parties. -/
  | memberStateIpaEea
  /-- (b) Neighbourhood partner countries (Art. 4(2)(a) of Reg. 2021/947). -/
  | neighbourhood
  /-- (c) ODA recipients outside the G20, and overseas countries and territories. -/
  | odaNonG20OrOct
  /-- (d) ODA recipients in the G20, and other countries and territories. -/
  | odaG20OrOther
  /-- (e) a country granted reciprocal access by the Commission. -/
  | reciprocal
  /-- (f) an OECD member (not in another category). -/
  | oecd
  /-- An international organisation. -/
  | internationalOrganisation
  deriving DecidableEq, Repr

/-- The circumstances of a procedure relevant to Art. 11(1) and (8). -/
structure Procedure where
  /-- (d): the procedure takes place in an action in which that country participates. -/
  countryParticipates : Bool
  /-- (f): the contract is implemented in a least developed country or a highly indebted poor
      country. -/
  inLdcOrHipc : Bool
  /-- (g): the country is a third country where the activities take place under the
      programme, action plan or measure. -/
  activityCountry : Bool
  /-- (8): urgency, unavailability of services, or impossibility of the action under the
      ordinary rules. -/
  exception : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1) and (8): whether a person or entity of that origin may take part in a
    procurement, grant or prize award procedure (effective establishment assumed). The
    restrictions that Art. 11(7) allows are not modelled. -/
def eligible (o : Origin) (p : Procedure) : Bool :=
  p.exception || p.activityCountry ||
    match o with
    | .memberStateIpaEea | .neighbourhood | .odaNonG20OrOct | .reciprocal
    | .internationalOrganisation => true
    | .odaG20OrOther => p.countryParticipates
    | .oecd => p.inLdcOrHipc

/-- Art. 11(1)(a), (b), (c): Member State, neighbourhood and non-G20 ODA entities are always
    eligible. -/
theorem core_origins_eligible (p : Procedure) :
    eligible .memberStateIpaEea p = true ∧ eligible .neighbourhood p = true ∧
      eligible .odaNonG20OrOct p = true := by
  simp [eligible]

/-- Art. 11(1)(f): counterexample: an OECD entity bidding for a contract in a middle-income
    country, with no exception, is not eligible. -/
theorem oecd_not_always :
    eligible .oecd ⟨false, false, false, false⟩ = false := rfl

/-- Art. 11(8): the exception makes any tenderer eligible. -/
theorem exception_eligible (o : Origin) (p : Procedure) (h : p.exception = true) :
    eligible o p = true := by
  simp [eligible, h]

/-- What Art. 12(2) asks of a third country wishing to cooperate. -/
structure ThirdCountry where
  nptParty : Bool
  /-- An Additional Protocol in force, or a safeguards agreement with the IAEA. -/
  additionalProtocolOrSafeguards : Bool
  /-- Fully subscribes to the IAEA Fundamental Safety Principles. -/
  safetyPrinciples : Bool
  /-- Party to the relevant conventions (Convention on Nuclear Safety, Joint Convention), or
      has taken steps demonstrating a firm undertaking to accede. -/
  conventionsOrUndertaking : Bool
  /-- A formal request binding the government (Art. 12(1), "in principle"). -/
  formalRequest : Bool
  deriving DecidableEq, Repr

/-- Art. 12(2): the cooperation criteria. In cases of emergency, flexibility may exceptionally
    be shown; modelled as a waiver of the criteria other than the NPT. Assumption: flexibility
    does not extend to a State outside the NPT. -/
def mayCooperate (c : ThirdCountry) (emergency : Bool) : Bool :=
  c.nptParty && (emergency ||
    (c.additionalProtocolOrSafeguards && c.safetyPrinciples && c.conventionsOrUndertaking))

/-- Art. 12(2): a State outside the NPT can never cooperate under the Instrument. -/
theorem npt_necessary (c : ThirdCountry) (e : Bool) (h : c.nptParty = false) :
    mayCooperate c e = false := by
  simp [mayCooperate, h]

/-- Art. 13(1): bodies cooperation is directed towards. -/
inductive Beneficiary where
  | regulatorOrTso
  | wasteAgency
  | safeguardsStakeholder
  /-- (d) only in exceptional cases, limited to implementing the ENSREG stress-test peer
      review recommendations. -/
  | plantOperator
  deriving DecidableEq, Repr

/-- Art. 13(1)(d): cooperation with a nuclear power plant operator is limited to the
    implementation of stress-test recommendations. -/
def beneficiaryAllowed (b : Beneficiary) (stressTestFollowUp : Bool) : Bool :=
  match b with
  | .plantOperator => stressTestFollowUp
  | _ => true

/-- Art. 12(4): cooperation under the Instrument is not aimed at promoting nuclear energy. -/
def promotesNuclearEnergy : Bool := false

end INSC

/-! ## Directive 62/302/Euratom: skilled employment in nuclear energy -/

namespace SkilledEmployment

/-- Art. 2(a) to (d): the fields of skilled employment. -/
inductive Field where
  /-- (a) nuclear energy research in the fields of Annex I to the Euratom Treaty. -/
  | research
  /-- (b) supervision, maintenance, repair or technical operation of the installations listed
      (fuel cycle, isotope separation, special materials, power production, waste disposal,
      transport or storage of radioactive materials, radioisotopes). -/
  | operation
  /-- (c) planning, designing or construction of such installations or equipment. -/
  | design
  /-- (d) protection against radiation. -/
  | radiationProtection
  /-- Any other field. -/
  | other
  deriving DecidableEq, Repr

/-- The Annex: first list of types of skilled employment (Art. 3). -/
inductive AnnexJob where
  | nuclearEngineerOrTechnician
  | prospector
  | testDriller
  | mineSuperintendent
  | laboratoryTechnician
  | fuelElementOperative
  | reactorSuperintendent
  | reactorOperationsSupervisor
  | fuelLoadingOperative
  | hotLaboratoryTechnician
  | engineeringDraughtsman
  | acceleratorOperative
  | radiationProtectionOfficer
  | decontaminationOfficer
  deriving DecidableEq, Repr

/-- The fourteen headings of the Annex. -/
def annexJobs : List AnnexJob :=
  [.nuclearEngineerOrTechnician, .prospector, .testDriller, .mineSuperintendent,
   .laboratoryTechnician, .fuelElementOperative, .reactorSuperintendent,
   .reactorOperationsSupervisor, .fuelLoadingOperative, .hotLaboratoryTechnician,
   .engineeringDraughtsman, .acceleratorOperative, .radiationProtectionOfficer,
   .decontaminationOfficer]

/-- Art. 2: minimum practical work in place of special training: five months. -/
def minPracticalMonths : Nat := 5

/-- A job offer. -/
structure Job where
  field : Field
  /-- The specifically nuclear knowledge needed calls for special training. -/
  specialTraining : Bool
  /-- Otherwise, months of practical work needed to acquire it. -/
  practicalMonths : Nat
  /-- The job is one listed in the Annex. -/
  annex : Option AnnexJob
  deriving DecidableEq, Repr

/-- Arts. 2 and 3: skilled employment: an Annex job in every case, otherwise a job in one of
    the fields of Art. 2 needing special training or at least five months' practical work. -/
def Job.skilled (j : Job) : Bool :=
  j.annex.isSome ||
    (j.field != .other && (j.specialTraining || decide (minPracticalMonths ≤ j.practicalMonths)))

/-- Arts. 1 and 4: a national of a Member State offered skilled employment obtains any
    required authorisation automatically; nationality plays no role. `nationality` is the
    worker's Member State (any code). -/
def authorisationAutomatic (j : Job) (_nationality : Nat) : Bool := j.skilled

/-- Art. 3: an Annex job is skilled employment in every case. -/
theorem annex_skilled (j : Job) (a : AnnexJob) (h : j.annex = some a) : j.skilled = true := by
  simp [Job.skilled, h]

/-- Art. 2: more months of required practical work never takes a job out of the definition. -/
theorem skilled_mono_months (j : Job) (n : Nat) (h : j.practicalMonths ≤ n)
    (hs : j.skilled = true) : ({ j with practicalMonths := n }).skilled = true := by
  simp only [Job.skilled, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at hs ⊢
  rcases hs with hs | ⟨hf, ht | hm⟩
  · exact Or.inl hs
  · exact Or.inr ⟨hf, Or.inl ht⟩
  · exact Or.inr ⟨hf, Or.inr (by omega)⟩

/-- Art. 1: the outcome is the same for nationals of any two Member States. -/
theorem nationality_irrelevant (j : Job) (m n : Nat) :
    authorisationAutomatic j m = authorisationAutomatic j n := rfl

/-- Art. 5, first paragraph, of Directive 62/302: the rules that govern a question about a
    worker in skilled nuclear employment. Matters the Directive covers follow the Directive;
    other matters follow the EEC Treaty measures on free movement of workers. -/
inductive Governing where
  | directive62_302
  | eecFreeMovementMeasures
  deriving DecidableEq, Repr

def governing (coveredByDirective : Bool) : Governing :=
  if coveredByDirective then .directive62_302 else .eecFreeMovementMeasures

/-- Art. 5, second paragraph: the ECSC measures for workers with recognised qualifications in a
    coal-mining or steel-making occupation are not adversely affected: a worker holding such a
    qualification keeps those rights whatever this Directive gives. -/
def keepsEcscRights (ecscQualification : Bool) : Bool := ecscQualification

/-- Art. 5: nothing escapes both regimes. -/
theorem governing_total (c : Bool) :
    governing c = .directive62_302 ∨ governing c = .eecFreeMovementMeasures := by
  cases c <;> simp [governing]

/-- Art. 6: the Directive is addressed to the Member States. -/
def addressedToMemberStates : Bool := true

end SkilledEmployment

/-! ### Art. 18 of 32021R0948: repeal -/

/-- Art. 18 of 32021R0948: Regulation (Euratom) No 237/2014 is repealed. -/
def art18Repealed : String := "Regulation (Euratom) No 237/2014"

end EuLaw.Nuclear.Safety
