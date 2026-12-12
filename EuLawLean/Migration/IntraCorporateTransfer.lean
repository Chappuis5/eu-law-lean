import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Migration.SchengenBorders

/-!
# Directive 2014/66/EU: intra-corporate transferees (ICT Directive)

Directive 2014/66/EU of the European Parliament and of the Council of 15 May 2014 on the
conditions of entry and residence of third-country nationals in the framework of an
intra-corporate transfer, OJ L 157, 27.5.2014, p. 1, ELI
<http://data.europa.eu/eli/dir/2014/66/oj>, CELEX 32014L0066.

## Version used

The original text (32014L0066). EUR-Lex has no consolidated version of the Directive: it has
not been amended. Denmark and Ireland do not take part in it (recitals 49 and 50); this is not
modelled, the model describes a Member State bound by the Directive. No pending proposal is
modelled.

## Checked figures and rules

* Art. 1: subject matter (entry and residence for more than 90 days; intra-EU mobility).
* Art. 2(1): managers, specialists and trainee employees residing outside the Union at the time
  of application. Art. 2(2)(a) to (f): six excluded groups.
* Art. 3(b) to (g): intra-corporate transfer, host entity, manager, specialist, trainee employee
  (university degree, paid during the transfer); Art. 3(l): group of undertakings (majority of
  the capital, majority of the votes, power to appoint more than half of the board, or unified
  management); Art. 3(m) and (n): first and second Member State.
* Art. 4(2): more favourable national provisions allowed only for Art. 3(h) and Arts. 15, 18
  and 19.
* Art. 5(1)(b): uninterrupted prior employment in the group, the national requirement being
  between three and twelve months for managers and specialists and between three and six months
  for trainee employees. Art. 5(1)(a) to (g), 5(4), 5(5), 5(6) and 5(8): the other criteria.
* Art. 6: volumes of admission (Art. 79(5) TFEU).
* Art. 7: mandatory grounds for rejection (Art. 7(1)(a) to (d)), the "if appropriate" ground of
  Art. 7(2), optional grounds (Art. 7(3)(a) to (c)) and the cooling-off ground (Art. 7(4)).
* Art. 8: mandatory and optional withdrawal and non-renewal.
* Art. 11(3): the competent Member State (first stay, or the longest overall stay where the first
  stay is not the longest); Art. 11(7) and (8): simplified procedures and the 30-day notification
  of recognised entities.
* Art. 12(1): maximum duration of three years for managers and specialists, one year for trainee
  employees. Art. 12(2): optional cooling-off period of up to six months.
* Art. 13(2): permit validity of at least one year or the duration of the transfer, whichever is
  shorter, extendable to the Art. 12(1) maxima.
* Art. 15(1) and (2): decision within 90 days of the complete application, suspended while
  information is awaited. Art. 15(5): renewal application before expiry, with an optional
  national deadline of at most 90 days before expiry. Art. 15(6): stay during renewal.
* Art. 17: rights in the first Member State. Art. 18(2): equal treatment with nationals.
* Art. 19(2), (4) to (6): family members: no prospects or minimum residence requirement,
  decision within 90 days, permit ending with the transferee's permit, access to work.
* Art. 21: short-term mobility up to 90 days in any 180-day period per second Member State
  (the same window rule as Art. 6(1) of the Schengen Borders Code, reused from
  `SchengenBorders`), objection within 20 days of the notification (Art. 21(6)).
* Art. 22: long-term mobility (more than 90 days per Member State), decision within 90 days
  (Art. 22(2)(b)), application at least 20 days before the start of long-term mobility or before
  the end of short-term mobility where required (Art. 22(2)(d)(ii) and (e)), work pending the
  decision (Art. 22(2)(d)), optional grounds for rejection (Art. 22(3)).
* Art. 23(4) and (5): cessation of work in the second Member State and readmission; Art. 23(7):
  sanctions against the host entity.
* Arts. 24, 25, 27 and 28: statistics from reference year 2017 within six months of the end of
  the year; Commission report every three years from 29 November 2019; transposition by
  29 November 2016; entry into force on the day following publication (28 May 2014).

## Assumptions

* Periods in days (Arts. 15(1), 19(4), 21(6), 22(2)(b), 11(8)) are computed with Regulation
  1182/71 (`periodEnd`). "At least 20 days before" a date is counted back in calendar days
  without adjustment.
* Art. 15(2): the suspension extends the 90-day period by the number of days it lasted.
* Durations of transfers and permits are in whole months; Art. 12(2) cooling-off periods are
  added with `Date.addMonths`.
* Art. 12(1): the maximum covers the whole transfer, so the months already spent in earlier
  transfers of the same person count towards it (`monthsUsed`).
* Art. 15(5): "a maximum deadline of 90 days prior to the expiry" is read as allowing a Member
  State to require the renewal application at the latest `n` days before expiry, with `n` at
  most 90.
* Art. 11(3): stays are given in the order of the transfer plan; the longest overall stay is the
  largest total of days per Member State. Where several Member States share the largest total
  and the first Member State is among them, the first stay counts as the longest (it is not
  "not the longest"); otherwise the earliest of them in the plan is chosen.
* Art. 21(1): "any 180-day period" is every window of 180 consecutive days, both ends counted,
  checked separately in each second Member State (one list of stays per State).
* Art. 3(l): "majority" means more than half; shares are in basis points.
* Qualitative conditions (contents of documents, purposes, intentions, host defaults) are
  Boolean inputs. Art. 7(2) and Art. 8(2), (4) ("shall, if appropriate") are modelled as
  mandatory once the authority finds the ground appropriate (one Boolean).

Not modelled: definitions not listed above, access to information (Art. 10), fees (Art. 16),
the content of the equal treatment of Art. 18(1) and the restrictions of Art. 18(3) and (4),
the contents of the notification and of the permit format (Arts. 13(3) to (6), 21(3), 22(4)),
the Schengen checks of Art. 23(1) and (6), contact points (Art. 26).
-/

namespace EuLaw.Migration.IntraCorporateTransfer

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Migration.SchengenBorders (Stay presence RespectsRule AllWindowsOk
  respects_iff_allWindows compliant compliant_iff daysInWindow cnt_presence_le)

/-! ## Dates (Arts. 24, 25, 27 and 28) -/

/-- Art. 28: publication in OJ L 157 of 27 May 2014. -/
def published : Date := ⟨2014, 5, 27⟩

/-- Art. 28: entry into force on the day following that of its publication (28 May 2014). -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 27(1): transposition by 29 November 2016. -/
def transpositionDeadline : Date := ⟨2016, 11, 29⟩

/-- Art. 25: first Commission report by 29 November 2019, then every three years. -/
def reportDue (n : Nat) : Date := ⟨2019 + 3 * n, 11, 29⟩

/-- Art. 24(2): the first reference year is 2017. -/
def firstReferenceYear : Nat := 2017

/-- Art. 24(2): statistics for reference year `y` are due within six months of its end. -/
def statisticsDue (y : Nat) : Date := (⟨y, 12, 31⟩ : Date).addMonths 6

/-! ## Scope and definitions (Arts. 2 and 3) -/

/-- Art. 2(1) and Art. 3(e) to (g): the three categories of intra-corporate transferees. -/
inductive Category where
  /-- Art. 3(e): manager. -/
  | manager
  /-- Art. 3(f): specialist. -/
  | specialist
  /-- Art. 3(g): trainee employee (university degree, paid during the transfer). -/
  | trainee
  deriving DecidableEq, Repr

/-- Art. 2(2)(a) to (f): the persons to whom the Directive does not apply. -/
inductive Exclusion where
  /-- Art. 2(2)(a): researchers carrying out a research project (Directive 2005/71, now
      Directive 2016/801). -/
  | researcher
  /-- Art. 2(2)(b): free movement rights equivalent to those of Union citizens by agreement,
      or employment by an undertaking established in such a third country. -/
  | equivalentFreeMovement
  /-- Art. 2(2)(c): posted in the framework of Directive 96/71. -/
  | posted
  /-- Art. 2(2)(d): self-employed. -/
  | selfEmployed
  /-- Art. 2(2)(e): assigned by employment or temporary work agencies. -/
  | agencyWorker
  /-- Art. 2(2)(f): full-time students or short-term supervised training as part of studies. -/
  | student
  deriving DecidableEq, Repr

/-- Art. 3(l): the links between two undertakings, seen from the undertaking holding them.
    Shares are in basis points (10 000 = 100 %). -/
structure Link where
  /-- Art. 3(l): share of the subscribed capital held, directly or indirectly. -/
  capitalBp : Nat := 0
  /-- Art. 3(l): share of the votes attached to the issued share capital controlled. -/
  votesBp : Nat := 0
  /-- Art. 3(l): members of the administrative, management or supervisory body it may appoint. -/
  boardAppointable : Nat := 0
  /-- Art. 3(l): size of that body. -/
  boardSize : Nat := 0
  /-- Art. 3(l): the undertakings are managed on a unified basis by the parent undertaking. -/
  unifiedManagement : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(l): a group of undertakings: a majority of the capital, a majority of the votes, the
    power to appoint more than half of the board, or unified management. -/
def Link.group (l : Link) : Bool :=
  decide (5000 < l.capitalBp) || decide (5000 < l.votesBp) ||
  decide (l.boardSize < 2 * l.boardAppointable) || l.unifiedManagement

/-- Art. 3(l): exactly half of the capital and of the votes is not a majority. -/
theorem half_not_group : ({ capitalBp := 5000, votesBp := 5000 } : Link).group = false := by
  decide

/-- An applicant for an intra-corporate transferee permit. -/
structure Applicant where
  /-- Art. 2(1): category of the transfer. -/
  category : Category
  /-- Art. 2(1) and Art. 3(c): resides outside the Member States when applying. -/
  residesOutside : Bool := true
  /-- Art. 2(2): exclusions that apply to the person. -/
  exclusions : List Exclusion := []
  /-- Art. 5(1)(a) and Art. 3(l): the link between the undertaking in the third country and the
      host entity (`none`: same undertaking). -/
  link : Option Link := none
  /-- Art. 5(1)(b): uninterrupted months of employment in the group immediately before the
      transfer. -/
  priorMonths : Nat
  /-- Art. 5(1)(c): work contract or assignment letter with the details of points (i) to (iv). -/
  contract : Bool := true
  /-- Art. 5(1)(c)(iv): can transfer back to an entity of the group in a third country. -/
  canTransferBack : Bool := true
  /-- Art. 5(1)(d): professional qualifications and experience, or, for trainee employees, the
      university degree. -/
  qualifications : Bool := true
  /-- Art. 5(1)(e): conditions for a regulated profession met (or none applies). -/
  regulatedProfessionOk : Bool := true
  /-- Art. 5(1)(f): valid travel document (and visa or visa application if required). -/
  travelDocument : Bool := true
  /-- Art. 5(1)(g): sickness insurance. -/
  sicknessInsurance : Bool := true
  /-- Art. 5(4)(a): terms and conditions of posted workers other than remuneration met. -/
  postedTermsMet : Bool := true
  /-- Art. 5(4)(b): monthly remuneration during the transfer, in cents. -/
  payCents : Nat
  /-- Art. 5(4)(b): monthly remuneration of nationals in comparable positions, in cents. -/
  comparablePayCents : Nat
  /-- Art. 5(5): sufficient resources (checked only where the Member State requires it). -/
  sufficientResources : Bool := true
  /-- Art. 5(6): training agreement for trainee employees (checked only where required). -/
  trainingAgreement : Bool := true
  /-- Art. 5(8): considered a threat to public policy, public security or public health. -/
  threat : Bool := false
  /-- Art. 12(1): months already spent in earlier intra-corporate transfers in the Member State
      concerned, counted towards the maximum duration. -/
  monthsUsed : Nat := 0
  /-- Art. 12(1): planned duration of the transfer, in months. -/
  plannedMonths : Nat
  deriving Repr

/-- Art. 2: the applicant falls within the scope of the Directive. -/
def inScope (a : Applicant) : Bool := a.residesOutside && a.exclusions.isEmpty

/-- Art. 5(1)(a) and Art. 3(l): same undertaking, or a group of undertakings. -/
def sameGroup (a : Applicant) : Bool :=
  match a.link with
  | none => true
  | some l => l.group

/-! ## National transposition choices -/

/-- The choices the Directive leaves to the Member State concerned. -/
structure NationalLaw where
  /-- Art. 5(1)(b): months of prior employment required of managers and specialists. -/
  priorMonthsManager : Nat := 3
  /-- Art. 5(1)(b): months of prior employment required of trainee employees. -/
  priorMonthsTrainee : Nat := 3
  /-- Art. 5(5): sufficient resources required. -/
  requireResources : Bool := false
  /-- Art. 5(6): training agreement required of trainee employees. -/
  requireTrainingAgreement : Bool := false
  /-- Art. 12(2): cooling-off period, in months, before a new application (0: none). -/
  coolingOffMonths : Nat := 0
  /-- Art. 15(5): renewal application required at the latest this many days before expiry. -/
  renewalDaysBefore : Option Nat := none
  /-- Art. 22(1)(a): long-term mobility handled as short-term mobility (no procedure). -/
  longTermAsShortTerm : Bool := false
  /-- Art. 22(2)(d)(ii) and (e): long-term mobility applications at least 20 days in advance. -/
  requireEarlyMobilityApplication : Bool := false
  deriving DecidableEq, Repr

/-- The national choices stay within the margins of Arts. 5(1)(b), 12(2) and 15(5). -/
def NationalLaw.compliant (l : NationalLaw) : Bool :=
  decide (3 ≤ l.priorMonthsManager) && decide (l.priorMonthsManager ≤ 12) &&
  decide (3 ≤ l.priorMonthsTrainee) && decide (l.priorMonthsTrainee ≤ 6) &&
  decide (l.coolingOffMonths ≤ 6) && l.renewalDaysBefore.all (· ≤ 90)

/-- Art. 5(1)(b): the prior employment required for a category. -/
def NationalLaw.priorRequired (l : NationalLaw) : Category → Nat
  | .trainee => l.priorMonthsTrainee
  | _ => l.priorMonthsManager

/-- Art. 5(1)(b): in a compliant Member State, twelve months of prior employment are always
    enough for managers and specialists, six months for trainee employees. -/
theorem prior_enough (l : NationalLaw) (h : l.compliant = true) (c : Category) :
    l.priorRequired c ≤ (if c = .trainee then 6 else 12) := by
  simp only [NationalLaw.compliant, Bool.and_eq_true, decide_eq_true_eq] at h
  cases c <;> simp [NationalLaw.priorRequired] <;> omega

/-- Art. 5(1)(b): in a compliant Member State, fewer than three months of prior employment are
    never enough. -/
theorem prior_at_least_three (l : NationalLaw) (h : l.compliant = true) (c : Category) :
    3 ≤ l.priorRequired c := by
  simp only [NationalLaw.compliant, Bool.and_eq_true, decide_eq_true_eq] at h
  cases c <;> simp [NationalLaw.priorRequired] <;> omega

/-! ## Duration (Art. 12) and permit validity (Art. 13) -/

/-- Art. 12(1): maximum duration of the transfer in months: three years for managers and
    specialists, one year for trainee employees. -/
def maxMonths : Category → Nat
  | .trainee => 12
  | _ => 36

/-- Art. 12(1): the maximum for trainee employees is a third of the maximum for managers. -/
theorem trainee_max_third : 3 * maxMonths .trainee = maxMonths .manager := rfl

/-- Art. 7(1)(d) and Art. 8(3)(d): the maximum duration of stay has been reached. -/
def maxReached (a : Applicant) : Bool := decide (maxMonths a.category ≤ a.monthsUsed)

/-- Art. 12(1): the planned transfer fits within the remaining maximum duration. -/
def durationOk (a : Applicant) : Bool := decide (a.monthsUsed + a.plannedMonths ≤ maxMonths a.category)

/-- Art. 12(1): a transfer that fits never starts with the maximum reached, unless it is empty. -/
theorem not_maxReached_of_durationOk (a : Applicant) (h : durationOk a = true)
    (hp : 0 < a.plannedMonths) : maxReached a = false := by
  simp only [durationOk, decide_eq_true_eq] at h
  simp only [maxReached, decide_eq_false_iff_not]; omega

/-- Art. 12(2): first day on which a new application for the same person may be lodged in the
    same Member State, after a transfer that reached its maximum duration on `endDate`. -/
def reapplicationFrom (l : NationalLaw) (endDate : Date) : Date :=
  if l.coolingOffMonths = 0 then endDate else endDate.addMonths l.coolingOffMonths

/-- Art. 12(2) and Art. 7(4): a new application may be rejected while the cooling-off period
    runs. -/
def coolingOffRuns (l : NationalLaw) (endDate applied : Date) : Bool :=
  decide (applied < reapplicationFrom l endDate)

/-- Art. 12(2): without a cooling-off period, a new application is never caught by Art. 7(4). -/
theorem no_coolingOff (endDate applied : Date) (ha : endDate ≤ applied) :
    coolingOffRuns ({} : NationalLaw) endDate applied = false := by
  have hr : reapplicationFrom ({} : NationalLaw) endDate = endDate := rfl
  simp only [coolingOffRuns, hr, decide_eq_false_iff_not]
  exact Nat.not_lt.mpr ha

/-- Art. 13(2): shortest validity the permit may have, in months: one year or the duration of
    the transfer, whichever is shorter. -/
def minValidity (transferMonths : Nat) : Nat := min 12 transferMonths

/-- Art. 13(2): longest validity the permit may reach (by extension): the Art. 12(1) maxima. -/
def maxValidity (c : Category) : Nat := maxMonths c

/-- Art. 13(2): a validity of `v` months is allowed for a transfer of `t` months. -/
def validityOk (c : Category) (t v : Nat) : Bool :=
  decide (minValidity t ≤ v) && decide (v ≤ maxValidity c)

/-- Art. 13(2): the range of allowed validities is never empty: a permit of one year (or of the
    duration of a shorter transfer) is always allowed. -/
theorem validity_range_nonempty (c : Category) (t : Nat) : validityOk c t (minValidity t) = true := by
  simp only [validityOk, Bool.and_eq_true, decide_eq_true_eq]
  exact ⟨Nat.le_refl _, Nat.le_trans (Nat.min_le_left 12 t) (by cases c <;> decide)⟩

/-- Art. 13(2): a trainee employee's permit never exceeds one year. -/
theorem trainee_validity_le (t v : Nat) (h : validityOk .trainee t v = true) : v ≤ 12 := by
  simp only [validityOk, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-! ## Admission (Arts. 5 to 7) -/

/-- Art. 5(4)(b): the remuneration is not less favourable than that of comparable nationals. -/
def payOk (a : Applicant) : Bool := decide (a.comparablePayCents ≤ a.payCents)

/-- Art. 5: all criteria for admission are met under national law `l`. -/
def criteriaMet (l : NationalLaw) (a : Applicant) : Bool :=
  sameGroup a && decide (l.priorRequired a.category ≤ a.priorMonths) && a.contract &&
  a.canTransferBack && a.qualifications && a.regulatedProfessionOk && a.travelDocument &&
  a.sicknessInsurance && a.postedTermsMet && payOk a &&
  (!l.requireResources || a.sufficientResources) &&
  (a.category != .trainee || !l.requireTrainingAgreement || a.trainingAgreement) && !a.threat

/-- Art. 5(4)(b): pay below that of comparable nationals always fails the criteria. -/
theorem underpaid_fails (l : NationalLaw) (a : Applicant) (h : a.payCents < a.comparablePayCents) :
    criteriaMet l a = false := by
  have hp : payOk a = false := by simp [payOk]; omega
  simp [criteriaMet, hp]

/-- Art. 5(8): a threat to public policy, security or health always fails the criteria. -/
theorem threat_fails (l : NationalLaw) (a : Applicant) (h : a.threat = true) :
    criteriaMet l a = false := by
  simp [criteriaMet, h]

/-- Art. 7: the facts relevant to the grounds for rejection, beyond Art. 5. -/
structure Facts where
  /-- Art. 7(1)(b) and Art. 8(1)(a): documents fraudulently acquired, falsified or tampered with. -/
  fraud : Bool := false
  /-- Art. 7(1)(c) and Art. 8(1)(c): host entity established mainly to facilitate entry. -/
  shellHost : Bool := false
  /-- Art. 7(2) and Art. 8(2), (4): employer or host sanctioned for undeclared or illegal work,
      and the authority finds the ground appropriate. -/
  sanctionedAppropriate : Bool := false
  /-- Art. 7(3)(a) and Art. 8(5)(b): legal obligations (social security, tax, labour) not met. -/
  obligationsBreached : Bool := false
  /-- Art. 7(3)(b) and Art. 8(5)(c): insolvency or no economic activity. -/
  insolvent : Bool := false
  /-- Art. 7(3)(c): presence meant to interfere with a labour dispute. -/
  labourDispute : Bool := false
  /-- Art. 8(1)(b): residing for purposes other than those authorised. -/
  otherPurpose : Bool := false
  /-- Art. 8(5)(d): mobility rules of Arts. 21 and 22 not complied with. -/
  mobilityBreached : Bool := false
  /-- Art. 6: the application exceeds the national volumes of admission. -/
  overVolume : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(1) and 7(2): the application must be rejected. -/
def mustReject (l : NationalLaw) (a : Applicant) (f : Facts) : Bool :=
  !criteriaMet l a || f.fraud || f.shellHost || maxReached a || f.sanctionedAppropriate

/-- Arts. 6, 7(3) and 7(4): the application may be rejected (or declared inadmissible), on top
    of the mandatory grounds. -/
def mayReject (l : NationalLaw) (a : Applicant) (f : Facts) (endOfLast : Option Date)
    (applied : Date) : Bool :=
  mustReject l a f || f.overVolume || f.obligationsBreached || f.insolvent || f.labourDispute ||
  endOfLast.any (fun e => coolingOffRuns l e applied)

/-- Arts. 2, 5, 7 and 13(1): an applicant in scope, meeting the criteria and caught by no
    mandatory ground, is issued a permit unless an optional ground is used. -/
def admissible (l : NationalLaw) (a : Applicant) (f : Facts) : Bool :=
  inScope a && !mustReject l a f && durationOk a

/-- Art. 7(1)(d): once the maximum duration is reached, the application must be rejected. -/
theorem reject_of_maxReached (l : NationalLaw) (a : Applicant) (f : Facts)
    (h : maxReached a = true) : mustReject l a f = true := by
  simp [mustReject, h]

/-- Art. 7: every mandatory ground is also a ground on which the Member State may reject. -/
theorem must_imp_may (l : NationalLaw) (a : Applicant) (f : Facts) (e : Option Date) (d : Date)
    (h : mustReject l a f = true) : mayReject l a f e d = true := by
  simp [mayReject, h]

/-! ## Withdrawal and non-renewal (Art. 8) -/

/-- Art. 8(1) and 8(2): the permit must be withdrawn. -/
def mustWithdraw (f : Facts) : Bool :=
  f.fraud || f.otherPurpose || f.shellHost || f.sanctionedAppropriate

/-- Art. 8(3) and 8(4): renewal must be refused. -/
def mustRefuseRenewal (a : Applicant) (f : Facts) : Bool :=
  mustWithdraw f || maxReached a

/-- Art. 8(5): the permit may be withdrawn or its renewal refused. -/
def mayWithdraw (l : NationalLaw) (a : Applicant) (f : Facts) : Bool :=
  mustWithdraw f || !criteriaMet l a || f.obligationsBreached || f.insolvent || f.mobilityBreached

/-- Art. 8(1) and 8(3): every mandatory ground for withdrawal is a mandatory ground for refusing
    renewal. -/
theorem withdraw_imp_refuse (a : Applicant) (f : Facts) (h : mustWithdraw f = true) :
    mustRefuseRenewal a f = true := by
  simp [mustRefuseRenewal, h]

/-- Art. 8(3)(d): reaching the maximum duration bars renewal but is not a ground for withdrawal:
    the permit runs to its end. -/
theorem maxReached_not_withdrawal :
    ∃ (a : Applicant) (f : Facts), mustRefuseRenewal a f = true ∧ mustWithdraw f = false :=
  ⟨{ category := .trainee, priorMonths := 6, payCents := 1, comparablePayCents := 1,
     monthsUsed := 12, plannedMonths := 0 }, {}, by decide, by decide⟩

/-! ## Competent Member State (Art. 11(3)) -/

/-- Art. 11(3): one stay of the transfer plan, in a Member State (`state`), for `days` days. -/
structure PlannedStay (σ : Type) where
  /-- The Member State of the stay. -/
  state : σ
  /-- Length of the stay, in days. -/
  days : Nat
  deriving Repr

/-- Art. 11(3): total days planned in Member State `s`. -/
def totalIn {σ : Type} [DecidableEq σ] (plan : List (PlannedStay σ)) (s : σ) : Nat :=
  (plan.filter (fun p => decide (p.state = s))).foldr (fun p acc => p.days + acc) 0

/-- Art. 11(3): the largest total of days per Member State. -/
def longestTotal {σ : Type} [DecidableEq σ] (plan : List (PlannedStay σ)) : Nat :=
  plan.foldr (fun p acc => max (totalIn plan p.state) acc) 0

/-- Art. 11(3): the Member State to which the application must be submitted: that of the first
    stay, or, where the first stay is not the longest, that of the longest overall stay (see the
    assumptions for ties). `none` for an empty plan. -/
def competentState {σ : Type} [DecidableEq σ] (plan : List (PlannedStay σ)) : Option σ :=
  match plan with
  | [] => none
  | p :: _ =>
    if totalIn plan p.state = longestTotal plan then some p.state
    else (plan.find? (fun q => decide (totalIn plan q.state = longestTotal plan))).map (·.state)

/-- Art. 11(3): a transfer to a single Member State is applied for there. -/
theorem competent_single {σ : Type} [DecidableEq σ] (s : σ) (d : Nat) :
    competentState [⟨s, d⟩] = some s := by
  simp [competentState, totalIn, longestTotal]

/-- Art. 23(7)(c): the host entity may be sanctioned where the application was submitted to a
    Member State other than the one of the longest overall stay. -/
def wrongStateSanctionable {σ : Type} [DecidableEq σ] (plan : List (PlannedStay σ))
    (submittedTo : σ) : Bool :=
  decide (totalIn plan submittedTo < longestTotal plan)

/-- Art. 11(8): last day for a recognised entity to notify a change affecting its recognition,
    30 days after the change. -/
def recognitionNotificationDeadline (hol : List Date) (change : Date) : Nat :=
  periodEnd hol change (.days 30)

/-! ## Procedure (Art. 15) -/

/-- Art. 15(1) and 15(2): last day for the decision, 90 days after the complete application,
    extended by the days of suspension while information is awaited. -/
def decisionDeadline (hol : List Date) (complete : Date) (suspendedDays : Nat := 0) : Nat :=
  periodEnd hol complete (.days (90 + suspendedDays))

/-- Art. 15(1): the deadline is at least 90 days after the complete application. -/
theorem decision_after_90 (hol : List Date) (d : Date) (s : Nat) :
    d.toDays + 90 ≤ decisionDeadline hol d s := by
  unfold decisionDeadline
  have := days_le_periodEnd hol d (90 + s)
  omega

/-- Art. 15(5): a renewal application lodged on `applied` for a permit expiring on `expiry`. -/
def renewalTimely (l : NationalLaw) (applied expiry : Date) : Bool :=
  decide (applied < expiry) &&
  l.renewalDaysBefore.all (fun n => decide (applied.toDays + n ≤ expiry.toDays))

/-- Art. 15(5): an application lodged at least 90 days before expiry is timely in every
    compliant Member State. -/
theorem renewal_90_ok (l : NationalLaw) (h : l.compliant = true) (applied expiry : Date)
    (ha : applied.toDays + 90 ≤ expiry.toDays) : renewalTimely l applied expiry = true := by
  simp only [NationalLaw.compliant, Bool.and_eq_true] at h
  have hr := h.2
  simp only [renewalTimely, Bool.and_eq_true, decide_eq_true_eq]
  refine ⟨show applied.toDays < expiry.toDays by omega, ?_⟩
  cases hn : l.renewalDaysBefore with
  | none => rfl
  | some n =>
    rw [hn] at hr
    simp only [Option.all_some, decide_eq_true_eq] at hr ⊢
    omega

/-- Art. 15(6): the transferee may stay while a timely renewal application is pending, even
    after the permit expired. -/
def mayStayDuringRenewal (timely decided : Bool) : Bool := timely && !decided

/-! ## Family members (Art. 19) -/

/-- Art. 19(4): last day for the decision on the family members' permits, 90 days after the
    complete application (with the Art. 15 suspension, applied accordingly). -/
def familyDecisionDeadline (hol : List Date) (complete : Date) (suspendedDays : Nat := 0) : Nat :=
  decisionDeadline hol complete suspendedDays

/-- Art. 19(2): family reunification is not made dependent on prospects of permanent residence
    or a minimum period of residence: the waiting time allowed is zero. -/
def familyWaitingMonthsAllowed : Nat := 0

/-- Art. 19(5): a family member's permit ends, as a general rule, when the transferee's permit
    expires. -/
def familyPermitEnd (transfereeExpiry : Date) : Date := transfereeExpiry

/-- Art. 19(6): family members admitted have access to employment and self-employment. -/
def familyMayWork (reunificationGranted : Bool) : Bool := reunificationGranted

/-! ## Rights (Arts. 17 and 18) -/

/-- Arts. 17 and 18(2): the rights of the holder of an intra-corporate transferee permit in the
    first Member State. -/
inductive Right where
  /-- Art. 17(a): enter and stay. -/
  | enterAndStay
  /-- Art. 17(b): free access to the whole territory. -/
  | territory
  /-- Art. 17(c): work in any host entity of the group in that Member State. -/
  | workInGroup
  /-- Art. 18(2)(a): freedom of association. -/
  | association
  /-- Art. 18(2)(b): recognition of qualifications. -/
  | recognition
  /-- Art. 18(2)(c): social security (Regulation 883/2004 branches). -/
  | socialSecurity
  /-- Art. 18(2)(d): export of statutory pensions to a third country. -/
  | pensions
  /-- Art. 18(2)(e): goods and services, except housing procedures and employment offices. -/
  | goodsServices
  deriving DecidableEq, Repr

/-- Art. 17: the rights hold during the validity of the permit. -/
def hasRight (_r : Right) (permitValid : Bool) : Bool := permitValid

/-! ## Short-term mobility (Art. 21) -/

/-- Art. 21(1): the stays in one second Member State respect "up to 90 days in any 180-day
    period". The window rule is the one of Art. 6(1) of the Schengen Borders Code. -/
def shortTermOk (h : List Stay) : Bool := compliant h

/-- Art. 21(1): the computable check is the 90/180 rule on each day of stay. -/
theorem shortTermOk_iff (h : List Stay) : shortTermOk h = true ↔ RespectsRule (presence h) :=
  compliant_iff h

/-- Art. 21(1): the rule on each day of stay is the same as "no 180-day window holds more than
    90 days". -/
theorem shortTermOk_iff_windows (h : List Stay) :
    shortTermOk h = true ↔ AllWindowsOk (presence h) :=
  (shortTermOk_iff h).trans (respects_iff_allWindows _)

/-- Art. 21(1): stays totalling at most 90 days always respect the rule. -/
theorem shortTerm_of_total_le (h : List Stay) (ht : (h.map Stay.length).sum ≤ 90) :
    shortTermOk h = true :=
  (shortTermOk_iff_windows h).2 fun s => Nat.le_trans (cnt_presence_le s h 180) ht

/-- Art. 21(1): days already used in the 180-day period ending on `d`. -/
def daysUsed (h : List Stay) (d : Date) : Nat := daysInWindow h d

/-- Art. 21(6): last day for the second Member State to object, 20 days after it received the
    notification. -/
def objectionDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.days 20)

/-- Art. 21(6): the objection period runs at least 20 days. -/
theorem objection_after_20 (hol : List Date) (d : Date) :
    d.toDays + 20 ≤ objectionDeadline hol d :=
  days_le_periodEnd hol d 20

/-- Art. 21(6)(a) to (c): the grounds on which the second Member State may object. -/
inductive ObjectionGround where
  /-- Art. 21(6)(a): Art. 5(4)(b) pay, group link, regulated profession or travel document. -/
  | conditions
  /-- Art. 21(6)(b): fraud. -/
  | fraud
  /-- Art. 21(6)(c): maximum duration of Art. 12(1) or of Art. 21(1) reached. -/
  | maxReached
  deriving DecidableEq, Repr

/-- Art. 21(4) and (5): when mobility may start, after a notification made with the first
    application (`atApplication`) or later. In the first case it may start at any time if no
    objection was raised; in the second, right after the notification. -/
def mobilityMayStart (atApplication objected : Bool) (notified : Date) (start : Date) : Bool :=
  !objected && (atApplication || decide (notified ≤ start))

/-! ## Long-term mobility (Art. 22) -/

/-- Art. 22(1): mobility of more than 90 days in one second Member State is long-term. -/
def longTerm (plannedDays : Nat) : Bool := decide (90 < plannedDays)

/-- Arts. 21(1) and 22(1): each planned stay is either short-term or long-term, never both. -/
theorem short_or_long (d : Nat) : longTerm d = !decide (d ≤ 90) := by
  simp only [longTerm]; by_cases h : d ≤ 90 <;> simp [h] <;> omega

/-- Art. 22(1)(a) and (b): the route followed for long-term mobility. -/
inductive Route where
  /-- Art. 21 or Art. 22(1)(a): on the basis of the first permit. -/
  | firstPermit
  /-- Art. 22(1)(b) and 22(2) to (7): application for a permit for long-term mobility. -/
  | longTermPermit
  deriving DecidableEq, Repr

/-- Art. 22(1): the route for a stay of `days` days in a second Member State. -/
def route (l : NationalLaw) (days : Nat) : Route :=
  if longTerm days && !l.longTermAsShortTerm then .longTermPermit else .firstPermit

/-- Art. 22(2)(b): last day for the decision on long-term mobility, 90 days after the application
    and documents were submitted (with Art. 15(2), applied by Art. 22(7)). -/
def longTermDecisionDeadline (hol : List Date) (submitted : Date) (suspendedDays : Nat := 0) :
    Nat :=
  decisionDeadline hol submitted suspendedDays

/-- Art. 22(2)(d)(ii) and (e): an application lodged at least 20 days before `start` (the start
    of long-term mobility or the end of short-term mobility), where the Member State requires it. -/
def earlyApplicationOk (l : NationalLaw) (applied start : Date) : Bool :=
  !l.requireEarlyMobilityApplication || decide (applied.toDays + 20 ≤ start.toDays)

/-- Art. 22(2)(d): the transferee may work in the second Member State while the long-term
    application is pending: the Art. 21(1) period and the first permit have not expired, and the
    application was early enough where required. -/
def mayWorkPending (l : NationalLaw) (shortTermLeft firstPermitValid : Bool)
    (applied start : Date) : Bool :=
  shortTermLeft && firstPermitValid && earlyApplicationOk l applied start

/-- Art. 22(3): the optional grounds for rejecting long-term mobility. -/
def mayRejectLongTerm (l : NationalLaw) (a : Applicant) (f : Facts) (documents : Bool)
    (firstPermitExpires : Bool) : Bool :=
  !documents || !payOk a || (l.requireResources && !a.sufficientResources) || a.threat ||
  f.fraud || maxReached a || f.sanctionedAppropriate || f.obligationsBreached || f.insolvent ||
  f.labourDispute || firstPermitExpires

/-! ## Safeguards and sanctions (Art. 23) -/

/-- Art. 23(4)(a) to (e): the second Member State may require the transferee to stop working
    and leave. -/
inductive CessationGround where
  /-- Art. 23(4)(a): no notification although required. -/
  | notNotified
  /-- Art. 23(4)(b): objection under Art. 21(6). -/
  | objected
  /-- Art. 23(4)(c): long-term mobility rejected under Art. 22(3). -/
  | longTermRejected
  /-- Art. 23(4)(d): permit used for other purposes. -/
  | otherPurpose
  /-- Art. 23(4)(e): conditions of the mobility no longer met. -/
  | conditionsLapsed
  deriving DecidableEq, Repr

/-- Art. 23(5): on request of the second Member State, the first Member State readmits the
    transferee without formalities, even if its permit expired or was withdrawn during the
    mobility. -/
def mustReadmit (requested : Bool) (_permitStillValid : Bool) : Bool := requested

/-- Art. 23(5): readmission does not depend on the validity of the first permit. -/
theorem readmit_regardless (r b : Bool) : mustReadmit r b = mustReadmit r true := rfl

/-- Art. 23(7)(a) to (e): the grounds for sanctions against the host entity. -/
inductive SanctionGround where
  /-- Art. 23(7)(a): mobility not notified. -/
  | notNotified
  /-- Art. 23(7)(b): permit used for other purposes. -/
  | otherPurpose
  /-- Art. 23(7)(c): application submitted to the wrong Member State (Art. 11(3)). -/
  | wrongState
  /-- Art. 23(7)(d): change of conditions not notified to the second Member State. -/
  | changeNotNotified
  /-- Art. 23(7)(e): work started although the conditions of Art. 21(5) or 22(2)(d) were not met. -/
  | earlyWork
  deriving DecidableEq, Repr

/-- Art. 29 of 32014L0066: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art29Addressees : List String := ["Member States"]

end EuLaw.Migration.IntraCorporateTransfer
