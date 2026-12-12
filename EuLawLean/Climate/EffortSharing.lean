import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2018/842: the Effort Sharing Regulation (ESR)

Regulation (EU) 2018/842 of the European Parliament and of the Council of 30 May 2018 on binding
annual greenhouse gas emission reductions by Member States from 2021 to 2030 contributing to
climate action to meet commitments under the Paris Agreement and amending Regulation (EU)
No 525/2013 (OJ L 156, 19.6.2018, p. 26), ELI http://data.europa.eu/eli/reg/2018/842/oj.

Version used: consolidated text 02018R0842-20230516, which incorporates the only amending act
recorded by CELLAR, Regulation (EU) 2023/857 of 19 April 2023 (M1). No later amendment is recorded.

## Checked figures and rules

* Art. 1: Union target of reducing the emissions of the ESR sectors "by 40 % below 2005 levels in
  2030" (30 % in the original text, as the Court recalls in C-565/19, paragraph 12).
* Art. 2(1), (3): scope: energy, industrial processes and product use, agriculture and waste,
  excluding ETS activities other than maritime transport; CO2 from civil aviation treated as zero.
* Art. 3(2): annual emission allocations (AEAs) are set for each year 2021 to 2030.
* Art. 4(1) and Annex I: 2030 reductions against 2005. Column 1 (the original 2018 targets, from
  0 % for Bulgaria to -40 %) still governs the 2021-2022 trajectory; column 2 (Reg 2023/857, from
  -10 % for Bulgaria to -50 %) governs 2023 to 2030. Malta is the only State with equal columns
  (-19 %).
* Art. 4(2)(a): 2021-2022: linear trajectory from the 2016-2018 average, starting at five-twelfths
  of the distance from 2019 to 2020 or in 2020, whichever gives the lower AEA, ending in 2030 at
  the column 1 limit.
* Art. 4(2)(b): 2023-2025: linear trajectory starting in 2022 at the 2022 AEA, ending in 2030 at
  the column 2 limit.
* Art. 4(2)(c): 2026-2030: linear trajectory starting on the 2021-2023 average at nine-twelfths of
  the distance from 2023 to 2024, ending in 2030 at the column 2 limit.
* Art. 4(4): Art. 6 total quantities reduced pro rata if the collective total exceeds 100 million.
* Art. 5(1), (2): borrowing up to 7.5 % (2021-2025) and 5 % (2026-2029) of the next year's AEA.
* Art. 5(3): banking up to 75 % of the 2021 AEA (for 2021) and up to 25 % of the AEAs up to that
  year (2022-2029).
* Art. 5(4): transfers of up to 10 % (2021-2025) and 15 % (2026-2030) of a year's AEA;
  Art. 5(5): transfers of a surplus without limit; Art. 5(5a): prior information of the Climate
  Change Committee; Art. 5(8): Art. 24a credits without quantitative limit.
* Art. 6 and Annex II: nine Member States may use cancelled ETS allowances, up to 2 % (Belgium,
  Denmark, Netherlands, Austria, Finland, Sweden), 4 % (Ireland, Luxembourg) or 7 % (Malta) of
  2005 emissions; notification by 31 December 2019, revisions by 31 December 2024 and 2027,
  Malta and late notifiers by 31 December 2023; one-tenth (2021-2030) or one-sixth (2025-2030)
  of the total cancelled each year; Art. 6(5) revisions affect 2026-2030 or 2028-2030.
* Art. 7 and Annex III: LULUCF net removals, for each of 2021-2025 and 2026-2030 at most half
  of the Annex III maximum. Annex III states a "Maximum total" of 262.2 million tonnes, but its 27
  entries add up to 261.98 million (`annexIII_sum`).
* Art. 8(1), (3): corrective action plan within three months of the Commission's finding; opinion
  within four months of receipt of the plan.
* Art. 9(1): compliance checks in 2027 (for 2021-2025) and 2032 (for 2026-2030); excess emissions
  multiplied by 1.08 added to the following year's emission figure, and transfers prohibited
  until compliance. Art. 9(2): deduction of a LULUCF debit for 2021-2025.
* Art. 10(2) and Annex IV: amounts added to the 2021 AEA of 13 Member States.
* Art. 11: safety reserve of up to 105 million tonnes, subject to the Union target; three
  eligibility conditions; up to 20 % of the 2013-2020 overachievement, pro rata if the collective
  quantity exceeds 105 million; Art. 11(4) remainder distributed proportionally to the remaining
  shortfall, not exceeding it.
* Art. 13(2), (6): delegation for five years from 9 July 2018, report nine months before the end,
  opposition three months before the end; objection period of two months, extendable by two.
* Art. 15(2): Commission report within six months of each global stocktake.
* Art. 17: entry into force on the twentieth day following publication (19 June 2018), that is
  9 July 2018 (`EuLaw.Institutions.OfficialJournal.entryIntoForce`).

Not modelled: Art. 10(1) adjustments (inputs only), Art. 12 (registry), Art. 14 (committee),
Art. 15a (scientific advice), Art. 16 (amendments to Regulation No 525/2013, since repealed).
The Commission implementing acts setting the AEAs under Art. 4(3) were not read here; their
figures are not modelled. Pending proposals were not checked against their text; none is
modelled. Art. 6(2) makes the cancelled ETS allowances count as in circulation for the Market
Stability Reserve (see `EuLaw.Climate.MSR`); this link is not formalised.

Case law: C-565/19 P Carvalho and Others v Parliament and Council (25 March 2021, operative part
read): the appeal against the order dismissing as inadmissible an action against, among others,
Art. 4(2) and Annex I is dismissed.

## Assumptions

* Emissions and allocations are in whole tonnes of CO2 equivalent; Annex I percentages are in
  tenths of a percent; Annex III figures in thousand tonnes. Every product with a percentage is
  rounded down (the Regulation does not say how the Commission rounds).
* Linear trajectories are interpolated exactly in months (Art. 4(2)(a)), quarters (Art. 4(2)(c))
  or years (Art. 4(2)(b)), then rounded down; the 2030 end point is always reached exactly.
* Art. 4(2)(a), "whichever results in a lower annual emission allocation", is applied year by year.
* Art. 5(3): the 75 % and 25 % levels cap the stock of banked allocations carried forward.
* Art. 6(4): a Member State notifying under Art. 6(3a) or (3b) is treated as spreading its whole
  total over 2025-2030 (one-sixth a year); mixed notifications are not modelled.
* Art. 7(1)(b) to (e) and Art. 11(2)(a), (c)(i) to (iii) are Boolean or numeric inputs.
* Art. 9(1)(a): the addition is `excess x 108 / 100` rounded down; for an excess below
  13 tonnes the rounding absorbs the 8 % (`addition_twelve`).
-/

namespace EuLaw.Climate.EffortSharing

open EuLaw.Time

/-! ## Art. 1: the Union target -/

/-- Art. 1 (as amended by Reg 2023/857): the Union reduction target for the ESR sectors in 2030,
    in percent below 2005 levels. -/
def unionTargetPct : Nat := 40

/-- Art. 1 in the original 2018 text (recalled in C-565/19, paragraph 12): 30 %. -/
def unionTargetPctOriginal : Nat := 30

/-! ## Art. 2: scope -/

/-- Art. 2(1), (3): sources of emissions. -/
inductive Source where
  /-- Art. 2(1): IPCC category energy (outside the ETS). -/
  | energy
  /-- Art. 2(1): industrial processes and product use (outside the ETS). -/
  | industrialProcesses
  /-- Art. 2(1): agriculture. -/
  | agriculture
  /-- Art. 2(1): waste. -/
  | waste
  /-- Art. 2(1): activities listed in Annex I to Directive 2003/87/EC (excluded). -/
  | etsActivity
  /-- Art. 2(1): the ETS activity "maritime transport", which remains in scope. -/
  | maritimeTransport
  /-- Art. 2(2): emissions and removals covered by Reg 2018/841 (LULUCF). -/
  | lulucf
  /-- Art. 2(3): CO2 from IPCC category 1.A.3.A civil aviation. -/
  | civilAviationCO2
  deriving DecidableEq, Repr

/-- Art. 2(1), (2): whether a source falls within the Regulation (Art. 7 and 9(2) aside). -/
def inScope : Source → Bool
  | .energy | .industrialProcesses | .agriculture | .waste | .maritimeTransport => true
  | .civilAviationCO2 => true
  | .etsActivity | .lulucf => false

/-- Art. 2(3): emissions of a source counted under the Regulation; civil aviation CO2 is treated
    as zero. -/
def counted (s : Source) (t : Nat) : Nat :=
  if s = .civilAviationCO2 then 0 else if inScope s then t else 0

/-- Art. 2(3): civil aviation CO2 never counts. -/
theorem civilAviation_zero (t : Nat) : counted .civilAviationCO2 t = 0 := by
  simp [counted]

/-- Art. 2(1): maritime transport counts although it is also an ETS activity. -/
theorem maritime_counted (t : Nat) : counted .maritimeTransport t = t := by
  simp [counted, inScope]

/-! ## Member States and Annexes I to IV -/

/-- Art. 4(1) and Annex I: the 27 Member States, in Annex I order. -/
inductive MemberState where
  | BE | BG | CZ | DK | DE | EE | IE | EL | ES | FR | HR | IT | CY | LV | LT | LU | HU | MT | NL
  | AT | PL | PT | RO | SI | SK | FI | SE
  deriving DecidableEq, Repr

/-- Annex I: the list of all Member States. -/
def allStates : List MemberState :=
  [.BE, .BG, .CZ, .DK, .DE, .EE, .IE, .EL, .ES, .FR, .HR, .IT, .CY, .LV, .LT, .LU, .HU, .MT,
   .NL, .AT, .PL, .PT, .RO, .SI, .SK, .FI, .SE]

/-- Annex I: every Member State is listed. -/
theorem mem_allStates (m : MemberState) : m ∈ allStates := by
  cases m <;> decide

/-- Annex I: 27 Member States. -/
theorem allStates_length : allStates.length = 27 := by decide

/-- Annex I, column 1 (original 2018 targets, Art. 4(2)(a)): 2030 reduction against 2005 in
    tenths of a percent. -/
def annexICol1 : MemberState → Nat
  | .BE => 350 | .BG => 0 | .CZ => 140 | .DK => 390 | .DE => 380 | .EE => 130 | .IE => 300
  | .EL => 160 | .ES => 260 | .FR => 370 | .HR => 70 | .IT => 330 | .CY => 240 | .LV => 60
  | .LT => 90 | .LU => 400 | .HU => 70 | .MT => 190 | .NL => 360 | .AT => 360 | .PL => 70
  | .PT => 170 | .RO => 20 | .SI => 150 | .SK => 120 | .FI => 390 | .SE => 400

/-- Annex I, column 2 (Reg 2023/857, Art. 4(1) and 4(2)(b), (c)): 2030 reduction against 2005
    in tenths of a percent. -/
def annexICol2 : MemberState → Nat
  | .BE => 470 | .BG => 100 | .CZ => 260 | .DK => 500 | .DE => 500 | .EE => 240 | .IE => 420
  | .EL => 227 | .ES => 377 | .FR => 475 | .HR => 167 | .IT => 437 | .CY => 320 | .LV => 170
  | .LT => 210 | .LU => 500 | .HU => 187 | .MT => 190 | .NL => 480 | .AT => 480 | .PL => 177
  | .PT => 287 | .RO => 127 | .SI => 270 | .SK => 227 | .FI => 500 | .SE => 500

/-- Annex I: column 2 is never less ambitious than column 1. -/
theorem col1_le_col2 (m : MemberState) : annexICol1 m ≤ annexICol2 m := by
  cases m <;> decide

/-- Annex I: Malta is the only Member State whose target was not raised by Reg 2023/857. -/
theorem col2_eq_col1_iff (m : MemberState) : annexICol2 m = annexICol1 m ↔ m = .MT := by
  cases m <;> decide

/-- Annex I, column 2: targets range from -10 % to -50 %. -/
theorem col2_range (m : MemberState) : 100 ≤ annexICol2 m ∧ annexICol2 m ≤ 500 := by
  cases m <;> decide

/-- Annex I, column 1: targets range from 0 % (Bulgaria) to -40 %. -/
theorem col1_range (m : MemberState) : annexICol1 m ≤ 400 ∧ (annexICol1 m = 0 ↔ m = .BG) := by
  cases m <;> decide

/-- Annex II (Art. 6(1), (3)): maximum percentage of 2005 emissions per year; 0 if not listed. -/
def annexIIPct : MemberState → Nat
  | .BE => 2 | .DK => 2 | .IE => 4 | .LU => 4 | .MT => 7 | .NL => 2 | .AT => 2 | .FI => 2
  | .SE => 2 | _ => 0

/-- Annex II: whether a Member State is listed. -/
def inAnnexII (m : MemberState) : Bool := annexIIPct m != 0

/-- Annex II lists nine Member States. -/
theorem annexII_count : (allStates.filter inAnnexII).length = 9 := by decide

/-- Annex III (Art. 7(1)(a), (aa)): maximum net removals, in thousand tonnes of CO2 equivalent. -/
def annexIII : MemberState → Nat
  | .BE => 3800 | .BG => 4100 | .CZ => 2600 | .DK => 14600 | .DE => 22300 | .EE => 900
  | .IE => 26800 | .EL => 6700 | .ES => 29100 | .FR => 58200 | .HR => 900 | .IT => 11500
  | .CY => 600 | .LV => 3100 | .LT => 6500 | .LU => 250 | .HU => 2100 | .MT => 30
  | .NL => 13400 | .AT => 2500 | .PL => 21700 | .PT => 5200 | .RO => 13200 | .SI => 1300
  | .SK => 1200 | .FI => 4500 | .SE => 4900

/-- Annex III: the "Maximum total" stated (262.2 million tonnes), in thousand tonnes. -/
def annexIIIStatedTotal : Nat := 262200

/-- Helper for Arts. 4(4), 11(3) and Annex III: sum of a list. -/
def listSum (l : List Nat) : Nat := l.foldr (· + ·) 0

/-- Annex III: the 27 entries add up to 261.98 million tonnes, 0.22 million less than the stated
    maximum total. -/
theorem annexIII_sum : listSum (allStates.map annexIII) = 261980 ∧
    listSum (allStates.map annexIII) < annexIIIStatedTotal := by decide

/-- Annex IV (Art. 10(2)): amount added to the 2021 AEA, in tonnes; 0 if not listed. -/
def annexIV : MemberState → Nat
  | .BG => 1602912 | .CZ => 4440079 | .EE => 145944 | .HR => 1148708 | .LV => 1698061
  | .LT => 2165895 | .HU => 6705956 | .MT => 774000 | .PL => 7456340 | .PT => 1655253
  | .RO => 10932743 | .SI => 178809 | .SK => 2160210 | _ => 0

/-- Annex IV: 13 Member States, 41 064 910 tonnes in total. -/
theorem annexIV_total : (allStates.filter (fun m => annexIV m != 0)).length = 13 ∧
    listSum (allStates.map annexIV) = 41064910 := by decide

/-! ## Art. 4: annual emission allocations and linear trajectories -/

/-- Art. 4(1): the 2030 limit for 2005 emissions `e2005` and a reduction in tenths of a
    percent. -/
def limit (e2005 rPerMille : Nat) : Nat := e2005 * (1000 - rPerMille) / 1000

/-- Art. 4(2): a linear trajectory from `start` to `target` over `total` time units, evaluated
    after `elapsed` units. -/
def lerp (start target elapsed total : Nat) : Nat :=
  (start * (total - elapsed) + target * elapsed) / total

/-- Art. 4(1), (3): the data of a Member State used to set its AEAs (tonnes). -/
structure Inputs where
  /-- Art. 4(3), second subparagraph: the 2005 emissions indicated by the Commission. -/
  e2005 : Nat
  /-- Art. 4(2)(a): average of the 2016, 2017 and 2018 emissions. -/
  avg1618 : Nat
  /-- Art. 4(2)(c): average of the 2021, 2022 and 2023 emissions. -/
  avg2123 : Nat
  deriving Repr

/-- Art. 4(2)(a): trajectory starting at five-twelfths of the distance from 2019 to 2020 (in
    months: 127 months to 2030). -/
def trajA1 (i : Inputs) (m : MemberState) (y : Nat) : Nat :=
  lerp i.avg1618 (limit i.e2005 (annexICol1 m)) (12 * (y - 2019) - 5) 127

/-- Art. 4(2)(a): trajectory starting in 2020 (ten years to 2030). -/
def trajA2 (i : Inputs) (m : MemberState) (y : Nat) : Nat :=
  lerp i.avg1618 (limit i.e2005 (annexICol1 m)) (y - 2020) 10

/-- Art. 4(2)(a): AEA for 2021 and 2022, the lower of the two trajectories. -/
def aeaA (i : Inputs) (m : MemberState) (y : Nat) : Nat := min (trajA1 i m y) (trajA2 i m y)

/-- Art. 4(2)(b): AEA for 2023 to 2025, from the 2022 AEA to the column 2 limit. -/
def aeaB (i : Inputs) (m : MemberState) (y : Nat) : Nat :=
  lerp (aeaA i m 2022) (limit i.e2005 (annexICol2 m)) (y - 2022) 8

/-- Art. 4(2)(c): AEA for 2026 to 2030, from the 2021-2023 average at nine-twelfths of the
    distance from 2023 to 2024 (in quarters: 25 quarters to 2030). -/
def aeaC (i : Inputs) (m : MemberState) (y : Nat) : Nat :=
  lerp i.avg2123 (limit i.e2005 (annexICol2 m)) (4 * (y - 2023) - 3) 25

/-- Art. 4(2), (3): the AEA of year `y` (2021 to 2030). -/
def aea (i : Inputs) (m : MemberState) (y : Nat) : Nat :=
  if y ≤ 2022 then aeaA i m y else if y ≤ 2025 then aeaB i m y else aeaC i m y

/-- Art. 10(2) and Annex IV: the AEA with the Annex IV amount added for 2021. -/
def adjustedAEA (i : Inputs) (m : MemberState) (y : Nat) : Nat :=
  aea i m y + (if y = 2021 then annexIV m else 0)

/-- Art. 10(1): an AEA adjusted for ETS coverage changes, Art. 24 and 24a units and Art. 27
    exclusions (the adjustments are inputs). -/
def adjust (a up down : Nat) : Nat := a + up - down

/-- Helper for Art. 4(2): a trajectory ends at its target. -/
theorem lerp_end (s t n : Nat) (hn : 0 < n) : lerp s t n n = t := by
  unfold lerp
  rw [Nat.sub_self, Nat.mul_zero, Nat.zero_add]
  exact Nat.mul_div_cancel t hn

/-- Helper for Art. 4(2): a trajectory starts at its starting point. -/
theorem lerp_start (s t n : Nat) (hn : 0 < n) : lerp s t 0 n = s := by
  unfold lerp
  rw [Nat.sub_zero, Nat.mul_zero, Nat.add_zero]
  exact Nat.mul_div_cancel s hn

/-- Helper for Art. 4(2): a trajectory towards a lower target never rises. -/
theorem lerp_antitone {s t e e' n : Nat} (hts : t ≤ s) (h : e ≤ e') (h' : e' ≤ n) :
    lerp s t e' n ≤ lerp s t e n := by
  unfold lerp
  apply Nat.div_le_div_right
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
  have h1 : n - e = (n - (e + d)) + d := by omega
  rw [h1, Nat.mul_add, Nat.mul_add]
  have : t * d ≤ s * d := Nat.mul_le_mul_right d hts
  omega

/-- Helper for Art. 4(2): a decreasing trajectory stays between its target and its start. -/
theorem lerp_between {s t e n : Nat} (hts : t ≤ s) (he : e ≤ n) (hn : 0 < n) :
    t ≤ lerp s t e n ∧ lerp s t e n ≤ s := by
  constructor
  · have := lerp_antitone (s := s) hts he (Nat.le_refl n)
    rwa [lerp_end s t n hn] at this
  · have := lerp_antitone (s := s) hts (Nat.zero_le e) he
    rwa [lerp_start s t n hn] at this

/-- Art. 4(1), 4(2)(c): the AEA trajectory reaches the column 2 limit exactly in 2030. -/
theorem aea_2030 (i : Inputs) (m : MemberState) :
    aea i m 2030 = limit i.e2005 (annexICol2 m) := by
  have h1 : ¬ (2030 ≤ 2022) := by decide
  have h2 : ¬ (2030 ≤ 2025) := by decide
  simp only [aea, h1, h2, ↓reduceIte]
  exact lerp_end _ _ 25 (by decide)

/-- Art. 4(2)(b): the 2023-2025 trajectory also points at the column 2 limit in 2030. -/
theorem aeaB_2030 (i : Inputs) (m : MemberState) :
    aeaB i m 2030 = limit i.e2005 (annexICol2 m) :=
  lerp_end _ _ 8 (by decide)

/-- Art. 4(2)(b): the 2023-2025 trajectory starts in 2022 at the 2022 AEA. -/
theorem aeaB_2022 (i : Inputs) (m : MemberState) : aeaB i m 2022 = aeaA i m 2022 :=
  lerp_start _ _ 8 (by decide)

/-- Art. 4(2)(a): both starting points lead to the column 1 limit in 2030. -/
theorem trajA_2030 (i : Inputs) (m : MemberState) :
    trajA1 i m 2030 = limit i.e2005 (annexICol1 m) ∧
    trajA2 i m 2030 = limit i.e2005 (annexICol1 m) :=
  ⟨lerp_end _ _ 127 (by decide), lerp_end _ _ 10 (by decide)⟩

/-- Art. 4(2)(a): the AEA is the lower of the two trajectories. -/
theorem aeaA_le (i : Inputs) (m : MemberState) (y : Nat) :
    aeaA i m y ≤ trajA1 i m y ∧ aeaA i m y ≤ trajA2 i m y :=
  ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

/-- Art. 4(2)(c): if the 2021-2023 average is above the 2030 limit, the AEAs decrease from 2026
    to 2030. -/
theorem aea_antitone_2026_2030 (i : Inputs) (m : MemberState) {y y' : Nat}
    (hl : limit i.e2005 (annexICol2 m) ≤ i.avg2123) (hy : 2026 ≤ y) (hyy : y ≤ y')
    (hy' : y' ≤ 2030) : aea i m y' ≤ aea i m y := by
  have h1 : ¬ (y ≤ 2022) := by omega
  have h2 : ¬ (y ≤ 2025) := by omega
  have h3 : ¬ (y' ≤ 2022) := by omega
  have h4 : ¬ (y' ≤ 2025) := by omega
  simp only [aea, aeaC, h1, h2, h3, h4, ↓reduceIte]
  exact lerp_antitone hl (by omega) (by omega)

/-- Art. 4(2)(c): from 2026 to 2030 the AEA lies between the 2030 limit and the 2021-2023
    average, when that average is above the limit. -/
theorem aea_between_2026_2030 (i : Inputs) (m : MemberState) {y : Nat}
    (hl : limit i.e2005 (annexICol2 m) ≤ i.avg2123) (hy : 2026 ≤ y) (hy' : y ≤ 2030) :
    limit i.e2005 (annexICol2 m) ≤ aea i m y ∧ aea i m y ≤ i.avg2123 := by
  have h1 : ¬ (y ≤ 2022) := by omega
  have h2 : ¬ (y ≤ 2025) := by omega
  simp only [aea, aeaC, h1, h2, ↓reduceIte]
  exact lerp_between hl (by omega) (by decide)

/-- Art. 4(1): the 2030 limit never exceeds the 2005 emissions. -/
theorem limit_le (e r : Nat) : limit e r ≤ e := by
  unfold limit
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm 1000 e]
  exact Nat.mul_le_mul_left e (Nat.sub_le 1000 r)

/-- Art. 4(1) and Annex I, column 2: every Member State's 2030 AEA is at least 10 % below its
    2005 emissions. -/
theorem aea_2030_le_ninety (i : Inputs) (m : MemberState) : aea i m 2030 * 10 ≤ i.e2005 * 9 := by
  rw [aea_2030]
  unfold limit
  have h1 := Nat.div_mul_le_self (i.e2005 * (1000 - annexICol2 m)) 1000
  have h2 : i.e2005 * (1000 - annexICol2 m) ≤ i.e2005 * 900 :=
    Nat.mul_le_mul_left _ (by have := (col2_range m).1; omega)
  omega

/-! ## Art. 5: borrowing, banking and transfers -/

/-- Art. 5(1), (2): borrowing limit from the next year's AEA, in tenths of a percent. -/
def borrowPerMille (y : Nat) : Nat :=
  if 2021 ≤ y ∧ y ≤ 2025 then 75 else if 2026 ≤ y ∧ y ≤ 2029 then 50 else 0

/-- Art. 5(1), (2): the maximum quantity borrowed in respect of year `y`. -/
def maxBorrow (y aeaNext : Nat) : Nat := aeaNext * borrowPerMille y / 1000

/-- Art. 5(3)(b): the AEAs of 2021 up to year `y`. -/
def cumulativeAEA (aeas : Nat → Nat) (y : Nat) : Nat :=
  listSum ((List.range (y - 2020)).map (fun k => aeas (2021 + k)))

/-- Art. 5(3): the maximum level of banked allocations after year `y`. -/
def bankLevel (aeas : Nat → Nat) (y : Nat) : Nat :=
  if y = 2021 then aeas 2021 * 75 / 100
  else if 2022 ≤ y ∧ y ≤ 2029 then cumulativeAEA aeas y * 25 / 100 else 0

/-- Art. 5(3): the part of a surplus that may be banked, given the stock already banked. -/
def bankable (aeas : Nat → Nat) (y stock surplus : Nat) : Nat :=
  min surplus (bankLevel aeas y - stock)

/-- Art. 5(4): maximum share of a year's AEA that may be transferred, in percent. -/
def transferPct (y : Nat) : Nat :=
  if 2021 ≤ y ∧ y ≤ 2025 then 10 else if 2026 ≤ y ∧ y ≤ 2030 then 15 else 0

/-- Art. 5(4): the maximum quantity transferable in advance for year `y`. -/
def maxAdvanceTransfer (y aea : Nat) : Nat := aea * transferPct y / 100

/-- Art. 5(5a) and 9(1)(b): a transfer is possible only after informing the Climate Change
    Committee and while no excess from a compliance check is outstanding. -/
def mayTransfer (informedCommittee : Bool) (outstandingExcess : Nat) : Bool :=
  informedCommittee && outstandingExcess == 0

/-- Art. 5(1), (2): borrowing is tightened from 7.5 % to 5 % in 2026, and impossible for 2030. -/
theorem borrow_rates : borrowPerMille 2025 = 75 ∧ borrowPerMille 2026 = 50 ∧
    borrowPerMille 2029 = 50 ∧ borrowPerMille 2030 = 0 := by decide

/-- Art. 5(1), (2): at most 7.5 % of the next year's AEA is ever borrowed. -/
theorem maxBorrow_le (y a : Nat) : maxBorrow y a * 1000 ≤ a * 75 := by
  unfold maxBorrow borrowPerMille
  have := Nat.div_mul_le_self (a * (if 2021 ≤ y ∧ y ≤ 2025 then 75
    else if 2026 ≤ y ∧ y ≤ 2029 then 50 else 0)) 1000
  split <;> (try split) <;> simp_all <;> omega

/-- Art. 5(4): advance transfers are widened from 10 % to 15 % in 2026. -/
theorem transfer_rates : transferPct 2025 = 10 ∧ transferPct 2026 = 15 ∧ transferPct 2030 = 15 ∧
    transferPct 2031 = 0 := by decide

/-- Art. 5(3): nothing is banked from 2030 ("to subsequent years until 2030"). -/
theorem bankable_2030 (aeas : Nat → Nat) (stock surplus : Nat) :
    bankable aeas 2030 stock surplus = 0 := by
  have : bankLevel aeas 2030 = 0 := by
    have h1 : ¬ (2030 = 2021) := by decide
    have h2 : ¬ (2022 ≤ 2030 ∧ 2030 ≤ 2029) := by decide
    simp only [bankLevel, h1, h2, ↓reduceIte]
  unfold bankable
  rw [this]
  omega

/-- Art. 5(3): banking never exceeds the surplus. -/
theorem bankable_le_surplus (aeas : Nat → Nat) (y stock surplus : Nat) :
    bankable aeas y stock surplus ≤ surplus := Nat.min_le_left _ _

/-- Art. 5(3): banking never raises the stock above the level. -/
theorem stock_add_bankable_le (aeas : Nat → Nat) (y stock surplus : Nat)
    (h : stock ≤ bankLevel aeas y) : stock + bankable aeas y stock surplus ≤ bankLevel aeas y := by
  have := Nat.min_le_right surplus (bankLevel aeas y - stock)
  unfold bankable
  omega

/-- Art. 9(1)(b): a Member State with an outstanding excess cannot transfer. -/
theorem no_transfer_with_excess (b : Bool) (x : Nat) (h : 0 < x) : mayTransfer b x = false := by
  unfold mayTransfer
  cases b <;> simp <;> omega

/-! ## Art. 4(4) and 11(3): pro rata reduction -/

/-- Art. 4(4) and 11(3): quantities reduced pro rata when their sum exceeds the cap. -/
def proRata (cap : Nat) (qs : List Nat) : List Nat :=
  if listSum qs ≤ cap then qs else qs.map (fun q => q * cap / listSum qs)

/-- Helper for Arts. 4(4) and 11(3): the sum of rounded-down quotients. -/
theorem add_div_le (a b c : Nat) : a / c + b / c ≤ (a + b) / c := by
  rcases Nat.eq_zero_or_pos c with hc | hc
  · subst hc; simp
  · rw [Nat.le_div_iff_mul_le hc, Nat.add_mul]
    have h1 := Nat.div_mul_le_self a c
    have h2 := Nat.div_mul_le_self b c
    omega

/-- Helper for Arts. 4(4) and 11(3): rounding down each share never exceeds the rounded total. -/
theorem listSum_map_div_le (c S : Nat) : ∀ l : List Nat,
    listSum (l.map (fun q => q * c / S)) ≤ listSum l * c / S
  | [] => Nat.zero_le _
  | q :: l => by
    have ih := listSum_map_div_le c S l
    show q * c / S + listSum (l.map (fun q => q * c / S)) ≤ (q + listSum l) * c / S
    calc q * c / S + listSum (l.map (fun q => q * c / S))
        ≤ q * c / S + listSum l * c / S := Nat.add_le_add_left ih _
      _ ≤ (q * c + listSum l * c) / S := add_div_le _ _ _
      _ = (q + listSum l) * c / S := by rw [Nat.add_mul]

/-- Helper for Art. 11(4): a pointwise smaller map has a smaller sum. -/
theorem listSum_map_le {f g : Nat → Nat} (h : ∀ x, f x ≤ g x) : ∀ l : List Nat,
    listSum (l.map f) ≤ listSum (l.map g)
  | [] => Nat.le_refl _
  | x :: l => by
    show f x + listSum (l.map f) ≤ g x + listSum (l.map g)
    exact Nat.add_le_add (h x) (listSum_map_le h l)

/-- Art. 4(4) and 11(3): after the pro rata reduction the collective total is not exceeded. -/
theorem proRata_sum_le (cap : Nat) (qs : List Nat) : listSum (proRata cap qs) ≤ cap := by
  unfold proRata
  split
  · assumption
  · rename_i h
    have hS : 0 < listSum qs := by omega
    calc listSum (qs.map (fun q => q * cap / listSum qs)) ≤ listSum qs * cap / listSum qs :=
          listSum_map_div_le cap (listSum qs) qs
      _ = cap := Nat.mul_div_cancel_left cap hS

/-- Art. 4(4): no reduction when the collective total is respected. -/
theorem proRata_of_le {cap : Nat} {qs : List Nat} (h : listSum qs ≤ cap) : proRata cap qs = qs := by
  simp only [proRata, h, ↓reduceIte]

/-! ## Art. 6: one-off ETS flexibility -/

/-- Art. 4(4) and 6(1): collective maximum of cancelled ETS allowances. -/
def etsCollectiveCap : Nat := 100000000

/-- Art. 6(3) and Annex II: a notified percentage is admissible up to the Annex II maximum. -/
def validNotification (m : MemberState) (pct : Nat) : Bool := pct ≤ annexIIPct m

/-- Art. 4(4) and 6(3): the total quantity requested for `years` years at `pct` % of 2005
    emissions. -/
def etsRequested (e2005 pct years : Nat) : Nat := e2005 * pct / 100 * years

/-- Art. 6(4): allowances cancelled for year `y`: one-tenth of the total each year 2021-2030, or
    one-sixth each year 2025-2030 for a notification under Art. 6(3a) or (3b). -/
def annualCancellation (total : Nat) (lateNotifier : Bool) (y : Nat) : Nat :=
  if lateNotifier then (if 2025 ≤ y ∧ y ≤ 2030 then total / 6 else 0)
  else if 2021 ≤ y ∧ y ≤ 2030 then total / 10 else 0

/-- Art. 6(3): notification deadline for the initial notification. -/
def notification2019 : Date := ⟨2019, 12, 31⟩

/-- Art. 6(3a), (3b): notification deadline for Malta and late notifiers. -/
def notificationLate : Date := ⟨2023, 12, 31⟩

/-- Art. 6(3), second subparagraph: revision deadline in year `rev` (2024 or 2027). -/
def revisionDeadline (rev : Nat) : Option Date :=
  if rev = 2024 ∨ rev = 2027 then some ⟨rev, 12, 31⟩ else none

/-- Art. 6(5): first year affected by a revision notified in `rev`. -/
def revisionFirstYear (rev : Nat) : Option Nat :=
  if rev = 2024 then some 2026 else if rev = 2027 then some 2028 else none

/-- Art. 6(1) and Annex II: a Member State not in Annex II cannot notify any percentage. -/
theorem not_listed_no_ets (m : MemberState) (pct : Nat) (h : inAnnexII m = false)
    (hp : 0 < pct) : validNotification m pct = false := by
  unfold inAnnexII at h
  unfold validNotification
  have : annexIIPct m = 0 := by simpa using h
  rw [this]
  simp
  omega

/-! ## Art. 7: LULUCF flexibility -/

/-- Art. 7(1)(a), (aa): half of the Annex III maximum, in tonnes (for 2021-2025 and for
    2026-2030 separately). -/
def halfCap (m : MemberState) : Nat := annexIII m * 1000 / 2

/-- Art. 7(1): the facts of a Member State for one year. -/
structure LulucfUse where
  /-- Art. 7(1), chapeau: emissions above the AEAs including banked allocations. -/
  excessOverAEA : Nat
  /-- Art. 7(1), chapeau and (b): net removals in excess of Art. 4 of Reg 2018/841. -/
  netRemovals : Nat
  /-- Art. 7(1)(a), (aa): quantity already used in the same five-year half. -/
  usedInHalf : Nat
  /-- Art. 7(1)(c): no net acquisition of net removals from other Member States. -/
  notNetAcquirer : Bool
  /-- Art. 7(1)(d): compliance with Reg 2018/841. -/
  compliedLulucf : Bool
  /-- Art. 7(1)(e): description of the intended use submitted. -/
  described : Bool
  deriving Repr

/-- Art. 7(1): the quantity of net removals taken into account for the year. -/
def lulucfCredit (m : MemberState) (u : LulucfUse) : Nat :=
  if u.notNetAcquirer && u.compliedLulucf && u.described then
    min u.excessOverAEA (min u.netRemovals (halfCap m - u.usedInHalf))
  else 0

/-- Art. 7(1): net removals are used only to cover an excess. -/
theorem lulucfCredit_le_excess (m : MemberState) (u : LulucfUse) :
    lulucfCredit m u ≤ u.excessOverAEA := by
  unfold lulucfCredit
  split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

/-- Art. 7(1)(a), (aa): the cumulative use in a half never exceeds half of Annex III. -/
theorem used_add_credit_le (m : MemberState) (u : LulucfUse) (h : u.usedInHalf ≤ halfCap m) :
    u.usedInHalf + lulucfCredit m u ≤ halfCap m := by
  unfold lulucfCredit
  split
  · have h1 := Nat.min_le_right u.excessOverAEA (min u.netRemovals (halfCap m - u.usedInHalf))
    have h2 := Nat.min_le_right u.netRemovals (halfCap m - u.usedInHalf)
    omega
  · omega

/-- Art. 7(1)(a), (aa) and Annex III: the two halves together stay within the Annex III
    maximum. -/
theorem halves_le_annexIII (m : MemberState) : halfCap m + halfCap m ≤ annexIII m * 1000 := by
  unfold halfCap
  omega

/-! ## Art. 9: compliance check and the 1.08 factor -/

/-- Art. 9(1): the year of the compliance check covering year `y`. -/
def checkYear (y : Nat) : Option Nat :=
  if 2021 ≤ y ∧ y ≤ 2025 then some 2027 else if 2026 ≤ y ∧ y ≤ 2030 then some 2032 else none

/-- Art. 9(1): a Member State's account for one year. -/
structure YearAccount where
  /-- Art. 4(3) and 10: the AEA, as adjusted. -/
  aea : Nat
  /-- Art. 9(1): reviewed emissions, with any addition under Art. 9(1)(a). -/
  emissions : Nat
  /-- Art. 5(1), (2): quantity borrowed from the next year. -/
  borrowed : Nat := 0
  /-- Art. 5(3): banked allocations used. -/
  bankedIn : Nat := 0
  /-- Art. 5(4), (5): allocations received from other Member States. -/
  received : Nat := 0
  /-- Art. 5(4), (5): allocations transferred to other Member States. -/
  transferredOut : Nat := 0
  /-- Art. 6: cancelled ETS allowances taken into account. -/
  ets : Nat := 0
  /-- Art. 7: LULUCF net removals taken into account. -/
  lulucf : Nat := 0
  /-- Art. 11: quantity from the safety reserve. -/
  reserve : Nat := 0
  /-- Art. 5(8): Art. 24a credits, without quantitative limit. -/
  credits : Nat := 0
  /-- Art. 9(2): LULUCF debit deducted for 2021-2025. -/
  lulucfDebit : Nat := 0
  deriving Repr

/-- Art. 9(1): allocations available for compliance, flexibilities included. -/
def available (a : YearAccount) : Nat :=
  a.aea + a.borrowed + a.bankedIn + a.received + a.ets + a.lulucf + a.reserve + a.credits
    - a.transferredOut - a.lulucfDebit

/-- Art. 9(1): excess emissions found at the compliance check. -/
def excess (a : YearAccount) : Nat := a.emissions - available a

/-- Art. 5(3), (5): the surplus of a year. -/
def surplus (a : YearAccount) : Nat := available a - a.emissions

/-- Art. 9(1): the year is compliant. -/
def compliant (a : YearAccount) : Bool := decide (a.emissions ≤ available a)

/-- Art. 9(1): a year's position, positive for a surplus and negative for an excess. -/
def position (a : YearAccount) : Int := (available a : Int) - (a.emissions : Int)

/-- Art. 9(1)(a): the factor 1.08, in percent. -/
def factorPct : Nat := 108

/-- Art. 9(1)(a): the addition to the next year's emissions for an excess `x`. -/
def addition (x : Nat) : Nat := x * factorPct / 100

/-- Art. 9(1)(a): the next year's account after the addition for an excess `x`. -/
def applyPenalty (next : YearAccount) (x : Nat) : YearAccount :=
  { next with emissions := next.emissions + addition x }

/-- Art. 9(1)(a): the penalty does not change the next year's allocations. -/
theorem available_applyPenalty (n : YearAccount) (x : Nat) :
    available (applyPenalty n x) = available n := rfl

/-- Art. 9(1)(a): the penalty adds to the next year's emission figure. -/
theorem emissions_applyPenalty (n : YearAccount) (x : Nat) :
    (applyPenalty n x).emissions = n.emissions + addition x := rfl

/-- Art. 9(1)(a): the addition is at least the excess (factor above 1). -/
theorem le_addition (x : Nat) : x ≤ addition x := by
  unfold addition factorPct
  omega

/-- Art. 9(1)(a): there is an addition if and only if there is an excess. -/
theorem addition_eq_zero_iff (x : Nat) : addition x = 0 ↔ x = 0 := by
  unfold addition factorPct
  omega

/-- Art. 9(1)(a): a larger excess never gives a smaller addition. -/
theorem addition_mono {x y : Nat} (h : x ≤ y) : addition x ≤ addition y := by
  unfold addition factorPct
  omega

/-- Art. 9(1)(a): for 100 tonnes of excess, 108 tonnes are added. -/
theorem addition_hundred : addition 100 = 108 := by decide

/-- Art. 9(1)(a), counterexample to strict growth: with rounding down, an excess of 12 tonnes
    gives an addition of 12 tonnes only. -/
theorem addition_twelve : addition 12 = 12 := by decide

/-- Art. 9(1)(a): the penalty worsens the next year's position by exactly the addition. -/
theorem position_applyPenalty (n : YearAccount) (x : Nat) :
    position (applyPenalty n x) = position n - (addition x : Int) := by
  unfold position
  rw [available_applyPenalty, emissions_applyPenalty]
  omega

/-- Art. 9(1)(a): the penalty only worsens the next year's position, by at least the excess. -/
theorem position_applyPenalty_le (n : YearAccount) (x : Nat) :
    position (applyPenalty n x) ≤ position n - (x : Int) := by
  rw [position_applyPenalty]
  have := le_addition x
  omega

/-- Art. 9(1)(a): with an excess, the next year's position strictly worsens. -/
theorem position_applyPenalty_lt (n : YearAccount) {x : Nat} (hx : 0 < x) :
    position (applyPenalty n x) < position n := by
  have := position_applyPenalty_le n x
  omega

/-- Art. 9(1)(a): the next year's excess never decreases. -/
theorem excess_applyPenalty_ge (n : YearAccount) (x : Nat) :
    excess n ≤ excess (applyPenalty n x) := by
  unfold excess
  rw [available_applyPenalty, emissions_applyPenalty]
  omega

/-- Art. 9(1)(a): the next year's surplus never increases. -/
theorem surplus_applyPenalty_le (n : YearAccount) (x : Nat) :
    surplus (applyPenalty n x) ≤ surplus n := by
  unfold surplus
  rw [available_applyPenalty, emissions_applyPenalty]
  omega

/-- Art. 9(1)(a): a year already in deficit sees its excess grow by exactly the addition. -/
theorem excess_applyPenalty_of_deficit (n : YearAccount) (x : Nat)
    (h : available n ≤ n.emissions) : excess (applyPenalty n x) = excess n + addition x := by
  unfold excess
  rw [available_applyPenalty, emissions_applyPenalty]
  omega

/-- Art. 9(1)(a): the penalty never makes a non-compliant year compliant. -/
theorem compliant_of_compliant_applyPenalty (n : YearAccount) (x : Nat)
    (h : compliant (applyPenalty n x) = true) : compliant n = true := by
  unfold compliant at *
  rw [available_applyPenalty, emissions_applyPenalty] at h
  simp only [decide_eq_true_eq] at *
  omega

/-- Art. 9(1): compliance means no excess. -/
theorem compliant_iff_excess_zero (a : YearAccount) : compliant a = true ↔ excess a = 0 := by
  unfold compliant excess
  simp only [decide_eq_true_eq]
  omega

/-- Art. 9(1): 2021-2025 are checked in 2027 and 2026-2030 in 2032. -/
theorem checkYears : checkYear 2021 = some 2027 ∧ checkYear 2025 = some 2027 ∧
    checkYear 2026 = some 2032 ∧ checkYear 2030 = some 2032 ∧ checkYear 2031 = none := by
  decide

/-! ## Art. 11: the safety reserve -/

/-- Art. 11(1): the safety reserve, in tonnes. -/
def reserveCap : Nat := 105000000

/-- Art. 11(2), (3): a Member State's claim on the safety reserve. -/
structure ReserveClaim where
  /-- Art. 11(2)(a): 2013 GDP per capita below the Union average. -/
  gdpBelowAverage : Bool
  /-- Art. 11(2)(b), (3): cumulative AEAs 2013-2020 minus cumulative emissions 2013-2020. -/
  overachievement : Nat
  /-- Art. 11(2)(c), (3): remaining excess over the AEAs in 2026-2030. -/
  shortfall : Nat
  /-- Art. 11(2)(c)(i), (ii): Art. 5(2), (3) exhausted and Art. 7 used to the maximum. -/
  flexExhausted : Bool
  /-- Art. 11(2)(c)(iii): no net transfers to other Member States. -/
  noNetTransfers : Bool
  deriving Repr

/-- Art. 11(2): the eligibility conditions. -/
def eligible (c : ReserveClaim) : Bool :=
  c.gdpBelowAverage && decide (0 < c.overachievement) && decide (0 < c.shortfall) &&
    c.flexExhausted && c.noNetTransfers

/-- Art. 11(3), first subparagraph: up to the shortfall, at most 20 % of the overachievement. -/
def firstClaim (c : ReserveClaim) : Nat :=
  if eligible c then min c.shortfall (c.overachievement * 20 / 100) else 0

/-- Art. 11(1), (3): first distribution, conditional on the Union target, pro rata within
    105 million. -/
def firstRound (unionTargetMet : Bool) (cs : List ReserveClaim) : List Nat :=
  proRata reserveCap (cs.map (fun c => if unionTargetMet then firstClaim c else 0))

/-- Art. 11(4): shortfalls remaining after the first distribution. -/
def remainingShortfalls (cs : List ReserveClaim) (first : List Nat) : List Nat :=
  List.zipWith (fun c a => if eligible c then c.shortfall - a else 0) cs first

/-- Art. 11(4): the remainder distributed proportionally to remaining shortfalls, not exceeding
    them. -/
def secondRound (remainder : Nat) (rest : List Nat) : List Nat :=
  rest.map (fun r => min r (r * remainder / listSum rest))

/-- Art. 11(1), (3), (4): total quantity distributed from the reserve; nothing unless the Union
    target is fulfilled. -/
def reserveTotal (unionTargetMet : Bool) (cs : List ReserveClaim) : Nat :=
  if unionTargetMet then
    listSum (firstRound true cs) +
      listSum (secondRound (reserveCap - listSum (firstRound true cs))
        (remainingShortfalls cs (firstRound true cs)))
  else 0

/-- Art. 11(3): a claim never exceeds the shortfall. -/
theorem firstClaim_le_shortfall (c : ReserveClaim) : firstClaim c ≤ c.shortfall := by
  unfold firstClaim
  split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

/-- Art. 11(3): a claim never exceeds 20 % of the overachievement. -/
theorem firstClaim_le_twenty (c : ReserveClaim) :
    firstClaim c ≤ c.overachievement * 20 / 100 := by
  unfold firstClaim
  split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

/-- Art. 11(4): the second round does not exceed the remainder. -/
theorem secondRound_sum_le (remainder : Nat) (rest : List Nat) :
    listSum (secondRound remainder rest) ≤ remainder := by
  unfold secondRound
  have h1 := listSum_map_le (f := fun r => min r (r * remainder / listSum rest))
    (g := fun r => r * remainder / listSum rest) (fun x => Nat.min_le_right _ _) rest
  have h2 := listSum_map_div_le remainder (listSum rest) rest
  have h3 : listSum rest * remainder / listSum rest ≤ remainder := by
    rcases Nat.eq_zero_or_pos (listSum rest) with h0 | hpos
    · rw [h0]; simp
    · rw [Nat.mul_div_cancel_left remainder hpos]
      exact Nat.le_refl _
  exact Nat.le_trans h1 (Nat.le_trans h2 h3)

/-- Art. 11(1), (3), (4): the reserve never distributes more than 105 million tonnes. -/
theorem reserveTotal_le (t : Bool) (cs : List ReserveClaim) : reserveTotal t cs ≤ reserveCap := by
  have h1 : listSum (firstRound true cs) ≤ reserveCap := proRata_sum_le _ _
  have h2 := secondRound_sum_le (reserveCap - listSum (firstRound true cs))
    (remainingShortfalls cs (firstRound true cs))
  unfold reserveTotal
  cases t
  · exact Nat.zero_le _
  · simp only [↓reduceIte]
    omega

/-- Art. 11(1): without the Union target, nothing is distributed. -/
theorem reserveTotal_false (cs : List ReserveClaim) : reserveTotal false cs = 0 := by
  simp [reserveTotal]

/-! ## Art. 8: corrective action -/

/-- Art. 8(1): contents of a corrective action plan, points (a) to (d). -/
structure Plan where
  /-- Art. 8(1)(a): explanation of the insufficient progress. -/
  explanation : Bool
  /-- Art. 8(1)(b): assessment of Union funding. -/
  fundingAssessment : Bool
  /-- Art. 8(1)(c): additional actions with a quantified assessment. -/
  additionalActions : Bool
  /-- Art. 8(1)(d): a strict timetable. -/
  timetable : Bool
  deriving Repr

/-- Art. 8(1): the plan contains points (a) to (d). -/
def Plan.complete (p : Plan) : Bool :=
  p.explanation && p.fundingAssessment && p.additionalActions && p.timetable

/-- Art. 8(1): the plan is due within three months of the Commission's finding (Reg 1182/71). -/
def planDue (hol : List Date) (finding : Date) : Date :=
  Reg1182_71.periodEndDate hol finding (.months 3)

/-- Art. 8(3): any Commission opinion is due within four months of receipt of the plan. -/
def opinionDue (hol : List Date) (receipt : Date) : Date :=
  Reg1182_71.periodEndDate hol receipt (.months 4)

/-- Art. 8(1): the plan deadline is not before the finding. -/
theorem finding_le_planDue (hol : List Date) {d : Date} (hd : d.Valid) :
    d.toDays ≤ Reg1182_71.periodEnd hol d (.months 3) :=
  Nat.le_trans (Date.toDays_le_addMonths hd 3) (Reg1182_71.lastDay_le_periodEnd hol d (.months 3))

/-! ## Arts. 13, 15 and 17: dates -/

/-- Art. 17: publication in the Official Journal (OJ L 156, 19.6.2018). -/
def published : Date := ⟨2018, 6, 19⟩

/-- Art. 17: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 17: the Regulation entered into force on 9 July 2018. -/
theorem inForce_eq : inForce = ⟨2018, 7, 9⟩ := by decide

/-- Art. 13(2): the delegation runs for five years from 9 July 2018. -/
def delegationStart : Date := ⟨2018, 7, 9⟩

/-- Art. 13(2): end of the first five-year period. -/
def delegationEnd : Date := delegationStart.addMonths 60

/-- Art. 13(2): the Commission's report is due nine months before the end of the period. -/
def delegationReportDue : Date := delegationStart.addMonths 51

/-- Art. 13(2): Parliament or Council may oppose the extension up to three months before the
    end of the period. -/
def oppositionDeadline : Date := delegationStart.addMonths 57

/-- Art. 13(6): objection period in months, extendable by two months. -/
def objectionMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- Art. 13(2) and 17: the delegation starts on the day of entry into force. -/
theorem delegation_starts_in_force : delegationStart = inForce := by decide

/-- Art. 13(2): the dates of the first period. -/
theorem delegation_dates : delegationEnd = ⟨2023, 7, 9⟩ ∧
    delegationReportDue = ⟨2022, 10, 9⟩ ∧ oppositionDeadline = ⟨2023, 4, 9⟩ := by decide

/-- Art. 15(2): the review report is due within six months of a global stocktake. -/
def reviewReportDue (hol : List Date) (stocktake : Date) : Date :=
  Reg1182_71.periodEndDate hol stocktake (.months 6)

/-! ### Art. 14 of 32018R0842: committee procedure -/

/-- Art. 14(1) of 32018R0842: the Commission is assisted by the Climate Change Committee established by Regulation (EU) No 525/2013, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art14Committee : String := "the Climate Change Committee established by Regulation (EU) No 525/2013"

/-- Art. 14(2) of 32018R0842: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art14ExaminationProcedure : Bool := true

/-- Art. 14(2) of 32018R0842: no provision that a missing opinion bars adoption. -/
def art14NoOpinionBars : Bool := false

end EuLaw.Climate.EffortSharing
