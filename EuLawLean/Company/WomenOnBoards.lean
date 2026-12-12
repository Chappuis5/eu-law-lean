import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Company.Accounting
import EuLawLean.Company.EEIG

/-!
# Directive (EU) 2022/2381 on gender balance among directors of listed companies

Directive (EU) 2022/2381 of the European Parliament and of the Council of 23 November 2022 on
improving the gender balance among directors of listed companies and related measures,
OJ L 315, 7.12.2022, p. 44, ELI <http://data.europa.eu/eli/dir/2022/2381/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32022L2381>.

## Version used

The original text 32022L2381, retrieved from CELLAR on 11 December 2026. CELLAR records no
amending act and no corrigendum, and links no judgment of the Court of Justice to the
Directive. Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 2: the Directive applies to listed companies, not to SMEs.
* Art. 3(1): a listed company has its registered office in a Member State and shares admitted to
  trading on a regulated market in one or more Member States. Art. 3(2) to (7): board, director
  (employees' representatives included), executive and non-executive directors in unitary and
  dual board systems. Art. 3(8): an SME employs less than 250 persons and has an annual turnover
  not exceeding EUR 50 million or an annual balance sheet total not exceeding EUR 43 million.
* Art. 4: the competent Member State and the applicable law are those of the registered office.
* Art. 5(1): objectives to be reached by 30 June 2026: at least 40 % of non-executive director
  positions (point (a)) or at least 33 % of all director positions (point (b)) held by the
  underrepresented sex. Art. 5(2): companies not subject to point (b) set individual
  quantitative objectives for executive directors. Art. 5(3): the number of positions required is
  the number closest to 40 % or 33 %, but not exceeding 49 %; the Annex table for boards of 1 to
  30 is reproduced and checked against that rule (`annex_matches`).
* Art. 6(1): companies that do not achieve the applicable objective adjust their selection
  process (comparative assessment, clear, neutral, unambiguous and non-discriminatory criteria
  established in advance). Art. 6(2): priority to the equally qualified candidate of the
  underrepresented sex, unless reasons of greater legal weight tilt the balance. Art. 6(3): the
  three items of information on request. Art. 6(4): shift of the burden of proof. Art. 6(5):
  voters informed where directors are chosen by a vote of shareholders or employees.
* Art. 7: yearly report to the competent authorities and on the website; reasons and measures
  where an objective is not achieved (Art. 7(2)); corporate governance statement where
  applicable (Art. 7(3)); the public list of companies that achieved either objective of
  Art. 5(1); disapplication in a Member State that suspended Art. 6 and has national reporting
  (Art. 7(4)).
* Art. 8(1): penalties for infringements of the provisions adopted under Art. 5(2), 6 and 7 (not
  Art. 5(1)); fines, annulment or nullity of a selection decision contrary to Art. 6;
  notification by 28 December 2024. Art. 8(2): liability only for attributable acts.
* Art. 9: more favourable national provisions.
* Art. 11(1): transposition by 28 December 2024.
* Art. 12: suspension of Art. 6 (and, where relevant, Art. 5(2)) where, by 27 December 2022,
  the underrepresented sex held at least 30 % of non-executive or 25 % of all director
  positions (point (a)), or national law required those shares with effective enforcement and
  individual objectives for companies outside its scope (point (b)); the objectives of
  Art. 5(1) are then deemed achieved; Art. 12(2): the number closest to 30 % or 25 %, not
  exceeding 39 %, also where national law applies the objectives separately to shareholder and
  employee representatives; Art. 12(3): Art. 6 applies at the latest six months after the
  conditions cease to be fulfilled.
* Art. 13: Member State reports by 29 December 2025 and every two years; Commission report on
  Art. 12 by 29 December 2026 and every two years; Commission review by 31 December 2030 and
  every two years.
* Art. 14: entry into force on the twentieth day following publication (7 December 2022), that is
  27 December 2022; expiry on 31 December 2038.

Not modelled: the purpose (Art. 1), the equality bodies (Art. 10), the communication duties of
Art. 11(2), (3), the content of the reports of Art. 13 and the addressees (Art. 15). The
compliance of public contracts with social and labour law (Art. 8(3)) is not modelled.

## Assumptions

* Amounts are whole euros, as in `EuLaw.Company.Accounting.Figures`, which is reused for the
  SME test. For a Member State outside the euro area, the figures are taken as already
  converted into euro (Art. 3(8), "equivalent amounts").
* The SME test of Art. 3(8) is its own: fewer than 250 employees and one of the two financial
  limits. It is not the two-of-three test of Art. 3 of Directive 2013/34/EU; a counterexample
  (`accountingLarge_but_sme`) shows the two tests diverge.
* Member States are the 27 of `EuLaw.Company.EEIG.eu27`; application in the EEA is not modelled.
* The underrepresented sex is the sex holding fewer positions among the positions counted by the
  applicable objective (non-executive positions for Art. 5(1)(a), all positions for point (b)).
  Its number of positions is the smaller of the two counts, so a board in exact parity has no
  shortfall.
* "Closest" in Art. 5(3) and Art. 12(2) is rounding half up. For 40 % no tie can arise; for 33 % a
  tie arises only at 50, 150, ... positions (e.g. 16.5 of 50), where the higher number is
  taken. The Annex, which covers boards of 1 to 30, is not affected.
* The Annex shows "-" for boards of one and two positions; this is read as a required number of
  zero (`annex_matches`).
* Art. 6(1): the candidate with the better comparative assessment is selected (recital 94: "select
  the best qualified candidates"); the priority of Art. 6(2) operates only between equally
  qualified candidates of different sexes.
* Art. 6 applies to a company that does not achieve its objective, whatever the date (it is not
  tied to 30 June 2026).
* Art. 12(1)(a) is assessed on national aggregate counts of positions in listed companies.
  Art. 12(1)(b)(i) is assessed on the number of positions national law requires for each board
  size, up to a largest board size given as a parameter.
* The choice between the objectives of Art. 5(1)(a) and (b) is the Member State's
  (`MSChoice.objective`).
* Art. 12(1): a single flag (`MSChoice.art6Suspended`) suspends Art. 6 and also Art. 5(2); "where
  relevant" is read as "wherever Art. 5(2) would otherwise apply".
* Art. 7(2): "has not achieved one of the objectives" is read as the objective applicable to the
  company (deemed achieved under a suspension), not either objective of Art. 5(1); the public
  list of Art. 7(1), by contrast, covers companies that achieved either objective.
* Art. 8(1) lists Art. 5(2), 6 and 7 but not Art. 5(1): missing the objective is not, as such,
  penalised (literal reading).
-/

namespace EuLaw.Company.WomenOnBoards

open EuLaw.Time

/-! ## Dates (Arts. 5, 8, 11 to 14) -/

/-- Publication in the Official Journal: OJ L 315, 7.12.2022 (Art. 14). -/
def published : Date := ⟨2022, 12, 7⟩

/-- Art. 14 first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 14: the Directive entered into force on 27 December 2022. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2022, 12, 27⟩ := by decide

/-- Art. 14 second paragraph: the Directive expires on 31 December 2038. -/
def expiry : Date := ⟨2038, 12, 31⟩

/-- Art. 11(1) and Art. 8(1): transposition and notification of penalties by 28 December
2024. -/
def transpositionDeadline : Date := ⟨2024, 12, 28⟩

/-- Art. 5(1) and (2): the objectives are to be reached by 30 June 2026. -/
def objectivesDeadline : Date := ⟨2026, 6, 30⟩

/-- Art. 12(1): the conditions for a suspension must be fulfilled by 27 December 2022. -/
def suspensionReferenceDate : Date := ⟨2022, 12, 27⟩

/-- Arts. 12(1) and 14: the reference date of the suspension is the day of entry into force. -/
theorem suspensionReference_eq_entryIntoForce : suspensionReferenceDate = entryIntoForce := by
  decide

/-- Art. 14: the Directive is in force from its entry into force up to and including its expiry
date. -/
def inForce (d : Date) : Bool := decide (entryIntoForce ≤ d) && decide (d ≤ expiry)

/-- Art. 5(1): whether the date by which the objectives are to be reached has come. -/
def objectiveDue (d : Date) : Bool := decide (objectivesDeadline ≤ d)

/-- Arts. 11, 5 and 14: entry into force, transposition, the objectives deadline and expiry come
in that order. -/
theorem dates_ordered :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < objectivesDeadline ∧
      objectivesDeadline < expiry := by
  decide

/-- Art. 13(1): the `k`-th Member State report on implementation (k = 0: 29 December 2025, then
every two years). -/
def memberStateReport (k : Nat) : Date := ⟨2025 + 2 * k, 12, 29⟩

/-- Art. 13(2) second subparagraph: the `k`-th Commission report on the Art. 12 conditions
(k = 0: 29 December 2026, then every two years). -/
def commissionSuspensionReport (k : Nat) : Date := ⟨2026 + 2 * k, 12, 29⟩

/-- Art. 13(3): the `k`-th Commission review of the application of the Directive (k = 0:
31 December 2030, then every two years). -/
def commissionReview (k : Nat) : Date := ⟨2030 + 2 * k, 12, 31⟩

/-- Art. 13: each Commission report on Art. 12 follows the Member State reports of the same
cycle (helper for Art. 13(1) and (2)). -/
theorem suspensionReport_after_msReport (k : Nat) :
    (memberStateReport k).key < (commissionSuspensionReport k).key := by
  simp only [memberStateReport, commissionSuspensionReport, Date.key]
  omega

/-- Arts. 13(3) and 14: the last biennial review before expiry is due on 31 December 2038, the
day of expiry (k = 4). -/
theorem lastReview_on_expiry : commissionReview 4 = expiry := by decide

/-! ## Scope (Arts. 2 to 4) -/

/-- The Member States (helper for Art. 3(1)), reused from the EEIG module. -/
def memberStates : List String := EuLaw.Company.EEIG.eu27

/-- A company for Arts. 2 to 4: its registered office, the Member States in whose regulated
markets (Art. 4(1), point (21), of Directive 2014/65/EU) its shares are admitted to trading,
and its size figures in euro (Art. 3(8)). -/
structure Company where
  registeredOffice : String
  sharesAdmittedIn : List String
  figures : Accounting.Figures
  deriving Repr

/-- Art. 3(1): a listed company has its registered office in a Member State and shares admitted
to trading on a regulated market in one or more Member States. -/
def isListed (c : Company) : Bool :=
  memberStates.contains c.registeredOffice && c.sharesAdmittedIn.any memberStates.contains

/-- Art. 3(8): the SME ceilings, in euro: 250 persons employed (strict), turnover of EUR 50
million, balance sheet total of EUR 43 million. -/
def smeEmployees : Nat := 250

/-- Art. 3(8): the turnover ceiling of EUR 50 million. -/
def smeTurnover : Nat := 50000000

/-- Art. 3(8): the balance sheet ceiling of EUR 43 million. -/
def smeBalanceSheet : Nat := 43000000

/-- Art. 3(8): an SME employs less than 250 persons and has an annual turnover not exceeding EUR
50 million or an annual balance sheet total not exceeding EUR 43 million. -/
def isSME (f : Accounting.Figures) : Bool :=
  decide (f.employees < smeEmployees) &&
    (decide (f.turnover ≤ smeTurnover) || decide (f.balanceSheet ≤ smeBalanceSheet))

/-- Art. 2: the Directive applies to listed companies other than SMEs. -/
def inScope (c : Company) : Bool := isListed c && !isSME c.figures

/-- Art. 4: the competent Member State, whose law applies, is that of the registered office. -/
def competentState (c : Company) : String := c.registeredOffice

/-- Art. 4 with Art. 3(1): the competent State of a listed company is a Member State. -/
theorem competentState_memberState (c : Company) (h : isListed c = true) :
    memberStates.contains (competentState c) = true := by
  simp only [isListed, Bool.and_eq_true] at h
  exact h.1

/-- Arts. 2 and 3(8): a company in scope employs at least 250 persons or exceeds both financial
ceilings. -/
theorem inScope_size (c : Company) (h : inScope c = true) :
    250 ≤ c.figures.employees ∨
      (50000000 < c.figures.turnover ∧ 43000000 < c.figures.balanceSheet) := by
  unfold inScope isSME at h
  by_cases h1 : c.figures.employees < smeEmployees <;>
    by_cases h2 : c.figures.turnover ≤ smeTurnover <;>
    by_cases h3 : c.figures.balanceSheet ≤ smeBalanceSheet <;>
    simp only [h1, h2, h3, decide_true, decide_false, Bool.and_true, Bool.and_false,
      Bool.or_true, Bool.or_false, Bool.not_true, Bool.not_false, Bool.false_eq_true] at h <;>
    simp only [smeEmployees, smeTurnover, smeBalanceSheet] at h1 h2 h3 <;> omega

/-- Art. 3(8): growth never turns a non-SME into an SME (antitone in each figure). -/
theorem isSME_antitone (f g : Accounting.Figures) (he : f.employees ≤ g.employees)
    (ht : f.turnover ≤ g.turnover) (hb : f.balanceSheet ≤ g.balanceSheet)
    (h : isSME g = true) : isSME f = true := by
  unfold isSME at h ⊢
  by_cases h1 : g.employees < smeEmployees <;>
    by_cases h2 : g.turnover ≤ smeTurnover <;>
    by_cases h3 : g.balanceSheet ≤ smeBalanceSheet <;>
    simp only [h1, h2, h3, decide_true, decide_false, Bool.and_true, Bool.and_false,
      Bool.or_true, Bool.or_false, Bool.false_eq_true] at h
  all_goals
    have e1 : f.employees < smeEmployees := by omega
    simp only [e1, decide_true, Bool.true_and]
  · have e2 : f.turnover ≤ smeTurnover := by omega
    simp [e2]
  · have e2 : f.turnover ≤ smeTurnover := by omega
    simp [e2]
  · have e3 : f.balanceSheet ≤ smeBalanceSheet := by omega
    simp [e3]

/-- Art. 3(8) against Art. 3(4) of Directive 2013/34/EU (2023 limits): a company with 240
employees, EUR 60 million turnover and EUR 30 million balance sheet total is large under the
Accounting Directive but an SME here (counterexample to reusing the two-of-three test). -/
theorem accountingLarge_but_sme :
    Accounting.exceedsLimits (Accounting.mediumLimits .delegated2023) ⟨30000000, 60000000, 240⟩
        = true ∧
      isSME ⟨30000000, 60000000, 240⟩ = true := by
  decide

/-- Art. 3(1): a company with its registered office outside the Union is not a listed company,
even if its shares are admitted to trading on a regulated market of a Member State. -/
theorem thirdCountry_not_listed :
    isListed ⟨"CH", ["DE"], ⟨1000000000, 1000000000, 5000⟩⟩ = false := by decide

/-! ## Boards and directors (Art. 3(2) to (7)) -/

/-- The two sexes (Art. 5(1): "underrepresented sex"). -/
inductive Sex where
  | female
  | male
  deriving DecidableEq, Repr

/-- Art. 3(2), (6) and (7): the board on which a director sits: the single board of a unitary
system, or the management or supervisory board of a dual board system. -/
inductive Body where
  | unitaryBoard
  | managementBoard
  | supervisoryBoard
  deriving DecidableEq, Repr

/-- Art. 3(3): a director, a member of a board, including an employees' representative. -/
structure Director where
  sex : Sex
  body : Body
  /-- Art. 3(4): engaged in the daily management (relevant on a unitary board only). -/
  dailyManagement : Bool := false
  employeeRepresentative : Bool := false
  deriving Repr

/-- Art. 3(4) and (5): executive directors are members of a unitary board engaged in daily
management or members of the management board of a dual system; the others are non-executive.
-/
def Director.isExecutive (d : Director) : Bool :=
  match d.body with
  | .unitaryBoard => d.dailyManagement
  | .managementBoard => true
  | .supervisoryBoard => false

/-- Art. 5(1): positions held by each sex among a set of director positions. -/
structure Seats where
  women : Nat
  men : Nat
  deriving DecidableEq, Repr

/-- Art. 5(1): the number of positions counted. -/
def Seats.total (s : Seats) : Nat := s.women + s.men

/-- Art. 5(1): positions held by the underrepresented sex, the smaller count. -/
def Seats.under (s : Seats) : Nat := min s.women s.men

/-- Art. 5(1): the underrepresented sex, if any (none in exact parity). -/
def Seats.underrepresented (s : Seats) : Option Sex :=
  if s.women < s.men then some .female else if s.men < s.women then some .male else none

/-- Art. 5(1): counting the positions of a list of directors by sex. -/
def Seats.ofList (ds : List Director) : Seats :=
  ⟨(ds.filter (fun d => d.sex == .female)).length, (ds.filter (fun d => d.sex == .male)).length⟩

/-- Art. 5(1)(a) with Art. 3(5): the non-executive director positions. -/
def nonExecutiveSeats (ds : List Director) : Seats := Seats.ofList (ds.filter (!·.isExecutive))

/-- Art. 5(1)(b): all director positions, executive and non-executive. -/
def allSeats (ds : List Director) : Seats := Seats.ofList ds

/-! ## Objectives and target numbers (Art. 5 and the Annex) -/

/-- Helper for Arts. 5(3) and 12(2): the number of positions closest to `p` % of `n` positions
(rounding half up), but not exceeding `cap` % of them. -/
def closestCapped (p cap n : Nat) : Nat := min ((p * n + 50) / 100) (cap * n / 100)

/-- Helper for Arts. 5(3) and 12(2): the distance between two natural numbers. -/
def dist (a b : Nat) : Nat := (a - b) + (b - a)

/-- Arts. 5(3) and 12(2): `closestCapped` is a closest number to the proportion among the
numbers not exceeding the cap: no admissible number is strictly closer (distances in hundredths
of a position). -/
theorem closestCapped_closest (p cap n k : Nat) (hk : 100 * k ≤ cap * n) :
    dist (100 * closestCapped p cap n) (p * n) ≤ dist (100 * k) (p * n) := by
  unfold closestCapped dist
  generalize p * n = x at *
  generalize cap * n = y at *
  omega

/-- Arts. 5(3) and 12(2): the number never exceeds the cap. -/
theorem closestCapped_le_cap (p cap n : Nat) : 100 * closestCapped p cap n ≤ cap * n := by
  unfold closestCapped
  generalize p * n = x
  generalize cap * n = y
  omega

/-- Art. 5(1): the two objectives a Member State may impose. -/
inductive Objective where
  /-- Art. 5(1)(a): 40 % of non-executive director positions. -/
  | nonExecutive40
  /-- Art. 5(1)(b): 33 % of all director positions. -/
  | allDirectors33
  deriving DecidableEq, Repr

/-- Art. 5(1): the percentage of each objective. -/
def Objective.percent : Objective → Nat
  | .nonExecutive40 => 40
  | .allDirectors33 => 33

/-- Art. 5(1): the positions counted by each objective. -/
def Objective.seats : Objective → List Director → Seats
  | .nonExecutive40, ds => nonExecutiveSeats ds
  | .allDirectors33, ds => allSeats ds

/-- Art. 5(3) and the Annex: the number of positions the underrepresented sex must hold on a board
of `n` positions: closest to 40 % or 33 %, not exceeding 49 %. -/
def target (o : Objective) (n : Nat) : Nat := closestCapped o.percent 49 n

/-- Art. 5(3): the target never exceeds 49 % of the positions. -/
theorem target_le_49 (o : Objective) (n : Nat) : 100 * target o n ≤ 49 * n :=
  closestCapped_le_cap _ _ _

/-- Art. 5(3): the target is the closest admissible number to the proportion. -/
theorem target_closest (o : Objective) (n k : Nat) (hk : 100 * k ≤ 49 * n) :
    dist (100 * target o n) (o.percent * n) ≤ dist (100 * k) (o.percent * n) :=
  closestCapped_closest _ _ _ _ hk

/-- Art. 5(3): a larger board never needs fewer positions. -/
theorem target_mono (o : Objective) {m n : Nat} (h : m ≤ n) : target o m ≤ target o n := by
  cases o <;> simp only [target, closestCapped, Objective.percent] <;> omega

/-- Art. 5(3): the 49 % cap only bites on boards of two or four positions for the 40 % objective
(where 1 of 2 and 2 of 4 would be 50 %). -/
theorem cap_bites_40 (n : Nat) (h : target .nonExecutive40 n ≠ (40 * n + 50) / 100) :
    n = 2 ∨ n = 4 := by
  match n, h with
  | 2, _ => exact Or.inl rfl
  | 4, _ => exact Or.inr rfl
  | 0, h | 1, h | 3, h | 5, h => exact absurd (by decide) h
  | n + 6, h =>
    exfalso
    apply h
    have : (40 * (n + 6) + 50) / 100 ≤ 49 * (n + 6) / 100 := Nat.div_le_div_right (by omega)
    simp only [target, closestCapped, Objective.percent]
    exact Nat.min_eq_left this

/-- Art. 5(3): the 49 % cap only bites on boards of two positions for the 33 % objective. -/
theorem cap_bites_33 (n : Nat) (h : target .allDirectors33 n ≠ (33 * n + 50) / 100) : n = 2 := by
  match n, h with
  | 2, _ => rfl
  | 0, h | 1, h | 3, h => exact absurd (by decide) h
  | n + 4, h =>
    exfalso
    apply h
    have : (33 * (n + 4) + 50) / 100 ≤ 49 * (n + 4) / 100 := Nat.div_le_div_right (by omega)
    simp only [target, closestCapped, Objective.percent]
    exact Nat.min_eq_left this

/-- Art. 5(3): the 33 % target never exceeds the 40 % target for the same number of positions. -/
theorem target33_le_target40 (n : Nat) : target .allDirectors33 n ≤ target .nonExecutive40 n := by
  simp only [target, closestCapped, Objective.percent]
  omega

/-- A row of the Annex: board size and the numbers for Art. 5(1)(a) and (b); `none` is "-". -/
structure AnnexRow where
  size : Nat
  nonExecutive : Option Nat
  all : Option Nat
  deriving Repr

/-- The Annex, "Target numbers of directors of the underrepresented sex", boards of 1 to 30. -/
def annex : List AnnexRow :=
  [⟨1, none, none⟩, ⟨2, none, none⟩, ⟨3, some 1, some 1⟩, ⟨4, some 1, some 1⟩,
   ⟨5, some 2, some 2⟩, ⟨6, some 2, some 2⟩, ⟨7, some 3, some 2⟩, ⟨8, some 3, some 3⟩,
   ⟨9, some 4, some 3⟩, ⟨10, some 4, some 3⟩, ⟨11, some 4, some 4⟩, ⟨12, some 5, some 4⟩,
   ⟨13, some 5, some 4⟩, ⟨14, some 6, some 5⟩, ⟨15, some 6, some 5⟩, ⟨16, some 6, some 5⟩,
   ⟨17, some 7, some 6⟩, ⟨18, some 7, some 6⟩, ⟨19, some 8, some 6⟩, ⟨20, some 8, some 7⟩,
   ⟨21, some 8, some 7⟩, ⟨22, some 9, some 7⟩, ⟨23, some 9, some 8⟩, ⟨24, some 10, some 8⟩,
   ⟨25, some 10, some 8⟩, ⟨26, some 10, some 9⟩, ⟨27, some 11, some 9⟩, ⟨28, some 11, some 9⟩,
   ⟨29, some 12, some 10⟩, ⟨30, some 12, some 10⟩]

/-- The Annex is the rule of Art. 5(3) applied to boards of 1 to 30 positions ("-" read as 0). -/
theorem annex_matches :
    annex.all (fun r => r.nonExecutive.getD 0 == target .nonExecutive40 r.size &&
      r.all.getD 0 == target .allDirectors33 r.size) = true := by
  decide

/-- The Annex covers every board size from 1 to 30. -/
theorem annex_sizes : annex.map (·.size) = (List.range 30).map (· + 1) := by decide

/-- Art. 5(1): the underrepresented sex holds at least the target number of the counted
positions. -/
def Seats.meets (o : Objective) (s : Seats) : Bool := decide (target o s.total ≤ s.under)

/-- Art. 5(1): a board achieves objective `o`. -/
def achieves (o : Objective) (ds : List Director) : Bool := (o.seats ds).meets o

/-- Art. 5(1) with Art. 5(3): a board in exact parity meets either objective. -/
theorem parity_meets (o : Objective) (w : Nat) : Seats.meets o ⟨w, w⟩ = true := by
  have h := target_le_49 o (w + w)
  simp only [Seats.meets, Seats.total, Seats.under, Nat.min_self, decide_eq_true_eq]
  omega

/-- Art. 5(1): the objective does not depend on which sex is underrepresented. -/
theorem meets_symm (o : Objective) (w m : Nat) :
    Seats.meets o ⟨w, m⟩ = Seats.meets o ⟨m, w⟩ := by
  simp only [Seats.meets, Seats.total, Seats.under, Nat.add_comm w m, Nat.min_comm w m]
  by_cases hc : target o (m + w) ≤ min m w <;> simp [hc]

/-- Art. 5(1): replacing a director of the overrepresented sex with one of the underrepresented
sex, while it stays underrepresented, keeps the objective met. -/
theorem meets_swap (o : Objective) (w m : Nat) (hwm : w + 1 ≤ m) (h : Seats.meets o ⟨w, m + 1⟩) :
    Seats.meets o ⟨w + 1, m⟩ = true := by
  unfold Seats.meets at *
  have h' := of_decide_eq_true h
  apply decide_eq_true
  simp only [Seats.total, Seats.under] at h' ⊢
  have e : w + 1 + m = w + (m + 1) := by omega
  rw [e]
  omega

/-- Art. 5(1): meeting point (a) does not imply meeting point (b): two women among five
non-executive directors and five male executive directors. -/
def boardA : List Director :=
  List.replicate 2 { sex := .female, body := .supervisoryBoard } ++
  List.replicate 3 { sex := .male, body := .supervisoryBoard } ++
  List.replicate 5 { sex := .male, body := .managementBoard }

/-- Art. 5(1): meeting point (b) does not imply meeting point (a): one woman among five
non-executive directors and three women among five executive directors (unitary board). -/
def boardB : List Director :=
  [{ sex := .female, body := .unitaryBoard }] ++
  List.replicate 4 { sex := .male, body := .unitaryBoard } ++
  List.replicate 3 { sex := .female, body := .unitaryBoard, dailyManagement := true } ++
  List.replicate 2 { sex := .male, body := .unitaryBoard, dailyManagement := true }

/-- Art. 5(1): the two objectives are independent (counterexamples `boardA`, `boardB`). -/
theorem objectives_independent :
    achieves .nonExecutive40 boardA = true ∧ achieves .allDirectors33 boardA = false ∧
      achieves .nonExecutive40 boardB = false ∧ achieves .allDirectors33 boardB = true := by
  decide

/-- Recital 82 and Art. 12(2) second sentence: where national law applies the objective
separately to shareholder and employee representatives, each group must meet it. -/
def achievesSeparately (o : Objective) (ds : List Director) : Bool :=
  achieves o (ds.filter (!·.employeeRepresentative)) &&
    achieves o (ds.filter (·.employeeRepresentative))

/-- Recital 82: a supervisory board of four women and two men representing shareholders and four
male employee representatives: 4 of 10 meets the 40 % objective jointly, but the employee
representatives alone (0 of 4, target 1) do not. -/
def boardSplit : List Director :=
  List.replicate 4 { sex := .female, body := .supervisoryBoard } ++
  List.replicate 2 { sex := .male, body := .supervisoryBoard } ++
  List.replicate 4 { sex := .male, body := .supervisoryBoard, employeeRepresentative := true }

/-- Recital 82 and Art. 12(2): separate application can fail where joint application succeeds. -/
theorem separate_stricter :
    achieves .nonExecutive40 boardSplit = true ∧
      achievesSeparately .nonExecutive40 boardSplit = false := by
  decide

/-! ## Member State choices, Art. 5(2), Art. 6 and Art. 12 -/

/-- The national choices relevant to a listed company: the objective of Art. 5(1), whether
Art. 6 (and, where relevant, Art. 5(2)) is suspended under Art. 12, and whether national law
ensures regular publication of progress (Art. 7(4)). -/
structure MSChoice where
  objective : Objective
  art6Suspended : Bool := false
  nationalReporting : Bool := false
  deriving Repr

/-- Art. 5(1) with Art. 12(1) second subparagraph: the objective counts as achieved by the
company, or is deemed achieved in a Member State that suspended Art. 6. -/
def objectiveMet (ms : MSChoice) (ds : List Director) : Bool :=
  ms.art6Suspended || achieves ms.objective ds

/-- Art. 5(2): a company not subject to point (b) sets individual quantitative objectives for
executive directors, unless Art. 5(2) is suspended under Art. 12. -/
def executiveObjectivesRequired (ms : MSChoice) : Bool :=
  ms.objective == .nonExecutive40 && !ms.art6Suspended

/-- Art. 6(1): a company that does not achieve the applicable objective adjusts its selection
process; not where Art. 6 is suspended (Art. 12). -/
def selectionDutyApplies (ms : MSChoice) (ds : List Director) : Bool := !objectiveMet ms ds

/-- Art. 12(1): under a suspension, no selection duty arises. -/
theorem suspended_no_duty (ms : MSChoice) (ds : List Director) (h : ms.art6Suspended = true) :
    selectionDutyApplies ms ds = false := by
  simp [selectionDutyApplies, objectiveMet, h]

/-- Art. 6(1): a company in parity has no selection duty. -/
theorem parity_no_duty (ms : MSChoice) (ds : List Director)
    (h : (ms.objective.seats ds).women = (ms.objective.seats ds).men) :
    selectionDutyApplies ms ds = false := by
  have hp := parity_meets ms.objective (ms.objective.seats ds).women
  have hs : ms.objective.seats ds =
      ⟨(ms.objective.seats ds).women, (ms.objective.seats ds).women⟩ := by
    cases e : ms.objective.seats ds
    simp_all
  simp only [selectionDutyApplies, objectiveMet, achieves, Bool.not_eq_false', Bool.or_eq_true]
  right
  rw [hs]
  exact hp

/-- Art. 6(1): the selection process: comparative assessment and criteria that are clear,
neutrally formulated, unambiguous, applied without discrimination throughout and established in
advance; Art. 6(5): voters informed where the selection is made by vote. -/
structure SelectionProcess where
  comparativeAssessment : Bool
  clearNeutralUnambiguous : Bool
  nonDiscriminatory : Bool
  criteriaInAdvance : Bool
  byVote : Bool
  votersInformed : Bool
  deriving Repr

/-- Arts. 6(1) and 6(5): whether the selection process meets the requirements (required only
when `selectionDutyApplies`; voters' information only for a vote). -/
def SelectionProcess.compliant (p : SelectionProcess) : Bool :=
  p.comparativeAssessment && p.clearNeutralUnambiguous && p.nonDiscriminatory &&
    p.criteriaInAdvance && (!p.byVote || p.votersInformed)

/-- Art. 6(1): result of the comparative assessment of two candidates. -/
inductive Assessment where
  | firstBetter
  | secondBetter
  | equallyQualified
  deriving DecidableEq, Repr

/-- Art. 6(2): an override in favour of the candidate of the other sex: reasons of greater legal
weight (such as other diversity policies), within an objective assessment of that candidate's
specific situation, based on non-discriminatory criteria. -/
structure Override where
  greaterLegalWeight : Bool
  objectiveAssessment : Bool
  nonDiscriminatory : Bool
  deriving Repr

/-- Art. 6(2): the conditions of an override are cumulative. -/
def Override.valid (o : Override) : Bool :=
  o.greaterLegalWeight && o.objectiveAssessment && o.nonDiscriminatory

/-- Art. 6(1) and (2): the sex of the candidate selected among two, given the underrepresented
sex, the comparative assessment and any override invoked. -/
def select (under first second : Sex) (a : Assessment) (ov : Override) : Sex :=
  match a with
  | .firstBetter => first
  | .secondBetter => second
  | .equallyQualified =>
    if first = second then first
    else if ov.valid then (if first = under then second else first)
    else under

/-- Art. 6(2): between equally qualified candidates of different sexes, without a valid override,
the candidate of the underrepresented sex is selected. -/
theorem priority_applies (under other : Sex) (h : under ≠ other) (ov : Override)
    (hov : ov.valid = false) :
    select under under other .equallyQualified ov = under ∧
      select under other under .equallyQualified ov = under := by
  constructor
  · simp [select, h, hov]
  · simp [select, Ne.symm h, hov]

/-- Art. 6(2): the priority is not automatic; a valid override selects the other candidate. -/
theorem priority_not_automatic (under other : Sex) (h : under ≠ other) (ov : Override)
    (hov : ov.valid = true) : select under under other .equallyQualified ov = other := by
  simp [select, h, hov]

/-- Art. 6(1) and recital 94: the priority never displaces a better qualified candidate. -/
theorem better_candidate_wins (under first second : Sex) (ov : Override) :
    select under first second .firstBetter ov = first ∧
      select under first second .secondBetter ov = second := by
  simp [select]

/-- Art. 6(3): the information a candidate may request. -/
inductive InfoItem where
  /-- Point (a): the qualification criteria. -/
  | criteria
  /-- Point (b): the objective comparative assessment. -/
  | comparativeAssessment
  /-- Point (c): the considerations exceptionally tilting the balance. -/
  | tiltingConsiderations
  deriving DecidableEq, Repr

/-- Art. 6(3): the information due on request of a candidate considered; point (c) only where an
override was relied on ("where relevant"). -/
def infoOnRequest (requested overrideRelied : Bool) : List InfoItem :=
  if requested then
    [.criteria, .comparativeAssessment] ++ (if overrideRelied then [.tiltingConsiderations] else [])
  else []

/-- Art. 6(4): the burden shifts to the company where an unsuccessful candidate of the
underrepresented sex establishes facts from which equal qualification may be presumed. -/
def burdenOnCompany (unsuccessful ofUnderrepresentedSex factsEstablished : Bool) : Bool :=
  unsuccessful && ofUnderrepresentedSex && factsEstablished

/-! ## Art. 12: suspension -/

/-- Art. 12(1)(a) and (2): the factual condition on national aggregates: the underrepresented sex
holds the number closest to 30 % of non-executive positions or 25 % of all positions, not
exceeding 39 %. -/
def factualCondition (nonExec all : Seats) : Bool :=
  decide (closestCapped 30 39 nonExec.total ≤ nonExec.under) ||
    decide (closestCapped 25 39 all.total ≤ all.under)

/-- Art. 12(1)(b): the national law: the number of positions it requires for the underrepresented
sex on a board of each size (non-executive or all positions), its enforcement and individual
objectives for companies it does not cover. -/
structure NationalLaw where
  requiredNonExec : Nat → Nat
  requiredAll : Nat → Nat
  effectiveEnforcement : Bool
  individualObjectivesForOthers : Bool

/-- Art. 12(1)(b)(i) and (2): national law requires at least the number closest to 30 % of
non-executive positions (or 25 % of all positions), capped at 39 %, for every board size up to
`maxSize`. -/
def NationalLaw.requiresEnough (l : NationalLaw) (maxSize : Nat) : Bool :=
  (List.range (maxSize + 1)).all (fun n => decide (closestCapped 30 39 n ≤ l.requiredNonExec n)) ||
    (List.range (maxSize + 1)).all (fun n => decide (closestCapped 25 39 n ≤ l.requiredAll n))

/-- Art. 12(1)(b): the legal condition, points (i) to (iii) cumulatively. -/
def legalCondition (l : NationalLaw) (maxSize : Nat) : Bool :=
  l.requiresEnough maxSize && l.effectiveEnforcement && l.individualObjectivesForOthers

/-- Art. 12(1): a Member State may suspend Art. 6 where either condition was fulfilled by
27 December 2022 (`fulfilledOn` is the date from which it was fulfilled). -/
def maySuspend (fulfilledOn : Date) (factual legal : Bool) : Bool :=
  (factual || legal) && decide (fulfilledOn ≤ suspensionReferenceDate)

/-- Art. 12(1): conditions fulfilled only after 27 December 2022 do not allow a suspension. -/
theorem late_no_suspension (d : Date) (f l : Bool) (h : suspensionReferenceDate < d) :
    maySuspend d f l = false := by
  have : ¬ d ≤ suspensionReferenceDate := fun h' => by
    have h1 : suspensionReferenceDate.toDays < d.toDays := h
    have h2 : d.toDays ≤ suspensionReferenceDate.toDays := h'
    omega
  simp [maySuspend, this]

/-- Art. 12(3): where the conditions cease to be fulfilled, Art. 6 (and, where relevant,
Art. 5(2)) applies at the latest six months later. -/
def art6ResumesBy (ceased : Date) : Date := ceased.addMonths 6

/-- Art. 12(2): the 30 % number is closest among those not exceeding 39 %. -/
theorem art12_closest (n k : Nat) (hk : 100 * k ≤ 39 * n) :
    dist (100 * closestCapped 30 39 n) (30 * n) ≤ dist (100 * k) (30 * n) :=
  closestCapped_closest _ _ _ _ hk

/-- Art. 12(2): the suspension thresholds are below the Art. 5 targets for every board size. -/
theorem suspension_le_target (n : Nat) :
    closestCapped 30 39 n ≤ target .nonExecutive40 n ∧
      closestCapped 25 39 n ≤ target .allDirectors33 n := by
  simp only [target, closestCapped, Objective.percent]
  omega

/-! ## Art. 7: reporting -/

/-- Art. 7(1) and (2): the items of the yearly report. -/
inductive ReportItem where
  /-- Art. 7(1): gender representation, executive and non-executive directors separately. -/
  | composition
  /-- Art. 7(1): measures taken towards the objectives of Art. 5(1) and (2). -/
  | measuresTaken
  /-- Art. 7(2): reasons for not achieving an objective. -/
  | reasonsForShortfall
  /-- Art. 7(2): comprehensive description of measures taken or intended. -/
  | remedialMeasures
  deriving DecidableEq, Repr

/-- Art. 7(4): the reporting duties of Art. 7(1) and (2) do not apply in a Member State that
suspended Art. 6 and has national reporting ensuring regular publication. -/
def reportingRequired (ms : MSChoice) : Bool := !(ms.art6Suspended && ms.nationalReporting)

/-- Art. 7(1) and (2): the report of a company; `executiveObjectivesMet` is the achievement of
the individual objectives of Art. 5(2), where applicable. -/
def reportContents (ms : MSChoice) (ds : List Director) (executiveObjectivesMet : Bool) :
    List ReportItem :=
  if reportingRequired ms then
    [.composition, .measuresTaken] ++
      (if objectiveMet ms ds && (!executiveObjectivesRequired ms || executiveObjectivesMet) then []
       else [.reasonsForShortfall, .remedialMeasures])
  else []

/-- Art. 7(3): the report is also included in the corporate governance statement where Directive
2013/34/EU requires one. -/
def inGovernanceStatement (ms : MSChoice) (statementRequired : Bool) : Bool :=
  reportingRequired ms && statementRequired

/-- Art. 7(1) third sentence: the public list covers companies that achieved either objective of
Art. 5(1), whichever applies to them. -/
def onPublicList (ds : List Director) : Bool :=
  achieves .nonExecutive40 ds || achieves .allDirectors33 ds

/-- Art. 7(1): a company that achieved its own objective is on the public list. -/
theorem onPublicList_of_achieves (o : Objective) (ds : List Director) (h : achieves o ds = true) :
    onPublicList ds = true := by
  cases o <;> simp [onPublicList, h]

/-- Art. 7(2): a company short of its objective must give reasons. -/
theorem shortfall_reported (ms : MSChoice) (ds : List Director) (e : Bool)
    (hr : reportingRequired ms = true) (h : objectiveMet ms ds = false) :
    ReportItem.reasonsForShortfall ∈ reportContents ms ds e := by
  simp [reportContents, hr, h]

/-! ## Arts. 8 and 9: penalties and more favourable provisions -/

/-- The provisions whose national implementing rules may be infringed (Art. 8(1)). -/
inductive Provision where
  | art5_1
  | art5_2
  | art6
  | art7
  deriving DecidableEq, Repr

/-- Art. 8(1): penalties apply to infringements of the provisions adopted under Art. 5(2) and
Arts. 6 and 7; the objectives of Art. 5(1) themselves are not listed. -/
def penalisable : Provision → Bool
  | .art5_1 => false
  | _ => true

/-- Art. 8(1): missing the objective of Art. 5(1) is not, as such, a penalised infringement. -/
theorem objective_not_penalised : penalisable .art5_1 = false := rfl

/-- Art. 8(1): penalties that may be provided for. -/
inductive Penalty where
  | fine
  /-- Annulment of a selection decision contrary to Art. 6 by a judicial body. -/
  | annulment
  /-- Declaration that such a decision is null and void. -/
  | nullity
  | other
  deriving DecidableEq, Repr

/-- Art. 8(1): annulment and nullity concern only selection decisions contrary to Art. 6. -/
def penaltyAvailable (p : Penalty) (infringed : Provision) : Bool :=
  penalisable infringed &&
    match p with
    | .annulment | .nullity => infringed == .art6
    | _ => true

/-- Art. 8(1): rules on penalties are notified by the transposition date. -/
def penaltiesNotificationDeadline : Date := transpositionDeadline

/-- Art. 8(2): a listed company is liable only for acts or omissions attributable to it under
national law. -/
def liable (infringement attributable : Bool) : Bool := infringement && attributable

/-- Art. 9: a national percentage at least that of the Directive's objective is a permitted more
favourable provision. -/
def moreFavourable (o : Objective) (nationalPercent : Nat) : Bool := o.percent ≤ nationalPercent

/-- Art. 15 of 32022L2381: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art15Addressees : List String := ["Member States"]

end EuLaw.Company.WomenOnBoards
