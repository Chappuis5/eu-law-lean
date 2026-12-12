import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Banking.EBA
import EuLawLean.Company.SocietasEuropaea

/-!
# Council Directive 2001/86/EC on the involvement of employees in the SE

Council Directive 2001/86/EC of 8 October 2001 supplementing the Statute for a European company
with regard to the involvement of employees, OJ L 294, 10.11.2001, p. 22,
ELI <http://data.europa.eu/eli/dir/2001/86/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32001L0086>.

## Version used

The text as adopted (CELEX 32001L0086), retrieved from CELLAR on 11 December 2026. CELLAR
records no amending act and no corrigendum, so the original text is the text in force. The
references to Directive 94/45/EC (European Works Councils) in Arts. 2(c) and 13(1) are kept as
written; their reading as references to the recast Directive 2009/38/EC was not checked in this
run. Pending proposals were not checked against their text; none is modelled.

The Directive supplements Regulation (EC) No 2157/2001, modelled in
`EuLaw.Company.SocietasEuropaea`: the ways of formation (`Route`) and the outcomes on which
Art. 12(2) of the Regulation makes registration depend (`Involvement`, `mayRegister`) are reused.

Case law (operative parts read on CELLAR in this run):
* C-677/20 IG Metall and ver.di (SAP SE), Grand Chamber, 18 October 2022 (62020CJ0677):
  Art. 4(4) means that the agreement for an SE established by transformation must provide for a
  separate ballot to elect, as employees' representatives on the supervisory board, a certain
  proportion of candidates nominated by trade unions, where the applicable national law requires
  such a ballot for the company to be transformed, with equal treatment of the employees of the
  SE, its subsidiaries and establishments and of the trade unions represented in them
  (`InvolvementLevel`, `atLeastSameLevel`, `c677Compliant`).
* C-706/22 Konzernbetriebsrat der O SE, 16 May 2024 (62022CJ0706): Art. 12(2) of the
  Regulation, with Arts. 3 to 7 of the Directive, does not require negotiations to be opened
  after registration where a holding SE formed by participating companies without employees
  and without subsidiaries employing employees was registered without negotiations and later
  acquired control of subsidiaries employing employees. Already modelled in
  `SocietasEuropaea.subsequentNegotiationsRequired`; restated here as `c706_noLaterNegotiations`.

## Checked figures and rules

* Art. 1(2): arrangements by negotiation (Arts. 3 to 6) or, under Art. 7, the Annex
  (`Procedure`, `involvement`, linked to Art. 12(2) of the Regulation).
* Art. 2(k): participation as a proportion of members of the supervisory or administrative
  organ (`Proportion`).
* Art. 3(2)(a)(i): one seat on the special negotiating body per portion of employees in a Member
  State equal to 10 %, or a fraction thereof, of all employees (`snbSeats`, a ceiling); every
  State with employees has at least one seat, at most ten, and the body has at least ten seats.
* Art. 3(2)(a)(ii): additional members in a merger, at most 20 % of the members under point (i),
  allocated to companies in different Member States by decreasing number of employees
  (`additionalCap`, `allocateAdditional`).
* Art. 3(2)(b): trade union representatives as members (national option) and the right to elect
  where there are no employees' representatives, as Boolean inputs (`MemberEligibility`).
* Art. 3(4): absolute majority of the members representing an absolute majority of the
  employees; for an agreement reducing participation rights, two thirds of the members
  representing two thirds of the employees, including members from at least two Member States,
  where participation covers at least 25 % (merger) or 50 % (holding or subsidiary) of the
  employees of the participating companies; reduction means a proportion lower than the highest
  existing one (`absoluteMajority`, `qualifiedMajority`, `reducesParticipation`,
  `coverageReached`, `agreementApproved`).
* Art. 3(5) and (7): experts, costs borne by the participating companies, national limit of
  funding to one expert (`fundedExperts`).
* Art. 3(6): decision not to open or to terminate negotiations by the Art. 3(6) two-thirds
  majority; not available on transformation where participation exists in the company; no
  Annex; reconvening on the written request of at least 10 % of the employees, at the earliest
  two years after the decision unless the parties agree sooner (`mayDecideNotToNegotiate`,
  `mayReconvene`).
* Art. 4(2): the items of the agreement (`requiredItems`); Art. 4(3): the Annex applies to an
  agreement only if it so provides; Art. 4(4): on transformation, at least the same level of all
  elements of involvement (`atLeastSameLevel`).
* Art. 5: negotiations for six months from the establishment of the special negotiating body,
  extendable by joint agreement up to one year in total (`negotiationEnd`).
* Art. 6 and Art. 7(1): the law of the Member State of the SE's registered office.
* Art. 7(1): standard rules where the parties so agree or, at the Art. 5 deadline without
  agreement, every participating company accepts them and no Art. 3(6) decision was taken
  (`standardRulesApply`). Art. 7(2): Part 3 of the Annex (participation) on transformation if
  participation rules applied, on merger at 25 % coverage or below it if the special
  negotiating body so decides, on holding or subsidiary at 50 % likewise (`part3Applies`);
  Art. 7(3): national opt-out for mergers.
* Art. 8(2): dispensation from transmitting seriously harmful information, subject to national
  authorisation (`mayWithholdInformation`).
* Art. 13(1): Directive 94/45/EC disapplied to an SE of Community scale, unless an Art. 3(6)
  decision is taken; Art. 13(2): national participation rules disapplied to the SE; Art.
  13(3)(b): kept for its subsidiaries (`ewcDirectiveApplies`, `nationalParticipationRulesApply`).
* Arts. 14 to 16: transposition by 8 October 2004 (the date from which Regulation 2157/2001
  applies), review by 8 October 2007, entry into force on publication, 10 November 2001.
* Annex Part 1: seats on the representative body as in Art. 3(2)(a)(i), a select committee of at
  most three members, review after four years. Part 2(b): at least one meeting a year; Part 2(c):
  further meeting if the organ departs from the opinion. Part 3: on transformation all aspects
  of participation continue; otherwise employee seats equal to the highest proportion in the
  participating companies (`annexEmployeeSeats`, never a reduction), none if no participating
  company had participation.

## Assumptions

* Art. 3(2)(a)(i): the number of seats is the ceiling of 10 times the State's employees divided
  by all employees; a State without employees has no seat.
* Art. 3(2)(a)(ii): "does not exceed 20 %" is read as at most the floor of a fifth of the members
  under point (i). The companies still unrepresented after the allocation under Art. 3(2)(b),
  and the absence of double representation, are inputs. "To companies in different Member
  States by decreasing order" is read as a first round giving one seat to the largest
  unrepresented company of each State, in decreasing order, then the others in decreasing order.
* Art. 3(4) and (6): "absolute majority of its members" counts all members, not only those
  voting; "two thirds" means at least two thirds; the coverage thresholds require some
  participation (a coverage of zero never reaches them).
* Art. 3(4): an agreement without participation is read as the proportion 0 of 1. "Lower than
  the highest proportion" is checked as lower than some existing proportion, which is
  equivalent.
* Route of Art. 3(2) of the Regulation (subsidiary SE set up by an SE) is treated as the
  formation of a subsidiary for Arts. 3(4) and 7(2)(c).
* Art. 3(6) fourth subparagraph: the two years are computed under Reg 1182/71 (Art. 3(2)(c) and
  (4)); the special negotiating body may be reconvened from the day after their end.
* Art. 5: an extension is given as the agreed total length in months, clamped to 6 to 12.
* Art. 4(2): items (b) to (e) are required where a representative body is set up, item (f)
  where information and consultation procedures replace it, item (g) where participation is
  agreed.
* Annex Part 3(b): where the highest proportion applied to the SE board does not give a whole
  number of members, the number is rounded up, so that it is never lower than that proportion.

Not modelled: the information duties of Art. 3(1) and (3), the national election methods of
Art. 3(2)(b) beyond the Boolean inputs, the spirit of cooperation (Arts. 4(1), 9), the
confidentiality duties and appeal procedures (Art. 8(1), (3), (4)), the protection of
representatives (Art. 10), misuse (Art. 11), compliance (Art. 12), Art. 13(3)(a) and (4), the
content of the information and consultation rights in Annex Part 2 beyond the meeting rules, the
choice among several forms of participation and its national default (Art. 7(2) last
subparagraph), and the allocation of board seats between Member States in Annex Part 3(b)
third subparagraph.
-/

namespace EuLaw.Company.SEEmployeeInvolvement

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Company.SocietasEuropaea (Route Involvement mayRegister pending_blocks EmployeeFacts
  subsequentNegotiationsRequired)

/-! ## Dates (Arts. 14 to 16) -/

/-- Art. 16: entry into force on publication in the Official Journal, 10 November 2001. -/
def entryIntoForce : Date := ⟨2001, 11, 10⟩

/-- Art. 14(1): transposition no later than 8 October 2004. -/
def transpositionDeadline : Date := ⟨2004, 10, 8⟩

/-- Art. 15: review by the Commission no later than 8 October 2007. -/
def reviewDeadline : Date := ⟨2007, 10, 8⟩

/-- Art. 14(1): the transposition deadline is the date from which Regulation 2157/2001 applies
    (Art. 70 of the Regulation). -/
theorem transposition_eq_regulation :
    transpositionDeadline = EuLaw.Company.SocietasEuropaea.entryIntoForce := rfl

/-! ## Formation and participation (Arts. 2(k), 3(4)) -/

/-- Arts. 3(4) and 7(2): the three groups of ways of formation the Directive distinguishes. -/
inductive Category where
  /-- Formation by merger. -/
  | merger
  /-- Formation of a holding SE or of a subsidiary SE. -/
  | holdingOrSubsidiary
  /-- Formation by transformation (conversion under Art. 37 of the Regulation). -/
  | transformation
  deriving DecidableEq, Repr

/-- Arts. 3(4) and 7(2): the group of a route of formation of Regulation 2157/2001 (an SE's own
    subsidiary under Art. 3(2) of the Regulation counts as forming a subsidiary). -/
def category : Route → Category
  | .merger => .merger
  | .holding | .subsidiary | .subsidiaryOfSE => .holdingOrSubsidiary
  | .conversion => .transformation

/-- Art. 2(k): participation as the proportion of members of the supervisory or administrative
    organ that employees elect, appoint, recommend or oppose. -/
structure Proportion where
  /-- Members elected, appointed, recommended or opposed by the employees. -/
  employeeMembers : Nat
  /-- All members of the organ. -/
  totalMembers : Nat
  deriving DecidableEq, Repr

/-- Art. 3(4) last subparagraph: `a` is a lower proportion than `b` (cross-multiplied). -/
def Proportion.lowerThan (a b : Proportion) : Bool :=
  decide (a.employeeMembers * b.totalMembers < b.employeeMembers * a.totalMembers)

/-- Helper for Art. 3(4): no proportion is lower than itself. -/
theorem Proportion.lowerThan_irrefl (a : Proportion) : a.lowerThan a = false := by
  simp [Proportion.lowerThan]

/-- Art. 3(4) last subparagraph: a reduction of participation rights is a proportion lower than
    the highest proportion existing in the participating companies, i.e. lower than one of them. -/
def reducesParticipation (agreed : Proportion) (existing : List Proportion) : Bool :=
  existing.any agreed.lowerThan

/-- Art. 3(4): a reduction exists iff the agreed proportion is lower than some existing one. -/
theorem reduces_iff (a : Proportion) (ps : List Proportion) :
    reducesParticipation a ps = true ↔ ∃ p ∈ ps, a.lowerThan p = true := by
  simp [reducesParticipation]

/-- Art. 3(4): where no participating company has participation, nothing can be reduced. -/
theorem no_reduction_without_participation (a : Proportion) :
    reducesParticipation a [] = false := rfl

/-- Arts. 2(b), 3(4), 7(2): a participating company, its employees and the form of participation
    applying to it, if any. -/
structure ParticipatingCompany where
  /-- Name. -/
  name : String
  /-- Number of employees. -/
  employees : Nat
  /-- Participation in force before registration (Art. 2(k)), if any. -/
  participation : Option Proportion
  deriving Repr

/-- Arts. 3(4) and 7(2): employees of all the participating companies. -/
def totalEmployees : List ParticipatingCompany → Nat
  | [] => 0
  | c :: cs => c.employees + totalEmployees cs

/-- Arts. 3(4) and 7(2): employees of the participating companies covered by participation. -/
def coveredEmployees : List ParticipatingCompany → Nat
  | [] => 0
  | c :: cs =>
    match c.participation with
    | some _ => c.employees + coveredEmployees cs
    | none => coveredEmployees cs

/-- Art. 3(4): the proportions existing within the participating companies. -/
def existingProportions : List ParticipatingCompany → List Proportion
  | [] => []
  | c :: cs =>
    match c.participation with
    | some p => p :: existingProportions cs
    | none => existingProportions cs

/-- Art. 7(2)(b), (c) and Annex Part 3(b): some participating company has participation. -/
def anyParticipation (ps : List ParticipatingCompany) : Bool := !(existingProportions ps).isEmpty

/-- Helper for Arts. 3(4) and 7(2): covered employees never exceed all employees. -/
theorem covered_le_total : ∀ ps : List ParticipatingCompany, coveredEmployees ps ≤ totalEmployees ps
  | [] => Nat.le_refl 0
  | c :: cs => by
    have := covered_le_total cs
    cases hc : c.participation with
    | none => simp only [coveredEmployees, totalEmployees, hc]; omega
    | some p => simp only [coveredEmployees, totalEmployees, hc]; omega

/-- Helper for Art. 7(2): without participation, no employee is covered. -/
theorem covered_zero : ∀ ps : List ParticipatingCompany, existingProportions ps = [] →
    coveredEmployees ps = 0
  | [], _ => rfl
  | c :: cs, h => by
    cases hc : c.participation with
    | none =>
      simp only [existingProportions, coveredEmployees, hc] at h ⊢
      exact covered_zero cs h
    | some p => simp [existingProportions, hc] at h

/-- Arts. 3(4) and 7(2): the coverage thresholds in basis points: 25 % for a merger, 50 % for a
    holding or subsidiary SE; none for a transformation (Art. 4(4) applies instead). -/
def thresholdBps : Category → Option Nat
  | .merger => some 2500
  | .holdingOrSubsidiary => some 5000
  | .transformation => none

/-- Arts. 3(4) and 7(2): participation covers at least the threshold share of the employees of
    the participating companies. -/
def coverageReached (c : Category) (covered total : Nat) : Bool :=
  match thresholdBps c with
  | some t => decide (0 < covered ∧ t * total ≤ 10000 * covered)
  | none => false

/-- Art. 3(4): more covered employees never fall below a threshold that was reached. -/
theorem coverage_mono (c : Category) {a b total : Nat} (hab : a ≤ b)
    (h : coverageReached c a total = true) : coverageReached c b total = true := by
  cases c with
  | transformation => simp [coverageReached, thresholdBps] at h
  | merger =>
    simp only [coverageReached, thresholdBps, decide_eq_true_eq] at *
    omega
  | holdingOrSubsidiary =>
    simp only [coverageReached, thresholdBps, decide_eq_true_eq] at *
    omega

/-- Art. 3(4): the holding and subsidiary threshold (50 %) is the stricter one: reaching it
    reaches the merger threshold (25 %). -/
theorem holding_implies_merger {a total : Nat}
    (h : coverageReached .holdingOrSubsidiary a total = true) :
    coverageReached .merger a total = true := by
  simp only [coverageReached, thresholdBps, decide_eq_true_eq] at *
  omega

/-- Art. 3(4) and recital 10: the same coverage (30 %) triggers the qualified majority in a
    merger but not in a holding or subsidiary SE (counterexample to equal thresholds). -/
theorem merger_threshold_lower :
    coverageReached .merger 30 100 = true ∧ coverageReached .holdingOrSubsidiary 30 100 = false :=
  by decide

/-- Art. 3(4): the thresholds are exactly 25 % and 50 %. -/
theorem thresholds_exact :
    coverageReached .merger 25 100 = true ∧ coverageReached .merger 24 100 = false ∧
    coverageReached .holdingOrSubsidiary 50 100 = true ∧
    coverageReached .holdingOrSubsidiary 49 100 = false := by decide

/-! ## Composition of the special negotiating body (Art. 3(2)) -/

/-- Helper for Art. 3(2)(a)(i) and Annex Part 3(b): division rounded up. -/
def ceilDiv (a b : Nat) : Nat := (a + b - 1) / b

/-- Helper for Art. 3(2)(a)(i): rounding up never gives less. -/
theorem le_ceilDiv_mul (a b : Nat) (hb : 0 < b) : a ≤ ceilDiv a b * b := by
  unfold ceilDiv
  have h1 := Nat.div_add_mod (a + b - 1) b
  have h2 := Nat.mod_lt (a + b - 1) hb
  rw [Nat.mul_comm]
  generalize (a + b - 1) / b = q at *
  generalize (a + b - 1) % b = r at *
  generalize b * q = p at *
  omega

/-- Helper for Art. 3(2)(a)(i): rounding up adds less than one divisor. -/
theorem ceilDiv_mul_lt (a b : Nat) (hb : 0 < b) : ceilDiv a b * b < a + b := by
  unfold ceilDiv
  have h1 := Nat.div_add_mod (a + b - 1) b
  rw [Nat.mul_comm]
  generalize (a + b - 1) / b = q at *
  generalize (a + b - 1) % b = r at *
  generalize b * q = p at *
  omega

/-- Helper for Art. 3(2)(a)(i): rounding up is monotone. -/
theorem ceilDiv_mono {a a' : Nat} (b : Nat) (h : a ≤ a') : ceilDiv a b ≤ ceilDiv a' b :=
  Nat.div_le_div_right (by omega)

/-- Art. 3(2)(a)(i) and Annex Part 1(e): seats for a Member State: one per 10 %, or fraction
    thereof, of all the employees of the participating companies and concerned subsidiaries or
    establishments. -/
def snbSeats (stateEmployees allEmployees : Nat) : Nat := ceilDiv (10 * stateEmployees) allEmployees

/-- Art. 3(2)(a)(i): every Member State with employees has at least one seat. -/
theorem snbSeats_pos {e t : Nat} (ht : 0 < t) (he : 0 < e) : 0 < snbSeats e t := by
  have h := le_ceilDiv_mul (10 * e) t ht
  unfold snbSeats
  generalize ceilDiv (10 * e) t = s at *
  cases s with
  | zero => simp at h; omega
  | succ n => omega

/-- Art. 3(2)(a)(i): no Member State has more than ten seats. -/
theorem snbSeats_le_ten {e t : Nat} (ht : 0 < t) (h : e ≤ t) : snbSeats e t ≤ 10 := by
  have h1 := ceilDiv_mul_lt (10 * e) t ht
  unfold snbSeats
  generalize ceilDiv (10 * e) t = s at *
  by_cases hs : s ≤ 10
  · exact hs
  · have h2 : 11 * t ≤ s * t := Nat.mul_le_mul_right t (by omega)
    omega

/-- Art. 3(2)(a)(i): more employees in a Member State never give fewer seats. -/
theorem snbSeats_mono {e e' : Nat} (t : Nat) (h : e ≤ e') : snbSeats e t ≤ snbSeats e' t :=
  ceilDiv_mono t (by omega)

/-- Art. 3(2)(a)(i): employees in all Member States, from a list of (State, employees). -/
def employeesOf : List (String × Nat) → Nat
  | [] => 0
  | x :: xs => x.2 + employeesOf xs

/-- Art. 3(2)(a)(i): members designated under point (i), for a list of (State, employees). -/
def seatsOf (all : Nat) : List (String × Nat) → Nat
  | [] => 0
  | x :: xs => snbSeats x.2 all + seatsOf all xs

/-- Helper for Art. 3(2)(a)(i): the seats, weighted by all employees, cover ten times the
    employees. -/
theorem ten_mul_le (t : Nat) (ht : 0 < t) :
    ∀ l : List (String × Nat), 10 * employeesOf l ≤ seatsOf t l * t
  | [] => by simp [employeesOf, seatsOf]
  | x :: xs => by
    have ih := ten_mul_le t ht xs
    have hx : 10 * x.2 ≤ snbSeats x.2 t * t := le_ceilDiv_mul _ _ ht
    simp only [employeesOf, seatsOf]
    rw [Nat.add_mul]
    omega

/-- Art. 3(2)(a)(i): the special negotiating body has at least ten members under point (i). -/
theorem snb_at_least_ten (l : List (String × Nat)) (h : 0 < employeesOf l) :
    10 ≤ seatsOf (employeesOf l) l := by
  have h1 := ten_mul_le (employeesOf l) h l
  generalize employeesOf l = t at *
  generalize seatsOf t l = s at *
  by_cases hs : 10 ≤ s
  · exact hs
  · have h2 : (s + 1) * t ≤ 10 * t := Nat.mul_le_mul_right t (by omega)
    rw [Nat.add_mul, Nat.one_mul] at h2
    omega

/-- Art. 3(2)(a)(ii) first indent: additional members may not exceed 20 % of the members
    designated under point (i). -/
def additionalCap (regular : Nat) : Nat := regular / 5

/-- Helper for Art. 3(2)(a)(ii): insertion in decreasing order of employees. -/
def insertDesc (x : String × Nat) : List (String × Nat) → List (String × Nat)
  | [] => [x]
  | y :: ys => if y.2 < x.2 then x :: y :: ys else y :: insertDesc x ys

/-- Helper for Art. 3(2)(a)(ii): companies sorted by decreasing number of employees. -/
def sortDesc : List (String × Nat) → List (String × Nat)
  | [] => []
  | x :: xs => insertDesc x (sortDesc xs)

/-- Helper for Art. 3(2)(a)(ii): splits a sorted list into the largest company of each Member
    State (first round) and the others (second round), keeping the order. -/
def splitRounds : List (String × Nat) → List String → List (String × Nat) × List (String × Nat)
  | [], _ => ([], [])
  | c :: cs, seen =>
    if seen.contains c.1 then
      let r := splitRounds cs seen
      (r.1, c :: r.2)
    else
      let r := splitRounds cs (c.1 :: seen)
      (c :: r.1, r.2)

/-- Art. 3(2)(a)(ii) second subparagraph: additional seats, up to `cap`, go to the unrepresented
    companies (State, employees) that will cease to exist, in different Member States first, by
    decreasing number of employees. -/
def allocateAdditional (cap : Nat) (unrepresented : List (String × Nat)) : List (String × Nat) :=
  ((splitRounds (sortDesc unrepresented) []).1 ++ (splitRounds (sortDesc unrepresented) []).2).take
    cap

/-- Art. 3(2)(a)(ii): never more additional seats than the cap. -/
theorem allocate_length_le (cap : Nat) (u : List (String × Nat)) :
    (allocateAdditional cap u).length ≤ cap := by
  unfold allocateAdditional
  exact List.length_take_le _ _

/-- Art. 3(2)(a)(ii) first indent: additional members are at most 20 % of the members designated
    under point (i). -/
theorem additional_within_cap (regular : Nat) (u : List (String × Nat)) :
    5 * (allocateAdditional (additionalCap regular) u).length ≤ regular := by
  have := allocate_length_le (additionalCap regular) u
  generalize (allocateAdditional (additionalCap regular) u).length = k at *
  unfold additionalCap at this
  omega

/-- Helper for Art. 3(2)(a)(ii): insertion adds one company. -/
theorem insertDesc_length (x : String × Nat) :
    ∀ l : List (String × Nat), (insertDesc x l).length = l.length + 1
  | [] => rfl
  | y :: ys => by
    unfold insertDesc
    split
    · simp
    · simp [insertDesc_length x ys]

/-- Helper for Art. 3(2)(a)(ii): sorting keeps every company. -/
theorem sortDesc_length : ∀ l : List (String × Nat), (sortDesc l).length = l.length
  | [] => rfl
  | x :: xs => by simp [sortDesc, insertDesc_length, sortDesc_length xs]

/-- Helper for Art. 3(2)(a)(ii): the two rounds together keep every company. -/
theorem splitRounds_length : ∀ (l : List (String × Nat)) (seen : List String),
    (splitRounds l seen).1.length + (splitRounds l seen).2.length = l.length
  | [], _ => rfl
  | c :: cs, seen => by
    unfold splitRounds
    split
    · have := splitRounds_length cs seen
      simp only [List.length_cons]
      omega
    · have := splitRounds_length cs (c.1 :: seen)
      simp only [List.length_cons]
      omega

/-- Art. 3(2)(a)(ii): every unrepresented company gets a seat, up to the cap. -/
theorem allocate_length (cap : Nat) (u : List (String × Nat)) :
    (allocateAdditional cap u).length = min cap u.length := by
  unfold allocateAdditional
  rw [List.length_take, List.length_append, splitRounds_length, sortDesc_length]

/-- Art. 3(2)(b): eligibility of a member of the special negotiating body. -/
structure MemberEligibility where
  /-- The person is an employee of a participating company or concerned subsidiary or
      establishment. -/
  employee : Bool
  /-- The person is a trade union representative. -/
  tradeUnionRepresentative : Bool
  /-- The Member State allows trade union representatives who are not employees. -/
  unionOption : Bool
  deriving Repr

/-- Art. 3(2)(b) second subparagraph: employees may sit; trade union representatives who are
    not employees only where the Member State so provides. -/
def MemberEligibility.eligible (m : MemberEligibility) : Bool :=
  m.employee || (m.tradeUnionRepresentative && m.unionOption)

/-! ## Voting (Art. 3(4) and (6)) -/

/-- Art. 3(2)(a) and (4): a member of the special negotiating body, the Member State of the
    employees represented, and the number of employees represented. -/
structure Member where
  /-- Member State whose employees the member represents. -/
  state : String
  /-- Employees represented. -/
  represents : Nat
  deriving Repr

/-- Art. 3(4): the result of a vote, with one vote per member. -/
structure Tally where
  /-- All members of the special negotiating body. -/
  members : Nat
  /-- Members voting in favour. -/
  yesMembers : Nat
  /-- All employees represented. -/
  employees : Nat
  /-- Employees represented by the members voting in favour. -/
  yesEmployees : Nat
  /-- Member States whose employees are represented by members voting in favour. -/
  yesStates : Nat
  deriving Repr

/-- Art. 3(4): tally of a vote (members with their vote, `true` in favour). -/
def tally (b : List (Member × Bool)) : Tally :=
  let yes := (b.filter (·.2)).map (·.1)
  { members := b.length, yesMembers := yes.length,
    employees := (b.map (·.1.represents)).sum, yesEmployees := (yes.map (·.represents)).sum,
    yesStates := (yes.map (·.state)).eraseDups.length }

/-- Art. 3(4) first subparagraph: an absolute majority of the members, representing an absolute
    majority of the employees. -/
def absoluteMajority (t : Tally) : Bool :=
  decide (t.members < 2 * t.yesMembers ∧ t.employees < 2 * t.yesEmployees)

/-- Art. 3(4) and (6): two thirds of the members representing at least two thirds of the
    employees, including members representing employees in at least two Member States. -/
def qualifiedMajority (t : Tally) : Bool :=
  decide (2 * t.members ≤ 3 * t.yesMembers ∧ 2 * t.employees ≤ 3 * t.yesEmployees ∧
    2 ≤ t.yesStates)

/-- Art. 3(4): the qualified majority implies the absolute majority. -/
theorem qualified_implies_absolute (t : Tally) (hm : 0 < t.members) (he : 0 < t.employees)
    (h : qualifiedMajority t = true) : absoluteMajority t = true := by
  simp only [qualifiedMajority, absoluteMajority, decide_eq_true_eq] at *
  omega

/-- Art. 3(4): counterexample to the converse: 3 of 5 members representing 60 % of the employees
    in two Member States reach the absolute but not the qualified majority. -/
theorem absolute_not_qualified :
    absoluteMajority ⟨5, 3, 1000, 600, 2⟩ = true ∧ qualifiedMajority ⟨5, 3, 1000, 600, 2⟩ = false :=
  by decide

/-- Art. 3(4): two thirds of members and employees in a single Member State are not enough. -/
theorem single_state_not_qualified (m y e ye : Nat) :
    qualifiedMajority ⟨m, y, e, ye, 1⟩ = false := by
  simp [qualifiedMajority]

/-- Art. 3(4): the qualified majority is required to approve an agreement that reduces
    participation rights where the coverage threshold of the route is reached (an agreement
    without participation counts as the proportion 0 of 1). -/
def qualifiedRequired (r : Route) (ps : List ParticipatingCompany) (agreed : Option Proportion) :
    Bool :=
  reducesParticipation (agreed.getD ⟨0, 1⟩) (existingProportions ps) &&
    coverageReached (category r) (coveredEmployees ps) (totalEmployees ps)

/-- Art. 3(4): decision of the special negotiating body to approve an agreement. -/
def agreementApproved (r : Route) (ps : List ParticipatingCompany) (agreed : Option Proportion)
    (t : Tally) : Bool :=
  if qualifiedRequired r ps agreed then qualifiedMajority t else absoluteMajority t

/-- Art. 3(4): a qualified majority always suffices. -/
theorem approved_of_qualified (r : Route) (ps : List ParticipatingCompany)
    (agreed : Option Proportion) (t : Tally) (hm : 0 < t.members) (he : 0 < t.employees)
    (h : qualifiedMajority t = true) : agreementApproved r ps agreed t = true := by
  unfold agreementApproved
  split
  · exact h
  · exact qualified_implies_absolute t hm he h

/-- Art. 3(4): without a reduction of participation rights, the absolute majority decides. -/
theorem no_reduction_absolute (r : Route) (ps : List ParticipatingCompany)
    (agreed : Option Proportion) (t : Tally)
    (h : reducesParticipation (agreed.getD ⟨0, 1⟩) (existingProportions ps) = false) :
    agreementApproved r ps agreed t = absoluteMajority t := by
  simp [agreementApproved, qualifiedRequired, h]

/-- Arts. 3(4) and 4(4): on transformation the qualified majority is never the rule; Art. 4(4)
    forbids the reduction instead. -/
theorem transformation_no_qualified (ps : List ParticipatingCompany) (agreed : Option Proportion) :
    qualifiedRequired .conversion ps agreed = false := by
  simp [qualifiedRequired, category, coverageReached, thresholdBps]

/-- Art. 3(6) first and third subparagraphs: the special negotiating body may decide not to open
    or to terminate negotiations by the qualified majority, except on transformation where there
    is participation in the company to be transformed. -/
def mayDecideNotToNegotiate (r : Route) (participationInTransformed : Bool) (t : Tally) : Bool :=
  !(category r == .transformation && participationInTransformed) && qualifiedMajority t

/-- Art. 3(6): the decision needs more than the absolute majority (counterexample). -/
theorem art3_6_needs_two_thirds :
    mayDecideNotToNegotiate .merger false ⟨5, 3, 1000, 600, 2⟩ = false := by decide

/-- Art. 3(6) third subparagraph: never on transformation of a company with participation. -/
theorem art3_6_not_on_transformation (t : Tally) :
    mayDecideNotToNegotiate .conversion true t = false := by
  simp [mayDecideNotToNegotiate, category]

/-- Art. 3(6) fourth subparagraph: end of the two years after the decision (Reg 1182/71). -/
def reconveneBarEnd (hol : List Date) (decision : Date) : Nat := periodEnd hol decision (.years 2)

/-- Art. 3(6) fourth subparagraph: the special negotiating body is reconvened on the written
    request of at least 10 % of the employees of the SE, its subsidiaries and establishments (or
    their representatives), at the earliest two years after the decision, unless the parties
    agree to reopen sooner. -/
def mayReconvene (hol : List Date) (decision reconvening : Date) (requesting total : Nat)
    (earlierAgreed : Bool) : Bool :=
  decide (total ≤ 10 * requesting) &&
    (earlierAgreed || decide (reconveneBarEnd hol decision < reconvening.toDays))

/-- Art. 3(6): without agreement, reconvening comes after the decision. -/
theorem reconvene_after_decision (hol : List Date) {decision reconvening : Date}
    (hd : decision.Valid) {r t : Nat} (h : mayReconvene hol decision reconvening r t false = true) :
    decision.toDays < reconvening.toDays := by
  simp only [mayReconvene, Bool.false_or, Bool.and_eq_true, decide_eq_true_eq] at h
  have h1 := lastDay_le_periodEnd hol decision (.years 2)
  have h2 := Date.toDays_le_addMonths hd (12 * 2)
  simp only [Period.lastDay] at h1
  unfold reconveneBarEnd at h
  omega

/-- Art. 3(6): a larger request remains valid. -/
theorem reconvene_mono (hol : List Date) (d x : Date) {r r' t : Nat} (b : Bool) (hr : r ≤ r')
    (h : mayReconvene hol d x r t b = true) : mayReconvene hol d x r' t b = true := by
  simp only [mayReconvene, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨by omega, h.2⟩

/-- Art. 3(5) and (7): experts funded by the participating companies, all those requested or one
    only where the Member State limits funding to one expert. -/
def fundedExperts (oneExpertLimit : Bool) (requested : Nat) : Nat :=
  if oneExpertLimit then min 1 requested else requested

/-! ## Agreement (Arts. 4 to 6) -/

/-- Art. 4(2): the items of the agreement. -/
inductive AgreementItem where
  /-- (a) scope. -/
  | scope
  /-- (b) composition, number of members and allocation of seats on the representative body. -/
  | bodyComposition
  /-- (c) functions and procedure for information and consultation of the body. -/
  | bodyFunctions
  /-- (d) frequency of meetings. -/
  | meetingFrequency
  /-- (e) financial and material resources. -/
  | resources
  /-- (f) information and consultation procedures instead of a representative body. -/
  | procedures
  /-- (g) substance of the participation arrangements. -/
  | participation
  /-- (h) entry into force, duration, renegotiation. -/
  | durationAndRenegotiation
  deriving DecidableEq, Repr

/-- Art. 4(2): items required, depending on whether a representative body is set up (otherwise
    procedures, item (f)) and whether participation is agreed (item (g)). -/
def requiredItems (representativeBody participation : Bool) : List AgreementItem :=
  [.scope] ++
    (if representativeBody then [.bodyComposition, .bodyFunctions, .meetingFrequency, .resources]
     else [.procedures]) ++
    (if participation then [.participation] else []) ++ [.durationAndRenegotiation]

/-- Art. 4(2): the agreement specifies every required item. -/
def agreementComplete (representativeBody participation : Bool) (items : List AgreementItem) :
    Bool :=
  (requiredItems representativeBody participation).all (items.contains ·)

/-- Art. 4(3): the standard rules apply to an agreement only if it so provides. -/
def annexAppliesToAgreement (agreementProvides : Bool) : Bool := agreementProvides

/-- Art. 4(4) and C-677/20: the elements of employee involvement compared on transformation. -/
structure InvolvementLevel where
  /-- Information and consultation arrangements. -/
  informationConsultation : Bool
  /-- Participation (Art. 2(k)), if any. -/
  participation : Option Proportion
  /-- A separate ballot for candidates nominated by trade unions (C-677/20). -/
  separateUnionBallot : Bool
  deriving Repr

/-- Art. 4(4): the agreement provides at least the same level of all elements of involvement as
    in the company to be transformed (C-677/20: including a separate trade union ballot required
    by national law). -/
def atLeastSameLevel (existing agreed : InvolvementLevel) : Bool :=
  (!existing.informationConsultation || agreed.informationConsultation) &&
    (match existing.participation with
     | none => true
     | some p =>
       match agreed.participation with
       | none => false
       | some a => !(a.lowerThan p)) &&
    (!existing.separateUnionBallot || agreed.separateUnionBallot)

/-- Art. 4(4): keeping the existing level satisfies the provision. -/
theorem atLeastSameLevel_refl (l : InvolvementLevel) : atLeastSameLevel l l = true := by
  rcases l with ⟨ic, part, ub⟩
  cases ic <;> cases ub <;> cases part <;> simp [atLeastSameLevel, Proportion.lowerThan_irrefl]

/-- C-677/20 (Art. 4(4)): where national law required a separate ballot for the company to be
    transformed, an agreement without it does not keep the same level. -/
theorem c677_separate_ballot (existing agreed : InvolvementLevel)
    (he : existing.separateUnionBallot = true) (ha : agreed.separateUnionBallot = false) :
    atLeastSameLevel existing agreed = false := by
  simp [atLeastSameLevel, he, ha]

/-- Art. 4(4) as interpreted in C-677/20: the agreement on transformation keeps the same level
    and treats equally the employees of the SE, its subsidiaries and establishments and the
    trade unions represented. -/
def c677Compliant (existing agreed : InvolvementLevel) (equalTreatment : Bool) : Bool :=
  atLeastSameLevel existing agreed && (!agreed.separateUnionBallot || equalTreatment)

/-- Art. 4(4): an agreement is lawful as to its level (only transformation is constrained). -/
def agreementLevelLawful (r : Route) (existing agreed : InvolvementLevel) : Bool :=
  category r != .transformation || atLeastSameLevel existing agreed

/-- Art. 5(1) and (2): total length of the negotiations in months: six, or as extended by joint
    agreement up to one year. -/
def negotiationMonths : Option Nat → Nat
  | none => 6
  | some m => min 12 (max 6 m)

/-- Art. 5: the length is between six months and one year. -/
theorem negotiationMonths_bounds (a : Option Nat) :
    6 ≤ negotiationMonths a ∧ negotiationMonths a ≤ 12 := by
  cases a with
  | none => decide
  | some m => simp only [negotiationMonths]; omega

/-- Art. 5: last day of the negotiations from the establishment of the special negotiating body
    (Reg 1182/71). -/
def negotiationEnd (hol : List Date) (established : Date) (agreedTotal : Option Nat) : Nat :=
  periodEnd hol established (.months (negotiationMonths agreedTotal))

/-- Art. 5(2): negotiations never run beyond one year. -/
theorem negotiationEnd_le_year (hol : List Date) {e : Date} (he : e.Valid) (a : Option Nat) :
    negotiationEnd hol e a ≤ periodEnd hol e (.months 12) :=
  EuLaw.Banking.EBA.periodEnd_months_mono hol he
    (by have := negotiationMonths_bounds a; omega) (negotiationMonths_bounds a).2

/-- Art. 5(1): negotiations may always continue for six months. -/
theorem six_months_le_negotiationEnd (hol : List Date) {e : Date} (he : e.Valid)
    (a : Option Nat) : periodEnd hol e (.months 6) ≤ negotiationEnd hol e a :=
  EuLaw.Banking.EBA.periodEnd_months_mono hol he (by decide) (negotiationMonths_bounds a).1

/-- Arts. 6 and 7(1): the law applicable to the negotiation procedure and the standard rules is
    that of the Member State where the SE's registered office is to be. -/
def applicableLaw (registeredOfficeState : String) : String := registeredOfficeState

/-! ## Standard rules (Art. 7 and Annex) -/

/-- Arts. 3(6), 5 and 7(1): the state of the procedure. -/
structure Procedure where
  /-- Route of formation. -/
  route : Route
  /-- An agreement under Art. 4 was concluded. -/
  agreementConcluded : Bool
  /-- The parties agreed that the standard rules apply (Art. 7(1)(a)). -/
  partiesAgreeStandardRules : Bool
  /-- The special negotiating body took the decision of Art. 3(6). -/
  art3_6Decision : Bool
  /-- The Art. 5 deadline has passed. -/
  deadlinePassed : Bool
  /-- The competent organ of each participating company accepts the standard rules. -/
  allCompaniesAccept : Bool
  deriving Repr

/-- Art. 7(1) and Art. 3(6) first subparagraph: the standard rules apply where the parties so
    agree or, at the Art. 5 deadline without agreement, every participating company accepts them;
    never after an Art. 3(6) decision. -/
def standardRulesApply (p : Procedure) : Bool :=
  !p.art3_6Decision &&
    (p.partiesAgreeStandardRules ||
      (p.deadlinePassed && !p.agreementConcluded && p.allCompaniesAccept))

/-- Art. 3(6): after a decision not to negotiate, none of the Annex applies. -/
theorem art3_6_excludes_annex (p : Procedure) (h : p.art3_6Decision = true) :
    standardRulesApply p = false := by
  simp [standardRulesApply, h]

/-- Art. 7(1)(b): without agreement of the parties, the standard rules need the deadline to have
    passed and the acceptance of every participating company. -/
theorem standard_rules_by_default (p : Procedure) (ha : p.partiesAgreeStandardRules = false)
    (h : standardRulesApply p = true) :
    p.deadlinePassed = true ∧ p.allCompaniesAccept = true := by
  simp only [standardRulesApply, ha, Bool.false_or, Bool.and_eq_true, Bool.not_eq_true'] at h
  exact ⟨h.2.1.1, h.2.2⟩

/-- Art. 1(2) with Art. 12(2) of Regulation 2157/2001: the outcome that allows registration. -/
def involvement (p : Procedure) : Involvement :=
  if p.agreementConcluded then .agreement
  else if p.art3_6Decision then .snbDecision
  else if p.deadlinePassed then .periodExpired
  else .pending

/-- Art. 12(2) of the Regulation with Arts. 3 to 5: an SE cannot be registered while the
    procedure is pending. -/
theorem pending_no_registration (p : Procedure) (s a b : Bool) (h : involvement p = .pending) :
    mayRegister s (involvement p) a b = false := by
  rw [h]
  exact pending_blocks s a b

/-- Art. 7(2) and (3): Part 3 of the Annex (participation) applies on transformation if
    participation rules applied to the company; on merger, unless the Member State opted out
    under Art. 7(3), at 25 % coverage or, with some participation, if the special negotiating
    body so decides; on holding or subsidiary, at 50 % coverage or likewise. -/
def part3Applies (r : Route) (participationRulesInTransformed : Bool)
    (ps : List ParticipatingCompany) (snbDecides mergerOptOut : Bool) : Bool :=
  match category r with
  | .transformation => participationRulesInTransformed
  | .merger =>
    !mergerOptOut &&
      (coverageReached .merger (coveredEmployees ps) (totalEmployees ps) ||
        (anyParticipation ps && snbDecides))
  | .holdingOrSubsidiary =>
    coverageReached .holdingOrSubsidiary (coveredEmployees ps) (totalEmployees ps) ||
      (anyParticipation ps && snbDecides)

/-- Art. 7(2) and Annex Part 3(b) second subparagraph: without participation in any
    participating company, Part 3 does not apply to a merger, holding or subsidiary SE. -/
theorem part3_requires_participation (r : Route) (t : Bool) (ps : List ParticipatingCompany)
    (s o : Bool) (hr : category r ≠ .transformation) (h : existingProportions ps = []) :
    part3Applies r t ps s o = false := by
  have h0 := covered_zero ps h
  have ha : anyParticipation ps = false := by simp [anyParticipation, h]
  unfold part3Applies
  cases hc : category r with
  | transformation => exact absurd hc hr
  | merger => simp [coverageReached, thresholdBps, h0, ha]
  | holdingOrSubsidiary => simp [coverageReached, thresholdBps, h0, ha]

/-- Art. 7(3): a Member State that opted out excludes Part 3 for mergers. -/
theorem merger_opt_out (t : Bool) (ps : List ParticipatingCompany) (s : Bool) :
    part3Applies .merger t ps s true = false := by
  simp [part3Applies, category]

/-- Annex Part 1(e): seats on the representative body, as for the special negotiating body. -/
def representativeBodySeats (stateEmployees allEmployees : Nat) : Nat :=
  snbSeats stateEmployees allEmployees

/-- Annex Part 1(c): a select committee of at most three members. -/
def selectCommitteeOk (members : Nat) : Bool := decide (members ≤ 3)

/-- Annex Part 1(g): four years after its establishment, the representative body examines whether
    to negotiate an agreement. -/
def annexReviewDate (established : Date) : Date := established.addMonths 48

/-- Annex Part 2(b): at least one meeting a year with the competent organ. -/
def annexMeetingsOk (meetingsPerYear : Nat) : Bool := decide (1 ≤ meetingsPerYear)

/-- Annex Part 2(c) second subparagraph: a further meeting where the competent organ decides not
    to act in accordance with the opinion of the representative body. -/
def furtherMeetingRight (organFollowsOpinion : Bool) : Bool := !organFollowsOpinion

/-- Annex Part 3(b) first subparagraph: employee members of a board of `boardSize`, equal to the
    highest proportion in the participating companies (rounded up); 0 without participation. -/
def annexSeats (boardSize : Nat) : List Proportion → Nat
  | [] => 0
  | p :: ps =>
    max (ceilDiv (boardSize * p.employeeMembers) p.totalMembers) (annexSeats boardSize ps)

/-- Annex Part 3(b): the employee members on the SE board under the standard rules. -/
def annexEmployeeSeats (boardSize : Nat) (ps : List ParticipatingCompany) : Nat :=
  annexSeats boardSize (existingProportions ps)

/-- Helper for Annex Part 3(b): the seats meet every existing proportion. -/
theorem le_annexSeats (n : Nat) : ∀ (ps : List Proportion) (p : Proportion), p ∈ ps →
    ceilDiv (n * p.employeeMembers) p.totalMembers ≤ annexSeats n ps
  | [], _, h => by cases h
  | q :: qs, p, h => by
    simp only [annexSeats]
    rcases List.mem_cons.mp h with rfl | h'
    · exact Nat.le_max_left _ _
    · exact Nat.le_trans (le_annexSeats n qs p h') (Nat.le_max_right _ _)

/-- Annex Part 3(b) with Art. 3(4): the standard rules never reduce participation rights. -/
theorem annexSeats_no_reduction (n : Nat) (ps : List Proportion) (p : Proportion) (hp : p ∈ ps)
    (ht : 0 < p.totalMembers) : (Proportion.mk (annexSeats n ps) n).lowerThan p = false := by
  have h1 := le_annexSeats n ps p hp
  have h2 := le_ceilDiv_mul (n * p.employeeMembers) p.totalMembers ht
  have h3 := Nat.mul_le_mul_right p.totalMembers h1
  simp only [Proportion.lowerThan, decide_eq_false_iff_not, Nat.not_lt]
  rw [Nat.mul_comm p.employeeMembers n]
  generalize n * p.employeeMembers = x at *
  generalize ceilDiv x p.totalMembers * p.totalMembers = y at *
  generalize annexSeats n ps * p.totalMembers = z at *
  omega

/-- Annex Part 3(b) second subparagraph: without participation, no employee seats. -/
theorem annexEmployeeSeats_none (n : Nat) (ps : List ParticipatingCompany)
    (h : existingProportions ps = []) : annexEmployeeSeats n ps = 0 := by
  simp [annexEmployeeSeats, h, annexSeats]

/-! ## Miscellaneous provisions (Arts. 8 and 13) -/

/-- Art. 8(2): the organ may withhold information whose transmission would, on objective
    criteria, seriously harm the SE or the participating company, where national law provides
    the dispensation, subject to prior authorisation if the Member State requires it. -/
def mayWithholdInformation (nationalDispensation objectiveSeriousHarm authorisationRequired
    authorised : Bool) : Bool :=
  nationalDispensation && objectiveSeriousHarm && (!authorisationRequired || authorised)

/-- Art. 13(1): Directive 94/45/EC applies to an SE of Community scale only after an Art. 3(6)
    decision. -/
def ewcDirectiveApplies (communityScale art3_6Decision : Bool) : Bool :=
  communityScale && art3_6Decision

/-- Art. 13(2) and (3)(b): national participation rules do not apply to the SE covered by the
    Directive, but continue to apply to its subsidiaries. -/
def nationalParticipationRulesApply (isSE : Bool) : Bool := !isSE

/-- C-706/22 (Arts. 3 to 7 with Art. 12(2) of the Regulation): a holding SE formed by companies
    without employees or subsidiaries employing employees, registered without negotiations, need
    not open negotiations later. -/
theorem c706_noLaterNegotiations :
    subsequentNegotiationsRequired ⟨.holding, false, false, false⟩ = some false := by decide

/-- Art. 17 of 32001L0086: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art17Addressees : List String := ["Member States"]

end EuLaw.Company.SEEmployeeInvolvement
