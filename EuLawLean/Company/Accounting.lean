import EuLawLean.Time.Calendar

/-!
# Accounting Directive 2013/34/EU: size categories, exemptions, sustainability and CbCR scope

Source: Directive 2013/34/EU of the European Parliament and of the Council of 26 June 2013 on
the annual financial statements, consolidated financial statements and related reports of
certain types of undertakings, OJ L 182, 29.6.2013, p. 19, CELEX 32013L0034; consolidated
versions 02013L0034-20260318 and 02013L0034-20270130 retrieved from CELLAR on
10 December 2026, <http://publications.europa.eu/resource/celex/02013L0034-20270130>.

## Status as of 10 December 2026

* In force. Amended by Directives 2014/95/EU (NFRD, M1), 2014/102/EU (M2), (EU) 2021/2101
  (public country-by-country reporting, M3), (EU) 2022/2464 (CSRD, M4), (EU) 2023/2864 (ESAP,
  M5), Commission Delegated Directive (EU) 2023/2775 (inflation adjustment of the size
  thresholds, M6), (EU) 2024/1306 (deferral of sector and third-country standards, M7),
  (EU) 2025/2 (Solvency II review, M8, consolidated from 30 January 2027) and
  (EU) 2026/470 of 24 February 2026 ("Omnibus I" content directive, M9, OJ L 26.2.2026,
  in force 18 March 2026, transposition of its Accounting Directive part by 19 March 2027,
  Art. 5(1)).
* Directive (EU) 2025/794 ("stop-the-clock", in force 17 April 2025) does not amend
  Directive 2013/34 itself: it postponed the second and third CSRD waves in Art. 5(2) of
  Directive 2022/2464 to financial years starting on or after 1 January 2027 and 2028.
  Directive 2026/470 (Art. 3) then rewrote Art. 5(2) CSRD: wave 2 is now the new
  EUR 450 million / 1 000 employees population from 1 January 2027, the third wave (listed
  SMEs, small and non-complex institutions, captive insurers) is deleted, and Member States
  may exempt wave-1 undertakings below the new thresholds for financial years 2025 and 2026.
  Consolidated CSRD 02022L2464-20260318.
* Delegated Directive 2023/2775 (Art. 2): Member States apply the new thresholds for financial
  years beginning on or after 1 January 2024 and may allow them for financial years beginning
  on or after 1 January 2023; transposition by 24 December 2024.
* No other amending act adopted by 10 December 2026. Art. 3(13) (as replaced by 2026/470)
  obliges the Commission to review the thresholds for inflation at least every five years,
  now also those of Arts. 19(1), 19a(1), 29a(1) and 40a(1); no such delegated act had been
  adopted. The standards for voluntary use (Art. 29ca, based on Recommendation 2025/1710,
  VSME) were due by 19 July 2026 by delegated act; they are referred to but not modelled.

## Corrections of the brief

* Under the Omnibus I content directive the sustainability scope (Arts. 19a, 29a) no longer
  uses the "large undertaking" category: it is the cumulative test "net turnover above
  EUR 450 million AND more than 1 000 employees" (not two of three, and Art. 3(10) does not
  apply, since it only concerns paragraphs 1 to 7 of Art. 3). Listed SMEs are out of scope
  altogether (wave 3 deleted).
* The third-country thresholds (Art. 40a) are now EUR 450 million Union turnover for each of
  the last two financial years (was 150 million) and EUR 200 million for the subsidiary or
  branch in the preceding financial year (was "large or listed" subsidiary, branch
  40 million); application from financial years starting on or after 1 January 2028.
* The CbCR branch threshold (Art. 48b(5)) is the small-undertaking turnover threshold of
  Art. 3(2) as transposed (EUR 10 million, up to 15 million by national option), not the
  large-undertaking threshold.

## Modelled

* Art. 3(1) to (7): the "two of three criteria" tests, original and 2023/2775 thresholds,
  national small thresholds within the permitted band; Art. 3(8) gross basis (+20 %);
  Art. 3(9) rounding of national-currency amounts (±5 %, not for paragraphs 2 and 5);
  Art. 3(10) two-consecutive-years rule; Art. 40 public-interest entities treated as large.
* Exemptions: Art. 14 (abridged balance sheet and P&L), Art. 19(3) (management report),
  Art. 31 (publication), Art. 34 (statutory audit scope), Art. 36 (micro-undertakings,
  Art. 36(7) exclusion), Art. 23(1) to (3) (consolidation), Art. 30 publication deadline.
* Sustainability reporting: Arts. 19a(1), 29a(1), 19a(9) and (10) subsidiary exemption,
  value-chain protection of undertakings with at most 1 000 employees (Art. 19a(3) as
  amended), phase-in under Art. 5(2) CSRD as amended by 2025/794 and 2026/470, NFRD
  predecessor (FY 2017 to 2023), Art. 40a third-country undertakings.
* Chapter 10 (payments to governments, Arts. 42 and 43(1)).
* Chapter 10a (public country-by-country reporting, Arts. 48b to 48d, 48i): EUR 750 million
  for each of the last two consecutive financial years, entry and exit rules, subsidiaries
  and branches of third-country groups, safe harbour, five-year omission, 12-month
  publication.

Amounts are whole euros, employees are the average number during the financial year rounded
to a whole number (national law fixes the averaging method). "Exceed" is strict (`<`).
-/

namespace EuLaw.Company.Accounting

open EuLaw.Time

/-! ## Art. 3: criteria and thresholds -/

/-- The three criteria of Art. 3 on a balance sheet date (Art. 3(11): balance sheet total is
assets A to E of Annex III or IV). -/
structure Figures where
  balanceSheet : Nat
  turnover : Nat
  employees : Nat
  deriving Repr, DecidableEq

/-- A set of limits for the three criteria. -/
structure Limits where
  balanceSheet : Nat
  turnover : Nat
  employees : Nat
  deriving Repr, DecidableEq

/-- Number of criteria whose limit is exceeded (strictly). -/
def exceededCount (l : Limits) (f : Figures) : Nat :=
  (if l.balanceSheet < f.balanceSheet then 1 else 0) +
  (if l.turnover < f.turnover then 1 else 0) +
  (if l.employees < f.employees then 1 else 0)

/-- "Do not exceed the limits of at least two of the three criteria" (Art. 3(1), (2), (3),
(5), (6)): at most one limit is exceeded. -/
def withinLimits (l : Limits) (f : Figures) : Bool := exceededCount l f ≤ 1

/-- "Exceed at least two of the three criteria" (Art. 3(4), (7)). -/
def exceedsLimits (l : Limits) (f : Figures) : Bool := 2 ≤ exceededCount l f

/-- The two tests are exact complements: every undertaking is either within or beyond a given
set of limits. -/
theorem exceeds_eq_not_within (l : Limits) (f : Figures) :
    exceedsLimits l f = !withinLimits l f := by
  unfold exceedsLimits withinLimits
  by_cases h : 2 ≤ exceededCount l f
  · have : ¬ exceededCount l f ≤ 1 := by omega
    simp [h, this]
  · have : exceededCount l f ≤ 1 := by omega
    simp [h, this]

/-- Componentwise order on limits. -/
def Limits.le (a b : Limits) : Prop :=
  a.balanceSheet ≤ b.balanceSheet ∧ a.turnover ≤ b.turnover ∧ a.employees ≤ b.employees

/-- Higher limits are exceeded by fewer criteria. -/
theorem exceededCount_anti {a b : Limits} (h : a.le b) (f : Figures) :
    exceededCount b f ≤ exceededCount a f := by
  obtain ⟨h1, h2, h3⟩ := h
  unfold exceededCount
  split <;> split <;> split <;> split <;> split <;> split <;> omega

/-- Being within lower limits implies being within higher limits. -/
theorem within_mono {a b : Limits} (h : a.le b) (f : Figures) :
    withinLimits a f = true → withinLimits b f = true := by
  unfold withinLimits
  have := exceededCount_anti h f
  simp only [decide_eq_true_eq]
  omega

/-- Exceeding higher limits implies exceeding lower limits. -/
theorem exceeds_mono {a b : Limits} (h : a.le b) (f : Figures) :
    exceedsLimits b f = true → exceedsLimits a f = true := by
  unfold exceedsLimits
  have := exceededCount_anti h f
  simp only [decide_eq_true_eq]
  omega

/-- The threshold regime: the original 2013 amounts, or those of Delegated Directive
2023/2775. -/
inductive Regime where
  | original2013
  | delegated2023
  deriving DecidableEq, Repr

/-- Art. 3(1): micro-undertakings. -/
def microLimits : Regime → Limits
  | .original2013 => ⟨350000, 700000, 10⟩
  | .delegated2023 => ⟨450000, 900000, 10⟩

/-- Art. 3(2) first subparagraph and Art. 3(5): small undertakings and groups. -/
def smallBase : Regime → Limits
  | .original2013 => ⟨4000000, 8000000, 50⟩
  | .delegated2023 => ⟨5000000, 10000000, 50⟩

/-- Art. 3(2) and (5) second subparagraph: ceiling of the national small thresholds. -/
def smallCeiling : Regime → Limits
  | .original2013 => ⟨6000000, 12000000, 50⟩
  | .delegated2023 => ⟨7500000, 15000000, 50⟩

/-- Art. 3(3), (4), (6) and (7): the medium/large boundary. -/
def mediumLimits : Regime → Limits
  | .original2013 => ⟨20000000, 40000000, 250⟩
  | .delegated2023 => ⟨25000000, 50000000, 250⟩

/-- The 2023 amounts are at least 25 % above the 2013 ones for balance sheet and turnover
(Delegated Directive 2023/2775, recital 3: about 24 % cumulative euro-area inflation, rounded);
exactly 25 % except for the micro thresholds, which were rounded up further. -/
theorem delegated_at_least_25_percent :
    ∀ l : Regime → Limits, l ∈ [microLimits, smallBase, smallCeiling, mediumLimits] →
      4 * (l .delegated2023).balanceSheet ≥ 5 * (l .original2013).balanceSheet ∧
      4 * (l .delegated2023).turnover ≥ 5 * (l .original2013).turnover := by
  intro l hl
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hl
  rcases hl with rfl | rfl | rfl | rfl <;> decide

/-- Delegated Directive 2023/2775, Art. 2(1): which thresholds apply for a financial year,
given whether the Member State used the option for financial years from 1 January 2023. -/
def regimeFor (earlyOption : Bool) (fyStart : Date) : Regime :=
  if (⟨2024, 1, 1⟩ : Date) ≤ fyStart then .delegated2023
  else if earlyOption && decide ((⟨2023, 1, 1⟩ : Date) ≤ fyStart) then .delegated2023
  else .original2013

/-- National choices for Art. 3: the regime and the small thresholds actually transposed. -/
structure NationalOptions where
  regime : Regime
  smallBalanceSheet : Nat
  smallTurnover : Nat
  deriving Repr, DecidableEq

/-- Art. 3(2) second subparagraph: national small thresholds may only exceed the base
amounts, up to the ceiling. -/
def NationalOptions.Valid (o : NationalOptions) : Prop :=
  (smallBase o.regime).balanceSheet ≤ o.smallBalanceSheet ∧
  o.smallBalanceSheet ≤ (smallCeiling o.regime).balanceSheet ∧
  (smallBase o.regime).turnover ≤ o.smallTurnover ∧
  o.smallTurnover ≤ (smallCeiling o.regime).turnover

instance (o : NationalOptions) : Decidable o.Valid := inferInstanceAs (Decidable (_ ∧ _))

/-- Default transposition: the base small thresholds. -/
def NationalOptions.base (r : Regime) : NationalOptions :=
  ⟨r, (smallBase r).balanceSheet, (smallBase r).turnover⟩

/-- Small limits as transposed. -/
def smallLimits (o : NationalOptions) : Limits := ⟨o.smallBalanceSheet, o.smallTurnover, 50⟩

/-- Under valid options the limits are ordered: micro below small below medium. -/
theorem limits_ordered (o : NationalOptions) (h : o.Valid) :
    (microLimits o.regime).le (smallLimits o) ∧ (smallLimits o).le (mediumLimits o.regime) := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  cases hr : o.regime <;> simp only [hr, microLimits, smallBase, smallCeiling, mediumLimits,
    smallLimits, Limits.le] at * <;> omega

/-- Size categories of undertakings. -/
inductive Size where
  | micro
  | small
  | medium
  | large
  deriving DecidableEq, Repr

/-- Rank of a size category, for comparisons. -/
def Size.rank : Size → Nat
  | .micro => 0
  | .small => 1
  | .medium => 2
  | .large => 3

/-- Category from the three "exceeds" flags (micro, small and medium limits). -/
def sizeOfFlags (exMicro exSmall exMedium : Bool) : Size :=
  if exMedium then .large else if exSmall then .medium else if exMicro then .small else .micro

/-- Art. 3(1) to (4) on a single balance sheet date. -/
def rawSize (o : NationalOptions) (f : Figures) : Size :=
  sizeOfFlags (exceedsLimits (microLimits o.regime) f) (exceedsLimits (smallLimits o) f)
    (exceedsLimits (mediumLimits o.regime) f)

/-- Art. 3(4): large exactly when two of the three medium limits are exceeded. -/
theorem rawSize_large_iff (o : NationalOptions) (f : Figures) :
    rawSize o f = .large ↔ exceedsLimits (mediumLimits o.regime) f = true := by
  unfold rawSize sizeOfFlags
  cases exceedsLimits (mediumLimits o.regime) f <;>
    cases exceedsLimits (smallLimits o) f <;> cases exceedsLimits (microLimits o.regime) f <;>
    simp

/-- The 2023 inflation adjustment can only lower the category of an undertaking: whatever is
small (resp. micro) under the 2013 amounts is so under the 2023 amounts. -/
theorem delegated_relief (f : Figures) :
    (withinLimits (smallBase .original2013) f = true →
      withinLimits (smallBase .delegated2023) f = true) ∧
    (withinLimits (microLimits .original2013) f = true →
      withinLimits (microLimits .delegated2023) f = true) ∧
    (withinLimits (mediumLimits .original2013) f = true →
      withinLimits (mediumLimits .delegated2023) f = true) := by
  refine ⟨within_mono ?_ f, within_mono ?_ f, within_mono ?_ f⟩ <;>
    simp [Limits.le, smallBase, microLimits, mediumLimits]

/-! ## Art. 3(10): two consecutive financial years

"Where, on its balance sheet date, an undertaking or a group exceeds or ceases to exceed the
limits of two of the three criteria ..., that fact shall affect the application of the
derogations ... only if it occurs in two consecutive financial years." The status for one set
of limits changes only when two consecutive years both show the new state. Assumption (the
Directive is silent): in the first financial year the status follows that year's figures, as
most Member States provide for newly formed undertakings. When the thresholds changed in 2024,
the new amounts are applied to the whole history (as several Member States did). -/

/-- Status after a list of yearly observations, given the current status and the previous
observation. -/
def stickyGo (status prev : Bool) : List Bool → Bool
  | [] => status
  | c :: rest => stickyGo (if prev == c then c else status) c rest

/-- Status in the last year of a chronological list of yearly "exceeds" observations. -/
def sticky : List Bool → Bool
  | [] => false
  | x :: rest => stickyGo x x rest

/-- Two consecutive years with the same observation fix the status, whatever came before. -/
theorem stickyGo_two (l : List Bool) (c : Bool) :
    ∀ s p, stickyGo s p (l ++ [c, c]) = c := by
  induction l with
  | nil => intro s p; simp [stickyGo]
  | cons x xs ih => intro s p; simp only [List.cons_append, stickyGo]; exact ih _ _

/-- Art. 3(10): after two consecutive years beyond (or within) the limits, the status follows. -/
theorem sticky_two (l : List Bool) (c : Bool) : sticky (l ++ [c, c]) = c := by
  cases l with
  | nil => simp [sticky, stickyGo]
  | cons x xs => simp only [List.cons_append, sticky]; exact stickyGo_two xs c x x

/-- A single deviating year does not change the status. -/
theorem stickyGo_blip (s : Bool) : stickyGo s s [!s] = s := by cases s <;> rfl

/-- A deviating year followed by a return also leaves the status unchanged. -/
theorem stickyGo_blip_back (s : Bool) : stickyGo s s [!s, s] = s := by cases s <;> rfl

/-- Constant figures give the constant status. -/
theorem sticky_replicate (n : Nat) (b : Bool) : sticky (List.replicate (n + 1) b) = b := by
  have h : ∀ m, stickyGo b b (List.replicate m b) = b := by
    intro m; induction m with
    | zero => rfl
    | succ k ih => simp [List.replicate_succ, stickyGo, ih]
  simp [List.replicate_succ, sticky, h]

/-- The two-year rule preserves the nesting of the categories: if each year's observation for
the higher limits implies that for the lower limits, the same holds for the statuses. -/
theorem stickyGo_imp (l : List (Bool × Bool)) :
    ∀ s₁ s₂ p₁ p₂ : Bool, (s₁ = true → s₂ = true) → (p₁ = true → p₂ = true) →
      (∀ x ∈ l, x.1 = true → x.2 = true) →
      stickyGo s₁ p₁ (l.map Prod.fst) = true → stickyGo s₂ p₂ (l.map Prod.snd) = true := by
  induction l with
  | nil => intro s₁ s₂ p₁ p₂ hs _ _ h; exact hs h
  | cons x xs ih =>
    intro s₁ s₂ p₁ p₂ hs hp hl h
    simp only [List.map_cons, stickyGo] at h ⊢
    have hx := hl x (by simp)
    have hxs : ∀ y ∈ xs, y.1 = true → y.2 = true := fun y hy => hl y (by simp [hy])
    refine ih _ _ _ _ ?_ hx hxs h
    obtain ⟨a, b⟩ := x
    cases s₁ <;> cases s₂ <;> cases p₁ <;> cases p₂ <;> cases a <;> cases b <;> simp_all

/-- Category taking Art. 3(10) into account, from the chronological list of figures (the last
entry is the financial year concerned). -/
def sizeWithHistory (o : NationalOptions) (hist : List Figures) : Size :=
  sizeOfFlags (sticky (hist.map (exceedsLimits (microLimits o.regime))))
    (sticky (hist.map (exceedsLimits (smallLimits o))))
    (sticky (hist.map (exceedsLimits (mediumLimits o.regime))))

/-- With constant figures the two-year rule gives the single-date category. -/
theorem sizeWithHistory_const (o : NationalOptions) (f : Figures) (n : Nat) :
    sizeWithHistory o (List.replicate (n + 1) f) = rawSize o f := by
  simp only [sizeWithHistory, rawSize, List.map_replicate, sticky_replicate]

/-- Art. 40: a public-interest entity is treated as a large undertaking whatever its figures. -/
def category (pie : Bool) (s : Size) : Size := if pie then .large else s

/-! ## Groups (Art. 3(5) to (8)) -/

/-- Size categories of groups (there are no micro groups). -/
inductive GroupSize where
  | small
  | medium
  | large
  deriving DecidableEq, Repr

/-- Art. 3(8): consolidated (net) basis, or aggregate (gross) basis without set-off and
eliminations, in which case the balance sheet and turnover limits are increased by 20 %. -/
inductive Basis where
  | net
  | gross
  deriving DecidableEq, Repr

/-- Limits adjusted for the basis of calculation (+20 %, i.e. times 6/5). -/
def adjust (b : Basis) (l : Limits) : Limits :=
  match b with
  | .net => l
  | .gross => ⟨l.balanceSheet * 6 / 5, l.turnover * 6 / 5, l.employees⟩

/-- Art. 3(5) to (7) on the parent's balance sheet date. -/
def groupSize (o : NationalOptions) (b : Basis) (f : Figures) : GroupSize :=
  if withinLimits (adjust b (smallLimits o)) f then .small
  else if withinLimits (adjust b (mediumLimits o.regime)) f then .medium
  else .large

/-- A group is small exactly when it is within the (adjusted) small limits. -/
theorem groupSize_small_iff (o : NationalOptions) (b : Basis) (f : Figures) :
    groupSize o b f = .small ↔ withinLimits (adjust b (smallLimits o)) f = true := by
  unfold groupSize
  split
  · simp_all
  · rename_i h; simp only [h]; split <;> simp

/-- The gross basis never makes a group larger: a small group on the net basis is small on
the gross basis. -/
theorem gross_le_net (o : NationalOptions) (f : Figures) :
    groupSize o .net f = .small → groupSize o .gross f = .small := by
  rw [groupSize_small_iff, groupSize_small_iff]
  apply within_mono
  simp only [adjust, Limits.le]; omega

/-! ## Art. 3(9): conversion into national currencies -/

/-- The paragraphs of Art. 3 that set amounts. -/
inductive Para where
  | p1 | p2 | p3 | p4 | p5 | p6 | p7
  deriving DecidableEq, Repr

/-- Rounding by up to 5 % is allowed for paragraphs 1, 3, 4, 6 and 7, not for the small
thresholds of paragraphs 2 and 5 (which have their own national band). -/
def roundingAllowed : Para → Bool
  | .p2 | .p5 => false
  | _ => true

/-- Whether a national amount (expressed in euro at the official rate) is an acceptable
conversion of the euro amount `exact`. -/
def conversionOK (p : Para) (exact national : Nat) : Bool :=
  if roundingAllowed p then 19 * exact ≤ 20 * national && 20 * national ≤ 21 * exact
  else national == exact

/-- The small thresholds cannot be rounded. -/
theorem small_not_rounded (exact national : Nat) (h : national ≠ exact) :
    conversionOK .p2 exact national = false ∧ conversionOK .p5 exact national = false := by
  simp [conversionOK, roundingAllowed, h]

/-! ## Exemptions by category -/

/-- Simplifications and exemptions available to a category. -/
inductive Derogation where
  /-- Art. 36(1) and (2): micro-undertaking regime. -/
  | microRegime
  /-- Art. 14(1): abridged balance sheet. -/
  | abridgedBalanceSheet
  /-- Art. 14(2): abridged profit and loss account. -/
  | abridgedProfitAndLoss
  /-- Art. 19(3): no management report. -/
  | noManagementReport
  /-- Art. 31(1): no publication of the P&L and management report. -/
  | noPublicationPL
  /-- Art. 31(2): abridged publication for medium-sized undertakings. -/
  | abridgedPublication
  /-- Art. 34(1) a contrario: no statutory audit. -/
  | noStatutoryAudit
  deriving DecidableEq, Repr

/-- Largest category (rank) to which a derogation is open (Art. 36(6): micro-undertakings are
otherwise regarded as small). -/
def Derogation.maxRank : Derogation → Nat
  | .microRegime => 0
  | .abridgedBalanceSheet | .noManagementReport | .noPublicationPL | .noStatutoryAudit => 1
  | .abridgedProfitAndLoss | .abridgedPublication => 2

/-- Whether a derogation may be made available. Art. 40: none for public-interest entities;
Art. 36(7): no micro regime for investment undertakings and financial holding undertakings. -/
def derogationAvailable (s : Size) (pie investmentOrHolding : Bool) (d : Derogation) : Bool :=
  !pie && decide (s.rank ≤ d.maxRank) && !(d == .microRegime && investmentOrHolding)

/-- Public-interest entities get no simplification. -/
theorem pie_no_derogation (s : Size) (ih : Bool) (d : Derogation) :
    derogationAvailable s true ih d = false := by simp [derogationAvailable]

/-- Large undertakings get no simplification. -/
theorem large_no_derogation (pie ih : Bool) (d : Derogation) :
    derogationAvailable .large pie ih d = false := by
  cases d <;> simp [derogationAvailable, Size.rank, Derogation.maxRank]

/-- Derogations are downward closed: what is open to a category is open to a smaller one. -/
theorem derogation_mono {s t : Size} (h : t.rank ≤ s.rank) (pie ih : Bool) (d : Derogation) :
    derogationAvailable s pie ih d = true → derogationAvailable t pie ih d = true := by
  simp only [derogationAvailable, Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq]
  intro ⟨⟨h1, h2⟩, h3⟩
  exact ⟨⟨h1, by omega⟩, h3⟩

/-- Art. 34(1): statutory audit for public-interest entities, medium-sized and large
undertakings. -/
def auditRequired (s : Size) (pie : Bool) : Bool := pie || decide (2 ≤ s.rank)

/-- The audit requirement and the audit exemption are complementary. -/
theorem audit_iff_no_exemption (s : Size) (pie ih : Bool) :
    auditRequired s pie = !derogationAvailable s pie ih .noStatutoryAudit := by
  cases s <;> cases pie <;> simp [auditRequired, derogationAvailable, Size.rank,
    Derogation.maxRank]

/-- Art. 30(1): publication within 12 months after the balance sheet date (also Art. 40d(1)
and Art. 48d(1)). -/
def publicationDeadline (balanceSheetDate : Date) : Date := balanceSheetDate.addMonths 12

/-! ## Art. 23: exemptions from consolidation -/

/-- Art. 23(1) and (2): small groups are exempt, medium-sized groups if the Member State so
provides, unless an affiliated undertaking is a public-interest entity. -/
def consolidationExempt (mediumOption : Bool) (g : GroupSize) (anyPIE : Bool) : Bool :=
  !anyPIE && (g == .small || (mediumOption && g == .medium))

/-- Large groups are never exempt under Art. 23(1) and (2). -/
theorem large_group_consolidates (m p : Bool) : consolidationExempt m .large p = false := by
  simp [consolidationExempt]

/-- Art. 23(3) and (4): exemption of an intermediate parent undertaking. -/
structure IntermediateParent where
  /-- Its own parent is governed by the law of a Member State. -/
  parentInEU : Bool
  /-- Percentage of shares held by the parent (shares held by board members under a legal or
  statutory obligation ignored). -/
  holdingPct : Nat
  /-- Remaining shareholders approved the exemption. -/
  minorityApproved : Bool
  /-- It is a PIE with securities admitted to trading (Art. 2(1)(a)). -/
  listedPIE : Bool
  /-- The conditions of Art. 23(4) (inclusion in EU consolidated accounts, publication, notes). -/
  conditions4 : Bool
  deriving Repr, DecidableEq

/-- Art. 23(3): mandatory exemption, whatever the size of the group. -/
def intermediateExempt (p : IntermediateParent) : Bool :=
  p.parentInEU && !p.listedPIE && p.conditions4 &&
    (p.holdingPct == 100 || (decide (90 ≤ p.holdingPct) && p.minorityApproved))

/-- Below 90 % there is no Art. 23(3) exemption. -/
theorem intermediate_below_90 (p : IntermediateParent) (h : p.holdingPct < 90) :
    intermediateExempt p = false := by
  have h1 : p.holdingPct ≠ 100 := by omega
  have h2 : ¬ 90 ≤ p.holdingPct := by omega
  simp [intermediateExempt, h1, h2]

/-! ## Sustainability reporting (Arts. 19a, 29a, 40a; Art. 5(2) CSRD) -/

/-- Arts. 19a(1) and 29a(1) as replaced by Directive 2026/470 (also Art. 19(1) fourth
subparagraph): net turnover above EUR 450 million and more than 1 000 employees, both. -/
def exceedsCSRD (turnover employees : Nat) : Bool :=
  decide (450000000 < turnover) && decide (1000 < employees)

/-- What has to be reported for a financial year. -/
inductive Duty where
  | none
  /-- Non-financial statement, Art. 19a and 29a as inserted by Directive 2014/95 (NFRD). -/
  | nonFinancialStatement
  /-- Sustainability reporting under Art. 19a or 29a as inserted by the CSRD. -/
  | sustainabilityReport
  deriving DecidableEq, Repr

/-- Member State choice under Art. 5(2), last subparagraph, CSRD (inserted by 2026/470). -/
structure MSChoices where
  /-- Exempt wave-1 undertakings below the new thresholds for financial years 2025 and 2026. -/
  waveOneRelief : Bool
  deriving Repr, DecidableEq

/-- Phase-in of Art. 5(2) CSRD as amended by 2025/794 and 2026/470, preceded by the NFRD
(applicable from financial years starting in 2017; Art. 4 of Directive 2014/95). `wave1` is
the old population: large public-interest entity (or PIE parent of a large group) with more
than 500 employees (on a consolidated basis for groups). -/
def phaseInDuty (ms : MSChoices) (fyStart : Date) (wave1 : Bool) (turnover employees : Nat) :
    Duty :=
  if fyStart < (⟨2017, 1, 1⟩ : Date) then .none
  else if fyStart < (⟨2024, 1, 1⟩ : Date) then
    if wave1 then .nonFinancialStatement else .none
  else if fyStart < (⟨2027, 1, 1⟩ : Date) then
    if wave1 then
      if ms.waveOneRelief && decide ((⟨2025, 1, 1⟩ : Date) ≤ fyStart) &&
          !exceedsCSRD turnover employees then .none
      else .sustainabilityReport
    else .none
  else if exceedsCSRD turnover employees then .sustainabilityReport else .none

/-- An undertaking (individual figures). -/
structure Undertaking where
  pie : Bool
  /-- Large undertaking within Art. 3(4), with Art. 3(10) applied. -/
  large : Bool
  turnover : Nat
  employees : Nat
  /-- Included in the consolidated sustainability reporting of a parent (Art. 19a(9), (10)). -/
  coveredByParent : Bool
  deriving Repr, DecidableEq

/-- Art. 19a duty of an undertaking for a financial year. -/
def individualDuty (ms : MSChoices) (fyStart : Date) (u : Undertaking) : Duty :=
  if u.coveredByParent then .none
  else phaseInDuty ms fyStart (u.pie && u.large && decide (500 < u.employees)) u.turnover
    u.employees

/-- A parent undertaking with consolidated figures. -/
structure Parent where
  pie : Bool
  /-- The group is large within Art. 3(7). -/
  largeGroup : Bool
  turnover : Nat
  employees : Nat
  deriving Repr, DecidableEq

/-- Art. 29a duty of a parent undertaking. -/
def consolidatedDuty (ms : MSChoices) (fyStart : Date) (p : Parent) : Duty :=
  phaseInDuty ms fyStart (p.pie && p.largeGroup && decide (500 < p.employees)) p.turnover
    p.employees

/-- With at most 500 employees no sustainability report is ever due: this covers all SMEs,
listed or not (wave 3 deleted by 2026/470). -/
theorem no_report_at_most_500 (ms : MSChoices) (fy : Date) (w : Bool) (t e : Nat)
    (he : e ≤ 500) (hw : w = true → 500 < e) : phaseInDuty ms fy w t e ≠ .sustainabilityReport := by
  have hw' : w = false := by cases w <;> simp_all; omega
  have hx : exceedsCSRD t e = false := by
    simp [exceedsCSRD]; intro _; omega
  unfold phaseInDuty
  subst hw'
  repeat (first | split | simp_all)

/-- Corollary for undertakings. -/
theorem individual_no_report_at_most_500 (ms : MSChoices) (fy : Date) (u : Undertaking)
    (h : u.employees ≤ 500) : individualDuty ms fy u ≠ .sustainabilityReport := by
  unfold individualDuty
  split
  · simp
  · exact no_report_at_most_500 ms fy _ _ _ h (by simp)

/-- Stop-the-clock: an undertaking outside wave 1 reports for no financial year starting
before 1 January 2027. -/
theorem stop_the_clock (ms : MSChoices) (fy : Date) (t e : Nat)
    (h : fy < (⟨2027, 1, 1⟩ : Date)) : phaseInDuty ms fy false t e = .none := by
  unfold phaseInDuty
  repeat (first | split | simp_all)

/-- Order helper: a date on or after `b` is not before an earlier date `a`. -/
theorem not_lt_of_le_date {a b fy : Date} (hab : a.toDays ≤ b.toDays) (h : b ≤ fy) :
    ¬ fy < a := by
  change b.toDays ≤ fy.toDays at h
  change ¬ fy.toDays < a.toDays
  omega

/-- From financial year 2027 the scope is exactly the cumulative test. -/
theorem from_2027_iff (ms : MSChoices) (fy : Date) (w : Bool) (t e : Nat)
    (h : (⟨2027, 1, 1⟩ : Date) ≤ fy) :
    phaseInDuty ms fy w t e = .sustainabilityReport ↔ exceedsCSRD t e = true := by
  have h1 : ¬ fy < (⟨2017, 1, 1⟩ : Date) := not_lt_of_le_date (by decide) h
  have h2 : ¬ fy < (⟨2024, 1, 1⟩ : Date) := not_lt_of_le_date (by decide) h
  have h3 : ¬ fy < (⟨2027, 1, 1⟩ : Date) := not_lt_of_le_date (by decide) h
  unfold phaseInDuty
  simp only [h1, h2, h3, ite_false]
  cases exceedsCSRD t e <;> simp

/-- The scope from 2027 is monotone in turnover and employees. -/
theorem csrd_mono {t t' e e' : Nat} (ht : t ≤ t') (he : e ≤ e') :
    exceedsCSRD t e = true → exceedsCSRD t' e' = true := by
  simp only [exceedsCSRD, Bool.and_eq_true, decide_eq_true_eq]; omega

/-- Value chain (Art. 19a(3) third subparagraph): a protected undertaking had at most 1 000
employees in the preceding financial year. -/
def protectedUndertaking (employeesPrevFY : Nat) : Bool := decide (employeesPrevFY ≤ 1000)

/-- Art. 19a(3) fourth subparagraph (a), (b): a contractual requirement on a protected
undertaking to provide information beyond the voluntary standards is not binding. -/
def requestBinding (isProtected beyondVoluntary : Bool) : Bool :=
  !(isProtected && beyondVoluntary)

/-- Every undertaking outside the CSRD scope by employees is protected (same year figures). -/
theorem outside_scope_protected (t e : Nat) (h : e ≤ 1000) :
    exceedsCSRD t e = false ∧ protectedUndertaking e = true := by
  simp [exceedsCSRD, protectedUndertaking, h]

/-- A third-country group (Art. 40a(1)). -/
structure ThirdCountryGroup where
  /-- Net turnover in the Union in the last two consecutive financial years. -/
  euTurnoverPrev : Nat
  euTurnoverLast : Nat
  /-- Financial holding with independent subsidiaries (Art. 40a(1) last subparagraph). -/
  independentFinancialHolding : Bool
  deriving Repr, DecidableEq

/-- Art. 40a applies (Art. 5(2) second subparagraph CSRD: financial years starting on or after
1 January 2028), with EUR 450 million Union turnover in each of the last two years. -/
def art40aApplies (fyStart : Date) (g : ThirdCountryGroup) : Bool :=
  decide ((⟨2028, 1, 1⟩ : Date) ≤ fyStart) && decide (450000000 < g.euTurnoverPrev) &&
    decide (450000000 < g.euTurnoverLast)

/-- Art. 40a(1) first and second subparagraphs: an EU subsidiary with more than
EUR 200 million net turnover in the preceding financial year reports. -/
def subsidiaryReports (fy : Date) (g : ThirdCountryGroup) (turnoverPrev : Nat) : Bool :=
  art40aApplies fy g && decide (200000000 < turnoverPrev)

/-- Art. 40a(1) third and fourth subparagraphs: a branch reports only if there is no such
subsidiary and its turnover exceeded EUR 200 million in the preceding financial year. -/
def branchReports (fy : Date) (g : ThirdCountryGroup) (hasReportingSubsidiary : Bool)
    (turnoverPrev : Nat) : Bool :=
  art40aApplies fy g && !hasReportingSubsidiary && decide (200000000 < turnoverPrev)

/-- The report is optional for independent financial holdings. -/
def art40aMandatory (g : ThirdCountryGroup) : Bool := !g.independentFinancialHolding

/-- A branch never reports when the group has a reporting subsidiary. -/
theorem branch_subsidiary_exclusive (fy : Date) (g : ThirdCountryGroup) (t : Nat) :
    branchReports fy g true t = false := by simp [branchReports]

/-- No third-country report for financial years before 2028. -/
theorem no_art40a_before_2028 (fy : Date) (g : ThirdCountryGroup)
    (h : fy < (⟨2028, 1, 1⟩ : Date)) : art40aApplies fy g = false := by
  have : ¬ (⟨2028, 1, 1⟩ : Date) ≤ fy := by
    change fy.toDays < (⟨2028, 1, 1⟩ : Date).toDays at h
    change ¬ (⟨2028, 1, 1⟩ : Date).toDays ≤ fy.toDays
    omega
  simp [art40aApplies, this]

/-! ## Chapter 10: payments to governments -/

/-- Art. 42: large undertakings and all public-interest entities active in the extractive
industry or the logging of primary forests, unless included in an EU parent's consolidated
report (Art. 42(2)). -/
def paymentsReportRequired (s : Size) (pie extractiveOrLogging coveredByEUParent : Bool) : Bool :=
  extractiveOrLogging && (pie || s == .large) && !coveredByEUParent

/-- Art. 43(1): payments (single or series of related payments) below EUR 100 000 in a
financial year need not be reported. -/
def paymentMustBeReported (amount : Nat) : Bool := decide (100000 ≤ amount)

/-! ## Chapter 10a: report on income tax information (public CbCR) -/

/-- EUR 750 million (Art. 48b(1)). -/
def cbcrThreshold : Nat := 750000000

/-- Entry and exit rule shared by Art. 48b(1), (4) and (5): the obligation starts when the
amount exceeded the threshold in each of the last two consecutive financial years and ends when
it fell below it in each of them; otherwise the status is kept. -/
def twoYearStep (threshold : Nat) (status : Bool) (prev cur : Nat) : Bool :=
  if threshold < prev && threshold < cur then true
  else if prev < threshold && cur < threshold then false
  else status

/-- Status over a chronological list of yearly amounts. -/
def twoYearGo (threshold : Nat) (status : Bool) (prev : Nat) : List Nat → Bool
  | [] => status
  | c :: rest => twoYearGo threshold (twoYearStep threshold status prev c) c rest

/-- Status in the last year (not subject before any history). -/
def twoYearStatus (threshold : Nat) : List Nat → Bool
  | [] => false
  | x :: rest => twoYearGo threshold false x rest

/-- Two consecutive years above the threshold create the obligation. -/
theorem twoYear_enter (T : Nat) (l : List Nat) (a b : Nat) (ha : T < a) (hb : T < b) :
    ∀ s p, twoYearGo T s p (l ++ [a, b]) = true := by
  induction l with
  | nil => intro s p; simp [twoYearGo, twoYearStep, ha, hb]
  | cons x xs ih => intro s p; simp only [List.cons_append, twoYearGo]; exact ih _ _

/-- Two consecutive years below the threshold end it. -/
theorem twoYear_exit (T : Nat) (l : List Nat) (a b : Nat) (ha : a < T) (hb : b < T) :
    ∀ s p, twoYearGo T s p (l ++ [a, b]) = false := by
  induction l with
  | nil =>
    intro s p
    have : ¬ T < a := by omega
    simp [twoYearGo, twoYearStep, ha, hb, this]
  | cons x xs ih => intro s p; simp only [List.cons_append, twoYearGo]; exact ih _ _

/-- Revenue exactly at EUR 750 million neither starts nor ends the obligation ("exceeded" and
"falls below" leave a gap). -/
theorem twoYear_at_threshold (T : Nat) (s : Bool) (x : Nat) : twoYearStep T s T x = s := by
  simp [twoYearStep]

/-- Art. 48i(1): Chapter 10a applies at the latest from the first financial year starting on
or after 22 June 2024. -/
def cbcrApplies (fyStart : Date) : Bool := decide ((⟨2024, 6, 22⟩ : Date) ≤ fyStart)

/-- An EU ultimate parent or standalone undertaking (Art. 48b(1) to (3)). -/
structure EUTopUndertaking where
  /-- Consolidated (or individual) revenue, chronological, last entry the year concerned. -/
  revenues : List Nat
  /-- All entities and branches within a single Member State and no other jurisdiction. -/
  singleMemberState : Bool
  /-- Reports under Art. 89 CRD covering all activities. -/
  crdReport : Bool
  deriving Repr, DecidableEq

/-- Art. 48b(1) to (3). -/
def euTopReports (fy : Date) (u : EUTopUndertaking) : Bool :=
  cbcrApplies fy && twoYearStatus cbcrThreshold u.revenues && !u.singleMemberState &&
    !u.crdReport

/-- EU presence of a group whose ultimate parent (or standalone undertaking) is not governed by
the law of a Member State (Art. 48b(4) to (6)). -/
structure NonEUGroup where
  revenues : List Nat
  /-- The non-EU top undertaking publishes a compliant report itself (Art. 48b(6)). -/
  publishesCompliantReport : Bool
  deriving Repr, DecidableEq

/-- Art. 48b(4): medium-sized and large subsidiaries report. -/
def subsidiaryCbCR (fy : Date) (g : NonEUGroup) (subsidiarySize : Size) : Bool :=
  cbcrApplies fy && twoYearStatus cbcrThreshold g.revenues && !g.publishesCompliantReport &&
    decide (2 ≤ subsidiarySize.rank)

/-- Art. 48b(5): branches whose net turnover exceeded the transposed Art. 3(2) small turnover
threshold for two consecutive years, where there is no medium-sized or large subsidiary. -/
def branchCbCR (fy : Date) (o : NationalOptions) (g : NonEUGroup)
    (hasMediumOrLargeSubsidiary : Bool) (branchTurnovers : List Nat) : Bool :=
  cbcrApplies fy && twoYearStatus cbcrThreshold g.revenues && !g.publishesCompliantReport &&
    !hasMediumOrLargeSubsidiary && twoYearStatus o.smallTurnover branchTurnovers

/-- Small subsidiaries never report under Art. 48b(4). -/
theorem small_subsidiary_no_cbcr (fy : Date) (g : NonEUGroup) :
    subsidiaryCbCR fy g .small = false ∧ subsidiaryCbCR fy g .micro = false := by
  simp [subsidiaryCbCR, Size.rank]

/-- The safe harbour of Art. 48b(6) switches off both (4) and (5). -/
theorem safe_harbour (fy : Date) (o : NationalOptions) (g : NonEUGroup) (s : Size) (b : Bool)
    (l : List Nat) (h : g.publishesCompliantReport = true) :
    subsidiaryCbCR fy g s = false ∧ branchCbCR fy o g b l = false := by
  simp [subsidiaryCbCR, branchCbCR, h]

/-- Art. 48c(6): information may be omitted temporarily, never for jurisdictions on Annex I
or II of the EU list of non-cooperative jurisdictions, and must be published within five
years of the original omission. -/
def omissionAllowed (euListedJurisdiction : Bool) : Bool := !euListedJurisdiction

/-- Latest date for publishing omitted information. -/
def omissionDisclosureDeadline (omittedOn : Date) : Date := omittedOn.addMonths 60

/-! ### Art. 54 of 32013L0034: entry into force -/

/-- Art. 54 of 32013L0034: publication in the Official Journal on 29 June 2013. -/
def art54Publication : EuLaw.Time.Date := ⟨2013, 6, 29⟩

/-- Art. 54 of 32013L0034: entry into force on the twentieth day following its publication, that is 19 July 2013. -/
def art54EntryIntoForce : EuLaw.Time.Date := ⟨2013, 7, 19⟩

end EuLaw.Company.Accounting
