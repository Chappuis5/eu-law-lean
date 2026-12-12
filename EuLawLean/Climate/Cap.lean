import EuLawLean.Time.Calendar
/-!
# Directive 2003/87/EC (EU ETS): the Union-wide quantity of allowances (cap), Art. 9

Sources, retrieved from CELLAR on 10 December 2026:
* Consolidated Directive 2003/87/EC, version 02003L0087-20240301 (the latest consolidation;
  the last amending acts are Directives (EU) 2023/958 and 2023/959, Regulation (EU) 2023/435 and
  Regulation (EU) 2024/795). No later act amends the text of the Directive. Regulation (EU)
  2026/667 (OJ L, 18.3.2026, amending the European Climate Law for the 2040 target) contains, in
  its Art. 2, a stand-alone rule postponing ETS2 to 2028 (see `EuLaw.Climate.ETS2`).
* Commission Decision (EU) 2023/1575 of 27 July 2023 (2024 quantity).
* Commission Implementing Decision (EU) 2026/1862 of 23 July 2026 (cross-sectoral correction
  factor 2026 to 2030), recital 6 (2026 quantity).

## Art. 9 as amended by Directive (EU) 2023/959

"In 2024, the Union-wide quantity of allowances shall be decreased by 90 million allowances. In
2026, the Union-wide quantity of allowances shall be decreased by 27 million allowances. In 2024,
the Union-wide quantity of allowances shall be increased by 78,4 million allowances for maritime
transport. The linear factor shall be 4,3 % from 2024 to 2027 and 4,4 % from 2028." The factor
also applies to the 2018-2019 average maritime emissions. From 1 January 2026 and 1 January 2027
the quantity is increased for non-CO2 maritime emissions and for offshore ships respectively
(those allowances go to the Innovation Fund). Earlier factors: 1.74 % (2013 to 2020), 2.2 %
(2021 to 2023).

The linear factor applies to a fixed base (the 2008-2012 average annual quantity plus the
maritime base), so the cap falls by the same absolute amount each year ("decrease in a linear
manner"). Decision 2023/1575, recital 3: at 4.3 % "a yearly reduction ... of 87 924 231
allowances". The 2023 quantity was 1 485 575 977 and the 2024 quantity is 1 386 051 745
(Art. 1). Decision 2026/1862, recital 6: the 2026 quantity is 1 185 420 090.

## Figures checked, and what the brief got right or wrong

* 4.3 % for 2024 to 2027, 4.4 % from 2028: confirmed (Art. 9, fourth subparagraph).
* "Rebasing": the one-off cuts of 90 million (2024) and 27 million (2026) and the 78.4 million
  maritime increase (2024): confirmed.
* Decision 2023/1575 is off by one allowance against its own recitals:
  1 485 575 977 - 90 000 000 + 78 400 000 - 87 924 231 = 1 386 051 746, one more than the
  1 386 051 745 adopted (`decision_2023_1575_off_by_one`). The fractional part of the linear
  amount (the base is not an integer number of allowances) explains it; we anchor the trajectory
  on the adopted figure.
* 2026: 1 386 051 745 - 2 x 87 924 231 - 27 000 000 = 1 183 203 283; the published
  1 185 420 090 is 2 216 807 more. That difference is the Art. 9 increase for non-CO2 maritime
  emissions from 2026 (not published separately; derived here).

## Model

* `lrfBp y`: the linear factor in basis points (0.01 %).
* `lrfBase`: 2 044 749 559, the base derived from the published yearly reduction
  (2 044 749 559 x 430 / 10000 = 87 924 231.04). Derived, not published. At 4.4 % it gives
  89 968 980 allowances a year (rounded down).
* `capAfter off k`: the quantity for year 2024 + k, from the adopted 2024 figure, subtracting the
  yearly linear amount and the 2026 cut and adding the 2026 maritime increase and the 2027
  offshore increase `off` (not published as of December 2026; 0 by default). Natural-number
  subtraction: the cap cannot fall below zero.

Proved: the cap never increases from 2024 on (for any offshore increase up to one year's linear
reduction); the factor never decreases; with the present law, the cap is 17 868 099 in 2039 and
zero from 2040 on. Regulation 2026/667 (recital 44) asks for the trajectory to be revised "in a
manner that would allow for a limited amount of emissions after 2039": the model shows why.

Pending, not modelled: Commission proposal COM(2026) 616 of 17 July 2026 (procedure
2026/0212(COD)) revising the Directive and the MSR Decision (slower cap decline and free
allocation phase-out after the 2040 target), and COM(2026) 619 (2026/0211(COD), heat and fuel
benchmarks 2026 to 2030). Neither had been adopted on 10 December 2026.
Aviation allowances (Art. 3c) are outside the Art. 9 quantity and are not modelled.
-/

namespace EuLaw.Climate.Cap

/-- Art. 9: the linear factor in basis points (0.01 %): 1.74 % until 2020, 2.2 % from 2021,
    4.3 % from 2024 to 2027, 4.4 % from 2028. -/
def lrfBp (y : Nat) : Nat :=
  if y < 2021 then 174 else if y < 2024 then 220 else if y < 2028 then 430 else 440

/-- The base to which the linear factor applies, derived from the published yearly reduction of
    87 924 231 allowances at 4.3 % (Decision 2023/1575, recital 3). -/
def lrfBase : Nat := 2044749559

/-- Art. 9: the yearly linear reduction for year `y` (2024 on), rounded down. -/
def reduction (y : Nat) : Nat := lrfBase * lrfBp y / 10000

/-- Decision 2020/1722 and 2023/1575: the 2023 quantity. -/
def cap2023 : Nat := 1485575977

/-- Decision 2023/1575, Art. 1: the 2024 quantity. -/
def cap2024 : Nat := 1386051745

/-- Art. 9: one-off decrease of 27 million allowances in 2026. -/
def cut (y : Nat) : Nat := if y = 2026 then 27000000 else 0

/-- Art. 9, last subparagraph: increase from 2026 for non-CO2 maritime emissions, derived from
    the 2026 quantity published in Decision 2026/1862 (recital 6). -/
def maritimeNonCO2Increase2026 : Nat := 2216807

/-- Art. 9: increases for 2026 (non-CO2 maritime) and 2027 (offshore ships, `off`). -/
def increase (off y : Nat) : Nat :=
  if y = 2026 then maritimeNonCO2Increase2026 else if y = 2027 then off else 0

/-- The Union-wide quantity for year `2024 + k`, with offshore increase `off` in 2027. -/
def capAfter (off : Nat) : Nat → Nat
  | 0 => cap2024
  | k + 1 => capAfter off k + increase off (2025 + k) - reduction (2025 + k) - cut (2025 + k)

/-- The Union-wide quantity for year `y` (meaningful from 2024), offshore increase 0. -/
def capOf (y : Nat) : Nat := capAfter 0 (y - 2024)

/-! ## Theorems -/

/-- The published yearly reduction at 4.3 %. -/
theorem reduction_2024 : reduction 2024 = 87924231 := by decide

/-- At 4.4 % (from 2028) the yearly reduction is 89 968 980 allowances. -/
theorem reduction_2028 : reduction 2028 = 89968980 := by decide

/-- Decision 2023/1575 adopted one allowance less than its recitals compute. -/
theorem decision_2023_1575_off_by_one :
    cap2023 - 90000000 + 78400000 - reduction 2024 = cap2024 + 1 := by decide

/-- The model reproduces the 2026 quantity of Decision 2026/1862, recital 6. -/
theorem cap_2026 : capOf 2026 = 1185420090 := by decide

/-- The linear factor never decreases over time. -/
theorem lrfBp_mono {a b : Nat} (h : a ≤ b) : lrfBp a ≤ lrfBp b := by
  simp only [lrfBp]; split <;> split <;> (try split) <;> (try split) <;>
    (try split) <;> (try split) <;> omega

/-- The yearly reduction never decreases over time. -/
theorem reduction_mono {a b : Nat} (h : a ≤ b) : reduction a ≤ reduction b :=
  Nat.div_le_div_right (Nat.mul_le_mul_left _ (lrfBp_mono h))

/-- From 2024 the yearly reduction is at least 87 924 231 allowances. -/
theorem reduction_ge (y : Nat) (hy : 2024 ≤ y) : 87924231 ≤ reduction y := by
  rw [← reduction_2024]; exact reduction_mono hy

/-- The increases never exceed the reduction of the same year, provided the offshore increase is
    at most one year's linear reduction. -/
theorem increase_le (off y : Nat) (hoff : off ≤ 87924231) (hy : 2024 ≤ y) :
    increase off y ≤ reduction y := by
  have := reduction_ge y hy
  simp only [increase, maritimeNonCO2Increase2026]
  split
  · omega
  · split <;> omega

/-- Art. 9: the cap never increases from one year to the next (from 2024 on). -/
theorem capAfter_succ_le (off k : Nat) (hoff : off ≤ 87924231) :
    capAfter off (k + 1) ≤ capAfter off k := by
  have := increase_le off (2025 + k) hoff (by omega)
  simp only [capAfter]
  omega

/-- Art. 9: the cap is non-increasing over any span of years. -/
theorem capAfter_antitone (off : Nat) (hoff : off ≤ 87924231) {k m : Nat} (h : k ≤ m) :
    capAfter off m ≤ capAfter off k := by
  induction m with
  | zero => cases Nat.le_zero.mp h; exact Nat.le_refl _
  | succ m ih =>
    rcases Nat.lt_or_ge k (m + 1) with hk | hk
    · exact Nat.le_trans (capAfter_succ_le off m hoff) (ih (by omega))
    · cases Nat.le_antisymm h hk; exact Nat.le_refl _

/-- The cap in any year from 2024 on is at most the 2024 cap. -/
theorem capOf_le_2024 (y : Nat) : capOf y ≤ cap2024 :=
  capAfter_antitone 0 (by decide) (Nat.zero_le _)

/-- Calendar form: a later year never has a higher cap. -/
theorem capOf_antitone {a b : Nat} (h : a ≤ b) : capOf b ≤ capOf a :=
  capAfter_antitone 0 (by decide) (by omega)

/-- Under the present law, 17 868 099 allowances remain in 2039. -/
theorem cap_2039 : capOf 2039 = 17868099 := by decide

/-- Under the present law, the cap reaches zero in 2040. -/
theorem cap_2040 : capOf 2040 = 0 := by decide

/-- The cap stays at zero from 2040 on. -/
theorem cap_zero_from_2040 (y : Nat) (hy : 2040 ≤ y) : capOf y = 0 := by
  have := capOf_antitone hy
  rw [cap_2040] at this
  omega

/-! ### Art. 22a of 32003L0087: committee procedure -/

/-- Art. 22a(1) of 32003L0087: the Commission is assisted by the Climate Change Committee established by Article 26 of Regulation (EU) No 525/2013 of the European Parliament and of the Council ( 34 ), a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art22aCommittee : String := "the Climate Change Committee established by Article 26 of Regulation (EU) No 525/2013 of the European Parliament and of the Council ( 34 )"

/-- Art. 22a(2) of 32003L0087: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art22aExaminationProcedure : Bool := true

/-- Art. 22a(2) of 32003L0087: where the committee delivers no opinion, the Commission does not adopt the draft (third subparagraph of Art. 5(4) of Regulation 182/2011). -/
def art22aNoOpinionBars : Bool := true

/-! ### Art. 32 of 32003L0087: entry into force -/

/-- Art. 32 of 32003L0087: publication in the Official Journal on 25 October 2003. -/
def art32Publication : EuLaw.Time.Date := ⟨2003, 10, 25⟩

/-- Art. 32 of 32003L0087: entry into force on the day of its publication, that is 25 October 2003. -/
def art32EntryIntoForce : EuLaw.Time.Date := ⟨2003, 10, 25⟩

/-- Art. 33 of 32003L0087: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art33Addressees : List String := ["Member States"]

end EuLaw.Climate.Cap
