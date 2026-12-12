import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Financial markets, macro-prudential oversight and resolution funding (chapter 10 acts)

Five acts of chapter 10 of the Directory (economic and monetary policy), each in its own namespace,
as in force on 10 December 2026. Texts checked against CELLAR on 10 December 2026.

## 1. Regulation (EU) No 236/2012 (Short Selling Regulation, SSR), `ShortSelling`

Latest consolidated version 02012R0236-20240116, which incorporates M1 Regulation (EU)
No 909/2014 (CSDR Art. 72: deletion of Art. 15), M2 Commission Delegated Regulation (EU) 2022/27
(Art. 5(2): first notification threshold lowered from 0.2 % to 0.1 %, from 31 January 2022),
M3 Regulation (EU) 2023/2869 (new Art. 11a, ESAP, from 10 July 2026) and M4 Regulation (EU)
2023/2845 (CSDR Refit, Art. 2: Art. 15 buy-in procedures reinstated, in force 16 January 2024;
recital 7 of 2023/2845 explains that the deletion with effect from 1 February 2022 was a mistake).
The SSR still cites Directive 2004/39/EC (MiFID I); references are read as references to MiFID II
(Directive 2014/65/EU, Art. 94). Supplemented by Commission Delegated Regulation (EU) No 918/2012
(consolidated 02012R0918-20150212): sovereign thresholds (Art. 21) and significant falls
(Art. 23). The Court of Justice upheld ESMA's Art. 28 intervention powers in *United Kingdom v
Parliament and Council*, C-270/12, EU:C:2014:18 (22 January 2014).

Modelled: Art. 3 (net short positions), Arts. 5 and 6 (0.1 % notification and 0.5 % publication
thresholds with 0.1 % increments, crossing in both directions), Art. 7 with Delegated Regulation
918/2012 Art. 21 (sovereign thresholds 0.1 %/0.05 % or 0.5 %/0.25 %, monetary amount rounded up
to the nearest EUR million), Art. 9 (calculation at midnight, deadline 15:30 on the following
trading day, records kept 5 years), Art. 11a (ESAP), Arts. 12 to 14 (cover and locate rules,
sovereign hedge exception, suspensions of 6 or 12 months), Art. 15 (buy-in after four business
days), Arts. 16 and 17 (exemptions and the 30-day prior notification), Arts. 18 to 26
(emergency measures: conditions, consent, 3-month validity, 24-hour notice), Art. 23 with
Delegated Regulation 918/2012 Art. 23 (significant falls and the duration of the circuit breaker),
Art. 28 (ESMA intervention).

## 2. Regulation (EU) No 909/2014 (CSDR), `CSDR`

Latest consolidated version 02014R0909-20260117 (M1 2016/1033, M2 2022/858, M3 2022/2554,
M4 2023/2845 CSDR Refit, in force 16 January 2024, with Art. 7(3)(a) and (b) applying from
17 January 2026). Not yet consolidated: Regulation (EU) 2025/2075 of 8 October 2025 (shorter
settlement cycle): Art. 5(2) becomes "no later than on the first business day after the trading
takes place" (T+1) and exempts securities financing transactions documented as single
transactions (lending/borrowing, buy-sell backs, repos), applying from 11 October 2027 (Art. 2).
Cash penalty rates: Annex to Commission Delegated Regulation (EU) 2017/389 (no amendment in
CELLAR on 10 December 2026). Commission Delegated Regulation (EU) 2026/1536 of 6 July 2026 amends
the settlement discipline RTS (2018/1229); its content is not modelled. No implementing act under
Art. 7a(1) (mandatory buy-in) had been adopted on 10 December 2026, so mandatory buy-ins do not
apply.

Modelled: Art. 3 and Art. 76(2) (book-entry form, 1 January 2023 and 1 January 2025), Art. 5(2)
(T+2 then T+1, exempt transactions), Art. 7(2) and (3) with the 2017/389 Annex (cash penalties per
business day of fail, exclusions), Art. 7a (mandatory buy-in: conditions, extension period of 5,
up to 7, or 15 business days for SME growth markets, exclusions, price difference, suspension of at
most 6 months plus 3-month extensions within 12 months), Art. 63(2)(e) to (g) (minimum maxima of
pecuniary sanctions).

## 3. Regulation (EU) No 1092/2010 (European Systemic Risk Board), `ESRB`

Latest consolidated version 02010R1092-20251110 (M1 Regulation (EU) 2019/2176, M2 Regulation
(EU) 2025/2088 on information sharing, new Art. 15(8) to (17), report due by 11 November 2027).

Modelled: Art. 5 (Chair, first Vice-Chair term of five years renewable once), Art. 6 (General
Board: 37 voting and 30 non-voting members with 27 Member States), Art. 7(2) and (4)
(incompatibilities), Art. 9 (at least four meetings a year, extraordinary meetings on request of
one third), Art. 10 (one vote each, simple majority of members present with casting vote,
two-thirds of votes cast for recommendations and publication, quorum of two-thirds and one third
at a reconvened meeting), Art. 11 (Steering Committee of 14), Arts. 16 to 18 (warnings and
recommendations, timeline, act or explain, publication quorum).

## 4. Council Implementing Regulation (EU) 2015/81 (SRF ex ante contributions), `SRF`

Never amended (CELLAR); in force. Applies from 1 January 2016 (Art. 9). Art. 8 (initial period,
1 January 2016 to 31 December 2023) is spent: the target level of 1 % of covered deposits
(Regulation (EU) No 806/2014 Art. 69(1)) was reached at the end of 2023 and no regular
contributions were raised for 2024 to 2026 (SRB). Arts. 4 to 7 still apply to any future
contribution period. The brief said "1 % of covered deposits by end 2023": that target is in SRMR
Art. 69(1), not in 2015/81, which only refers to it; see `EuLaw.Banking.Funding.srfTarget`.

Modelled: Art. 8(1) (the eight-year blend of the BRRD and SRMR methods, 60/40 to 0/100),
Art. 8(2) (deduction of national contributions), Art. 8(3) (irrevocable payment commitments: at
least 15 % of an applicant's obligations, at most 30 % of the total), Art. 8(5) with Delegated
Regulation (EU) 2015/63 Art. 10 (lump sums for small institutions), Art. 7 (call and cancellation
of commitments).

## 5. Council Regulation (EU) 2015/768 (Pericles 2020 for non-euro Member States), `Pericles`

Extends Regulation (EU) No 331/2014 (Pericles 2020, 1 January 2014 to 31 December 2020,
EUR 7 344 000, co-financing up to 75 %, exceptionally 90 %) to the Member States outside the euro
area, from 1 January 2014. CELLAR flags 2015/768 in force, but Regulation 331/2014 was repealed
with effect from 1 January 2021 by Regulation (EU) 2021/840 (Pericles IV), Art. 15, with actions
already initiated continuing until closure (Art. 16(1)); the extension for 2021 to 2027 is Council
Regulation (EU) 2021/1696, applying from 1 January 2021. 2015/768 is therefore spent.

## Units and rounding

Shares and amounts are natural numbers; percentages are basis points (1 % = 100 bp), and the
penalty rates of 2017/389 are in hundredths of a basis point. Threshold tests use exact
cross-multiplication. Days are day numbers (`Date.toDays`); business and trading days are the
working days of a calendar given as a list of holidays (`Reg1182_71.isWorkingDay`).
-/

namespace EuLaw.Finance.Markets

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Business days -/

/-- The `k`-th business (trading) day after day `n`, for the holiday calendar `hol`. -/
def addBusinessDays (hol : List Date) (n : Nat) : Nat → Nat
  | 0 => n
  | k + 1 => nextWorkingDay hol (addBusinessDays hol n k + 1)

/-- Each further business day is strictly later. -/
theorem addBusinessDays_lt_succ (hol : List Date) (n k : Nat) :
    addBusinessDays hol n k < addBusinessDays hol n (k + 1) := by
  have := le_nextWorkingDay hol (addBusinessDays hol n k + 1)
  simp only [addBusinessDays]; omega

/-- Counting more business days never gives an earlier day. -/
theorem addBusinessDays_mono (hol : List Date) (n : Nat) {j k : Nat} (h : j ≤ k) :
    addBusinessDays hol n j ≤ addBusinessDays hol n k := by
  induction h with
  | refl => exact Nat.le_refl _
  | step _ ih => exact Nat.le_trans ih (Nat.le_of_lt (addBusinessDays_lt_succ hol n _))

/-- The day reached after at least one business day is a business day. -/
theorem addBusinessDays_isWorking (hol : List Date) (n k : Nat) :
    isWorkingDay hol (addBusinessDays hol n (k + 1)) = true :=
  nextWorkingDay_isWorking hol _

/-- At least `k` calendar days pass in `k` business days. -/
theorem le_addBusinessDays (hol : List Date) (n k : Nat) : n + k ≤ addBusinessDays hol n k := by
  induction k with
  | zero => exact Nat.le_refl _
  | succ k ih => have := addBusinessDays_lt_succ hol n k; omega

/-- Two natural numbers with the same thresholds reached are equal. -/
theorem eq_of_forall_succ_le_iff {a b : Nat} (h : ∀ i, i + 1 ≤ a ↔ i + 1 ≤ b) : a = b := by
  apply Nat.le_antisymm
  · cases a with
    | zero => exact Nat.zero_le _
    | succ i => exact (h i).1 (Nat.le_refl _)
  · cases b with
    | zero => exact Nat.zero_le _
    | succ i => exact (h i).2 (Nat.le_refl _)

/-! ## 1. Short Selling Regulation (EU) No 236/2012 -/

namespace ShortSelling

/-! ### Net short positions, Art. 3 -/

/-- Positions of one person in relation to one issuer, in shares (or nominal amounts of sovereign
    debt), Art. 3(1) and (2), including derivatives and index exposures under Art. 3(3) and, for
    sovereign debt, sovereign CDS (Art. 3(3) second subparagraph) and highly correlated long
    positions (Art. 3(5)). -/
structure Position where
  short : Nat
  long : Nat
  deriving Repr

/-- Art. 3(4) and (5): the net short position, the short position after deducting the long
    position (zero when long). -/
def Position.netShort (p : Position) : Nat := p.short - p.long

/-- A larger long position never increases the net short position. -/
theorem netShort_antitone_long (s l₁ l₂ : Nat) (h : l₁ ≤ l₂) :
    Position.netShort ⟨s, l₂⟩ ≤ Position.netShort ⟨s, l₁⟩ := by
  simp only [Position.netShort]; omega

/-! ### Threshold scales, Arts. 5 to 7 -/

/-- A threshold scale: an initial threshold and the increments above it, in basis points of the
    issued share capital or of the outstanding sovereign debt. -/
structure Scale where
  initial : Nat
  step : Nat
  deriving Repr, DecidableEq

/-- Art. 5(2) as amended by Delegated Regulation 2022/27: notification to the competent authority
    at 0.1 % and each 0.1 % above. -/
def notifyScale : Scale := ⟨10, 10⟩

/-- Art. 5(2) in its original wording (until 30 January 2022): 0.2 % and each 0.1 % above. -/
def notifyScaleOriginal : Scale := ⟨20, 10⟩

/-- Art. 6(2): public disclosure at 0.5 % and each 0.1 % above. -/
def publicScale : Scale := ⟨50, 10⟩

/-- Art. 5(2) by date: Delegated Regulation 2022/27 applies from 31 January 2022. (ESMA had
    required notification from 0.1 % by temporary Art. 28 decisions in 2020 and 2021; not
    modelled.) -/
def notifyScaleAt (d : Date) : Scale :=
  if d < ⟨2022, 1, 31⟩ then notifyScaleOriginal else notifyScale

/-- Delegated Regulation 918/2012 Art. 21(7) and (8): sovereign issuers with outstanding debt up to
    EUR 500 billion and no liquid futures market: 0.1 % and each 0.05 % above; otherwise 0.5 % and
    each 0.25 % above. `debtEurBn` in EUR billion. (Art. 21(9): an issuer moves group only after
    a change that subsisted for a year; ESMA publishes the groups, so the inputs are ESMA's.) -/
def sovereignScale (debtEurBn : Nat) (liquidFutures : Bool) : Scale :=
  if debtEurBn ≤ 500 && !liquidFutures then ⟨10, 5⟩ else ⟨50, 25⟩

/-- Increments are always half the initial threshold (Art. 21(8): "50 % of the initial
    thresholds"). -/
theorem sovereignScale_half (b : Nat) (f : Bool) :
    2 * (sovereignScale b f).step = (sovereignScale b f).initial := by
  unfold sovereignScale; split <;> rfl

/-- Number of thresholds of the scale reached by a position of `pos` out of `total`: 0 below the
    initial threshold, then one more for each increment. -/
def level (s : Scale) (total pos : Nat) : Nat :=
  if 10000 * pos < s.initial * total then 0
  else (10000 * pos - s.initial * total) / (s.step * total) + 1

/-- Characterisation: the `(i+1)`-th threshold (initial + i increments) is reached exactly when
    `pos / total ≥ (initial + i * step) bp`. -/
theorem level_ge_iff {s : Scale} {total : Nat} (hs : 0 < s.step) (ht : 0 < total) (pos i : Nat) :
    i + 1 ≤ level s total pos ↔ (s.initial + i * s.step) * total ≤ 10000 * pos := by
  have hst : 0 < s.step * total := Nat.mul_pos hs ht
  rw [Nat.add_mul, Nat.mul_assoc]
  unfold level
  split
  · constructor
    · intro h; omega
    · intro h; omega
  · rw [Nat.add_le_add_iff_right, Nat.le_div_iff_mul_le hst]
    omega

/-- The level is monotone in the position. -/
theorem level_mono {s : Scale} {total : Nat} (hs : 0 < s.step) (ht : 0 < total) {p q : Nat}
    (h : p ≤ q) : level s total p ≤ level s total q := by
  cases hl : level s total p with
  | zero => exact Nat.zero_le _
  | succ i =>
    have := (level_ge_iff hs ht p i).1 (by omega)
    exact (level_ge_iff hs ht q i).2 (by omega)

/-- Arts. 5(1), 6(1), 7(1): a notification (or disclosure) is due when the position "reaches or
    falls below" a threshold of the scale between two daily calculations, i.e. when the number of
    thresholds reached changes. Several thresholds crossed at once give one notification. -/
def crossed (s : Scale) (total prev cur : Nat) : Bool := level s total prev != level s total cur

/-- Reaching a threshold that was not reached before triggers a notification. -/
theorem crossed_of_reaching {s : Scale} {total : Nat} (hs : 0 < s.step) (ht : 0 < total)
    {prev cur : Nat} (i : Nat) (hprev : 10000 * prev < (s.initial + i * s.step) * total)
    (hcur : (s.initial + i * s.step) * total ≤ 10000 * cur) : crossed s total prev cur = true := by
  have h1 := (level_ge_iff hs ht cur i).2 hcur
  have h2 : ¬ i + 1 ≤ level s total prev := fun h => by
    have := (level_ge_iff hs ht prev i).1 h; omega
  simp only [crossed, bne_iff_ne, ne_eq]; omega

/-- Falling below a threshold that was reached before triggers a notification. -/
theorem crossed_of_falling {s : Scale} {total : Nat} (hs : 0 < s.step) (ht : 0 < total)
    {prev cur : Nat} (i : Nat) (hprev : (s.initial + i * s.step) * total ≤ 10000 * prev)
    (hcur : 10000 * cur < (s.initial + i * s.step) * total) : crossed s total prev cur = true := by
  have h1 := (level_ge_iff hs ht prev i).2 hprev
  have h2 : ¬ i + 1 ≤ level s total cur := fun h => by
    have := (level_ge_iff hs ht cur i).1 h; omega
  simp only [crossed, bne_iff_ne, ne_eq]; omega

/-- The publication thresholds are the notification thresholds from the fifth one on: the public
    level is the notification level minus four. -/
theorem public_level_iff {total : Nat} (ht : 0 < total) (pos i : Nat) :
    i + 1 ≤ level publicScale total pos ↔ i + 5 ≤ level notifyScale total pos := by
  rw [level_ge_iff (by decide) ht, show i + 5 = (i + 4) + 1 by omega,
    level_ge_iff (by decide) ht]
  simp only [publicScale, notifyScale]
  rw [show 50 + i * 10 = 10 + (i + 4) * 10 by omega]

/-- Art. 6 implies Art. 5: any change requiring public disclosure also requires notification to
    the competent authority. -/
theorem public_implies_notify {total : Nat} (ht : 0 < total) {prev cur : Nat}
    (h : crossed publicScale total prev cur = true) : crossed notifyScale total prev cur = true := by
  simp only [crossed, bne_iff_ne, ne_eq] at h ⊢
  intro heq
  apply h
  apply eq_of_forall_succ_le_iff
  intro i
  rw [public_level_iff ht, public_level_iff ht, heq]

/-- The converse fails: going from 0.3 % to 0.2 % is notified but not published. -/
theorem notify_not_public :
    crossed notifyScale 10000 30 20 = true ∧ crossed publicScale 10000 30 20 = false := by
  decide

/-- Art. 21(2) of Delegated Regulation 918/2012: the monetary amount of a sovereign threshold
    (in EUR million), the percentage applied to the outstanding debt and rounded up to the nearest
    million euro. -/
def sovereignAmount (bp debtEurM : Nat) : Nat := (bp * debtEurM + 9999) / 10000

/-- The rounded amount is never below the exact percentage. -/
theorem sovereignAmount_spec (bp debt : Nat) : bp * debt ≤ 10000 * sovereignAmount bp debt := by
  unfold sovereignAmount; omega

/-! ### Timing and records, Art. 9 -/

/-- Art. 9(2): the position is calculated at midnight at the end of trading day `t`; the
    notification or disclosure is due not later than 15.30 (minute 930, time of the competent
    authority's Member State) on the following trading day. -/
def deadlineDay (hol : List Date) (t : Nat) : Nat := addBusinessDays hol t 1

/-- 15.30 as minutes after midnight. -/
def deadlineMinute : Nat := 15 * 60 + 30

/-- A notification sent on day `day` at minute `minute` is timely. -/
def timely (hol : List Date) (t day minute : Nat) : Bool :=
  day < deadlineDay hol t || (day == deadlineDay hol t && minute ≤ deadlineMinute)

/-- The deadline is a trading day after the position day. -/
theorem deadline_after (hol : List Date) (t : Nat) :
    t < deadlineDay hol t ∧ isWorkingDay hol (deadlineDay hol t) = true :=
  ⟨addBusinessDays_lt_succ hol t 0, addBusinessDays_isWorking hol t 0⟩

/-- Art. 9(1) second subparagraph: records of the gross positions are kept for 5 years. -/
def recordsUntil (d : Date) : Date := d.addMonths 60

/-- Art. 11a (inserted by Regulation 2023/2869): from 10 July 2026 public disclosures under
    Art. 6(1) are also submitted to the ESAP collection body (the competent authority). -/
def esapSubmissionRequired (d : Date) : Bool := decide (⟨2026, 7, 10⟩ ≤ d)

/-! ### Uncovered short sales and sovereign CDS, Arts. 4 and 12 to 14 -/

/-- Arts. 12(1) and 13(1): how a short sale is covered at the time of the sale. -/
inductive Cover where
  /-- (a) the instrument has been borrowed (or alternative provisions with similar effect). -/
  | borrowed
  /-- (b) an agreement to borrow, or another absolutely enforceable claim to the securities. -/
  | agreementToBorrow
  /-- (c) a locate arrangement with a third party (for shares: located, and measures taken
      for a reasonable expectation of settlement; for sovereign debt: located or otherwise a
      reasonable expectation of settlement). -/
  | locate
  /-- No cover: a naked short sale. -/
  | none
  deriving DecidableEq, Repr

/-- Whether the cover is one of the three permitted ones. -/
def Cover.ok : Cover → Bool
  | .none => false
  | _ => true

/-- The obligations and restrictions that exemptions switch off. -/
inductive Obligation where
  | notifyShares      -- Art. 5
  | discloseShares    -- Art. 6
  | notifySovereign   -- Art. 7
  | notifyCds         -- Art. 8
  | uncoveredShares   -- Art. 12
  | uncoveredSovereign -- Art. 13
  | uncoveredCds      -- Art. 14
  | buyIn             -- Art. 15
  deriving DecidableEq, Repr

/-- The exemptions of Arts. 16 and 17. -/
inductive Exemption where
  /-- Art. 16(1): principal trading venue of the share in a third country (ESMA list). -/
  | thirdCountryVenue
  /-- Art. 17(1): market making activities. -/
  | marketMaking
  /-- Art. 17(3): authorised primary dealer in sovereign debt operations. -/
  | primaryDealer
  /-- Art. 17(4): stabilisation under the market abuse rules. -/
  | stabilisation
  deriving DecidableEq, Repr

/-- Which articles each exemption disapplies. -/
def exempts : Exemption → Obligation → Bool
  | .thirdCountryVenue, o => o ∈ [.notifyShares, .discloseShares, .uncoveredShares, .buyIn]
  | .marketMaking, o => o ∈ [.notifyShares, .discloseShares, .notifySovereign, .uncoveredShares,
      .uncoveredSovereign, .uncoveredCds]
  | .primaryDealer, o => o ∈ [.notifySovereign, .uncoveredSovereign, .uncoveredCds]
  | .stabilisation, o => o ∈ [.notifyShares, .discloseShares, .uncoveredShares,
      .uncoveredSovereign, .uncoveredCds]

/-- Art. 17(5) to (7): market makers and primary dealers may use their exemption only after a
    written notification made at least 30 calendar days before first use, and only if the
    authority has not prohibited its use. -/
def exemptionUsable (e : Exemption) (notifiedDay firstUse : Option Nat) (prohibited : Bool) : Bool :=
  match e with
  | .marketMaking | .primaryDealer =>
    match notifiedDay, firstUse with
    | some n, some f => n + 30 ≤ f && !prohibited
    | _, _ => false
  | _ => true

/-- An obligation applies unless a usable exemption covers it. -/
def applies (exs : List Exemption) (o : Obligation) : Bool := !(exs.any (exempts · o))

/-- The market making exemption never covers the CCP buy-in of Art. 15, nor the notification of
    uncovered sovereign CDS positions of Art. 8 (both are absent from Art. 17(1)). -/
theorem marketMaking_gaps :
    exempts .marketMaking .buyIn = false ∧ exempts .marketMaking .notifyCds = false := by decide

/-- A primary dealer is never exempt from the share rules. -/
theorem primaryDealer_not_shares :
    exempts .primaryDealer .notifyShares = false ∧ exempts .primaryDealer .discloseShares = false ∧
    exempts .primaryDealer .uncoveredShares = false := by decide

/-- A third-country principal venue does not affect sovereign debt or CDS rules. -/
theorem thirdCountry_not_sovereign :
    exempts .thirdCountryVenue .notifySovereign = false ∧
    exempts .thirdCountryVenue .uncoveredSovereign = false ∧
    exempts .thirdCountryVenue .uncoveredCds = false := by decide

/-- Art. 12: a short sale of a share admitted to trading is permitted only if covered (or
    exempt). -/
def shareShortSalePermitted (c : Cover) (exs : List Exemption) : Bool :=
  c.ok || !applies exs .uncoveredShares

/-- A naked short sale of a share without exemption is prohibited. -/
theorem naked_share_prohibited : shareShortSalePermitted .none [] = false := rfl

/-- Art. 13: a short sale of sovereign debt is permitted if covered, if it hedges a long position
    in highly correlated debt instruments (Art. 13(2)), while the restriction is suspended for low
    liquidity (Art. 13(3)), or under an exemption. -/
def sovereignShortSalePermitted (c : Cover) (hedgesCorrelatedLong suspended : Bool)
    (exs : List Exemption) : Bool :=
  c.ok || hedgesCorrelatedLong || suspended || !applies exs .uncoveredSovereign

/-- Art. 4(1): a sovereign CDS position is covered when it hedges the default risk of a long
    position in that sovereign's debt or the risk of a decline in the value of the debt for
    correlated assets or liabilities. -/
def cdsCovered (hedgesLongSovereign hedgesCorrelatedAssets : Bool) : Bool :=
  hedgesLongSovereign || hedgesCorrelatedAssets

/-- Art. 14: a sovereign CDS transaction is permitted only if it does not lead to an uncovered
    position, unless the restriction is suspended (Art. 14(2)) or an exemption applies. -/
def cdsPermitted (hedgesLongSovereign hedgesCorrelatedAssets suspended : Bool)
    (exs : List Exemption) : Bool :=
  cdsCovered hedgesLongSovereign hedgesCorrelatedAssets || suspended || !applies exs .uncoveredCds

/-- Art. 8: uncovered sovereign CDS positions are notified only while the Art. 14 restriction is
    suspended (with the sovereign thresholds of Art. 7). -/
def cdsNotificationRegime (suspended : Bool) : Bool := suspended

/-- Art. 22(2) of Delegated Regulation 918/2012: the liquidity trigger for suspending Art. 13:
    the monthly turnover falls below the fifth percentile of the previous 12 months' monthly
    volumes (the percentile is an input). -/
def lowLiquidity (monthTurnover fifthPercentile : Nat) : Bool := monthTurnover < fifthPercentile

/-! ### Renewable measures (Arts. 13(3), 14(2), 24, 27(4), 28(10)) -/

/-- A schedule of periods (months): an initial period, then renewals. -/
structure Renewal where
  /-- Maximum length of the initial period, in months. -/
  initialMax : Nat
  /-- Maximum length of each renewal, in months. -/
  renewMax : Nat
  /-- An overall cap, if the act sets one. -/
  totalMax : Option Nat := none
  deriving Repr

/-- Art. 13(3): suspension of the sovereign uncovered short sale restriction, 6 months, renewable
    by 6 months. -/
def sovereignSuspension : Renewal := ⟨6, 6, none⟩
/-- Art. 14(2): suspension of the sovereign CDS restriction, 12 months, renewable by 6 months. -/
def cdsSuspension : Renewal := ⟨12, 6, none⟩
/-- Art. 24: emergency measures under Arts. 18 to 21, 3 months, renewable by 3 months
    (Art. 28(10): the same for ESMA measures). -/
def emergencyMeasure : Renewal := ⟨3, 3, none⟩

/-- A list of periods (initial, then renewals) is permitted. Periods that are not renewed expire
    automatically. -/
def Renewal.valid (r : Renewal) : List Nat → Bool
  | [] => true
  | p :: rs => p ≤ r.initialMax && rs.all (· ≤ r.renewMax) &&
      (match r.totalMax with
       | none => true
       | some m => p + rs.sum ≤ m)

/-- Emergency measures have no overall cap: they can be renewed indefinitely while the grounds
    continue (here three years of quarterly renewals). -/
theorem emergency_no_cap : emergencyMeasure.valid (List.replicate 12 3) = true := by decide

/-- But a single period never exceeds three months. -/
theorem emergency_period_le (p : Nat) (rs : List Nat)
    (h : emergencyMeasure.valid (p :: rs) = true) : p ≤ 3 := by
  simp only [Renewal.valid, emergencyMeasure, Bool.and_eq_true] at h
  exact of_decide_eq_true h.1.1

/-! ### Emergency powers, Arts. 18 to 26 -/

/-- The measures competent authorities may take in exceptional circumstances. -/
inductive Measure where
  | transparency      -- Art. 18
  | lenderFees        -- Art. 19
  | shortSaleBan      -- Art. 20
  | cdsRestriction    -- Art. 21
  deriving DecidableEq, Repr

/-- A proposed emergency measure by a national competent authority. -/
structure Proposal where
  measure : Measure
  /-- (a) adverse events or developments: serious threat to financial stability or market
      confidence (criteria in Art. 24 of Delegated Regulation 918/2012). -/
  seriousThreat : Bool
  /-- (b) necessary, and no disproportionate detrimental effect on market efficiency. -/
  necessaryAndProportionate : Bool
  /-- Art. 22: the authority is the relevant competent authority for the instrument. -/
  relevantAuthority : Bool
  /-- Art. 22: otherwise, the relevant competent authority consents. -/
  consentOfRelevant : Bool := false
  /-- Art. 18(2): for transparency measures, the instrument is not already covered by Arts. 5
      to 8. -/
  alreadyTransparent : Bool := false
  /-- Art. 26(3): hours between the notification to ESMA and the other authorities and the
      intended entry into effect. -/
  noticeHours : Nat
  /-- Art. 26(3): exceptional circumstances making 24 hours' notice impossible. -/
  exceptional : Bool := false
  /-- Art. 24: the period requested, in months. -/
  months : Nat
  deriving Repr

/-- The measure may lawfully be imposed. -/
def Proposal.lawful (p : Proposal) : Bool :=
  p.seriousThreat && p.necessaryAndProportionate &&
  (p.relevantAuthority || p.consentOfRelevant) &&
  !(p.measure == .transparency && p.alreadyTransparent) &&
  (24 ≤ p.noticeHours || p.exceptional) &&
  p.months ≤ emergencyMeasure.initialMax

/-- Both substantive conditions of Arts. 18 to 21 are necessary. -/
theorem lawful_requires_threat (p : Proposal) (h : p.lawful = true) :
    p.seriousThreat = true ∧ p.necessaryAndProportionate = true := by
  simp only [Proposal.lawful, Bool.and_eq_true] at h
  exact ⟨h.1.1.1.1.1, h.1.1.1.1.2⟩

/-- A non-relevant authority needs the consent of the relevant one (Art. 22). -/
theorem lawful_requires_consent (p : Proposal) (h : p.lawful = true)
    (hr : p.relevantAuthority = false) : p.consentOfRelevant = true := by
  simp only [Proposal.lawful, Bool.and_eq_true, Bool.or_eq_true, hr] at h
  simpa using h.1.1.1.2

/-- Art. 25(3): a measure applies only to transactions entered into after it takes effect. -/
def measureCovers (effectiveDay transactionDay : Nat) : Bool := effectiveDay ≤ transactionDay

/-! ### Circuit breaker for significant falls, Art. 23 -/

/-- Instruments for the significant fall test (Art. 23(5) and Delegated Regulation 918/2012
    Art. 23). -/
inductive Instrument where
  /-- Liquid share (Art. 23(5)): 10 %. -/
  | liquidShare
  /-- Illiquid share in the main national index and underlying a traded derivative: 10 %. -/
  | indexShare
  /-- Other illiquid share priced at EUR 0.50 or more: 20 %. -/
  | illiquidShare
  /-- Other shares (below EUR 0.50): 40 %. -/
  | pennyShare
  /-- Sovereign bond: a yield increase of 7 % across the curve. -/
  | sovereignBond
  /-- Corporate bond: a yield increase of 10 %. -/
  | corporateBond
  /-- Money-market instrument: a price decrease of 1.5 %. -/
  | moneyMarket
  /-- Exchange-traded fund (unleveraged): 10 %. -/
  | etf
  deriving DecidableEq, Repr

/-- The threshold of a significant fall, in basis points. -/
def fallThreshold : Instrument → Nat
  | .liquidShare => 1000
  | .indexShare => 1000
  | .illiquidShare => 2000
  | .pennyShare => 4000
  | .sovereignBond => 700
  | .corporateBond => 1000
  | .moneyMarket => 150
  | .etf => 1000

/-- Bonds are measured on yields (an increase), the others on prices (a decrease). -/
def yieldBased : Instrument → Bool
  | .sovereignBond | .corporateBond => true
  | _ => false

/-- A significant fall during a single trading day compared with the previous close (or
    previous yield), Art. 23(1). -/
def significantFall (i : Instrument) (previous current : Nat) : Bool :=
  if yieldBased i then fallThreshold i * previous ≤ 10000 * (current - previous)
  else fallThreshold i * previous ≤ 10000 * (previous - current)

/-- Art. 23(2): a further fall of at least half the threshold from the close of the first day
    allows an extension. -/
def furtherFall (i : Instrument) (firstClose current : Nat) : Bool :=
  if yieldBased i then fallThreshold i * firstClose ≤ 20000 * (current - firstClose)
  else fallThreshold i * firstClose ≤ 20000 * (firstClose - current)

/-- Art. 23(2): the last day of the restriction: the end of the trading day following the day
    of the fall, or, when extended, two further trading days after that second day. -/
def restrictionEnd (hol : List Date) (fallDay : Nat) (extended : Bool) : Nat :=
  addBusinessDays hol fallDay (if extended then 3 else 1)

/-- The circuit breaker lasts at most three trading days after the day of the fall. -/
theorem restrictionEnd_le (hol : List Date) (t : Nat) (e : Bool) :
    restrictionEnd hol t e ≤ addBusinessDays hol t 3 := by
  unfold restrictionEnd; split
  · exact Nat.le_refl _
  · exact addBusinessDays_mono hol t (by decide)

/-- Art. 23(4): notification to ESMA at the latest 2 hours after the end of the trading day
    (minutes after the close). -/
def esmaNotifiedInTime (minutesAfterClose : Nat) : Bool := minutesAfterClose ≤ 120

/-- The threshold for a liquid share is 10 %: a fall from 100 to 90 is significant, to 91 not. -/
theorem liquid_ten_percent :
    significantFall .liquidShare 100 90 = true ∧ significantFall .liquidShare 100 91 = false := by
  decide

/-! ### ESMA intervention, Art. 28 -/

/-- Art. 28(2) to (6): ESMA may impose a measure when there is a threat with cross-border
    implications, no competent authority has acted or the measures taken are inadequate, after
    consulting the ESRB and with 24 hours' notice to the authorities (less in exceptional
    circumstances). -/
def esmaMayIntervene (threat crossBorder noAdequateNationalMeasure esrbConsulted : Bool)
    (noticeHours : Nat) (exceptional : Bool) : Bool :=
  threat && crossBorder && noAdequateNationalMeasure && esrbConsulted &&
  (24 ≤ noticeHours || exceptional)

/-- Art. 28(11): an ESMA measure prevails over previous national measures. -/
def prevailing (esmaMeasure national : Option Nat) : Option Nat :=
  match esmaMeasure with
  | some m => some m
  | none => national

/-! ### Buy-in by CCPs, Art. 15 -/

/-- Art. 15 is in force before 1 February 2022 (deleted by CSDR Art. 72 when the settlement
    discipline RTS applied) and again from 16 January 2024 (reinstated by Regulation 2023/2845
    Art. 2). -/
def buyInArticleInForce (d : Date) : Bool :=
  decide (d < ⟨2022, 2, 1⟩) || decide (⟨2024, 1, 16⟩ ≤ d)

/-- The gap: no SSR buy-in obligation between 1 February 2022 and 15 January 2024. -/
theorem buyIn_gap : buyInArticleInForce ⟨2023, 6, 1⟩ = false ∧
    buyInArticleInForce ⟨2026, 12, 10⟩ = true := by decide

/-- Art. 15(a): the buy-in is triggered when the seller has not delivered within four business days
    of the day on which settlement is due: from the day after the fourth business day. -/
def buyInTriggered (hol : List Date) (dueDay today : Nat) (delivered : Bool) : Bool :=
  !delivered && addBusinessDays hol dueDay 4 < today

end ShortSelling

/-! ## 2. Central Securities Depositories Regulation (EU) No 909/2014 -/

namespace CSDR

open ShortSelling (Renewal)

/-! ### Book-entry form, Art. 3 and Art. 76(2) -/

/-- Art. 3(1) with Art. 76(2): issuers must represent transferable securities admitted to
    trading in book-entry form from 1 January 2023 for securities issued after that date and from
    1 January 2025 for all securities. -/
def bookEntryRequired (issued today : Date) : Bool :=
  decide (⟨2025, 1, 1⟩ ≤ today) || (decide (⟨2023, 1, 1⟩ < issued) && decide (⟨2023, 1, 1⟩ ≤ today))

/-- From 2025 every security is covered. -/
theorem bookEntry_all_from_2025 (issued : Date) : bookEntryRequired issued ⟨2026, 12, 10⟩ = true := by
  unfold bookEntryRequired
  rw [show decide ((⟨2025, 1, 1⟩ : Date) ≤ ⟨2026, 12, 10⟩) = true by decide]; rfl

/-! ### Settlement cycle, Art. 5(2) -/

/-- Transactions in transferable securities executed on a trading venue, by kind. -/
inductive TxKind where
  /-- An ordinary transaction executed on the venue. -/
  | onVenue
  /-- Negotiated privately but executed on a trading venue (exempt). -/
  | privatelyNegotiated
  /-- Executed bilaterally but reported to a trading venue (exempt). -/
  | bilateralReported
  /-- The first transaction after initial recording in book-entry form under Art. 3(2) (exempt). -/
  | initialRecording
  /-- Securities lending or borrowing, buy-sell back or sell-buy back, repo, documented as a single
      transaction of two linked operations (exempt only under Regulation 2025/2075). -/
  | sft
  deriving DecidableEq, Repr

/-- Regulation 2025/2075 Art. 2: T+1 applies from 11 October 2027 (assumption: by trade date). -/
def tPlusOneDate : Date := ⟨2027, 10, 11⟩

/-- The settlement cycle in business days for a trade on `trade`. -/
def cycle (trade : Date) : Nat := if trade < tPlusOneDate then 2 else 1

/-- Art. 5(2): whether the maximum cycle applies to the transaction. -/
def cycleApplies (trade : Date) : TxKind → Bool
  | .onVenue => true
  | .sft => decide (trade < tPlusOneDate)
  | _ => false

/-- The latest permitted intended settlement date (day number). -/
def latestISD (hol : List Date) (trade : Date) : Nat :=
  addBusinessDays hol trade.toDays (cycle trade)

/-- An intended settlement date complies with Art. 5(2). -/
def isdCompliant (hol : List Date) (trade : Date) (k : TxKind) (isd : Nat) : Bool :=
  !cycleApplies trade k || isd ≤ latestISD hol trade

/-- T+1 is never later than T+2 for the same trade day. -/
theorem tPlusOne_le_tPlusTwo (hol : List Date) (n : Nat) :
    addBusinessDays hol n 1 ≤ addBusinessDays hol n 2 := addBusinessDays_mono hol n (by decide)

/-- Securities financing transactions are exempt only under the new text. -/
theorem sft_exempt_from_2027 :
    cycleApplies ⟨2027, 10, 10⟩ .sft = true ∧ cycleApplies ⟨2027, 10, 11⟩ .sft = false := by decide

/-- On 10 December 2026 the cycle is still T+2. -/
theorem cycle_today : cycle ⟨2026, 12, 10⟩ = 2 := by decide

/-! ### Cash penalties, Art. 7(2) and (3), Delegated Regulation 2017/389 -/

/-- The fail types of the Annex to Delegated Regulation 2017/389. -/
inductive FailType where
  | liquidShare       -- 1.0 bp
  | illiquidShare     -- 0.5 bp
  | smeGrowthNonDebt  -- 0.25 bp
  | publicDebt        -- 0.10 bp: sovereign, third-country sovereign, local government, central
                      --   bank, MDBs, EFSF and ESM
  | otherDebt         -- 0.20 bp
  | smeGrowthDebt     -- 0.15 bp
  | otherInstrument   -- 0.5 bp
  deriving DecidableEq, Repr

/-- Penalty rates per business day for a lack of securities, in hundredths of a basis point
    (1 = 0.000001 of the reference price). -/
def rate : FailType → Nat
  | .liquidShare => 100
  | .illiquidShare => 50
  | .smeGrowthNonDebt => 25
  | .publicDebt => 10
  | .otherDebt => 20
  | .smeGrowthDebt => 15
  | .otherInstrument => 50

/-- The daily penalty for a lack of securities: the rate applied to the reference price (Art. 2
    and 3 of 2017/389: the market value of the instruments that day), rounded down. Amounts in
    euro cents. -/
def securitiesPenalty (t : FailType) (referencePrice : Nat) : Nat := rate t * referencePrice / 1000000

/-- The daily penalty for a lack of cash: the central bank's overnight credit rate (annual, in
    basis points, floored at 0), applied per day. Assumption: the annual rate is divided by 365,
    as CSDs apply it (ESMA Q&A); the Annex only names the rate. -/
def cashPenalty (overnightRateBp : Int) (referencePrice : Nat) : Nat :=
  overnightRateBp.toNat * referencePrice / (10000 * 365)

/-- Negative central bank rates give no cash penalty (floor of 0). -/
theorem cashPenalty_floor (r : Int) (h : r ≤ 0) (v : Nat) : cashPenalty r v = 0 := by
  simp [cashPenalty, Int.toNat_eq_zero.mpr h]

/-- Liquid shares carry the highest rate among securities, public debt the lowest. -/
theorem rate_bounds (t : FailType) : rate .publicDebt ≤ rate t ∧ rate t ≤ rate .liquidShare := by
  cases t <;> decide

/-- The penalty is monotone in the reference price. -/
theorem securitiesPenalty_mono (t : FailType) {a b : Nat} (h : a ≤ b) :
    securitiesPenalty t a ≤ securitiesPenalty t b :=
  Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- Art. 7(3): the penalty mechanism does not apply to (a) fails not attributable to the
    participants, (b) operations not considered as trading, (c) fails where the failing
    participant is a CCP interposing itself, (d) fails of a participant in insolvency. Points (a)
    and (b) apply from 17 January 2026 (Regulation 2023/2845 Art. 3). -/
structure Exclusions where
  notAttributable : Bool := false
  notTrading : Bool := false
  ccpInterposed : Bool := false
  insolvency : Bool := false
  deriving Repr

/-- Whether cash penalties apply on day `d`. -/
def penaltyApplies (d : Date) (e : Exclusions) : Bool :=
  let ab := decide (⟨2026, 1, 17⟩ ≤ d) && (e.notAttributable || e.notTrading)
  !(ab || e.ccpInterposed || e.insolvency)

/-- Art. 7(2): the days of fail: each business day from the intended settlement date until (not
    including) the day of settlement or bilateral cancellation. -/
def failDays (hol : List Date) (isd settled : Nat) : Nat :=
  ((List.range (settled - isd)).filter (fun i => isWorkingDay hol (isd + i))).length

/-- No penalty when the transaction settles on its intended settlement date. -/
theorem failDays_onTime (hol : List Date) (isd : Nat) : failDays hol isd isd = 0 := by
  simp [failDays]

/-- At most one penalty per calendar day of fail. -/
theorem failDays_le (hol : List Date) (isd s : Nat) : failDays hol isd s ≤ s - isd := by
  unfold failDays
  exact Nat.le_trans (List.length_filter_le _ _) (by simp)

/-- Total penalty for a securities fail with the daily reference prices of each business day of
    fail. -/
def totalPenalty (t : FailType) (dailyPrices : List Nat) : Nat :=
  (dailyPrices.map (securitiesPenalty t)).sum

/-! ### Mandatory buy-in, Art. 7a (as replaced by Regulation 2023/2845) -/

/-- Art. 7a(1): the Commission may make buy-ins mandatory by implementing act only if penalties
    have not durably reduced fails (a) and fails threaten financial stability (b); the act applies
    at least one year after its entry into force. -/
def implementingActPermitted (penaltiesIneffective stabilityThreat esrbConsulted : Bool) : Bool :=
  penaltiesIneffective && stabilityThreat && esrbConsulted

/-- Earliest date of application of such an implementing act. -/
def earliestApplication (entryIntoForce : Date) : Date := entryIntoForce.addMonths 12

/-- No implementing act had been adopted on 10 December 2026. -/
def mandatoryBuyInActive (_ : Date) : Bool := false

/-- Art. 7a(4): the extension period in business days: five; up to seven where justified by asset
    type and liquidity; fifteen for SME growth markets unless the market chooses a shorter one. -/
def extensionPeriod (smeGrowthMarket : Bool) (prolongedTo : Option Nat) (smeChosen : Option Nat) :
    Nat :=
  if smeGrowthMarket then (match smeChosen with | some k => min k 15 | none => 15)
  else (match prolongedTo with | some k => max 5 (min k 7) | none => 5)

/-- Outside SME growth markets the extension period is between 5 and 7 business days. -/
theorem extensionPeriod_bounds (p : Option Nat) (s : Option Nat) :
    5 ≤ extensionPeriod false p s ∧ extensionPeriod false p s ≤ 7 := by
  unfold extensionPeriod; cases p <;> simp <;> omega

/-- SME growth markets never exceed 15 business days. -/
theorem extensionPeriod_sme_le (p s : Option Nat) : extensionPeriod true p s ≤ 15 := by
  unfold extensionPeriod; cases s <;> simp <;> omega

/-- Art. 7a(7): transactions outside the buy-in: Art. 7(3) cases, securities financing
    transactions, other transactions rendering it unnecessary, and SSR Art. 15 transactions. -/
def buyInExcluded (excl : Exclusions) (sft other ssrArt15 : Bool) : Bool :=
  excl.notAttributable || excl.notTrading || excl.ccpInterposed || excl.insolvency || sft ||
  other || ssrArt15

/-- Art. 7a(4): a mandatory buy-in is initiated when the implementing act covers the instrument and
    the instruments are still not delivered at the end of the extension period. -/
def buyInInitiated (hol : List Date) (d : Date) (covered excluded delivered : Bool) (isd ext : Nat)
    (today : Nat) : Bool :=
  mandatoryBuyInActive d && covered && !excluded && !delivered && addBusinessDays hol isd ext < today

/-- On 10 December 2026 no mandatory buy-in can be initiated. -/
theorem no_buyIn_today (hol : List Date) (c e dl : Bool) (isd ext t : Nat) :
    buyInInitiated hol ⟨2026, 12, 10⟩ c e dl isd ext t = false := rfl

/-- Art. 7a(8): the price difference between the trade price and the buy-in price is paid by the
    participant that benefits from it (the failing participant pays when the buy-in is dearer),
    at the latest on the second business day after delivery. Positive: failing pays receiving. -/
def priceDifference (tradePrice buyInPrice : Nat) : Int := (buyInPrice : Int) - tradePrice

/-- Due date of the price difference or of cash compensation (Art. 7a(8) and (9)). -/
def paymentDue (hol : List Date) (eventDay : Nat) : Nat := addBusinessDays hol eventDay 2

/-- Art. 7a(13): suspension of the buy-in by the Commission: at most 6 months, extensions of at most
    3 months, 12 months in total. -/
def buyInSuspension : Renewal := ⟨6, 3, some 12⟩

/-- With full-length periods, at most two extensions fit. -/
theorem buyInSuspension_two_extensions :
    buyInSuspension.valid [6, 3, 3] = true ∧ buyInSuspension.valid [6, 3, 3, 3] = false := by
  decide

/-- Any valid suspension lasts at most 12 months. -/
theorem buyInSuspension_le (p : Nat) (rs : List Nat) (h : buyInSuspension.valid (p :: rs) = true) :
    p + rs.sum ≤ 12 := by
  simp only [Renewal.valid, buyInSuspension, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-! ### Sanctions, Art. 63(2) -/

/-- Art. 63(2)(f) and (g): the national maximum fine must reach at least EUR 5 million for natural
    persons, and for legal persons EUR 20 million or 10 % of total annual turnover (read as
    whichever is higher, as for comparable regimes); and (e) at least twice the profit. Amounts in
    euros. -/
def minimumMaximum (legalPerson : Bool) (turnover profit : Nat) : Nat :=
  max (2 * profit) (if legalPerson then max 20000000 (turnover / 10) else 5000000)

end CSDR

/-! ## 3. European Systemic Risk Board, Regulation (EU) No 1092/2010 -/

namespace ESRB

/-- Art. 6(1): voting members of the General Board with `ms` Member States: the ECB President and
    Vice-President (2), the governors of the national central banks (or a designated authority's
    representative) (ms), a Commission representative (1), the chairs of EBA, EIOPA and ESMA (3),
    the chair and two vice-chairs of the Advisory Scientific Committee (3), the chair of the
    Advisory Technical Committee (1). -/
def votingMembers (ms : Nat) : Nat := 2 + ms + 1 + 3 + 3 + 1

/-- Art. 6(2): non-voting members: one high-level representative per Member State (ms), the
    President of the EFC, the Chair of the ECB Supervisory Board and the Chair of the SRB. -/
def nonVotingMembers (ms : Nat) : Nat := ms + 3

theorem board_today : votingMembers 27 = 37 ∧ nonVotingMembers 27 = 30 := by decide

/-- Art. 11(1): the Steering Committee: Chair and first Vice-Chair (2), the ECB Executive Board
    member for financial stability (1), four elected national members (4), the Commission (1),
    the three ESA chairs (3), the EFC President (1), the ASC chair (1), the ATC chair (1). -/
def steeringCommittee : Nat := 2 + 1 + 4 + 1 + 3 + 1 + 1 + 1

theorem steeringCommittee_eq : steeringCommittee = 14 := rfl

/-- Art. 5(2): the first Vice-Chair is elected for five years and may be re-elected once. -/
def maxFirstViceChairYears : Nat := 2 * 5

/-- Art. 12(1): the Advisory Scientific Committee: the ATC chair and 15 experts, four-year
    renewable mandate. -/
def ascMembers : Nat := 1 + 15

/-- Art. 7(2) and (4): no member of the General Board may have a function in the financial
    industry or in the central government of a Member State. -/
def eligibleMember (financialIndustry centralGovernment : Bool) : Bool :=
  !financialIndustry && !centralGovernment

/-- Art. 9(1): at least four ordinary plenary meetings a year. -/
def enoughMeetings (ordinaryMeetings : Nat) : Bool := 4 ≤ ordinaryMeetings

/-- Art. 9(1): an extraordinary meeting may be requested by at least one third of the voting
    members. -/
def extraordinaryRequest (voting requesters : Nat) : Bool := voting ≤ 3 * requesters

/-- Art. 9(3): a member may appoint an alternate only when prevented for at least 3 months. -/
def alternateAllowed (monthsPrevented : Nat) : Bool := 3 ≤ monthsPrevented

/-- The kinds of decisions of the General Board. -/
inductive Decision where
  /-- Any decision by simple majority, including warnings (Art. 10(2)). -/
  | ordinary
  /-- Adopting a recommendation (Art. 10(3)). -/
  | recommendation
  /-- Making a warning or recommendation public (Arts. 10(3) and 18(1)). -/
  | makePublic
  deriving DecidableEq, Repr

/-- A vote of the General Board. -/
structure Vote where
  /-- Members with voting rights. -/
  voting : Nat
  /-- Voting members present. -/
  present : Nat
  yes : Nat
  no : Nat
  /-- The Chair votes in favour (casting vote in a tie, Art. 10(2)). -/
  chairYes : Bool := false
  /-- A reconvened extraordinary meeting after a failed quorum (Art. 10(4)). -/
  reconvened : Bool := false
  deriving Repr

/-- Art. 10(4) and Art. 18(1): quorum of two-thirds of the voting members; one third at a meeting
    reconvened after a failed quorum, except for publication decisions, for which two-thirds
    always applies. -/
def quorum (k : Decision) (v : Vote) : Bool :=
  if v.reconvened && k != .makePublic then v.voting ≤ 3 * v.present
  else 2 * v.voting ≤ 3 * v.present

/-- Art. 10(2) and (3): the majority: simple majority of members present (Chair's casting vote
    in a tie), or two-thirds of votes cast for recommendations and publication. -/
def majority (k : Decision) (v : Vote) : Bool :=
  match k with
  | .ordinary => v.present < 2 * v.yes || (2 * v.yes == v.present && v.chairYes)
  | _ => 2 * (v.yes + v.no) ≤ 3 * v.yes && 0 < v.yes

/-- Whether the decision is adopted. -/
def adopted (k : Decision) (v : Vote) : Bool := quorum k v && majority k v

/-- Publication always requires the two-thirds quorum, even at a reconvened meeting. -/
theorem public_needs_two_thirds (v : Vote) (h : adopted .makePublic v = true) :
    2 * v.voting ≤ 3 * v.present := by
  simp only [adopted, quorum, Bool.and_eq_true] at h
  have := h.1
  simp at this
  exact this

/-- With 37 voting members, 25 present make a quorum, 24 do not. -/
theorem quorum_37 :
    quorum .ordinary ⟨37, 25, 20, 5, false, false⟩ = true ∧
    quorum .ordinary ⟨37, 24, 20, 4, false, false⟩ = false := by decide

/-- A two-thirds majority of votes cast implies a simple majority of those voting: a recommendation
    vote is harder to win. Counterexample to the converse: 20 to 11 is a simple majority of
    31 present but not two-thirds of votes cast. -/
theorem recommendation_harder :
    adopted .ordinary ⟨37, 31, 20, 11, false, false⟩ = true ∧
    adopted .recommendation ⟨37, 31, 20, 11, false, false⟩ = false := by decide

/-- Art. 16(2): addressees of warnings and recommendations. -/
inductive Addressee where
  | union | memberState | esa | nationalSupervisor | macroprudentialAuthority
  | ecbSupervision | resolutionAuthority | srb | commission
  deriving DecidableEq, Repr

/-- Art. 16(2): recommendations include a specified timeline for the policy response; warnings
    need none. -/
structure Recommendation where
  addressee : Addressee
  timeline : Option Date
  deriving Repr

/-- A recommendation is well formed only with a timeline. -/
def Recommendation.wellFormed (r : Recommendation) : Bool := r.timeline.isSome

/-- Art. 17(1): the addressee's answer: act, or explain inaction. -/
inductive Response where
  | acted
  | inactionJustified
  | inactionNotJustified
  | noResponse
  deriving DecidableEq, Repr

/-- Art. 17(1) and (2): "act or explain": a response is adequate if actions are communicated or
    inaction is substantiated with adequate justification. -/
def Response.adequate : Response → Bool
  | .acted | .inactionJustified => true
  | _ => false

/-- Art. 17(2): when the recommendation was not followed or inaction not adequately justified,
    the ESRB informs the addressees, the European Parliament, the Council and the relevant ESAs. -/
def esrbInforms (r : Response) : Bool := !r.adequate

/-- Art. 17(3): for a recommendation made public, the European Parliament may then invite the
    Chair to present the decision. -/
def parliamentMayInvite (r : Response) (published : Bool) : Bool := esrbInforms r && published

/-- A justified inaction is a lawful answer: "comply or explain" does not oblige the addressee to
    act. -/
theorem explain_suffices : esrbInforms .inactionJustified = false := rfl

/-- Art. 20: the Commission's review report was due by 31 December 2024; Art. 15(16) (Regulation
    2025/2088): the ESRB reports on legal obstacles to information exchange by 11 November 2027. -/
def reviewReportDue : Date := ⟨2024, 12, 31⟩
def obstaclesReportDue : Date := ⟨2027, 11, 11⟩

end ESRB

/-! ## 4. SRF ex ante contributions, Council Implementing Regulation (EU) 2015/81 -/

namespace SRF

/-- The year of the initial period (1 = 2016, ..., 8 = 2023), or none outside it. -/
def initialYear (year : Nat) : Option Nat :=
  if 2016 ≤ year && year ≤ 2023 then some (year - 2015) else none

/-- Art. 8(1): the share (in basis points) of the contribution computed under the SRMR method
    (Arts. 69 and 70 SRMR and Art. 4) in year `k` of the initial period; the rest is computed under
    BRRD Art. 103 and Delegated Regulation 2015/63. Year 1: 40 %, 2: 60 %, 3: 66.67 %, 4: 73.33 %,
    5: 80 %, 6: 86.67 %, 7: 93.33 %, 8: 100 %. -/
def srmShare : Nat → Nat
  | 1 => 4000
  | 2 => 6000
  | 3 => 6667
  | 4 => 7333
  | 5 => 8000
  | 6 => 8667
  | 7 => 9333
  | _ => 10000

/-- The national (BRRD) share: 60 %, 40 %, 33.33 %, 26.67 %, 20 %, 13.33 %, 6.67 %, 0 %. -/
def nationalShare (k : Nat) : Nat := 10000 - srmShare k

/-- The two shares always sum to 100 %. -/
theorem shares_sum (k : Nat) : srmShare k + nationalShare k = 10000 := by
  unfold nationalShare
  have : srmShare k ≤ 10000 := by
    unfold srmShare; split <;> decide
  omega

/-- The SRMR share grows every year of the initial period (progressive mutualisation). -/
theorem srmShare_mono : ∀ k, 1 ≤ k → k < 8 → srmShare k < srmShare (k + 1) := by
  intro k h1 h2
  match k, h1, h2 with
  | 1, _, _ | 2, _, _ | 3, _, _ | 4, _, _ | 5, _, _ | 6, _, _ | 7, _, _ => decide

/-- Art. 8(1): the adjusted annual contribution of an institution in a contribution year,
    blending the BRRD-method and SRMR-method amounts (rounded down); outside the initial period
    (from 2024), Art. 4 alone (the SRMR method). Art. 8(2): national contributions transferred
    to the Fund are deducted. -/
def contribution (year brrdAmount srmrAmount deducted : Nat) : Nat :=
  match initialYear year with
  | some k => (nationalShare k * brrdAmount + srmShare k * srmrAmount) / 10000 - deducted
  | none => srmrAmount - deducted

/-- In the eighth year (2023) the contribution is the SRMR amount alone. -/
theorem contribution_2023 (b s : Nat) : contribution 2023 b s 0 = s := by
  simp [contribution, initialYear, nationalShare, srmShare]

/-- Art. 8 is spent: from 2024 the BRRD amount plays no role. -/
theorem contribution_after (y b₁ b₂ s d : Nat) (h : 2023 < y) :
    contribution y b₁ s d = contribution y b₂ s d := by
  have : initialYear y = none := by simp [initialYear]; omega
  simp [contribution, this]

/-- The blended amount lies between the two methods' amounts. -/
theorem blend_between (k b s : Nat) :
    min b s ≤ (nationalShare k * b + srmShare k * s) / 10000 ∧
    (nationalShare k * b + srmShare k * s) / 10000 ≤ max b s := by
  have hs := shares_sum k
  generalize nationalShare k = n at *
  generalize srmShare k = m at *
  constructor
  · apply (Nat.le_div_iff_mul_le (by decide)).2
    have h1 : n * min b s ≤ n * b := Nat.mul_le_mul_left _ (Nat.min_le_left _ _)
    have h2 : m * min b s ≤ m * s := Nat.mul_le_mul_left _ (Nat.min_le_right _ _)
    have : min b s * 10000 = n * min b s + m * min b s := by
      rw [← hs, Nat.mul_add, Nat.mul_comm (min b s) n, Nat.mul_comm (min b s) m, Nat.add_comm]
    omega
  · apply Nat.div_le_of_le_mul
    have h1 : n * b ≤ n * max b s := Nat.mul_le_mul_left _ (Nat.le_max_left _ _)
    have h2 : m * s ≤ m * max b s := Nat.mul_le_mul_left _ (Nat.le_max_right _ _)
    have : 10000 * max b s = n * max b s + m * max b s := by
      rw [← hs, Nat.add_mul, Nat.add_comm]
    omega

/-- Art. 8(3): irrevocable payment commitments allocated to a requesting institution are at
    least 15 % of its total payment obligations; Art. 8(3) and SRMR Art. 70(3): the sum of the
    commitments does not exceed 30 % of the annual contributions raised. -/
def ipcAllocationValid (obligation allocated : Nat) : Bool :=
  15 * obligation ≤ 100 * allocated && allocated ≤ obligation

def ipcTotalValid (totalIpc totalContributions : Nat) : Bool :=
  100 * totalIpc ≤ 30 * totalContributions

/-- Art. 8(3): even allocation among the requesting institutions: each gets the same share
    (in basis points) of its obligation, the largest share keeping the total within 30 %. -/
def evenIpcShare (requested totalContributions : Nat) : Nat :=
  if requested = 0 then 0 else min 10000 (3000 * totalContributions / requested)

/-- Art. 7(2): when the Fund is used in resolution, the Board calls commitments; if the cash is not
    received at first demand, the collateral is seized. Art. 7(3): commitments of an institution
    leaving the scope of the SRMR are cancelled and the collateral returned. -/
inductive IpcOutcome where
  | outstanding | paidCollateralReturned | collateralSeized | cancelledCollateralReturned
  deriving DecidableEq, Repr

def ipcOutcome (called paidOnDemand leftScope : Bool) : IpcOutcome :=
  if leftScope then .cancelledCollateralReturned
  else if !called then .outstanding
  else if paidOnDemand then .paidCollateralReturned
  else .collateralSeized

/-! ### Small institutions, Art. 8(5) and Delegated Regulation 2015/63 Art. 10 -/

/-- Delegated Regulation 2015/63 Art. 10(1) to (6): lump sums (EUR) by total liabilities less own
    funds and covered deposits (`base`, EUR), for institutions with total assets below
    EUR 1 billion; none above EUR 300 million. -/
def smallLumpSum (totalAssets base : Nat) : Option Nat :=
  if totalAssets < 1000000000 then
    if base ≤ 50000000 then some 1000
    else if base ≤ 100000000 then some 2000
    else if base ≤ 150000000 then some 7000
    else if base ≤ 200000000 then some 15000
    else if base ≤ 250000000 then some 26000
    else if base ≤ 300000000 then some 50000
    else none
  else none

/-- Art. 8(5) of 2015/81 (initial period only, without prejudice to Art. 10 of 2015/63):
    institutions with total assets up to EUR 3 billion pay EUR 50 000 for the first EUR 300 million
    of the base, and the risk-based contribution (an input, computed under Arts. 4 to 9 of
    2015/63 on the excess) for the rest. -/
def midSizeContribution (totalAssets base riskBasedOnExcess : Nat) : Option Nat :=
  if totalAssets ≤ 3000000000 then
    some (if base ≤ 300000000 then 50000 else 50000 + riskBasedOnExcess)
  else none

/-- The lump sums increase with the base. -/
theorem smallLumpSum_steps :
    smallLumpSum 500000000 50000000 = some 1000 ∧ smallLumpSum 500000000 50000001 = some 2000 ∧
    smallLumpSum 500000000 300000000 = some 50000 ∧ smallLumpSum 500000000 300000001 = none ∧
    smallLumpSum 1000000000 1000 = none := by decide

end SRF

/-! ## 5. Pericles 2020 extension, Council Regulation (EU) 2015/768 -/

namespace Pericles

/-- Regulation 331/2014 Art. 1: the programme period. 2015/768 Art. 2: applies from
    1 January 2014. Regulation 2021/840 Art. 15: 331/2014 repealed with effect from
    1 January 2021. -/
def programmeStart : Date := ⟨2014, 1, 1⟩
def programmeEnd : Date := ⟨2020, 12, 31⟩
def repealDate : Date := ⟨2021, 1, 1⟩

/-- Regulation 331/2014 Art. 9(1): the financial envelope, EUR 7 344 000. -/
def envelope : Nat := 7344000

/-- 2015/768 Art. 1: the programme also applies to non-euro Member States, whose competent
    authorities are eligible bodies (331/2014 Art. 5). -/
def eligibleMemberState (_euroArea : Bool) : Bool := true

/-- Whether the extension governs a Pericles 2020 action: new actions only during the programme
    period; actions initiated before the repeal continue until closure (2021/840 Art. 16(1)). -/
def governs (actionStart today : Date) (closed : Bool) : Bool :=
  decide (programmeStart ≤ actionStart) && decide (actionStart ≤ programmeEnd) &&
  (decide (today < repealDate) || !closed)

/-- Regulation 331/2014 Art. 10(4): co-financing at most 75 % of eligible costs, 90 % in
    exceptional and duly justified cases. -/
def maxGrant (eligibleCosts : Nat) (exceptional : Bool) : Nat :=
  (if exceptional then 90 else 75) * eligibleCosts / 100

/-- The grant never exceeds 90 % of eligible costs. -/
theorem maxGrant_le (c : Nat) (e : Bool) : 100 * maxGrant c e ≤ 90 * c := by
  unfold maxGrant; split <;> omega

/-- A new action started in 2026 falls under Pericles IV (2021/840 and 2021/1696), not under the
    extended Pericles 2020. -/
theorem spent : governs ⟨2026, 3, 1⟩ ⟨2026, 12, 10⟩ false = false := by decide

end Pericles

/-! ### Art. 21 of 32010R1092: entry into force -/

/-- Art. 21 of 32010R1092: publication in the Official Journal on 15 December 2010. -/
def art21Publication : EuLaw.Time.Date := ⟨2010, 12, 15⟩

/-- Art. 21 of 32010R1092: entry into force on the day following its publication, that is 16 December 2010. -/
def art21EntryIntoForce : EuLaw.Time.Date := ⟨2010, 12, 16⟩

end EuLaw.Finance.Markets
