import EuLawLean.Time.Reg1182_71

/-!
# Directive 2014/17/EU on credit agreements for consumers relating to residential immovable property

The Mortgage Credit Directive. ELI: <http://data.europa.eu/eli/dir/2014/17/oj>. Consolidated
text of 30 December 2023 (02014L0017-20231230), retrieved from CELLAR on 11 December 2026. The
Directive has been amended by Regulation (EU) 2016/1011 (benchmarks: Art. 13(1)(ea), applicable
to agreements from 1 July 2018, Art. 43(1)) and by Directive (EU) 2021/2167 on credit servicers
and credit purchasers (Arts. 27a and 28a and the new Art. 28(1) and (1a), applicable from
30 December 2023). Both amendments are in the consolidated text used; CELLAR records no later
amending act.

Directive 2014/17 defines several terms by reference to Directive 2008/48/EC (Art. 4(1), (12),
(13), (14), (16), (18)). This module does not depend on any model of the consumer credit
directives: those definitions enter as inputs (a `Credit` is assumed to be a consumer credit).

## Checked figures and rules

* Art. 3(1) and (2): scope (secured on residential immovable property, or purpose to acquire or
  retain property rights in land or a building) and the six exclusions (a) to (f), exclusion (f)
  only for credits not within Art. 3(1)(a). Art. 3(3): the Member State options (a) to (e).
* Art. 4(23): bridging loan (no fixed duration or due within 12 months, temporary financing).
  Art. 4(28): foreign currency loan (credit currency other than income or asset currency, or than
  the currency of the Member State of residence).
* Art. 43(1): the Directive does not apply to credit agreements existing before 21 March 2016.
* Art. 14(3): a binding offer is accompanied by an ESIS if none was given before or the offer
  differs from it. Art. 14(6): a national period of at least seven days, either a reflection
  period, a withdrawal period, or a combination; during a reflection period the offer is binding
  and may be accepted at any time, except that acceptance may be barred for no more than the
  first 10 days. Art. 14(11): copy of the draft agreement given (no withdrawal right) or offered
  (withdrawal right).
* Art. 17 and Annex I, part I: the APRC equation, present value of drawdowns equals present value
  of repayments and charges, times in years and fractions of a year from the first drawdown
  (remark (b)); result to at least one decimal place, rounding half up (remark (d)).
  Art. 17(4): unquantifiable variations assumed fixed at the level at conclusion. Art. 17(6):
  additional illustrative APRC for variable rates, with a warning if the rate is not capped,
  except for an initial fixed period of at least five years (Art. 17(5)).
* Annex I, part II: assumptions (d) highest rate for a limited-period offer, (e) rate after a
  fixed period not less than the fixed rate, (f) ceilings EUR 170 000 and EUR 1 500, (i) overdraft
  three months, (j) bridging loan 12 months, (k) open-ended credit 20 years (acquisition) or one
  year, (m)(ii) shared equity growth at the higher of target inflation and inflation, not below 0 %.
* Art. 18: thorough, documented assessment; not predominantly on property value unless the purpose
  is to construct or renovate (18(3)); no cancellation for an incorrect assessment unless the
  consumer knowingly withheld or falsified information (18(4)); credit only if likely to be repaid
  (18(5)(a)); reassessment before a significant increase not originally envisaged (18(6)).
* Art. 23: right to convert or other arrangements limiting exchange rate risk (23(1)); alternative
  currency (23(2)); market rate on the day of application unless otherwise agreed (23(3)); warning
  when the value of the outstanding amount or of the instalments varies by more than 20 % from
  its value at the exchange rate at conclusion (23(4)); ESIS illustration of a 20 % fluctuation
  unless the agreement limits the risk to less than 20 % (23(6)).
* Art. 24: indexes clear, accessible, objective and verifiable; historical records kept.
* Art. 25: right to repay early with a reduction of interest and costs for the remaining duration
  (25(1)); optional fair and objective compensation not exceeding the creditor's financial loss,
  optionally capped or limited in time (25(3)); optional legitimate interest condition during a
  fixed rate period (25(5)).
* Art. 28: forbearance measures (28(1)(a) and (b)(i) to (viii)); default charges no greater than
  costs (28(2), Member State option); additional charges capped (28(3)); agreement that the
  return of the security suffices to repay the credit (28(4)); residual debt after foreclosure
  (28(5)).

## Assumptions

* Evaluative findings (thoroughness of the assessment, clarity of an index, justification of
  compensation, whether a Member State uses an option) are Boolean inputs.
* APRC: the schedule has equal periods (`perYear` periods per year: 1 for years, 12 for equal
  months, 52 for weeks, remark (c)); intervals combining periods and days are not modelled. The
  equation is solved for the per-period growth factor `g = num / den`; the APRC is
  `X = g ^ perYear - 1`, which is the Annex I equation with `t = periods / perYear`. All flows
  are in cents and natural numbers; the equation is multiplied by `num ^ T` so that it is exact.
  For a credit whose drawdowns all precede its repayments the root is unique; the bisection only
  relies on a sign change.
* Art. 14(6): the period runs from the day after the binding offer (reflection) or the conclusion
  (withdrawal), computed with Regulation 1182/71 (`Reg1182_71.periodEnd`). The text sets a minimum
  of seven days and a 10-day maximum for the acceptance bar; it sets no overall maximum (no 30-day
  ceiling appears in the operative text). The acceptance bar is assumed shorter than the
  reflection period, so that the consumer can accept within it.
* Art. 23(4): "varies by more than 20 %" is read in both directions; the warning is at least due
  then (the Member State may require more frequent warnings).
* Art. 3(3)(a): "not to acquire or retain the right to residential immovable property" is read as
  the negation of the Art. 3(1)(b) purpose.

No CJEU case is cited: none was read on CELLAR for this module. Foreign currency transparency
under Directive 93/13 is in `EuLaw.Consumer.UnfairTerms`.
-/

namespace EuLaw.Consumer.MortgageCredit

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Scope (Arts. 3, 4 and 43) -/

/-- Art. 3(3): the options of a Member State not to apply the Directive (or Arts. 11 and 14). -/
structure Options where
  /-- Art. 3(3)(a): Arts. 11 and 14 and Annex II not applied to secured non-purchase credit. -/
  ccdInfoForSecuredNonPurchase : Bool := false
  /-- Art. 3(3)(b): property let, never occupied by the consumer or family. -/
  excludeRental : Bool := false
  /-- Art. 3(3)(c): credit to a restricted public under a general interest statute. -/
  excludeRestrictedPublic : Bool := false
  /-- Art. 3(3)(d): bridging loans. -/
  excludeBridging : Bool := false
  /-- Art. 3(3)(e): organisations within Art. 2(5) of Directive 2008/48/EC. -/
  excludeArt2_5Organisation : Bool := false
  deriving Repr, DecidableEq

/-- Art. 3: the facts of a consumer credit agreement relevant to scope. -/
structure Credit where
  /-- Art. 3(1)(a): secured by a mortgage or comparable security on residential property. -/
  securedOnResidential : Bool
  /-- Art. 3(1)(b): purpose to acquire or retain property rights in land or a building. -/
  purposeLandOrBuilding : Bool
  /-- Art. 3(2)(a): equity release meeting points (i) and (ii). -/
  equityRelease : Bool := false
  /-- Art. 3(2)(b): employer credit, secondary activity, free or below market, not public. -/
  employerBelowMarket : Bool := false
  /-- Art. 3(2)(c): free of interest and of charges other than security costs. -/
  freeOfInterestAndCharges : Bool := false
  /-- Art. 3(2)(d): overdraft repayable within one month. -/
  overdraftOneMonth : Bool := false
  /-- Art. 3(2)(e): outcome of a court or statutory settlement. -/
  courtSettlement : Bool := false
  /-- Art. 3(2)(f): free deferred payment of an existing debt. -/
  freeDeferralOfDebt : Bool := false
  /-- Art. 3(3)(b): property to be let, never occupied by the consumer or family. -/
  rentalOnly : Bool := false
  /-- Art. 3(3)(c): restricted public, general interest statute, favourable terms. -/
  restrictedPublic : Bool := false
  /-- Art. 4(23): bridging loan. -/
  bridgingLoan : Bool := false
  /-- Art. 3(3)(e): creditor within Art. 2(5) of Directive 2008/48/EC. -/
  art2_5Organisation : Bool := false
  /-- Art. 43(1): date on which the agreement came into existence. -/
  concluded : Date
  deriving Repr

/-- Art. 42(2) and 43(1): application from 21 March 2016. -/
def applicationDate : Date := ⟨2016, 3, 21⟩

/-- Art. 3(1): the two alternative scope criteria. -/
def withinArt3_1 (c : Credit) : Bool := c.securedOnResidential || c.purposeLandOrBuilding

/-- Art. 3(2): the exclusions; point (f) only for credits outside Art. 3(1)(a). -/
def excludedArt3_2 (c : Credit) : Bool :=
  c.equityRelease || c.employerBelowMarket || c.freeOfInterestAndCharges || c.overdraftOneMonth ||
    c.courtSettlement || (c.freeDeferralOfDebt && !c.securedOnResidential)

/-- Art. 3(3)(b) to (e): the credit falls under an option the Member State has used. -/
def optedOut (o : Options) (c : Credit) : Bool :=
  (o.excludeRental && c.rentalOnly) || (o.excludeRestrictedPublic && c.restrictedPublic) ||
    (o.excludeBridging && c.bridgingLoan) || (o.excludeArt2_5Organisation && c.art2_5Organisation)

/-- Arts. 3 and 43(1): the Directive applies to the credit agreement. -/
def inScope (o : Options) (c : Credit) : Bool :=
  decide (applicationDate ≤ c.concluded) && withinArt3_1 c && !excludedArt3_2 c && !optedOut o c

/-- Art. 3(3)(a) with Art. 14: the ESIS rules apply (in scope, not disapplied for secured credit
    whose purpose is not to acquire or retain property). -/
def esisApplies (o : Options) (c : Credit) : Bool :=
  inScope o c && !(o.ccdInfoForSecuredNonPurchase && c.securedOnResidential && !c.purposeLandOrBuilding)

/-- Art. 4(23): a bridging loan has no fixed duration or is due within 12 months, and is a
    temporary financing solution. `durationMonths = none` means no fixed duration. -/
def isBridgingLoan (durationMonths : Option Nat) (temporary : Bool) : Bool :=
  temporary && match durationMonths with
    | none => true
    | some m => decide (m ≤ 12)

/-- Art. 4(28): foreign currency loan (currencies as ISO codes). -/
def isForeignCurrencyLoan (creditCcy incomeCcy residenceCcy : String) : Bool :=
  creditCcy != incomeCcy || creditCcy != residenceCcy

/-- Arts. 3 and 43: in-scope credits meet one of the Art. 3(1) criteria. -/
theorem inScope_within (o : Options) (c : Credit) (h : inScope o c = true) :
    withinArt3_1 c = true := by
  simp only [inScope, Bool.and_eq_true] at h
  exact h.1.1.2

/-- Art. 3(2): an excluded credit is never in scope, whatever the options. -/
theorem excluded_not_inScope (o : Options) (c : Credit) (h : excludedArt3_2 c = true) :
    inScope o c = false := by
  simp [inScope, h]

/-- Art. 43(1): agreements existing before 21 March 2016 are outside the Directive. -/
theorem before_application_not_inScope (o : Options) (c : Credit)
    (h : c.concluded.toDays < applicationDate.toDays) : inScope o c = false := by
  have : ¬ (applicationDate ≤ c.concluded) := by
    show ¬ (applicationDate.toDays ≤ c.concluded.toDays); omega
  simp [inScope, this]

/-- Art. 3(3): a Member State that uses no option applies the Directive to every credit within
    Art. 3(1), not excluded by Art. 3(2) and existing from 21 March 2016. -/
theorem inScope_default (c : Credit) :
    inScope {} c = (decide (applicationDate ≤ c.concluded) && withinArt3_1 c && !excludedArt3_2 c) := by
  simp [inScope, optedOut]

/-- Art. 4(23): a credit for more than 12 months is not a bridging loan. -/
theorem not_bridging_of_long (m : Nat) (h : 12 < m) (t : Bool) :
    isBridgingLoan (some m) t = false := by
  have : ¬ m ≤ 12 := by omega
  simp [isBridgingLoan, this]

/-! ## Pre-contractual information and the period for reflection or withdrawal (Art. 14) -/

/-- Art. 14(3): a binding offer comes with an ESIS if none was provided before or the offer
    differs from the ESIS previously provided. -/
def esisWithOffer (previousESIS offerDiffers : Bool) : Bool := !previousESIS || offerDiffers

/-- Art. 14(11): what the creditor must do with the draft credit agreement. -/
inductive DraftCopy where
  /-- Provide a copy (at least where there is no right of withdrawal). -/
  | provide
  /-- Offer to provide a copy (where a right of withdrawal exists). -/
  | offer
  deriving DecidableEq, Repr

/-- Art. 14(11): the draft copy obligation at the time of a binding offer. -/
def draftCopy (withdrawalRight : Bool) : DraftCopy := if withdrawalRight then .offer else .provide

/-- Art. 14(6): the period chosen by a Member State, in days: a reflection period before the
    conclusion, a withdrawal period after it, or both. -/
structure NationalPeriod where
  /-- Days of reflection before conclusion (0 if none). -/
  reflectionDays : Nat
  /-- Days for withdrawal after conclusion (0 if none). -/
  withdrawalDays : Nat
  /-- Days at the start of the reflection period during which acceptance is barred. -/
  acceptanceBar : Nat := 0
  deriving Repr, DecidableEq

/-- Art. 14(6), second subparagraph: the kinds of period. -/
inductive PeriodKind where
  /-- Reflection period before conclusion. -/
  | reflection
  /-- Right of withdrawal after conclusion. -/
  | withdrawal
  /-- Combination of the two. -/
  | combined
  /-- No period (not a valid transposition). -/
  | none
  deriving DecidableEq, Repr

/-- Art. 14(6), second subparagraph: the kind of a national period. -/
def NationalPeriod.kind (p : NationalPeriod) : PeriodKind :=
  if p.reflectionDays > 0 && p.withdrawalDays > 0 then .combined
  else if p.reflectionDays > 0 then .reflection
  else if p.withdrawalDays > 0 then .withdrawal
  else .none

/-- Art. 14(6): total time for the consumer. -/
def NationalPeriod.totalDays (p : NationalPeriod) : Nat := p.reflectionDays + p.withdrawalDays

/-- Art. 14(6): a valid national period: at least seven days in all; the acceptance bar applies
    only to a reflection period, does not exceed its first 10 days, and leaves time to accept. -/
def NationalPeriod.valid (p : NationalPeriod) : Bool :=
  decide (7 ≤ p.totalDays) && decide (p.acceptanceBar ≤ 10) &&
    (p.acceptanceBar == 0 || decide (p.acceptanceBar < p.reflectionDays))

/-- Art. 14(6)(a): last day (day number) on which the offer is binding: end of the reflection
    period counted from the day after the offer under Reg. 1182/71. -/
def reflectionEnd (hol : List Date) (p : NationalPeriod) (offer : Date) : Nat :=
  if p.reflectionDays = 0 then offer.toDays else periodEnd hol offer (.days p.reflectionDays)

/-- Art. 14(6), fourth subparagraph: first day on which the consumer may accept; with a bar of
    `n > 0` days the first `n` days after the offer are barred. -/
def acceptFrom (p : NationalPeriod) (offer : Date) : Nat :=
  offer.toDays + (if p.acceptanceBar = 0 then 0 else p.acceptanceBar + 1)

/-- Art. 14(6)(a) and (b): the consumer may accept the binding offer on day `x`. -/
def mayAccept (hol : List Date) (p : NationalPeriod) (offer : Date) (x : Date) : Bool :=
  decide (acceptFrom p offer ≤ x.toDays) && decide (x.toDays ≤ reflectionEnd hol p offer)

/-- Art. 14(6): last day for withdrawal after conclusion, under Reg. 1182/71. -/
def withdrawalEnd (hol : List Date) (p : NationalPeriod) (concluded : Date) : Nat :=
  periodEnd hol concluded (.days p.withdrawalDays)

/-- Art. 14(6), first subparagraph: a valid period gives at least seven days. -/
theorem valid_total_ge_seven (p : NationalPeriod) (h : p.valid = true) : 7 ≤ p.totalDays := by
  simp only [NationalPeriod.valid, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1

/-- Art. 14(6), fourth subparagraph: the acceptance bar never exceeds 10 days. -/
theorem valid_bar_le_ten (p : NationalPeriod) (h : p.valid = true) : p.acceptanceBar ≤ 10 := by
  simp only [NationalPeriod.valid, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.2

/-- Art. 14(6)(a): the offer stays binding for at least the reflection days after the offer. -/
theorem reflectionEnd_ge (hol : List Date) (p : NationalPeriod) (offer : Date) :
    offer.toDays + p.reflectionDays ≤ reflectionEnd hol p offer := by
  unfold reflectionEnd
  split
  · omega
  · exact days_le_periodEnd hol offer p.reflectionDays

/-- Art. 14(6)(b): under a valid period with a reflection period, the consumer can accept on
    the last day of the reflection period (the bar never swallows the whole period). -/
theorem mayAccept_at_end (hol : List Date) (p : NationalPeriod) (offer : Date)
    (h : p.valid = true) (hr : 0 < p.reflectionDays) :
    mayAccept hol p offer (Date.ofDays (reflectionEnd hol p offer)) = true := by
  have hv := h
  simp only [NationalPeriod.valid, Bool.and_eq_true, decide_eq_true_eq, Bool.or_eq_true,
    beq_iff_eq] at hv
  have he := reflectionEnd_ge hol p offer
  have hd := (Date.ofDays_spec (reflectionEnd hol p offer)).2
  simp only [mayAccept, hd, Bool.and_eq_true, decide_eq_true_eq, Nat.le_refl, and_true]
  unfold acceptFrom
  split <;> omega

/-- Art. 14(6): the withdrawal period ends no earlier than its length after conclusion. -/
theorem withdrawalEnd_ge (hol : List Date) (p : NationalPeriod) (concluded : Date) :
    concluded.toDays + p.withdrawalDays ≤ withdrawalEnd hol p concluded :=
  days_le_periodEnd hol concluded p.withdrawalDays

/-- Art. 14(6): counterexample: a five-day reflection period with a two-day withdrawal period is
    valid only because the combination reaches seven days; five days alone is not. -/
theorem five_days_alone_invalid : (NationalPeriod.valid ⟨5, 0, 0⟩) = false ∧
    (NationalPeriod.valid ⟨5, 2, 0⟩) = true := by decide

/-! ## Annual percentage rate of charge (Art. 17 and Annex I) -/

/-- Annex I, part I: a drawdown, repayment or charge: `period` whole periods after the first
    drawdown, `amount` in cents. -/
structure Flow where
  /-- Periods after the first drawdown (remark (b)). -/
  period : Nat
  /-- Amount in cents. -/
  amount : Nat
  deriving Repr, DecidableEq

/-- Annex I, part I: the cash-flow schedule with `perYear` equal periods per year (remark (c)). -/
structure Schedule where
  /-- Periods per year (1 for years, 12 for equal months, 52 for weeks). -/
  perYear : Nat
  /-- The drawdowns `C_k` at `t_k`. -/
  drawdowns : List Flow
  /-- The repayments and payments of charges `D_l` at `s_l`. -/
  payments : List Flow
  deriving Repr

/-- Helper for Annex I: the sum of the amounts. -/
def total : List Flow → Nat
  | [] => 0
  | f :: fs => f.amount + total fs

/-- Helper for Annex I: the last period of a list of flows. -/
def lastPeriod : List Flow → Nat
  | [] => 0
  | f :: fs => max f.period (lastPeriod fs)

/-- Annex I: the horizon `T` of the schedule (last drawdown or payment). -/
def horizon (s : Schedule) : Nat := max (lastPeriod s.drawdowns) (lastPeriod s.payments)

/-- Annex I, part I: present value at the per-period factor `g = num / den` multiplied by
    `num ^ T`: each flow contributes `amount * den ^ t * num ^ (T - t)`. -/
def pvScaled (num den T : Nat) : List Flow → Nat
  | [] => 0
  | f :: fs => f.amount * den ^ f.period * num ^ (T - f.period) + pvScaled num den T fs

/-- Annex I, part I: the basic equation holds at factor `num / den`, scaled by `num ^ T`. -/
def satisfiesAt (s : Schedule) (T num den : Nat) : Bool :=
  pvScaled num den T s.drawdowns == pvScaled num den T s.payments

/-- Annex I, part I: the basic equation holds at the per-period factor `num / den`. -/
def satisfies (s : Schedule) (num den : Nat) : Bool := satisfiesAt s (horizon s) num den

/-- Annex I, remark (e): the present balance `S` of flows (scaled), payments minus drawdowns. -/
def balance (s : Schedule) (num den : Nat) : Int :=
  (pvScaled num den (horizon s) s.payments : Int) - pvScaled num den (horizon s) s.drawdowns

/-- Annex I: bisection on the numerator of the per-period factor, keeping `balance lo ≥ 0` and
    `balance hi ≤ 0`. -/
def bisect (s : Schedule) (den : Nat) : Nat → Nat → Nat → Nat × Nat
  | 0, lo, hi => (lo, hi)
  | fuel + 1, lo, hi =>
    if hi ≤ lo + 1 then (lo, hi)
    else
      if 0 ≤ balance s ((lo + hi) / 2) den then bisect s den fuel ((lo + hi) / 2) hi
      else bisect s den fuel lo ((lo + hi) / 2)

/-- Annex I, remark (d): APRC in tenths of a percent, rounded half up, for the per-period factor
    `num / den` and `p` periods per year: `round (1000 * ((num / den) ^ p - 1))`. -/
def aprcTenths (num den p : Nat) : Nat :=
  (2000 * (num ^ p - den ^ p) + den ^ p) / (2 * den ^ p)

/-- Annex I: the grid used for the per-period factor (one millionth). -/
def gridDen : Nat := 1000000

/-- Annex I, remark (d): the APRC in tenths of a percent, if the bisection between 0 % and 100 %
    per period brackets the root closely enough for both ends to round to the same figure. -/
def aprcOf (s : Schedule) (fuel : Nat := 64) : Option Nat :=
  if 0 ≤ balance s gridDen gridDen && balance s (2 * gridDen) gridDen ≤ 0 then
    let r := bisect s gridDen fuel gridDen (2 * gridDen)
    if aprcTenths r.1 gridDen s.perYear == aprcTenths r.2 gridDen s.perYear then
      some (aprcTenths r.1 gridDen s.perYear)
    else none
  else none

/-- Helper for Annex I: at factor 1 the scaled present value is the total times `den ^ T`. -/
theorem pvScaled_one (d T : Nat) :
    ∀ fs : List Flow, (∀ f ∈ fs, f.period ≤ T) → pvScaled d d T fs = total fs * d ^ T
  | [], _ => by simp [pvScaled, total]
  | f :: fs, h => by
    have hf : f.period ≤ T := h f (by simp)
    have ih := pvScaled_one d T fs (fun g hg => h g (by simp [hg]))
    simp only [pvScaled, total, ih, Nat.add_mul]
    congr 1
    rw [Nat.mul_assoc, ← Nat.pow_add, Nat.add_sub_cancel' hf]

/-- Art. 4(15) and Annex I: a credit whose repayments and charges add up to the drawdowns (no
    cost) satisfies the equation at an APRC of 0 %. -/
theorem zero_cost_zero_rate (s : Schedule) (T d : Nat)
    (hT : ∀ f ∈ s.drawdowns ++ s.payments, f.period ≤ T)
    (h : total s.drawdowns = total s.payments) : satisfiesAt s T d d = true := by
  have h1 := pvScaled_one d T s.drawdowns (fun f hf => hT f (List.mem_append_left _ hf))
  have h2 := pvScaled_one d T s.payments (fun f hf => hT f (List.mem_append_right _ hf))
  simp [satisfiesAt, h1, h2, h]

/-- Art. 4(15) and Annex I: counterexample: if the consumer pays any cost (totals differ), 0 %
    does not satisfy the equation. -/
theorem cost_not_zero_rate (s : Schedule) (T d : Nat) (hd : 0 < d)
    (hT : ∀ f ∈ s.drawdowns ++ s.payments, f.period ≤ T)
    (h : total s.drawdowns ≠ total s.payments) : satisfiesAt s T d d = false := by
  have h1 := pvScaled_one d T s.drawdowns (fun f hf => hT f (List.mem_append_left _ hf))
  have h2 := pvScaled_one d T s.payments (fun f hf => hT f (List.mem_append_right _ hf))
  have hp : 0 < d ^ T := Nat.pow_pos hd
  simp only [satisfiesAt, h1, h2, beq_eq_false_iff_ne, ne_eq]
  intro he
  exact h (Nat.eq_of_mul_eq_mul_right hp he)

/-- Annex I: the bisection keeps the bracket: the lower end has a non-negative balance, the upper
    end a non-positive one, and the lower end stays below the upper end. -/
theorem bisect_bracket (s : Schedule) (den : Nat) :
    ∀ fuel lo hi, lo ≤ hi → 0 ≤ balance s lo den → balance s hi den ≤ 0 →
      (bisect s den fuel lo hi).1 ≤ (bisect s den fuel lo hi).2 ∧
      0 ≤ balance s (bisect s den fuel lo hi).1 den ∧ balance s (bisect s den fuel lo hi).2 den ≤ 0
  | 0, lo, hi, h0, h1, h2 => by simp [bisect]; exact ⟨h0, h1, h2⟩
  | fuel + 1, lo, hi, h0, h1, h2 => by
    simp only [bisect]
    split
    · exact ⟨h0, h1, h2⟩
    · split
      · next hm => exact bisect_bracket s den fuel _ hi (by omega) hm h2
      · next hm => exact bisect_bracket s den fuel lo _ (by omega) h1 (by omega)

/-- Annex I, remark (d): the rounded APRC is monotone in the per-period factor. -/
theorem aprcTenths_mono {a b : Nat} (den p : Nat) (h : a ≤ b) :
    aprcTenths a den p ≤ aprcTenths b den p := by
  unfold aprcTenths
  apply Nat.div_le_div_right
  have := Nat.pow_le_pow_left h p
  have : a ^ p - den ^ p ≤ b ^ p - den ^ p := Nat.sub_le_sub_right this _
  omega

/-- Annex I, remark (d): if both ends of the bracket round to the same figure, every factor in
    between rounds to it too, so the bisection result is the APRC to one decimal place. -/
theorem aprcTenths_sandwich {a b n : Nat} (den p : Nat) (ha : a ≤ n) (hb : n ≤ b)
    (h : aprcTenths a den p = aprcTenths b den p) : aprcTenths n den p = aprcTenths a den p := by
  have h1 := aprcTenths_mono den p ha
  have h2 := aprcTenths_mono den p hb
  omega

/-- Annex I: a two-year annual example: EUR 204 000 drawn, two repayments of EUR 108 160 after
    one and two years. -/
def annualExample : Schedule :=
  { perYear := 1, drawdowns := [⟨0, 20400000⟩], payments := [⟨1, 10816000⟩, ⟨2, 10816000⟩] }

/-- Annex I: the computed example satisfies the equation exactly at an APRC of 4 %. -/
theorem annualExample_four_percent : satisfies annualExample 10400 10000 = true := by decide

/-- Annex I: counterexample: the same schedule does not satisfy the equation at 3.9 %. -/
theorem annualExample_not_other : satisfies annualExample 10390 10000 = false := by decide

/-- Annex I, remark (d): 4 % shown to one decimal place is 40 tenths of a percent. -/
theorem annualExample_tenths : aprcTenths 10400 10000 1 = 40 := by decide

/-- Art. 17(3), (4) and Annex I, part II (d): the highest of the rates offered for a limited
    period or amount, in basis points, is used for the whole duration. -/
def highestRate : List Nat → Nat
  | [] => 0
  | r :: rs => max r (highestRate rs)

/-- Annex I, part II (e): the rate assumed after an initial fixed period: the current indicator
    value, but not less than the fixed rate (basis points). -/
def rateAfterFixedPeriod (indicatorNow fixedRate : Nat) : Nat := max indicatorNow fixedRate

/-- Annex I, part II (f): the credit ceiling assumed when not yet agreed, in cents: EUR 170 000,
    or EUR 1 500 for credit (other than contingent liabilities or guarantees) not for acquiring
    or retaining a right in immovable property or land, overdrafts, deferred debit cards or credit
    cards. -/
def assumedCeiling (smallForm : Bool) : Nat := if smallForm then 150000 else 17000000

/-- Annex I, part II (i), (j), (k): forms of credit with a deemed duration. -/
inductive CreditForm where
  /-- Point (i): overdraft facility. -/
  | overdraft
  /-- Point (j): bridging loan. -/
  | bridging
  /-- Point (k)(i): open-ended credit to acquire or retain rights in immovable property. -/
  | openEndedProperty
  /-- Point (k)(i): other open-ended credit, deferred debit cards, credit cards. -/
  | openEndedOther
  deriving DecidableEq, Repr

/-- Annex I, part II (i), (j), (k): the duration in months assumed when it is not known. -/
def assumedDurationMonths : CreditForm → Nat
  | .overdraft => 3
  | .bridging => 12
  | .openEndedProperty => 240
  | .openEndedOther => 12

/-- Annex I, part II (m)(ii): assumed annual growth of the property value and of an inflation
    index for shared equity credit (basis points): the higher of the central bank target and
    national inflation, or 0 if both are negative. -/
def sharedEquityGrowth (target inflation : Int) : Int := max (max target inflation) 0

/-- Annex I, part II (e): the assumed rate is never below the fixed rate. -/
theorem rateAfterFixed_ge (i f : Nat) : f ≤ rateAfterFixedPeriod i f := Nat.le_max_right _ _

/-- Annex I, part II (d): the assumed rate is at least each rate offered. -/
theorem highestRate_ge : ∀ (rs : List Nat) (r : Nat), r ∈ rs → r ≤ highestRate rs
  | [], _, h => by simp at h
  | x :: xs, r, h => by
    simp only [List.mem_cons] at h
    simp only [highestRate]
    rcases h with h | h
    · subst h; exact Nat.le_max_left _ _
    · exact Nat.le_trans (highestRate_ge xs r h) (Nat.le_max_right _ _)

/-- Annex I, part II (m)(ii): the assumed growth is never negative. -/
theorem sharedEquityGrowth_nonneg (t i : Int) : 0 ≤ sharedEquityGrowth t i := by
  unfold sharedEquityGrowth; omega

/-- Art. 17(6) with 17(5): an additional illustrative APRC for a variable rate is required unless
    the rate is fixed for an initial period of at least five years followed by renegotiation
    (which gets the Art. 17(5) illustrative APRC instead). -/
def additionalAPRCRequired (isVariable fixedFiveYearsRenegotiated : Bool) : Bool :=
  isVariable && !fixedFiveYearsRenegotiated

/-- Art. 17(6): the warning that the APRC may change accompanies the additional APRC where the
    borrowing rate is not capped. -/
def aprcWarningRequired (isVariable fixedFiveYearsRenegotiated capped : Bool) : Bool :=
  additionalAPRCRequired isVariable fixedFiveYearsRenegotiated && !capped

/-! ## Creditworthiness assessment (Art. 18) -/

/-- Art. 18: the findings about the creditor's assessment. -/
structure Assessment where
  /-- Art. 18(1): thorough, taking account of relevant factors. -/
  thorough : Bool
  /-- Art. 18(2): procedures and information documented and maintained. -/
  documented : Bool
  /-- Art. 18(5)(a): the obligations are likely to be met as required. -/
  likelyToMeetObligations : Bool
  /-- Art. 18(3): reliance predominantly on the property value or its expected increase. -/
  reliesOnPropertyValue : Bool := false
  /-- Art. 18(3): the purpose is to construct or renovate the property. -/
  constructOrRenovate : Bool := false
  deriving Repr, DecidableEq

/-- Art. 18(1) to (3): the assessment is a lawful one. -/
def Assessment.lawful (a : Assessment) : Bool :=
  a.thorough && a.documented && (!a.reliesOnPropertyValue || a.constructOrRenovate)

/-- Art. 18(5)(a): the creditor may make the credit available. -/
def mayGrant (a : Assessment) : Bool := a.lawful && a.likelyToMeetObligations

/-- Art. 18(4): the creditor may cancel or alter the agreement to the consumer's detriment
    because the assessment was incorrectly conducted only if the consumer knowingly withheld or
    falsified information. -/
def mayCancelForIncorrectAssessment (consumerKnowinglyWithheldOrFalsified : Bool) : Bool :=
  consumerKnowinglyWithheldOrFalsified

/-- Art. 18(6): a reassessment is required before a significant increase of the total amount of
    credit, unless the increase was envisaged in the original assessment. -/
def reassessmentRequired (significantIncrease envisaged : Bool) : Bool :=
  significantIncrease && !envisaged

/-- Art. 18(5)(a): a credit granted is one likely to be repaid. -/
theorem mayGrant_likely (a : Assessment) (h : mayGrant a = true) :
    a.likelyToMeetObligations = true := by
  simp only [mayGrant, Bool.and_eq_true] at h; exact h.2

/-- Art. 18(3): reliance on the property value bars the credit unless it is to construct or
    renovate. -/
theorem property_value_bars (a : Assessment) (h1 : a.reliesOnPropertyValue = true)
    (h2 : a.constructOrRenovate = false) : mayGrant a = false := by
  simp [mayGrant, Assessment.lawful, h1, h2]

/-! ## Foreign currency loans (Art. 23) and variable rates (Art. 24) -/

/-- Art. 23(1): the regulatory framework protects the consumer by a right to convert or by
    other arrangements limiting exchange rate risk. -/
def fxFrameworkAdequate (rightToConvert otherArrangements : Bool) : Bool :=
  rightToConvert || otherArrangements

/-- Art. 23(2): the alternative currency: the currency of income or assets at the most recent
    creditworthiness assessment, or of the Member State of residence at conclusion or now (as
    available under national law or the agreement). -/
def alternativeCurrencyAllowed (incomeCcy residenceAtConclusion residenceNow : String)
    (incomeOption residenceOption : Bool) (target : String) : Bool :=
  (incomeOption && target == incomeCcy) ||
    (residenceOption && (target == residenceAtConclusion || target == residenceNow))

/-- Art. 23(3): the conversion rate: the market rate on the day of application, unless the
    agreement specifies otherwise. -/
def conversionRate (marketRateOnApplication : Nat) (agreedRate : Option Nat) : Nat :=
  agreedRate.getD marketRateOnApplication

/-- Art. 23(4): a warning is due when the value (outstanding amount or instalment, in the
    national currency) varies by more than 20 % from its value at the exchange rate at
    conclusion. -/
def warningDue (reference current : Nat) : Bool :=
  decide (120 * reference < 100 * current) || decide (100 * current < 80 * reference)

/-- Art. 23(4): the warning trigger expressed with the exchange rates (national currency per
    unit of the credit currency, any fixed scale) for an amount in the credit currency. -/
def warningDueRates (amount rateAtConclusion rateNow : Nat) : Bool :=
  warningDue (amount * rateAtConclusion) (amount * rateNow)

/-- Art. 23(6): the ESIS must illustrate a 20 % fluctuation unless the agreement limits the
    exchange rate risk to a fluctuation of less than 20 % (`capPercent`). -/
def illustrationRequired (capPercent : Option Nat) : Bool :=
  match capPercent with
  | none => true
  | some c => decide (20 ≤ c)

/-- Art. 23(4): a rise of more than 20 % triggers the warning. -/
theorem warning_of_rise (r c : Nat) (h : 120 * r < 100 * c) : warningDue r c = true := by
  simp [warningDue, h]

/-- Art. 23(4): within 20 % either way, no warning is required. -/
theorem no_warning_within (r c : Nat) (h1 : 100 * c ≤ 120 * r) (h2 : 80 * r ≤ 100 * c) :
    warningDue r c = false := by
  have : ¬ 120 * r < 100 * c := by omega
  have : ¬ 100 * c < 80 * r := by omega
  simp [warningDue, *]

/-- Art. 23(4): counterexample to a "20 % or more" reading: exactly 20 % does not trigger the
    warning, 20.1 % does. -/
theorem warning_threshold : warningDue 1000 1200 = false ∧ warningDue 1000 1201 = true := by
  decide

/-- Art. 23(4): the trigger depends only on the exchange rate movement, not on the amount. -/
theorem warningDueRates_amount (a r0 r1 : Nat) (ha : 0 < a) :
    warningDueRates a r0 r1 = warningDue r0 r1 := by
  have e1 : 120 * (a * r0) = a * (120 * r0) := by rw [Nat.mul_left_comm]
  have e2 : 100 * (a * r1) = a * (100 * r1) := by rw [Nat.mul_left_comm]
  have e3 : 80 * (a * r0) = a * (80 * r0) := by rw [Nat.mul_left_comm]
  simp only [warningDueRates, warningDue, e1, e2, e3, Nat.mul_lt_mul_left ha]

/-- Art. 24: the index or reference rate of a variable rate credit. -/
structure Index where
  /-- Art. 24(a): clear. -/
  clear : Bool
  /-- Art. 24(a): accessible. -/
  accessible : Bool
  /-- Art. 24(a): objective. -/
  objective : Bool
  /-- Art. 24(a): verifiable by the parties and the competent authorities. -/
  verifiable : Bool
  /-- Art. 24(b): historical records kept by the provider or the creditor. -/
  recordsKept : Bool
  deriving Repr, DecidableEq

/-- Art. 24: the index meets the requirements for a variable rate credit. -/
def Index.compliant (i : Index) : Bool :=
  i.clear && i.accessible && i.objective && i.verifiable && i.recordsKept

/-! ## Early repayment (Art. 25) -/

/-- Art. 25(3): the national rules on compensation for early repayment. -/
structure CompensationRule where
  /-- Art. 25(3): the Member State allows compensation at all. -/
  allowed : Bool
  /-- Art. 25(3): optional maximum level (cents). -/
  cap : Option Nat := none
  /-- Art. 25(3): optional period (months from conclusion) during which compensation is allowed. -/
  periodMonths : Option Nat := none
  deriving Repr, DecidableEq

/-- Art. 25(1): the reduction of the total cost: interest and costs for the remaining duration,
    pro rata to the part repaid (`repaid` out of `outstanding`). -/
def costReduction (remainingInterestAndCosts repaid outstanding : Nat) : Nat :=
  if outstanding = 0 then 0 else remainingInterestAndCosts * min repaid outstanding / outstanding

/-- Art. 25(3): the compensation is due within the national period, if there is one. -/
def withinCompensationPeriod (r : CompensationRule) (monthsSinceConclusion : Nat) : Bool :=
  match r.periodMonths with
  | none => true
  | some m => decide (monthsSinceConclusion < m)

/-- Art. 25(3): the national cap, if there is one. -/
def applyCap (cap : Option Nat) (x : Nat) : Nat :=
  match cap with
  | none => x
  | some c => min x c

/-- Art. 25(3): the compensation the creditor may charge (cents): only if allowed and justified,
    within the national period; never more than the claim, the creditor's financial loss or the
    national cap. -/
def compensation (r : CompensationRule) (justified : Bool) (monthsSinceConclusion claimed loss : Nat) :
    Nat :=
  if r.allowed && justified && withinCompensationPeriod r monthsSinceConclusion then
    applyCap r.cap (min claimed loss)
  else 0

/-- Helper for Art. 25(3): the cap only lowers the amount. -/
theorem applyCap_le (cap : Option Nat) (x : Nat) : applyCap cap x ≤ x := by
  cases cap with
  | none => exact Nat.le_refl _
  | some c => exact Nat.min_le_left _ _

/-- Art. 25(5): the right of early repayment, where the Member State requires a legitimate
    interest during a fixed rate period. -/
def mayRepayEarly (legitimateInterestRequired inFixedRatePeriod legitimateInterest : Bool) : Bool :=
  !(legitimateInterestRequired && inFixedRatePeriod) || legitimateInterest

/-- Art. 25(3): the compensation never exceeds the creditor's financial loss. -/
theorem compensation_le_loss (r : CompensationRule) (j : Bool) (m c l : Nat) :
    compensation r j m c l ≤ l := by
  unfold compensation
  split
  · exact Nat.le_trans (applyCap_le _ _) (Nat.min_le_right _ _)
  · exact Nat.zero_le _

/-- Art. 25(3): the compensation never exceeds the national cap. -/
theorem compensation_le_cap (r : CompensationRule) (j : Bool) (m c l k : Nat)
    (hk : r.cap = some k) : compensation r j m c l ≤ k := by
  unfold compensation applyCap
  rw [hk]
  split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

/-- Art. 25(3): without national permission or justification there is no compensation. -/
theorem compensation_zero (r : CompensationRule) (j : Bool) (m c l : Nat)
    (h : r.allowed = false ∨ j = false) : compensation r j m c l = 0 := by
  unfold compensation
  rcases h with h | h <;> simp [h]

/-- Art. 25(1): the reduction never exceeds the remaining interest and costs. -/
theorem costReduction_le (i r o : Nat) : costReduction i r o ≤ i := by
  unfold costReduction
  split
  · omega
  · apply Nat.div_le_of_le_mul
    have := Nat.min_le_right r o
    rw [Nat.mul_comm o i]
    exact Nat.mul_le_mul_left i this

/-- Art. 25(1): full repayment gives the full reduction. -/
theorem costReduction_full (i o : Nat) (h : 0 < o) : costReduction i o o = i := by
  unfold costReduction
  have : o ≠ 0 := by omega
  simp [this, Nat.mul_div_cancel _ h]

/-! ## Arrears and foreclosure (Art. 28) -/

/-- Art. 28(1): forbearance measures listed in points (a) and (b)(i) to (viii). -/
inductive Forbearance where
  /-- (a) total or partial refinancing. -/
  | refinancing
  /-- (b)(i) extending the term. -/
  | extendTerm
  /-- (b)(ii) changing the type of credit agreement. -/
  | changeType
  /-- (b)(iii) deferring all or part of the instalments. -/
  | deferPayment
  /-- (b)(iv) changing the interest rate. -/
  | changeRate
  /-- (b)(v) payment holiday. -/
  | paymentHoliday
  /-- (b)(vi) partial repayments. -/
  | partialRepayments
  /-- (b)(vii) currency conversions. -/
  | currencyConversion
  /-- (b)(viii) partial forgiveness and debt consolidation. -/
  | partialForgiveness
  deriving DecidableEq, Repr

/-- Art. 28(1): the measures listed (non-exhaustive, and not all mandatory, Art. 28(1a)). -/
def forbearanceList : List Forbearance :=
  [.refinancing, .extendTerm, .changeType, .deferPayment, .changeRate, .paymentHoliday,
    .partialRepayments, .currencyConversion, .partialForgiveness]

/-- Art. 28(2): a default charge is admissible where the Member State limits charges to the
    creditor's costs. -/
def defaultChargeAdmissible (costLimitRule : Bool) (charge costs : Nat) : Bool :=
  !costLimitRule || decide (charge ≤ costs)

/-- Art. 28(3): additional default charges, where allowed, are capped by the Member State. -/
def additionalCharge (allowed : Bool) (cap claimed : Nat) : Nat :=
  if allowed then min claimed cap else 0

/-- Art. 28(4) and (5): debt remaining after the security is returned or sold: none where the
    parties agreed that the return or the proceeds suffice; otherwise the debt less proceeds. -/
def residualDebt (debt proceeds : Nat) (agreedSufficient : Bool) : Nat :=
  if agreedSufficient then 0 else debt - proceeds

/-- Art. 28(3): additional charges never exceed the cap. -/
theorem additionalCharge_le_cap (a : Bool) (k c : Nat) : additionalCharge a k c ≤ k := by
  unfold additionalCharge; split <;> omega

/-- Art. 28(4): an agreement that the security suffices extinguishes the debt. -/
theorem residualDebt_agreed (d p : Nat) : residualDebt d p true = 0 := rfl

/-- Art. 28(5): the residual debt never exceeds the debt and falls as the price obtained rises
    (the reason for the best efforts price). -/
theorem residualDebt_antitone (d p q : Nat) (b : Bool) (h : p ≤ q) :
    residualDebt d q b ≤ residualDebt d p b ∧ residualDebt d p b ≤ d := by
  unfold residualDebt; split <;> omega

/-- Art. 28(1): nine measures are listed. -/
theorem forbearanceList_length : forbearanceList.length = 9 := rfl

/-! ## Non-vacuity -/

/-- Art. 3(1)(a) and (b): a realistic in-scope credit, a 2024 mortgage to buy a home. -/
def homeLoan : Credit :=
  { securedOnResidential := true, purposeLandOrBuilding := true, concluded := ⟨2024, 4, 15⟩ }

/-- Non-vacuity witness for Arts. 3 and 14: a home loan is in scope, the ESIS rules apply, and a
    German-style 14-day withdrawal period is valid. -/
theorem nonvacuous : inScope {} homeLoan = true ∧ esisApplies {} homeLoan = true ∧
    (NationalPeriod.valid ⟨0, 14, 0⟩) = true ∧ mayGrant ⟨true, true, true, false, false⟩ = true := by
  decide

/-! ### Art. 49 of 32014L0017: entry into force -/

/-- Art. 49 of 32014L0017: publication in the Official Journal on 28 February 2014. -/
def art49Publication : EuLaw.Time.Date := ⟨2014, 2, 28⟩

/-- Art. 49 of 32014L0017: entry into force on the twentieth day following its publication, that is 20 March 2014. -/
def art49EntryIntoForce : EuLaw.Time.Date := ⟨2014, 3, 20⟩

/-- Art. 50 of 32014L0017: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art50Addressees : List String := ["Member States"]

end EuLaw.Consumer.MortgageCredit
