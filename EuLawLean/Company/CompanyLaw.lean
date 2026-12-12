import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments

/-!
# Company law: Directive (EU) 2017/1132 and Directive 2009/102/EC

## Sources and status on 10 December 2026

* Directive (EU) 2017/1132 relating to certain aspects of company law (codification), OJ L 169,
  30.6.2017, p. 46. Latest consolidated version in CELLAR: 02017L1132-20220812. Amended by:
  - Directive (EU) 2019/1151 (digitalisation: online formation, online registration of branches,
    online filing, disqualified directors), transposition by 1 August 2021 (Art. 2(1)), Art. 13i,
    13j(2) and 16(6) by 1 August 2023 (Art. 2(2)), optional one-year extension (Art. 2(3));
  - Directive (EU) 2019/1023 (restructuring), new Art. 84(4);
  - Directive (EU) 2019/2121 (cross-border conversions, mergers and divisions, Arts. 86a to 86t,
    118 to 134, 160a to 160u), transposition by 31 January 2023 (Art. 3(1));
  - Regulation (EU) 2021/23 (CCP recovery and resolution), Arts. 84(3), 86a(3), 86a(4), 160a;
  - Directive (EU) 2025/1 (insurance recovery and resolution), Art. 91: Art. 84(3) also covers
    Title III of that Directive; Member States apply it from 30 January 2027 (Art. 100(1));
  - Directive (EU) 2025/25 (digital tools, OJ L, 2025/25, 10.1.2025): EU Company Certificate
    (Art. 16b), digital EU power of attorney (Art. 16c), exemption from legalisation (Art. 16d),
    contact points (Art. 16e), up-to-date registers (Art. 15), partnerships (Annex IIB, Art. 14a),
    deletion of the 10-working-day rule of Art. 28a(5) first subparagraph. Transposition by
    31 July 2027, application from 31 July 2028 (Art. 4(1), (2)); Art. 19(2)(i) and 19b from
    1 August 2029 (Art. 4(3)). Not yet consolidated in force (no consolidated version after
    20220812 other than future-dated ones).
  The Directive is in force on 10 December 2026. The 2025/25 rules are adopted but not yet
  applicable: both regimes are modelled and selected by date.
* Directive 2009/102/EC on single-member private limited liability companies (codified), OJ L 258,
  1.10.2009, p. 20, as amended by Directive 2013/24/EU (Croatia) and, for Art. 3 from 31 July 2028,
  by Directive (EU) 2025/25, Art. 1 (consolidated versions 02009L0102-20130701 and, future-dated,
  02009L0102-20280731). In force.
* Pending, not modelled: the EU Inc. proposal (28th regime), procedure 2026/0074(COD),
  proposed on 18 March 2026.

## Corrections to the brief

* Directive "2025/25" is a 2024 act (adopted 19 December 2024, published 10 January 2025); it is
  adopted, but applies only from 31 July 2028.
* The brief's "3 months for creditor safeguards" is the period within which dissatisfied
  creditors may apply to the authority (Arts. 86j(1), 126b(1), 160j(1)), counted from the
  disclosure of the draft terms, not from the meeting.
* Art. 45 sets a floor (not less than EUR 25 000); Member States may require more.

## Assumptions

* Day numbers are those of `EuLaw.Time.Calendar`. Periods running forward from an event (one
  month after the meeting, three months from disclosure, two years, four years) are computed with
  Regulation 1182/71 (Art. 3(2)(c), 3(4)), applied by analogy since they are national periods
  transposing the Directive. Public holidays are a parameter.
* "At least n months before the meeting" is read as: the period of n months running from the
  disclosure ends on or before the day of the meeting (`atLeastMonthsBefore`). Art. 3(4) of
  1182/71 does not lengthen it (it never shortens a requirement to act early).
* "At the latest five working days before the meeting" (Arts. 86g(1)(b), 123(1)(b), 160g(1)(b)):
  a comment sent on day `c` is in time if the fifth working day after `c` is not after the day
  of the meeting.
* "Within n working days from" a day: the n-th working day after that day (`addWorkingDays`).
* Fractions are compared with exact `Nat` cross-multiplication; no rounding is involved except in
  `preEmptiveEntitlement`, which rounds down (fractions of shares are a matter of national law).
* Arts. 86l(2), 133(2), 160l(2): "where the law ... does not (a) ...; or (b) ..." is read as
  "does not provide (a), or does not provide (b)" (the reading of Art. 16(2) of Directive 2005/56
  and of the Commission's guidance), so negotiations are triggered unless the destination law
  provides both.
* National figures (minimum capital, serious-loss thresholds) are illustrative, taken from
  national law (AktG, Code de commerce, Codice civile, LSC), and are parameters, not EU law.
-/

namespace EuLaw.Company.CompanyLaw

open EuLaw.Time EuLaw.Time.Reg1182_71

/-- Working days, from `EuLaw.Institutions.AccessToDocuments`. -/
abbrev addWorkingDays := EuLaw.Institutions.AccessToDocuments.addWorkingDays

/-- "At least `n` months before `meeting`": a period of `n` months from `d` ends no later than
    the day of the meeting. -/
def atLeastMonthsBefore (n : Nat) (d meeting : Date) : Bool :=
  decide ((d.addMonths n).toDays ≤ meeting.toDays)

/-- An earlier disclosure is still in time. -/
theorem atLeastMonthsBefore_of_le {a b meeting : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b)
    (n : Nat) (hb' : atLeastMonthsBefore n b meeting = true) :
    atLeastMonthsBefore n a meeting = true := by
  have hm : (a.addMonths n).toDays ≤ (b.addMonths n).toDays := Date.addMonths_mono ha hb h n
  simp only [atLeastMonthsBefore, decide_eq_true_eq] at *
  omega

/-- "At least six weeks before `meeting`" (Arts. 86e(6), 124(6), 160e(6)). -/
def atLeastSixWeeksBefore (d meeting : Date) : Bool := decide (d.toDays + 42 ≤ meeting.toDays)

/-! ## Versions by date -/

/-- Dates from which Member States must apply the successive amendments. -/
def d2019_1151 : Date := ⟨2021, 8, 1⟩
/-- Directive 2019/1151, Art. 2(2): Art. 13i, 13j(2), 16(6). -/
def d2019_1151_late : Date := ⟨2023, 8, 1⟩
/-- Directive 2019/2121, Art. 3(1). -/
def d2019_2121 : Date := ⟨2023, 1, 31⟩
/-- Directive 2025/1, Art. 100(1) second subparagraph. -/
def d2025_1 : Date := ⟨2027, 1, 30⟩
/-- Directive 2025/25, Art. 4(2). -/
def d2025_25 : Date := ⟨2028, 7, 31⟩
/-- Directive 2025/25, Art. 4(3): Art. 19(2)(i) and Art. 19b. -/
def d2025_25_late : Date := ⟨2029, 8, 1⟩

/-- The successive regimes of Directive 2017/1132 that Member States must apply. -/
inductive Version where
  /-- Codified text as adopted in 2017. -/
  | codified2017
  /-- With the digitalisation Directive 2019/1151 (from 1 August 2021). -/
  | digital2019
  /-- With the mobility Directive 2019/2121 (from 31 January 2023). -/
  | mobility2023
  /-- With the insurance resolution amendment of Art. 84(3) (from 30 January 2027). -/
  | insurance2027
  /-- With the digital tools Directive 2025/25 (from 31 July 2028). -/
  | digitalTools2028
  deriving DecidableEq, Repr

/-- 1 if day `n` is on or after threshold `t`. -/
def stepAt (t n : Nat) : Nat := if t ≤ n then 1 else 0

theorem stepAt_mono (t : Nat) {a b : Nat} (h : a ≤ b) : stepAt t a ≤ stepAt t b := by
  unfold stepAt; split <;> split <;> omega

/-- Rank of the regime applicable on day `n`. -/
def rankOfDay (n : Nat) : Nat :=
  stepAt d2019_1151.toDays n + stepAt d2019_2121.toDays n + stepAt d2025_1.toDays n
    + stepAt d2025_25.toDays n

/-- The regime with a given rank. -/
def Version.ofRank : Nat → Version
  | 0 => .codified2017
  | 1 => .digital2019
  | 2 => .mobility2023
  | 3 => .insurance2027
  | _ => .digitalTools2028

/-- The regime that Member States must apply on a date. -/
def versionOn (d : Date) : Version := Version.ofRank (rankOfDay d.toDays)

/-- The regimes only move forward in time. -/
theorem rankOfDay_mono {a b : Nat} (h : a ≤ b) : rankOfDay a ≤ rankOfDay b := by
  unfold rankOfDay
  have := stepAt_mono d2019_1151.toDays h
  have := stepAt_mono d2019_2121.toDays h
  have := stepAt_mono d2025_1.toDays h
  have := stepAt_mono d2025_25.toDays h
  omega

/-- On 10 December 2026 the 2019/2121 regime applies, the 2025 amendments do not yet. -/
theorem version_2026_12_10 : versionOn ⟨2026, 12, 10⟩ = .mobility2023 := by decide

/-- Directive 2025/25 applies from 31 July 2028. -/
theorem version_2028_07_31 : versionOn ⟨2028, 7, 31⟩ = .digitalTools2028 := by decide

/-- Whether the rules of Directive 2025/25 apply on a date. -/
def digitalToolsApply (d : Date) : Bool := decide (d2025_25.toDays ≤ d.toDays)

/-! ## Online formation, branches and registers (Title I, Chapter III) -/

/-- Art. 13g(7): who forms the company and how. -/
structure Formation where
  /-- Formed exclusively by natural persons. -/
  onlyNaturalPersons : Bool
  /-- Using the templates of Art. 13h. -/
  usesTemplates : Bool
  deriving DecidableEq, Repr

/-- Art. 13g(7): five working days for natural persons using templates, ten otherwise. -/
def Formation.workingDays (f : Formation) : Nat :=
  if f.onlyNaturalPersons && f.usesTemplates then 5 else 10

/-- Art. 13g(7): the online formation is completed within the working days counted from the later
    of (a) completion of all formalities and (b) payment of the fee or of the capital. -/
def formationDeadline (hol : List Date) (f : Formation) (formalities payment : Date) : Nat :=
  addWorkingDays hol (max formalities.toDays payment.toDays) f.workingDays

/-- The fast track is never slower than the general one. -/
theorem formation_fastTrack_le (hol : List Date) (formalities payment : Date) :
    formationDeadline hol ⟨true, true⟩ formalities payment
      ≤ formationDeadline hol ⟨false, true⟩ formalities payment :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays_mono hol _ (by decide)

/-- The deadline never runs before the later of the two starting events. -/
theorem formationDeadline_ge (hol : List Date) (f : Formation) (formalities payment : Date) :
    max formalities.toDays payment.toDays + f.workingDays
      ≤ formationDeadline hol f formalities payment :=
  EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol _ _

/-- A late payment postpones the deadline. -/
theorem formationDeadline_mono_payment (hol : List Date) (f : Formation) (formalities : Date)
    {p q : Date} (h : p.toDays ≤ q.toDays) :
    formationDeadline hol f formalities p ≤ formationDeadline hol f formalities q :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays_mono_start hol (by omega) _

/-- The deadline is always a working day. -/
theorem formationDeadline_isWorking (hol : List Date) (f : Formation) (formalities payment : Date) :
    isWorkingDay hol (formationDeadline hol f formalities payment) = true := by
  unfold formationDeadline Formation.workingDays
  split
  · exact EuLaw.Institutions.AccessToDocuments.addWorkingDays_isWorking hol _ 4
  · exact EuLaw.Institutions.AccessToDocuments.addWorkingDays_isWorking hol _ 9

/-- Art. 28a(5) first subparagraph (until 30 July 2028): online registration of a branch within
    10 working days of the completion of all formalities. Deleted by Directive 2025/25, Art. 2(31)
    (the documents are then retrieved through the interconnection of registers, Art. 28a(5a)).
    `none` when the rule no longer applies. -/
def branchDeadline (hol : List Date) (completion : Date) : Option Nat :=
  if digitalToolsApply completion then none else some (addWorkingDays hol completion.toDays 10)

/-- Art. 15. Before 31 July 2028 (Art. 15(1)): changes are entered and disclosed "normally within
    21 days" of receipt of the complete documentation. From 31 July 2028 (Art. 15(2)(b) as
    replaced by Directive 2025/25): within 10 working days of completion of the formalities,
    exceptionally extended by 5 working days. -/
def registerEntryDeadline (hol : List Date) (completion : Date) (exceptional : Bool) : Nat :=
  if digitalToolsApply completion then
    addWorkingDays hol completion.toDays (if exceptional then 15 else 10)
  else periodEnd hol completion (.days 21)

/-- Art. 15(2)(a) as replaced by Directive 2025/25: changes are filed within 15 working days of
    the date on which they were made (not for accounting documents). -/
def filingDeadline (hol : List Date) (change : Date) : Nat := addWorkingDays hol change.toDays 15

/-- Under the 2025/25 regime the exceptional extension never shortens the deadline. -/
theorem registerEntry_exceptional_ge (hol : List Date) (completion : Date) :
    registerEntryDeadline hol completion false ≤ registerEntryDeadline hol completion true := by
  unfold registerEntryDeadline
  split
  · exact EuLaw.Institutions.AccessToDocuments.addWorkingDays_mono hol _ (by decide)
  · exact Nat.le_refl _

/-- Art. 16e(3) (from 31 July 2028): contact points reply within 5 working days. -/
def contactPointDeadline (hol : List Date) (request : Date) : Nat :=
  addWorkingDays hol request.toDays 5

/-- Art. 16b(5) (from 31 July 2028): each company can obtain its EU Company Certificate free of
    charge at least once per calendar year. -/
def certificateChargeOk (freeThisYear : Nat) (seriousPrejudice charged : Bool) : Bool :=
  !charged || (seriousPrejudice && freeThisYear ≥ 1)

/-! ## Capital of public limited liability companies (Title I, Chapter IV) -/

/-- Art. 45(1): the minimum subscribed capital, in euro. -/
def minimumCapital : Nat := 25000

/-- Art. 45(1) is a floor: a national minimum is valid if it is at least EUR 25 000. -/
def nationalMinimumValid (m : Nat) : Bool := decide (minimumCapital ≤ m)

/-- Illustrative national minima for public limited liability companies (national law). -/
def nationalMinimum : String → Option Nat
  | "DE" => some 50000  -- AktG, s. 7
  | "FR" => some 37000  -- Code de commerce, Art. L224-2
  | "IT" => some 50000  -- Codice civile, Art. 2327
  | "ES" => some 60000  -- Ley de Sociedades de Capital, Art. 4(3)
  | "AT" => some 70000  -- AktG, s. 7
  | _ => none

/-- Art. 45(1): incorporation requires subscribed capital of at least the national minimum. -/
def capitalSufficient (nationalMin subscribed : Nat) : Bool :=
  decide (max minimumCapital nationalMin ≤ subscribed)

/-- Whatever the national minimum, capital below EUR 25 000 never suffices. -/
theorem capital_below_floor (nationalMin subscribed : Nat) (h : subscribed < 25000) :
    capitalSufficient nationalMin subscribed = false := by
  unfold capitalSufficient minimumCapital
  exact decide_eq_false (Nat.not_le.2 (Nat.lt_of_lt_of_le h (Nat.le_max_left _ _)))

/-- Art. 48 first paragraph and Art. 69: shares issued for consideration are paid up to at least
    25 % of their nominal value (or accountable par); Art. 69: any premium in full. -/
def paidUpOk (nominal paid premium paidPremium : Nat) : Bool :=
  decide (nominal ≤ 4 * paid) && decide (premium ≤ paidPremium)

/-- Art. 48 second paragraph and Art. 70(1): consideration other than in cash is transferred in
    full within five years of incorporation (or of the decision to increase capital). -/
def inKindTransferDeadline (hol : List Date) (start : Date) : Nat := periodEnd hol start (.years 5)

/-- Art. 49(4): the option to dispense with the experts' report requires that at least 90 % of the
    nominal value of all the shares be issued to companies for consideration other than in cash,
    plus the conditions (a) to (f). -/
structure Art49_4 where
  nominalToCompaniesInKind : Nat
  totalNominal : Nat
  foundersAgreed : Bool
  agreementPublished : Bool
  /-- (c) undistributable reserves of the contributing companies, at least the nominal value. -/
  contributorReserves : Nat
  /-- (d), (e) guarantee given and published. -/
  guaranteePublished : Bool
  /-- (f) sum placed in a reserve for three years after publication of the accounts. -/
  reserveBlocked : Bool
  deriving Repr

/-- Art. 49(4): the experts' report may be dispensed with. -/
def Art49_4.exempt (a : Art49_4) : Bool :=
  decide (9 * a.totalNominal ≤ 10 * a.nominalToCompaniesInKind)
    && a.foundersAgreed && a.agreementPublished
    && decide (a.nominalToCompaniesInKind ≤ a.contributorReserves)
    && a.guaranteePublished && a.reserveBlocked

/-- Art. 50(2)(a): a fair value opinion may replace the experts' report if it is determined for a
    date not more than six months before the effective date of the contribution. -/
def fairValueRecent (valuation contribution : Date) : Bool :=
  decide (valuation.toDays ≤ contribution.toDays)
    && decide (contribution.toDays ≤ (valuation.addMonths 6).toDays)

/-- Art. 50(2) fourth subparagraph: shareholders holding at least 5 % of the subscribed capital
    may demand a valuation by an independent expert. -/
def canDemandValuation (holding subscribed : Nat) : Bool := decide (subscribed ≤ 20 * holding)

/-- Art. 51(1): the declaration is published within one month of the effective date. -/
def declarationDeadline (hol : List Date) (effective : Date) : Nat :=
  periodEnd hol effective (.months 1)

/-- Art. 52(1): the national period is at least two years. -/
def art52PeriodValid (years : Nat) : Bool := decide (2 ≤ years)

/-- Art. 52: an acquisition after incorporation that must be examined by experts, published and
    approved by the general meeting. -/
structure Acquisition where
  /-- Within the national period after incorporation. -/
  withinPeriod : Bool
  /-- From a founder (point (i) of Art. 4), or any person if national law so extends. -/
  fromFounder : Bool
  consideration : Nat
  subscribedCapital : Nat
  /-- Art. 52(2): normal course of business, under the supervision of an authority, or on a stock
      exchange. -/
  exempted : Bool
  deriving Repr

/-- Art. 52(1): consideration of not less than one tenth of the subscribed capital. -/
def Acquisition.needsApproval (a : Acquisition) : Bool :=
  a.withinPeriod && a.fromFounder && !a.exempted
    && decide (a.subscribedCapital ≤ 10 * a.consideration)

/-! ### Distributions (Arts. 56 and 57) -/

/-- Figures of the annual accounts of the last financial year, in euro. -/
structure Accounts where
  netAssets : Nat
  subscribedCapital : Nat
  /-- Art. 56(2): uncalled capital not shown among the assets. -/
  uncalledNotShown : Nat
  /-- Reserves which may not be distributed under the law or the statutes. -/
  undistributableReserves : Nat
  profitOfYear : Nat
  profitsBroughtForward : Nat
  reservesAvailable : Nat
  lossesBroughtForward : Nat
  toReserve : Nat
  deriving Repr

/-- Art. 56(1), (2): the net asset floor. -/
def Accounts.floor (a : Accounts) : Nat :=
  (a.subscribedCapital - a.uncalledNotShown) + a.undistributableReserves

/-- Art. 56(3): the maximum distributable amount (0 if negative). -/
def Accounts.distributable (a : Accounts) : Nat :=
  a.profitOfYear + a.profitsBroughtForward + a.reservesAvailable
    - (a.lossesBroughtForward + a.toReserve)

/-- Art. 56(1) and (3): a distribution is lawful if net assets stay at or above the floor and the
    amount does not exceed the distributable amount. -/
def Accounts.lawful (a : Accounts) (amount : Nat) : Bool :=
  decide (a.floor + amount ≤ a.netAssets) && decide (amount ≤ a.distributable)

/-- A smaller distribution than a lawful one is lawful. -/
theorem Accounts.lawful_of_le (a : Accounts) {x y : Nat} (h : x ≤ y) (hy : a.lawful y = true) :
    a.lawful x = true := by
  simp only [Accounts.lawful, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- No distribution at all is possible when net assets are already below the floor. -/
theorem Accounts.no_distribution_below_floor (a : Accounts) (h : a.netAssets < a.floor)
    (amount : Nat) : a.lawful amount = false := by
  simp only [Accounts.lawful, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  left; omega

/-- Art. 56(1) and (3) are independent: profits do not cure a capital shortfall. A company with
    distributable profits of 100 but net assets of 90 below a floor of 100 cannot distribute. -/
theorem profits_do_not_cure_shortfall :
    (⟨90, 100, 0, 0, 100, 0, 0, 0, 0⟩ : Accounts).lawful 1 = false := by decide

/-- Art. 56(7)(b): investment companies with fixed capital whose net assets are below the floor
    may still distribute if total assets stay at least one and a half times their liabilities. -/
def investmentCompanyMayDistribute (totalAssets liabilities amount : Nat) : Bool :=
  decide (amount ≤ totalAssets) && decide (3 * liabilities ≤ 2 * (totalAssets - amount))

/-- Art. 57: an unlawful distribution must be returned by a shareholder who knew of the
    irregularity or could not have been unaware of it. -/
def mustReturn (lawful knew couldNotBeUnaware : Bool) : Bool :=
  !lawful && (knew || couldNotBeUnaware)

/-! ### Serious loss of capital (Art. 58) -/

/-- A national threshold for a serious loss, as a fraction `num / den` of subscribed capital. -/
structure LossThreshold where
  num : Nat
  den : Nat
  deriving DecidableEq, Repr

/-- Art. 58(2): the threshold may not be set higher than half the subscribed capital. -/
def LossThreshold.valid (t : LossThreshold) : Bool := decide (0 < t.den) && decide (2 * t.num ≤ t.den)

/-- Art. 58(1): a general meeting must be called when the loss reaches the threshold. -/
def LossThreshold.triggered (t : LossThreshold) (loss subscribed : Nat) : Bool :=
  decide (t.num * subscribed ≤ t.den * loss)

/-- Illustrative national thresholds: Germany (AktG s. 92: loss of half the capital), France
    (Art. L225-248: equity below half the capital), Italy (Art. 2446 c.c.: loss over a third). -/
def lossThreshold : String → Option LossThreshold
  | "DE" => some ⟨1, 2⟩
  | "FR" => some ⟨1, 2⟩
  | "IT" => some ⟨1, 3⟩
  | _ => none

/-- Under every valid national threshold, a loss of half the subscribed capital requires the
    general meeting of Art. 58. -/
theorem half_loss_triggers (t : LossThreshold) (hv : t.valid = true) {loss subscribed : Nat}
    (h : subscribed ≤ 2 * loss) : t.triggered loss subscribed = true := by
  simp only [LossThreshold.valid, LossThreshold.triggered, Bool.and_eq_true,
    decide_eq_true_eq] at *
  calc t.num * subscribed ≤ t.num * (2 * loss) := Nat.mul_le_mul_left _ h
    _ = (2 * t.num) * loss := by rw [← Nat.mul_assoc, Nat.mul_comm t.num 2]
    _ ≤ t.den * loss := Nat.mul_le_mul_right _ hv.2

/-- A threshold of 60 % would be unlawful. -/
theorem sixty_percent_invalid : (⟨3, 5⟩ : LossThreshold).valid = false := by decide

/-- Art. 84(3), (4): Art. 58(1) does not apply to resolution (Directive 2014/59, Regulation
    2021/23 and, from 30 January 2027, Directive 2025/1) nor, to the extent necessary, in preventive
    restructuring frameworks (Directive 2019/1023). -/
def art58Applies (inResolution inRestructuring : Bool) : Bool := !inResolution && !inRestructuring

/-! ### Own shares (Arts. 59 to 67) -/

/-- Art. 60(1)(a): the authorisation lasts at most five years. -/
def maxAuthorisationMonths : Nat := 60

/-- Art. 60(1) second subparagraph (a): a national cap on own shares may not be lower than 10 %
    of the subscribed capital (cap in per cent). -/
def ownSharesCapValid (capPercent : Nat) : Bool := decide (10 ≤ capPercent)

/-- A proposed acquisition of own shares. -/
structure OwnShareAcquisition where
  authorisationMonths : Nat
  fullyPaid : Bool
  /-- Net assets after the acquisition, including shares already held. -/
  netAssetsAfter : Nat
  /-- Art. 56(1), (2) floor. -/
  floor : Nat
  /-- Nominal value of all own shares held after the acquisition. -/
  heldNominal : Nat
  subscribedCapital : Nat
  deriving Repr

/-- Art. 60(1): conditions (a) to (c), with the optional national cap (`none` if not used). -/
def OwnShareAcquisition.lawful (a : OwnShareAcquisition) (cap : Option Nat) : Bool :=
  decide (a.authorisationMonths ≤ maxAuthorisationMonths) && a.fullyPaid
    && decide (a.floor ≤ a.netAssetsAfter)
    && (match cap with
        | none => true
        | some c => decide (100 * a.heldNominal ≤ c * a.subscribedCapital))

/-- Art. 60(3): shares acquired for employees are distributed within 12 months. -/
def employeeShareDeadline (hol : List Date) (acquisition : Date) : Nat :=
  periodEnd hol acquisition (.months 12)

/-- Art. 61(2): shares acquired under Art. 61(1)(b) to (g) are disposed of within three years,
    unless all own shares held do not exceed 10 % of the subscribed capital. -/
def mustDisposeWithinThreeYears (heldNominal subscribed : Nat) : Bool :=
  decide (subscribed < 10 * heldNominal)

/-- Art. 62: shares acquired unlawfully are disposed of within one year; Art. 61(2), (3): three
    years. Otherwise they are cancelled (Art. 61(3)). -/
def disposalDeadline (hol : List Date) (acquisition : Date) (unlawful : Bool) : Nat :=
  periodEnd hol acquisition (.years (if unlawful then 1 else 3))

/-- Art. 63(1)(a): voting rights attached to own shares are suspended; Art. 67(1): the same for
    shares held by a subsidiary. -/
def votingRights (ownShare : Bool) (votes : Nat) : Nat := if ownShare then 0 else votes

/-- Art. 64(4): aggregate financial assistance may not reduce net assets below the floor. -/
def financialAssistanceOk (netAssets floor aggregateAssistance : Nat) (gmApproved fairTerms : Bool) :
    Bool :=
  gmApproved && fairTerms && decide (floor + aggregateAssistance ≤ netAssets)

/-! ### Increase and reduction of capital (Arts. 68 to 83) -/

/-- Art. 68(2): an authorisation to increase capital lasts at most five years, renewable each
    time for at most five years. -/
def authorisedCapitalValid (renewalsInYears : List Nat) : Bool :=
  renewalsInYears.all (fun y => decide (y ≤ 5))

/-- Art. 72(1): pre-emptive entitlement, in proportion to the capital held (rounded down). -/
def preEmptiveEntitlement (newShares held total : Nat) : Nat := newShares * held / total

/-- The entitlement never exceeds the exact pro rata share. -/
theorem preEmptiveEntitlement_le (newShares held total : Nat) :
    preEmptiveEntitlement newShares held total * total ≤ newShares * held :=
  Nat.div_mul_le_self _ _

/-- A shareholder never receives more than the whole issue. -/
theorem preEmptiveEntitlement_le_issue {newShares held total : Nat} (h : held ≤ total) :
    preEmptiveEntitlement newShares held total ≤ newShares := by
  unfold preEmptiveEntitlement
  rcases Nat.eq_zero_or_pos total with h0 | hpos
  · subst h0; simp
  · exact (Nat.div_le_iff_le_mul_add_pred hpos).2
      (Nat.le_trans (Nat.mul_le_mul_left _ h)
        (by rw [Nat.mul_comm newShares total]; exact Nat.le_add_right _ _))

/-- Art. 72(3): the period for exercising the right of pre-emption is not less than 14 days from
    the publication of the offer (or dispatch of the letters). -/
def preEmptionPeriodOk (publication closing : Date) : Bool :=
  decide (publication.toDays + 14 ≤ closing.toDays)

/-- Art. 83: two thirds of the votes represented, or a simple majority if national law so
    provides and at least half the subscribed capital is represented. -/
def art83Majority (votesFor votesRepresented capitalRepresented subscribed : Nat)
    (simpleMajorityOption : Bool) : Bool :=
  decide (2 * votesRepresented ≤ 3 * votesFor)
    || (simpleMajorityOption && decide (subscribed ≤ 2 * capitalRepresented)
        && decide (votesRepresented < 2 * votesFor))

/-- A two-thirds vote always passes under Art. 83, whatever the national option. -/
theorem art83_two_thirds {f r c s : Nat} (opt : Bool) (h : 2 * r ≤ 3 * f) :
    art83Majority f r c s opt = true := by
  simp [art83Majority, h]

/-- The simple-majority option needs half the capital represented. -/
theorem art83_simple_needs_quorum :
    art83Majority 60 100 40 100 true = false ∧ art83Majority 60 100 50 100 true = true := by
  decide

/-- Art. 72(4): pre-emption may be restricted or withdrawn only by the general meeting (not by
    the statutes), on a written report, by an Art. 83 majority (or by the body empowered under
    Art. 72(5)). -/
def preEmptionRestrictionValid (byGeneralMeeting byStatutes reportPresented majority
    delegatedUnder72_5 : Bool) : Bool :=
  !byStatutes && reportPresented && ((byGeneralMeeting && majority) || delegatedUnder72_5)

/-- Art. 75: creditors with a claim antedating the publication of the reduction and not yet due
    have a right to security. -/
def creditorProtected (claim publication due : Date) (adequateSafeguards : Bool) : Bool :=
  decide (claim.toDays < publication.toDays) && decide (publication.toDays < due.toDays)
    && !adequateSafeguards

/-- Art. 76(1): Art. 75 may be disapplied to a reduction offsetting losses or funding a reserve
    of at most 10 % of the reduced capital. -/
def art76Available (reserveAfter reducedCapital : Nat) : Bool :=
  decide (10 * reserveAfter ≤ reducedCapital)

/-- Art. 77: capital may not be reduced below the minimum unless the reduction is conditional on
    a subsequent increase to at least the minimum. -/
def reductionValid (nationalMin reducedCapital : Nat) (conditionalOnIncrease : Bool) : Bool :=
  decide (max minimumCapital nationalMin ≤ reducedCapital) || conditionalOnIncrease

/-! ## Domestic mergers and divisions of public limited companies (Chapters I and III of
    Title II) -/

/-- Arts. 89, 90, 136, 155: the cash payment may not exceed 10 % of the nominal value of the
    shares issued, unless national law permits more (Arts. 116, 158). -/
def cashPaymentWithinTenPercent (cash nominalIssued : Nat) : Bool :=
  decide (10 * cash ≤ nominalIssued)

/-- Arts. 92, 97(1), 138, 143(1): publication of the draft terms and inspection of the documents
    at least one month before the general meeting. -/
def domesticDisclosureOk (publication inspection meeting : Date) : Bool :=
  atLeastMonthsBefore 1 publication meeting && atLeastMonthsBefore 1 inspection meeting

/-- Art. 93: two thirds of the votes represented; a simple majority if at least half the capital
    is represented and national law so provides (same structure as Art. 83). -/
def mergerApproved := art83Majority

/-- Art. 94(c), Art. 140(c): the minority entitled to call a meeting of the acquiring company may
    not be required to hold more than 5 %. -/
def minorityThresholdValid (percent : Nat) : Bool := decide (percent ≤ 5)

/-- Art. 94: the general meeting of the acquiring company is not required. -/
def acquiringMeetingDispensed (publicationOk inspectionOk minorityCalled : Bool) : Bool :=
  publicationOk && inspectionOk && !minorityCalled

/-- First day of the third month preceding a date (Art. 97(1)(c), Art. 143(1)(c)). -/
def firstDayThirdMonthBefore (d : Date) : Date :=
  let idx := d.year * 12 + (d.month - 1) - 3
  ⟨idx / 12, idx % 12 + 1, 1⟩

/-- Art. 97(1)(c): an accounting statement is needed if the last annual accounts relate to a
    financial year which ended more than six months before the draft terms. -/
def accountingStatementNeeded (yearEnd draftTerms : Date) : Bool :=
  decide ((yearEnd.addMonths 6).toDays < draftTerms.toDays)

/-- Art. 97(1)(c): the accounting statement is drawn up on a date not earlier than the first day
    of the third month preceding the draft terms. -/
def accountingStatementDateOk (statement draftTerms : Date) : Bool :=
  decide ((firstDayThirdMonthBefore draftTerms).toDays ≤ statement.toDays)
    && decide (statement.toDays ≤ draftTerms.toDays)

/-- Arts. 108(1)(c), 153(1)(c): nullity proceedings within six months of the merger or division
    becoming effective against the claimant; Arts. 108(1)(g), 153(1)(g): third-party opposition
    to a nullity judgment within six months of its publication. -/
def nullityDeadline (hol : List Date) (start : Date) : Nat := periodEnd hol start (.months 6)

/-- Simplified procedures: Art. 110 (100 % holding: no expert report, no management report, no
    acquiring-company meeting); Art. 113 (90 %: no acquiring-company meeting if the Art. 113
    conditions are met). Percentages of the voting securities held. -/
inductive MergerProcedure where
  | full
  | wholly_owned
  | ninetyPercent
  deriving DecidableEq, Repr

/-- The applicable procedure for a merger by acquisition. -/
def mergerProcedure (held total : Nat) : MergerProcedure :=
  if total ≤ held then .wholly_owned
  else if 9 * total ≤ 10 * held then .ninetyPercent
  else .full

/-! ## Cross-border operations (Chapters -I, II and IV of Title II) -/

/-- The three cross-border operations. -/
inductive Operation where
  | conversion
  | merger
  | division
  deriving DecidableEq, Repr

/-- Arts. 86a(3), (4), 120(3), (4), 160a(4), (5): situation of the company. -/
structure Situation where
  /-- Undertakings for collective investment (Arts. 86a(2), 120(2), 160a(3)). -/
  collectiveInvestment : Bool
  /-- In liquidation and has begun to distribute assets. -/
  distributingInLiquidation : Bool
  /-- Subject to resolution tools (Directive 2014/59, Regulation 2021/23). -/
  inResolution : Bool
  /-- Insolvency, preventive restructuring, other liquidation, crisis prevention measures. -/
  optionalExclusion : Bool
  deriving Repr

/-- Whether the Chapter applies; `msExcludes` is the Member State's use of its option. -/
def Situation.inScope (s : Situation) (msExcludes : Bool) : Bool :=
  !s.collectiveInvestment && !s.distributingInLiquidation && !s.inResolution
    && !(s.optionalExclusion && msExcludes)

/-- The pre-meeting timeline of a cross-border operation. -/
structure Timeline where
  /-- Disclosure of the draft terms and of the notice (Arts. 86g, 123, 160g). -/
  disclosure : Date
  /-- Management report available to members and employees (Arts. 86e, 124, 160e). -/
  managementReport : Date
  /-- Independent expert report available (Arts. 86f, 125, 160f). -/
  expertReport : Date
  /-- General meeting (Arts. 86h, 126, 160h). -/
  meeting : Date
  deriving Repr

/-- The pre-meeting requirements: disclosure and expert report at least one month before,
    management report at least six weeks before. A waiver by all members of the expert report
    (Arts. 86f(3), 125(3), 160f(3)) and of the members' section of the management report removes
    the corresponding check. -/
def Timeline.ok (t : Timeline) (expertWaived reportNotRequired : Bool) : Bool :=
  atLeastMonthsBefore 1 t.disclosure t.meeting
    && (expertWaived || atLeastMonthsBefore 1 t.expertReport t.meeting)
    && (reportNotRequired || atLeastSixWeeksBefore t.managementReport t.meeting)

/-- Arts. 86g(1)(b), 123(1)(b), 160g(1)(b): comments may be submitted at the latest five
    working days before the meeting. -/
def commentInTime (hol : List Date) (comment meeting : Date) : Bool :=
  decide (addWorkingDays hol comment.toDays 5 ≤ meeting.toDays)

/-- A national approval threshold `num / den` of the votes represented. -/
structure Threshold where
  num : Nat
  den : Nat
  deriving DecidableEq, Repr

/-- Arts. 86h(3), 160h(3): not less than two thirds and not more than 90 %, and not higher than
    the national threshold for cross-border mergers. For mergers (Art. 126) the threshold is left
    to national law; it is given as `mergerThreshold`. -/
def Threshold.valid (t : Threshold) (op : Operation) (mergerThreshold : Threshold) : Bool :=
  decide (0 < t.den)
    && (match op with
        | .merger => decide (t = mergerThreshold)
        | _ => decide (2 * t.den ≤ 3 * t.num) && decide (10 * t.num ≤ 9 * t.den)
            && decide (t.num * mergerThreshold.den ≤ mergerThreshold.num * t.den))

/-- Approval under a threshold. -/
def Threshold.approves (t : Threshold) (votesFor represented : Nat) : Bool :=
  decide (t.num * represented ≤ t.den * votesFor)

/-- A conversion or division with at least 90 % of the votes represented is approved under every
    valid national threshold. -/
theorem ninety_percent_always_approves (t m : Threshold) (op : Operation) (hop : op ≠ .merger)
    (hv : t.valid op m = true) {f r : Nat} (h : 9 * r ≤ 10 * f) : t.approves f r = true := by
  cases op with
  | merger => exact absurd rfl hop
  | conversion | division =>
    simp only [Threshold.valid, Threshold.approves, Bool.and_eq_true, decide_eq_true_eq] at *
    obtain ⟨_, ⟨_, h1⟩, _⟩ := hv
    have key : 10 * (t.num * r) ≤ 10 * (t.den * f) :=
      calc 10 * (t.num * r) = (10 * t.num) * r := by rw [Nat.mul_assoc]
        _ ≤ (9 * t.den) * r := Nat.mul_le_mul_right _ h1
        _ = t.den * (9 * r) := by rw [Nat.mul_comm 9 t.den, Nat.mul_assoc]
        _ ≤ t.den * (10 * f) := Nat.mul_le_mul_left _ h
        _ = 10 * (t.den * f) := by rw [Nat.mul_left_comm]
    exact Nat.le_of_mul_le_mul_left key (by decide)

/-- A conversion or division with less than two thirds of the votes represented is rejected under
    every valid national threshold. -/
theorem below_two_thirds_always_rejects (t m : Threshold) (op : Operation) (hop : op ≠ .merger)
    (hv : t.valid op m = true) {f r : Nat} (h : 3 * f < 2 * r) : t.approves f r = false := by
  cases op with
  | merger => exact absurd rfl hop
  | conversion | division =>
    simp only [Threshold.valid, Threshold.approves, Bool.and_eq_true, decide_eq_true_eq,
      decide_eq_false_iff_not, Nat.not_le] at *
    obtain ⟨hpos, ⟨h1, _⟩, _⟩ := hv
    have key : 3 * (t.den * f) < 3 * (t.num * r) :=
      calc 3 * (t.den * f) = t.den * (3 * f) := by rw [Nat.mul_left_comm]
        _ < t.den * (2 * r) := Nat.mul_lt_mul_of_pos_left h hpos
        _ = (2 * t.den) * r := by rw [Nat.mul_comm 2 t.den, Nat.mul_assoc]
        _ ≤ (3 * t.num) * r := Nat.mul_le_mul_right _ h1
        _ = 3 * (t.num * r) := by rw [Nat.mul_assoc]
    exact Nat.lt_of_mul_lt_mul_left key

/-- Arts. 86i(2), 126a(2), 160i(2): the national period for declaring the exit is at most one
    month after the meeting; `periodEndDay` is the national last day. -/
def exitDeclarationPeriodValid (hol : List Date) (meeting : Date) (periodEndDay : Nat) : Bool :=
  decide (periodEndDay ≤ periodEnd hol meeting (.months 1))

/-- Arts. 86i(3), 126a(3), 160i(3): cash compensation paid no later than two months after the
    operation takes effect. -/
def compensationDeadline (hol : List Date) (effect : Date) : Nat := periodEnd hol effect (.months 2)

/-- Arts. 86j(1), 126b(1), 160j(1): dissatisfied creditors apply for safeguards within three
    months of the disclosure of the draft terms. -/
def creditorApplicationDeadline (hol : List Date) (disclosure : Date) : Nat :=
  periodEnd hol disclosure (.months 3)

/-- Arts. 86j(1), 126b(1), 160j(1): protected creditors are those whose claims antedate the
    disclosure and have not fallen due at the time of disclosure. -/
def protectedCreditor (claim due disclosure : Date) : Bool :=
  decide (claim.toDays < disclosure.toDays) && decide (disclosure.toDays < due.toDays)

/-- Arts. 86j(2), 126b(2), 160j(2): the solvency declaration reflects the financial status at a
    date no earlier than one month before its disclosure. -/
def solvencyDeclarationDateOk (statusDate disclosure : Date) : Bool :=
  decide (statusDate.toDays ≤ disclosure.toDays)
    && decide (disclosure.toDays ≤ (statusDate.addMonths 1).toDays)

/-- Art. 86j(4): creditors may sue in the departure Member State within two years of the
    conversion taking effect. -/
def departureForumDeadline (hol : List Date) (effect : Date) : Nat :=
  periodEnd hol effect (.years 2)

/-- Arts. 86m(7), (10), 127(7), (10), 160m(7), (10): the pre-operation certificate is issued
    within three months of receipt of the documents on the approval by the general meeting,
    extendable by at most three months for an abuse or fraud assessment (read as six months
    from receipt). -/
def certificateDeadline (hol : List Date) (receipt : Date) (extended : Bool) : Nat :=
  periodEnd hol receipt (.months (if extended then 6 else 3))

/-- Arts. 86l(2), 133(2), 160l(2): the participation rules of the destination State are
    displaced, and negotiations follow, if the average workforce over the six months before
    disclosure reaches four fifths of the departure-State threshold, or if the destination law
    does not provide the same level of participation or the same entitlement for employees in
    other Member States. -/
def negotiationsRequired (avgEmployees threshold : Nat) (destSameLevel destSameEntitlement : Bool) :
    Bool :=
  decide (4 * threshold ≤ 5 * avgEmployees) || !destSameLevel || !destSameEntitlement

/-- More employees never remove the need for negotiations. -/
theorem negotiationsRequired_mono {a b th : Nat} (h : a ≤ b) (s e : Bool)
    (ha : negotiationsRequired a th s e = true) : negotiationsRequired b th s e = true := by
  simp only [negotiationsRequired, Bool.or_eq_true, decide_eq_true_eq] at *
  rcases ha with (ha | ha) | ha
  · exact Or.inl (Or.inl (by omega))
  · exact Or.inl (Or.inr ha)
  · exact Or.inr ha

/-- Arts. 86l(4)(a), 133(4)(b), 160l(4)(a): the special negotiating body may decide not to open
    (or to terminate) negotiations by two thirds of its members representing two thirds of the
    employees; for mergers, including members from at least two Member States. -/
def snbOptOut (op : Operation) (membersFor members employeesFor employees memberStatesFor : Nat) :
    Bool :=
  decide (2 * members ≤ 3 * membersFor) && decide (2 * employees ≤ 3 * employeesFor)
    && (op != .merger || decide (2 ≤ memberStatesFor))

/-- Arts. 86l(4)(b), 133(4)(c), 160l(4)(b): a limitation of employee representatives may never go
    below one third if they constituted at least one third before. -/
def boardLimitationValid (priorReps priorBoard newReps newBoard : Nat) : Bool :=
  !decide (priorBoard ≤ 3 * priorReps) || decide (newBoard ≤ 3 * newReps)

/-- Art. 133(3)(e): for cross-border mergers, standard rules apply after failed negotiations if
    participation covered at least 33 1/3 % of the employees (instead of 25 % in Directive
    2001/86, Art. 7(2)(b)). -/
def mergerStandardRulesThreshold (covered total : Nat) : Bool := decide (total ≤ 3 * covered)

/-- Arts. 86l(7), 133(7), 160l(7): participation is protected in subsequent operations for four
    years after the operation takes effect. -/
def participationProtectionEnd (hol : List Date) (effect : Date) : Nat :=
  periodEnd hol effect (.years 4)

/-- Art. 160j(2): if the company to which a liability is allocated does not pay, each other
    company involved is jointly and severally liable up to the net assets allocated to it at the
    date the division takes effect. -/
def jointLiability (unpaid netAssetsAllocated : Nat) : Nat := min unpaid netAssetsAllocated

/-- The joint and several liability never exceeds the net assets allocated. -/
theorem jointLiability_le_cap (unpaid cap : Nat) : jointLiability unpaid cap ≤ cap :=
  Nat.min_le_right _ _

/-- Arts. 86t, 134, 160u: an operation that has taken effect cannot be declared null and void. -/
def mayBeDeclaredNull (_op : Operation) (tookEffect : Bool) : Bool := !tookEffect

/-! ## Directive 2009/102/EC: single-member private limited liability companies -/

/-- Annex I: the types of company covered, by Member State. Where a public limited company type
    is listed (Bulgaria, Estonia, Croatia, Hungary, Austria, Finland, Sweden), single-member public
    companies are covered too (see also Art. 6). The United Kingdom entry is spent. -/
def annexI : String → List String
  | "BE" => ["société privée à responsabilité limitée/besloten vennootschap met beperkte aansprakelijkheid"]
  | "BG" => ["дружество с ограничена отговорност", "акционерно дружество"]
  | "CZ" => ["společnost s ručením omezeným"]
  | "DK" => ["anpartsselskaber"]
  | "DE" => ["Gesellschaft mit beschränkter Haftung"]
  | "EE" => ["aktsiaselts", "osaühing"]
  | "IE" => ["private company limited by shares or by guarantee"]
  | "EL" => ["εταιρεία περιορισμένης ευθύνης"]
  | "ES" => ["sociedad de responsabilidad limitada"]
  | "FR" => ["société à responsabilité limitée"]
  | "HR" => ["društvo s ograničenom odgovornošću", "dioničko društvo"]
  | "IT" => ["società a responsabilità limitata"]
  | "CY" => ["ιδιωτική εταιρεία περιορισμένης ευθύνης με μετοχές ή με εγγύηση"]
  | "LV" => ["sabiedrība ar ierobežotu atbildību"]
  | "LT" => ["uždaroji akcinė bendrovė"]
  | "LU" => ["société à responsabilité limitée"]
  | "HU" => ["korlátolt felelősségű társaság", "részvénytársaság"]
  | "MT" => ["kumpannija privata/Private limited liability company"]
  | "NL" => ["besloten vennootschap met beperkte aansprakelijkheid"]
  | "AT" => ["Aktiengesellschaft", "Gesellschaft mit beschränkter Haftung"]
  | "PL" => ["spółka z ograniczoną odpowiedzialnością"]
  | "PT" => ["sociedade por quotas"]
  | "RO" => ["societate cu răspundere limitată"]
  | "SI" => ["družba z omejeno odgovornostjo"]
  | "SK" => ["spoločnosť s ručením obmedzeným"]
  | "FI" => ["osakeyhtiö/aktiebolag"]
  | "SE" => ["aktiebolag"]
  | _ => []

/-- The 27 Member States (country codes as used in `annexI`). -/
def memberStates : List String :=
  ["BE", "BG", "CZ", "DK", "DE", "EE", "IE", "EL", "ES", "FR", "HR", "IT", "CY", "LV", "LT",
   "LU", "HU", "MT", "NL", "AT", "PL", "PT", "RO", "SI", "SK", "FI", "SE"]

/-- Every Member State has at least one type listed. -/
theorem annexI_complete : memberStates.all (fun ms => !(annexI ms).isEmpty) = true := by decide

/-- A company of an Annex I type. -/
structure SMC where
  memberState : String
  companyType : String
  /-- Number of members. -/
  members : Nat
  deriving Repr

/-- Art. 1: the company is of a type covered. -/
def SMC.covered (c : SMC) : Bool := (annexI c.memberState).contains c.companyType

/-- Art. 2(1): a single-member company, at formation or when all shares come to be held by one
    person. -/
def SMC.singleMember (c : SMC) : Bool := c.covered && c.members == 1

/-- Art. 7: a Member State need not allow single-member companies if it provides an individual
    limited liability undertaking with equivalent safeguards. -/
def mustAllowSingleMember (individualLimitedUndertaking equivalentSafeguards : Bool) : Bool :=
  !(individualLimitedUndertaking && equivalentSafeguards)

/-- Art. 3: how the fact of becoming a single-member company and the sole member's identity are
    made public. -/
structure SoleMemberDisclosure where
  /-- Recorded in the file or entered in the register (Art. 16(1), (2) of 2017/1132). -/
  inRegister : Bool
  /-- Entered in a register kept by the company and accessible to the public. -/
  inCompanyRegister : Bool
  /-- Available through the system of interconnection of registers (BRIS). -/
  viaInterconnection : Bool
  deriving Repr

/-- Art. 3: before 31 July 2028, the business register or a public register kept by the company;
    from 31 July 2028 (as replaced by Directive 2025/25, Art. 1), the business register and the
    interconnection of registers. -/
def SoleMemberDisclosure.ok (d : SoleMemberDisclosure) (on : Date) : Bool :=
  if digitalToolsApply on then d.inRegister && d.viaInterconnection
  else d.inRegister || d.inCompanyRegister

/-- From 31 July 2028 a register kept only by the company is no longer enough. -/
theorem companyRegister_insufficient_2028 :
    (⟨false, true, false⟩ : SoleMemberDisclosure).ok ⟨2026, 12, 10⟩ = true
      ∧ (⟨false, true, false⟩ : SoleMemberDisclosure).ok ⟨2028, 7, 31⟩ = false := by decide

/-- Art. 4: the sole member exercises the powers of the general meeting; the decisions are
    recorded in minutes or drawn up in writing. -/
def soleMemberDecisionValid (bySoleMember inWriting : Bool) : Bool := bySoleMember && inWriting

/-- Art. 5: contracts between the sole member and the company represented by him are recorded in
    minutes or in writing, unless the Member State exempts current operations concluded under
    normal conditions. -/
def soleMemberContractFormOk (inWriting msExemptsCurrent currentNormal : Bool) : Bool :=
  inWriting || (msExemptsCurrent && currentNormal)

/-- Art. 5(2): without the national exemption, even a current operation must be in writing. -/
theorem contract_writing_needed (currentNormal : Bool) :
    soleMemberContractFormOk false false currentNormal = false := by
  cases currentNormal <;> rfl

/-! ### Art. 164 of 32017L1132: committee procedure -/

/-- Art. 164(1) of 32017L1132: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art164Committee : String := "a committee"

/-- Art. 164(2) of 32017L1132: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art164ExaminationProcedure : Bool := true

/-- Art. 164(2) of 32017L1132: no provision that a missing opinion bars adoption. -/
def art164NoOpinionBars : Bool := false

end EuLaw.Company.CompanyLaw
