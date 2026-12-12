import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2019/788 on the European citizens' initiative (and Regulation 211/2011)

## Legal status on 10 December 2026

* Regulation (EU) 2019/788 (OJ L 130, 17.5.2019, p. 55) is in force and applies from
  1 January 2020 (Art. 28). Latest consolidated version: 02019R0788-20240502. It has been amended
  only in Annex I, by Commission Delegated Regulations (EU) 2019/1673 (Annex I without the United
  Kingdom, 705 Members of the European Parliament, applicable from 1 February 2020, the day after
  the Treaties ceased to apply to the United Kingdom) and (EU) 2024/1082 (Annex I for the
  2024-2029 term, 720 Members under European Council Decision (EU) 2023/2061, applicable from the
  beginning of that term, 16 July 2024). Corrigendum OJ L 334, 27.12.2019, p. 168.
* Pending (not modelled): proposal COM(2026) 339 (procedure 2026/0181(COD), 3 July 2026) to make
  the delegation of Art. 24(2) indeterminate. The five-year delegation from 6 June 2019 expired
  on 6 June 2024, so at present Annex I can only be changed by the legislator; Coreper agreed the
  text on 11 November 2026, no adopted act yet.
* Regulation (EU) No 211/2011 was repealed with effect from 1 January 2020 (Art. 26 of 2019/788).
  Art. 27: its Articles 5 to 9 (collection, online systems, minimum numbers per Member State,
  verification, submission) continue to apply to initiatives registered before 1 January 2020.
  Regulation (EU) 2020/1042 (COVID-19 temporary measures, applicable until 31 December 2022)
  extended collection periods under both Regulations, capped at 24 months in total (Art. 2(3)).
  So every collection under 211/2011 ended by 31 December 2021 at the latest
  (`reg211_collection_spent`); the transitional regime is spent. CELLAR still flags
  32011R0211 as in force (with two end-of-validity dates, 2019-12-31 and 9999-12-31): that
  metadata is wrong for practical purposes.

## What is modelled

* Art. 2(1): the minimum age to support an initiative: the age of entitlement to vote in
  European Parliament elections, or 16 where a Member State has used the option of the second
  subparagraph (`supportAge`, data as published by the Commission on 10 December 2026:
  16 in Austria, Belgium, Estonia, Germany, Malta, and Finland from 1 July 2025; 17 in Greece;
  18 elsewhere).
* Art. 3 and Annex I: validity (one million signatories, minimum numbers in at least one quarter
  of the Member States), with all four versions of Annex I in force since 2014: 211/2011
  (Members x 750, 28 Member States), 2019/788 as adopted (Members x 751, applicable in
  January 2020 only), 2019/1673 (x 705) and 2024/1082 (x 720). The applicable Annex is the one in
  force "at the time of registration" (`regimeAt`). Art. 3(2): signatories are counted in their
  Member State of nationality, wherever they signed.
* Art. 5: the group of organisers (at least seven natural persons not counting Members of the
  European Parliament, of voting age, resident in at least seven Member States; two contact
  persons).
* Art. 6: registration decision tree including the Art. 6(4) dialogue and partial registration;
  time limits of two months, one month, two months, one month.
* Arts. 7 to 19: withdrawal, collection period (start not later than six months after
  registration, at most twelve months, notice ten working days before), reporting, paper upload,
  individual online systems (Art. 11(7): registrations by 31 December 2022), submission to
  national authorities, verification, submission to the Commission, meeting, hearing,
  communication, funding transparency (EUR 500), destruction of data, removal from the register.

## Case law

* Puppinck, C-418/18 P (19 December 2019): the Commission is not obliged to submit a proposal
  following a successful initiative (Art. 15(2) only requires a reasoned communication).
* Izsák and Dabis (Minority SafePack), C-420/16 P (7 March 2019): at registration the
  Commission only checks that the initiative does not manifestly fall outside its powers; a
  partial assessment is possible. Now codified by the partial registration of Art. 6(4).
* Efler, T-754/14 (10 May 2017): a proposal to withdraw a negotiating mandate can be the
  subject of an initiative. Not modelled (substance of Art. 6(3)(c) is an input).
* Minority SafePack, T-495/19 (9 November 2022) and C-26/23 P (5 March 2024): limited review of
  the Commission's communication (manifest error of assessment). Not modelled.

## Assumptions

* Time limits addressed to an institution or to the organisers ("within ... months of") are
  computed with Regulation 1182/71 (Art. 3(2)(c), 3(4), 3(5)), with the relevant holidays as a
  parameter. The latest start of collection (six months after registration) is computed without
  the Art. 3(4) extension, since it is a date chosen by the organisers.
* The collection period of "not exceeding 12 months" includes its first day; its last possible
  day is the day before the same date twelve months later (`collectionLastDay`); for a start on
  29 February, the last day is 28 February of the next year (Art. 3(2)(c) of 1182/71 by
  analogy). The register shows the dates the Commission sets; a reading that includes the same
  date one year later would add one day.
* Validity is checked on certified valid statements per Member State (Art. 12(5)), given as a
  function `State → Nat`. Statements from a non-member State (the United Kingdom after Brexit)
  are ignored.
* The minimum age is that of the signatory's Member State of nationality (the State which
  verifies the statement, Art. 12(1)). Ages before 10 December 2026 are not historised except
  for Finland.
-/

namespace EuLaw.Citizenship.CitizensInitiative

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Member States -/

/-- The Member States, in protocol order, and the United Kingdom (a Member State until
    31 January 2020). -/
inductive State where
  | be | bg | cz | dk | de | ee | ie | el | es | fr | hr | it | cy | lv | lt | lu | hu | mt | nl
  | at | pl | pt | ro | si | sk | fi | se | uk
  deriving DecidableEq, Repr

/-- The 27 Member States since 1 February 2020. -/
def eu27 : List State :=
  [.be, .bg, .cz, .dk, .de, .ee, .ie, .el, .es, .fr, .hr, .it, .cy, .lv, .lt, .lu, .hu, .mt, .nl,
   .at, .pl, .pt, .ro, .si, .sk, .fi, .se]

/-- The 28 Member States before 1 February 2020. -/
def eu28 : List State := eu27 ++ [.uk]

/-! ## Annex I: the four versions -/

/-- The version of Annex I in force at the time of registration. -/
inductive Regime where
  /-- Annex I to Regulation 211/2011 as replaced by Delegated Regulation 531/2014: 751 Members,
      minimum numbers = Members x 750 (Art. 7(2) of 211/2011). -/
  | reg211
  /-- Annex I to Regulation 2019/788 as adopted: 751 Members x 751 (January 2020). -/
  | reg788
  /-- Annex I as replaced by Delegated Regulation 2019/1673: 705 Members x 705. -/
  | brexit
  /-- Annex I as replaced by Delegated Regulation 2024/1082: 720 Members x 720. -/
  | term2024
  deriving DecidableEq, Repr

/-- Art. 3(1)(b): the minimum numbers are those of Annex I "at the time of registration".
    Registrations before 1 July 2014 (earlier compositions of Parliament) are out of scope. -/
def regimeAt (registration : Date) : Option Regime :=
  if registration < ⟨2014, 7, 1⟩ then none
  else if registration < ⟨2020, 1, 1⟩ then some .reg211
  else if registration < ⟨2020, 2, 1⟩ then some .reg788
  else if registration < ⟨2024, 7, 16⟩ then some .brexit
  else some .term2024

/-- Member States under each regime. -/
def members : Regime → List State
  | .reg211 | .reg788 => eu28
  | .brexit | .term2024 => eu27

/-- Members of the European Parliament elected in each Member State: Decision 2013/312/EU for
    the 2014-2019 term (751), Decision (EU) 2018/937 after Brexit (705), Decision (EU) 2023/2061
    for the 2024-2029 term (720). Zero for a non-member. -/
def seats : Regime → State → Nat
  | .reg211, s | .reg788, s =>
    match s with
    | .be => 21 | .bg => 17 | .cz => 21 | .dk => 13 | .de => 96 | .ee => 6 | .ie => 11
    | .el => 21 | .es => 54 | .fr => 74 | .hr => 11 | .it => 73 | .cy => 6 | .lv => 8
    | .lt => 11 | .lu => 6 | .hu => 21 | .mt => 6 | .nl => 26 | .at => 18 | .pl => 51
    | .pt => 21 | .ro => 32 | .si => 8 | .sk => 13 | .fi => 13 | .se => 20 | .uk => 73
  | .brexit, s =>
    match s with
    | .be => 21 | .bg => 17 | .cz => 21 | .dk => 14 | .de => 96 | .ee => 7 | .ie => 13
    | .el => 21 | .es => 59 | .fr => 79 | .hr => 12 | .it => 76 | .cy => 6 | .lv => 8
    | .lt => 11 | .lu => 6 | .hu => 21 | .mt => 6 | .nl => 29 | .at => 19 | .pl => 52
    | .pt => 21 | .ro => 33 | .si => 8 | .sk => 14 | .fi => 14 | .se => 21 | .uk => 0
  | .term2024, s =>
    match s with
    | .be => 22 | .bg => 17 | .cz => 21 | .dk => 15 | .de => 96 | .ee => 7 | .ie => 14
    | .el => 21 | .es => 61 | .fr => 81 | .hr => 12 | .it => 76 | .cy => 6 | .lv => 9
    | .lt => 11 | .lu => 6 | .hu => 21 | .mt => 6 | .nl => 31 | .at => 20 | .pl => 53
    | .pt => 21 | .ro => 33 | .si => 9 | .sk => 15 | .fi => 15 | .se => 21 | .uk => 0

/-- Total number of Members of the European Parliament. -/
def totalSeats : Regime → Nat
  | .reg211 | .reg788 => 751
  | .brexit => 705
  | .term2024 => 720

/-- The multiplier of the minimum numbers: 750 in Art. 7(2) of 211/2011 (a fixed figure, not the
    751 Members), the total number of Members in Art. 3(1)(b) of 2019/788. -/
def multiplier : Regime → Nat
  | .reg211 => 750
  | r => totalSeats r

/-- Annex I as published (figures copied from the Official Journal texts, not computed). -/
def annexI : Regime → State → Nat
  | .reg211, s =>
    match s with
    | .be => 15750 | .bg => 12750 | .cz => 15750 | .dk => 9750 | .de => 72000 | .ee => 4500
    | .ie => 8250 | .el => 15750 | .es => 40500 | .fr => 55500 | .hr => 8250 | .it => 54750
    | .cy => 4500 | .lv => 6000 | .lt => 8250 | .lu => 4500 | .hu => 15750 | .mt => 4500
    | .nl => 19500 | .at => 13500 | .pl => 38250 | .pt => 15750 | .ro => 24000 | .si => 6000
    | .sk => 9750 | .fi => 9750 | .se => 15000 | .uk => 54750
  | .reg788, s =>
    match s with
    | .be => 15771 | .bg => 12767 | .cz => 15771 | .dk => 9763 | .de => 72096 | .ee => 4506
    | .ie => 8261 | .el => 15771 | .es => 40554 | .fr => 55574 | .hr => 8261 | .it => 54823
    | .cy => 4506 | .lv => 6008 | .lt => 8261 | .lu => 4506 | .hu => 15771 | .mt => 4506
    | .nl => 19526 | .at => 13518 | .pl => 38301 | .pt => 15771 | .ro => 24032 | .si => 6008
    | .sk => 9763 | .fi => 9763 | .se => 15020 | .uk => 54823
  | .brexit, s =>
    match s with
    | .be => 14805 | .bg => 11985 | .cz => 14805 | .dk => 9870 | .de => 67680 | .ee => 4935
    | .ie => 9165 | .el => 14805 | .es => 41595 | .fr => 55695 | .hr => 8460 | .it => 53580
    | .cy => 4230 | .lv => 5640 | .lt => 7755 | .lu => 4230 | .hu => 14805 | .mt => 4230
    | .nl => 20445 | .at => 13395 | .pl => 36660 | .pt => 14805 | .ro => 23265 | .si => 5640
    | .sk => 9870 | .fi => 9870 | .se => 14805 | .uk => 0
  | .term2024, s =>
    match s with
    | .be => 15840 | .bg => 12240 | .cz => 15120 | .dk => 10800 | .de => 69120 | .ee => 5040
    | .ie => 10080 | .el => 15120 | .es => 43920 | .fr => 58320 | .hr => 8640 | .it => 54720
    | .cy => 4320 | .lv => 6480 | .lt => 7920 | .lu => 4320 | .hu => 15120 | .mt => 4320
    | .nl => 22320 | .at => 14400 | .pl => 38160 | .pt => 15120 | .ro => 23760 | .si => 6480
    | .sk => 10800 | .fi => 10800 | .se => 15120 | .uk => 0

/-! ## List helpers -/

/-- Sum of `f` over a list of States. -/
def sumOver : List State → (State → Nat) → Nat
  | [], _ => 0
  | s :: l, f => f s + sumOver l f

/-- Number of States of a list satisfying `p`. -/
def countWhere : List State → (State → Bool) → Nat
  | [], _ => 0
  | s :: l, p => (if p s then 1 else 0) + countWhere l p

theorem sumOver_mono (l : List State) {f g : State → Nat} (h : ∀ s, f s ≤ g s) :
    sumOver l f ≤ sumOver l g := by
  induction l with
  | nil => exact Nat.le_refl 0
  | cons s l ih => simp only [sumOver]; have := h s; omega

theorem countWhere_mono (l : List State) {p q : State → Bool}
    (h : ∀ s, s ∈ l → p s = true → q s = true) : countWhere l p ≤ countWhere l q := by
  induction l with
  | nil => exact Nat.le_refl 0
  | cons s l ih =>
    simp only [countWhere]
    have ih' := ih (fun x hx => h x (List.mem_cons_of_mem s hx))
    have hs := h s (List.mem_cons_self ..)
    cases hp : p s <;> cases hq : q s <;> simp_all <;> omega

/-! ## Annex I: theorems -/

/-- Annex I is exactly "the number of the Members of the European Parliament elected in each
    Member State, multiplied by" the multiplier (Art. 3(1)(b); Art. 7(2) of 211/2011): the
    published figures agree with the composition decisions for every version. -/
theorem annexI_eq (r : Regime) (s : State) : annexI r s = seats r s * multiplier r := by
  cases r <;> cases s <;> rfl

/-- The seats add up to the size of Parliament in every composition. -/
theorem seats_total (r : Regime) : sumOver (members r) (seats r) = totalSeats r := by
  cases r <;> rfl

/-- One quarter of the Member States, rounded up. -/
def quarter (n : Nat) : Nat := (n + 3) / 4

/-- Number of Member States required by Art. 3(1): seven, both with 28 and with 27 Member
    States. -/
def requiredStates (r : Regime) : Nat := quarter (members r).length

theorem requiredStates_seven (r : Regime) : requiredStates r = 7 := by cases r <;> rfl

/-- Germany has the highest minimum number in every version. -/
theorem germany_highest (r : Regime) (s : State) : annexI r s ≤ annexI r .de := by
  cases r <;> cases s <;> decide

/-- Every national minimum is positive for a Member State. -/
theorem annexI_pos (r : Regime) (s : State) (h : s ∈ members r) : 0 < annexI r s := by
  cases r <;> cases s <;> simp_all [members, eu27, eu28, annexI]

/-- After the 2024 elections no national minimum went down: each Member State kept or gained
    seats, and the multiplier rose from 705 to 720. -/
theorem thresholds_rose_2024 (s : State) : annexI .brexit s ≤ annexI .term2024 s := by
  cases s <;> decide

/-- Even all national minimums together fall short of the million (518 400 under the current
    Annex I): condition (b) of Art. 3(1) never implies condition (a). -/
theorem annexI_sum_lt_million (r : Regime) : sumOver (members r) (annexI r) < 1000000 := by
  cases r <;> decide

theorem annexI_sum_term2024 : sumOver (members .term2024) (annexI .term2024) = 518400 := by
  rfl

/-! ## Art. 3: validity -/

/-- Certified valid statements of support per Member State of nationality (Art. 3(2),
    Art. 12(5)). -/
abbrev Tally := State → Nat

/-- Signatories counted, in Member States only. -/
def total (r : Regime) (t : Tally) : Nat := sumOver (members r) t

/-- Member States reaching the minimum number of Annex I (Art. 3(1)(b)). -/
def statesAbove (r : Regime) (t : Tally) : Nat :=
  countWhere (members r) (fun s => decide (annexI r s ≤ t s))

/-- Member States from which signatories come (Art. 3(1)(a), "from at least one quarter"). -/
def statesWith (r : Regime) (t : Tally) : Nat :=
  countWhere (members r) (fun s => decide (0 < t s))

/-- Art. 3(1): the initiative is valid. -/
def valid (r : Regime) (t : Tally) : Bool :=
  decide (1000000 ≤ total r t) && decide (requiredStates r ≤ statesAbove r t) &&
    decide (requiredStates r ≤ statesWith r t)

/-- Reaching the minimum in a State means having signatories there. -/
theorem statesAbove_le_statesWith (r : Regime) (t : Tally) : statesAbove r t ≤ statesWith r t :=
  countWhere_mono _ fun s hs h => by
    have := annexI_pos r s hs
    simp only [decide_eq_true_eq] at h ⊢
    omega

/-- The "quarter of the Member States" part of Art. 3(1)(a) is implied by Art. 3(1)(b): validity
    is one million signatories plus seven Member States at their Annex I minimum. -/
theorem valid_iff (r : Regime) (t : Tally) :
    valid r t = true ↔ 1000000 ≤ total r t ∧ 7 ≤ statesAbove r t := by
  have h := statesAbove_le_statesWith r t
  simp only [valid, Bool.and_eq_true, decide_eq_true_eq, requiredStates_seven]
  constructor
  · intro ⟨⟨a, b⟩, _⟩; exact ⟨a, b⟩
  · intro ⟨a, b⟩; exact ⟨⟨a, b⟩, by omega⟩

/-- More signatories never make a valid initiative invalid. -/
theorem valid_mono (r : Regime) {t t' : Tally} (h : ∀ s, t s ≤ t' s) (hv : valid r t = true) :
    valid r t' = true := by
  rw [valid_iff] at *
  have h1 := sumOver_mono (members r) h
  have h2 : statesAbove r t ≤ statesAbove r t' :=
    countWhere_mono _ fun s _ hs => by
      have := h s
      simp only [decide_eq_true_eq] at hs ⊢
      omega
  unfold total at *
  omega

/-- Collecting exactly the national minimums everywhere is not enough (no million). -/
theorem not_valid_at_minimums (r : Regime) : valid r (annexI r) = false := by
  cases r <;> decide

/-- Signatures from the United Kingdom do not count for an initiative registered after Brexit. -/
theorem uk_ignored (r : Regime) (hr : r = .brexit ∨ r = .term2024) (t : Tally) (n : Nat) :
    valid r (fun s => if s = .uk then n else t s) = valid r t := by
  rcases hr with rfl | rfl <;> rfl

/-- An initiative meeting the current minimums would also have met those of 2020-2024. -/
theorem valid_term2024_brexit (t : Tally) (h : valid .term2024 t = true) :
    valid .brexit t = true := by
  rw [valid_iff] at *
  have : statesAbove .term2024 t ≤ statesAbove .brexit t :=
    countWhere_mono _ fun s _ hs => by
      have := thresholds_rose_2024 s
      simp only [decide_eq_true_eq] at hs ⊢
      omega
  exact ⟨h.1, by omega⟩

/-! ## Art. 2(1): who may sign -/

/-- Age of entitlement to vote in European Parliament elections in each Member State
    (16 in Austria, Belgium, Germany and Malta; 17 in Greece; 18 elsewhere). -/
def epVotingAge : State → Nat
  | .at | .be | .de | .mt => 16
  | .el => 17
  | _ => 18

/-- Art. 2(1): minimum age to support an initiative, by Member State of nationality: the EP
    voting age, or 16 where the State has used the second subparagraph (Estonia; Finland from
    1 July 2025). -/
def supportAge (s : State) (d : Date) : Nat :=
  match s with
  | .ee => 16
  | .fi => if d < ⟨2025, 7, 1⟩ then 18 else 16
  | s => epVotingAge s

/-- The national option only lowers the age, and never below 16. -/
theorem supportAge_bounds (s : State) (d : Date) :
    16 ≤ supportAge s d ∧ supportAge s d ≤ epVotingAge s := by
  cases s <;> simp only [supportAge, epVotingAge] <;> (try split) <;> decide

/-- A signatory (Art. 2(1), Art. 9(6)). Place of signing and residence play no role in the count
    (Art. 3(2)). -/
structure Signatory where
  nationality : State
  age : Nat
  residence : State
  /-- Already signed this initiative (Art. 9(6): only once). -/
  alreadySigned : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1) and Art. 9(6): the person may sign on date `d` for an initiative under regime `r`
    (only nationals of a Member State are Union citizens). -/
def maySign (r : Regime) (d : Date) (p : Signatory) : Bool :=
  decide (p.nationality ∈ members r) && decide (supportAge p.nationality d ≤ p.age) &&
    !p.alreadySigned

/-- Tally of eligible statements by nationality (Art. 3(2)). -/
def tallyOf (r : Regime) (d : Date) (ps : List Signatory) : Tally := fun s =>
  (ps.filter (fun p => maySign r d p && p.nationality == s)).length

/-- Art. 3(2): moving signatories to another country of residence changes nothing. -/
theorem tally_residence_irrelevant (r : Regime) (d : Date) (ps : List Signatory)
    (f : Signatory → State) :
    tallyOf r d (ps.map fun p => { p with residence := f p }) = tallyOf r d ps := by
  funext s
  simp only [tallyOf, List.filter_map, List.length_map]
  rfl

/-! ## Art. 5: group of organisers -/

/-- A member of the group of organisers. -/
structure Organiser where
  nationality : Option State  -- `none`: not a Union citizen
  age : Nat
  residence : State
  mep : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(2): a Union citizen of the age to vote in European Parliament elections. -/
def Organiser.eligible (o : Organiser) : Bool :=
  match o.nationality with
  | some s => decide (s ∈ eu27) && decide (epVotingAge s ≤ o.age)
  | none => false

/-- Art. 5(1) and (2): at least seven natural persons not counting Members of the European
    Parliament, all eligible, residents of at least seven different Member States; Art. 5(3):
    two contact persons designated. -/
def groupValid (g : List Organiser) (contactPersons : Nat) : Bool :=
  g.all Organiser.eligible &&
  decide (7 ≤ (g.filter (fun o => !o.mep)).length) &&
  decide (7 ≤ countWhere eu27 (fun s => g.any (fun o => !o.mep && o.residence == s))) &&
  contactPersons == 2

/-! ## Art. 6: registration -/

/-- Art. 6(3)(c): the Commission's powers. -/
inductive Competence where
  /-- No part manifestly falls outside the Commission's powers. -/
  | within
  /-- Part does, but not the main objectives (Art. 6(4)(b)). -/
  | partlyOutside
  /-- Manifestly outside, main objectives included. -/
  | outside
  deriving DecidableEq, Repr

/-- The request for registration, as assessed by the Commission. -/
structure Request where
  /-- Art. 6(3)(a): Art. 5(1), (2) met and contact persons designated. -/
  groupOk : Bool
  /-- Art. 6(3)(b): legal entity requirements (true when no entity). -/
  entityOk : Bool := true
  competence : Competence
  /-- Art. 6(3)(d): not manifestly abusive, frivolous or vexatious. -/
  notAbusive : Bool := true
  /-- Art. 6(3)(e): not manifestly contrary to Art. 2 TEU values and the Charter. -/
  valuesOk : Bool := true
  deriving DecidableEq, Repr

/-- The organisers' reaction to an Art. 6(4) assessment. -/
inductive Choice where
  | amend (c : Competence)
  | maintain
  | withdraw
  deriving DecidableEq, Repr

inductive Outcome where
  | registered | partiallyRegistered | refused | withdrawn
  deriving DecidableEq, Repr

/-- Art. 6(3) first stage: `none` means the Commission sends its Art. 6(4) assessment (only
    point (c) fails). -/
def firstStage (q : Request) : Option Outcome :=
  if !(q.groupOk && q.entityOk && q.notAbusive && q.valuesOk) then some .refused
  else match q.competence with
    | .within => some .registered
    | _ => none

/-- Art. 6(4) third subparagraph (a) to (c). -/
def onCompetence : Competence → Outcome
  | .within => .registered
  | .partlyOutside => .partiallyRegistered
  | .outside => .refused

/-- Art. 6(4) second stage. -/
def secondStage (c : Competence) : Choice → Outcome
  | .withdraw => .withdrawn
  | .maintain => onCompetence c
  | .amend c' => onCompetence c'

/-- The decision on registration, given the organisers' choice if the Art. 6(4) dialogue
    takes place. -/
def decision (q : Request) (ch : Choice) : Outcome :=
  (firstStage q).getD (secondStage q.competence ch)

/-- Failure of (a), (b), (d) or (e) always leads to refusal: no dialogue, no partial
    registration. -/
theorem refused_of_not_ok (q : Request) (ch : Choice)
    (h : (q.groupOk && q.entityOk && q.notAbusive && q.valuesOk) = false) :
    decision q ch = .refused := by
  simp [decision, firstStage, h]

/-- Partial registration happens only through the Art. 6(4) dialogue, never directly. -/
theorem firstStage_ne_partial (q : Request) : firstStage q ≠ some .partiallyRegistered := by
  unfold firstStage
  split
  · simp
  · split <;> simp

/-- An initiative whose main objectives remain within the Commission's powers is at least
    partially registered if the organisers maintain it and the other conditions are met
    (Minority SafePack). -/
theorem maintain_partly (q : Request) (hq : (q.groupOk && q.entityOk && q.notAbusive &&
    q.valuesOk) = true) (hc : q.competence = .partlyOutside) :
    decision q .maintain = .partiallyRegistered := by
  simp [decision, firstStage, hq, hc, secondStage, onCompetence]

/-! ## Time limits -/

/-- Art. 6(2): decision on the request within two months of its submission. -/
def registrationDeadline (hol : List Date) (submission : Date) : Date :=
  periodEndDate hol submission (.months 2)

/-- Art. 6(4) first subparagraph: assessment within one month of the submission. -/
def assessmentDeadline (hol : List Date) (submission : Date) : Date :=
  periodEndDate hol submission (.months 1)

/-- Art. 6(4) second subparagraph: the organisers' choice within two months of receipt of the
    assessment. -/
def choiceDeadline (hol : List Date) (receipt : Date) : Date :=
  periodEndDate hol receipt (.months 2)

/-- Art. 6(4) fourth subparagraph: decision within one month of receipt of the choice. -/
def secondDecisionDeadline (hol : List Date) (choiceReceived : Date) : Date :=
  periodEndDate hol choiceReceived (.months 1)

/-- Art. 8(1): the collection starts not later than six months from registration. -/
def latestStart (registration : Date) : Date := registration.addMonths 6

/-- Art. 8(1): last possible day of a collection of at most twelve months starting on `start`
    (start day included). -/
def collectionLastDay (start : Date) : Date :=
  if (start.addMonths 12).day < start.day then start.addMonths 12
  else Date.ofDays ((start.addMonths 12).toDays - 1)

/-- The last day of collection never goes beyond the same date one year later. -/
theorem collectionLastDay_le (start : Date) :
    (collectionLastDay start).toDays ≤ (start.addMonths 12).toDays := by
  unfold collectionLastDay
  split
  · exact Nat.le_refl _
  · rw [(Date.ofDays_spec _).2]; exact Nat.sub_le _ _

/-- Working days `d` with `a ≤ d < b` (day numbers). -/
def workingDaysBetween (hol : List Date) (a b : Nat) : Nat :=
  ((List.range (b - a)).filter (fun i => isWorkingDay hol (a + i))).length

/-- Art. 8(1) second subparagraph and Art. 10(3): the Commission is informed at the latest ten
    working days before the start date. -/
def noticeInTime (hol : List Date) (notice start : Date) : Bool :=
  decide (notice < start) && decide (10 ≤ workingDaysBetween hol notice.toDays start.toDays)

/-- Art. 8(1): a chosen collection is lawful. -/
def collectionLawful (registration start lastDay : Date) : Bool :=
  decide (registration < start) && decide (start ≤ latestStart registration) &&
    decide (start ≤ lastDay) && decide (lastDay ≤ collectionLastDay start)

/-- Art. 9(7): final number within three months of the end of collection. -/
def finalNumberDeadline (hol : List Date) (endCollection : Date) : Date :=
  periodEndDate hol endCollection (.months 3)

/-- Art. 9(7) second subparagraph: the Commission closes the initiative if the required number
    has not been reached or the organisers did not respond in time. -/
def closedByCommission (requiredReached : Bool) (responded : Bool) : Bool :=
  !requiredReached || !responded

/-- Art. 10(3): upload of paper statements not later than two months after the end. -/
def paperUploadDeadline (hol : List Date) (endCollection : Date) : Date :=
  periodEndDate hol endCollection (.months 2)

/-- Art. 11(7): individual online collection systems only for initiatives registered by
    31 December 2022. -/
def individualSystemAllowed (registration : Date) : Bool := decide (registration ≤ ⟨2022, 12, 31⟩)

/-- Art. 12(2): submission to the national authorities within three months of the end. -/
def submissionToAuthoritiesDeadline (hol : List Date) (endCollection : Date) : Date :=
  periodEndDate hol endCollection (.months 3)

/-- Art. 12(4): verification within three months of receiving all statements. -/
def verificationDeadline (hol : List Date) (lastReceipt : Date) : Date :=
  periodEndDate hol lastReceipt (.months 3)

/-- Art. 13: submission to the Commission within three months of the last certificate. -/
def submissionDeadline (hol : List Date) (lastCertificate : Date) : Date :=
  periodEndDate hol lastCertificate (.months 3)

/-- Art. 15(1): meeting with the Commission within one month of submission. -/
def meetingDeadline (hol : List Date) (submission : Date) : Date :=
  periodEndDate hol submission (.months 1)

/-- Art. 14(2): public hearing within three months of submission. -/
def hearingDeadline (hol : List Date) (submission : Date) : Date :=
  periodEndDate hol submission (.months 3)

/-- Art. 15(2): communication within six months of publication (Art. 14(1)), after the hearing.
    (Under Art. 4(2) of Regulation 2020/1042, a postponed hearing gave three months from the
    hearing; that rule expired on 31 December 2022.) -/
def communicationDeadline (hol : List Date) (publication : Date) : Date :=
  periodEndDate hol publication (.months 6)

/-- Art. 15(2): the communication is in time. -/
def communicationInTime (hol : List Date) (publication hearing communication : Date) : Bool :=
  decide (hearing < communication) && decide (communication ≤ communicationDeadline hol publication)

/-- Art. 17(1): funding from a sponsor must be disclosed when it exceeds EUR 500. -/
def mustDisclose (amountEur : Nat) : Bool := decide (500 < amountEur)

/-- Art. 19(5): statements destroyed by the earlier of one month after submission to the
    Commission and 21 months after the start of collection (day numbers). -/
def destructionDeadline (start : Date) (submission : Option Date) : Nat :=
  let cap := (start.addMonths 21).toDays
  match submission with
  | some d => min (d.addMonths 1).toDays cap
  | none => cap

/-- Art. 19(9): members of the group may ask for removal from the register after two years. -/
def removalAllowed (registration d : Date) : Bool := decide (registration.addMonths 24 ≤ d)

/-! ## Time limit theorems -/

/-- Art. 8(1): a lawful collection ends at the latest eighteen months after registration. -/
theorem collection_within_18_months {registration start lastDay : Date}
    (hr : registration.Valid) (hs : start.Valid)
    (h : collectionLawful registration start lastDay = true) :
    lastDay.toDays ≤ ((registration.addMonths 6).addMonths 12).toDays := by
  simp only [collectionLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨_, h2⟩, _⟩, h4⟩ := h
  have hm := Date.addMonths_mono hs (Date.addMonths_valid hr 6) h2 12
  have hm' : (start.addMonths 12).toDays ≤ ((registration.addMonths 6).addMonths 12).toDays := hm
  have h4' : lastDay.toDays ≤ (collectionLastDay start).toDays := h4
  have := collectionLastDay_le start
  omega

/-- Art. 19(5): statements are destroyed at the latest 21 months after the start. -/
theorem destruction_le_21 (start : Date) (sub : Option Date) :
    destructionDeadline start sub ≤ (start.addMonths 21).toDays := by
  unfold destructionDeadline
  cases sub <;> simp [Nat.min_le_right]

/-- Under Regulation 1182/71 no deadline ends before the nominal date (e.g. Art. 15(2)). -/
theorem communicationDeadline_ge (hol : List Date) (publication : Date) :
    (publication.addMonths 6).toDays ≤ (communicationDeadline hol publication).toDays := by
  unfold communicationDeadline periodEndDate
  rw [(Date.ofDays_spec _).2]
  exact lastDay_le_periodEnd hol publication (.months 6)

/-- A later publication never shortens the time left for the communication. -/
theorem communicationDeadline_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) :
    (communicationDeadline hol a).toDays ≤ (communicationDeadline hol b).toDays := by
  unfold communicationDeadline periodEndDate
  rw [(Date.ofDays_spec _).2, (Date.ofDays_spec _).2]
  exact periodEnd_mono ha hb h hol _

/-! ## Regulation 211/2011: the transitional regime (Art. 27 of 2019/788) -/

/-- Art. 27: Arts. 5 to 9 of Regulation 211/2011 continue to apply to initiatives registered
    before 1 January 2020. -/
def reg211Applies (registration : Date) : Bool := decide (registration < ⟨2020, 1, 1⟩)

/-- Art. 5(5) of 211/2011: collection within twelve months after registration; Art. 2(3) of
    Regulation 2020/1042: never more than 24 months with the COVID-19 extensions. -/
def reg211CollectionCap (registration : Date) (covidExtended : Bool) : Date :=
  registration.addMonths (if covidExtended then 24 else 12)

/-- Art. 10(1)(c) of 211/2011 gave the Commission three months; since 1 January 2020 every
    initiative submitted is examined under Arts. 14 and 15 of 2019/788 (Art. 27 keeps only
    Arts. 5 to 9 of 211/2011), so six months. -/
def replyMonths (submission : Date) : Nat := if submission < ⟨2020, 1, 1⟩ then 3 else 6

/-- The transitional regime is spent: every collection under Regulation 211/2011, even with all
    COVID-19 extensions, ended by 31 December 2021. -/
theorem reg211_collection_spent {registration : Date} (hv : registration.Valid)
    (h : reg211Applies registration = true) (ext : Bool) :
    reg211CollectionCap registration ext ≤ ⟨2021, 12, 31⟩ := by
  simp only [reg211Applies, decide_eq_true_eq] at h
  have h' : registration ≤ (⟨2019, 12, 31⟩ : Date) := by
    have : (⟨2020, 1, 1⟩ : Date).toDays = (⟨2019, 12, 31⟩ : Date).toDays + 1 := by decide
    show registration.toDays ≤ _
    have h2 : registration.toDays < (⟨2020, 1, 1⟩ : Date).toDays := h
    omega
  have hd : (⟨2019, 12, 31⟩ : Date).Valid := by decide
  unfold reg211CollectionCap
  cases ext
  · have := Date.addMonths_mono hv hd h' 12
    exact Nat.le_trans this (by decide)
  · exact Date.addMonths_mono hv hd h' 24

/-! ### Art. 41 of 32004L0038: entry into force -/

/-- Art. 41 of 32004L0038: publication in the Official Journal on 30 April 2004. -/
def art41Publication : EuLaw.Time.Date := ⟨2004, 4, 30⟩

/-- Art. 41 of 32004L0038: entry into force on the day of its publication, that is 30 April 2004. -/
def art41EntryIntoForce : EuLaw.Time.Date := ⟨2004, 4, 30⟩

/-- Art. 42 of 32004L0038: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art42Addressees : List String := ["Member States"]

end EuLaw.Citizenship.CitizensInitiative
