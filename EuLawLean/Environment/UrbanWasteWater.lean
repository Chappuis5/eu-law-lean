import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Council Directive 91/271/EEC: urban waste water treatment

Source: <https://eur-lex.europa.eu/eli/dir/1991/271/oj>, consolidated text 01991L0271-20140101
(<https://eur-lex.europa.eu/eli/dir/1991/271/2014-01-01/eng>), as amended by Commission
Directive 98/15/EC (Annex I, Table 2), Regulations (EC) No 1882/2003 and No 1137/2008
(committee procedure) and Council Directive 2013/64/EU (Mayotte).

## Repeal by the recast

Directive (EU) 2024/3019 (<https://eur-lex.europa.eu/eli/dir/2024/3019/oj>), published in
OJ L of 12 December 2024, entered into force on the twentieth day following publication, that
is 1 January 2025 (its Art. 34). Its Art. 32(1) repeals Directive 91/271/EEC with effect from
1 August 2027. On 11 December 2026 Directive 91/271/EEC is therefore still the governing act,
and this module models it as in force. `governing` switches to the recast on 1 August 2027.
Art. 32(2) to (7) of the recast keep named provisions of 91/271 alive after that date; those
continuations are modelled in `Continuation`.

The recast's new targets are modelled in `UrbanWastewaterRecast`. In outline:
collecting systems and secondary
treatment extended to agglomerations of 1 000 p.e. and above by 31 December 2035 (its Arts. 3(2)
and 6(3), with possible derogations); tertiary treatment (nitrogen and phosphorus removal) for
plants of 150 000 p.e. and above by 31 December 2039, in stages from 2033 (its Art. 7(1)), and
for agglomerations of 10 000 p.e. and above discharging into areas sensitive to eutrophication
by 31 December 2045 (its Art. 7(3)); quaternary treatment of micropollutants for plants of
150 000 p.e. and above by 31 December 2045, in stages from 2033 (its Art. 8(1)), financed by
extended producer responsibility (its Art. 9); energy audits and national energy neutrality of
plants of 10 000 p.e. and above by 2045 (its Art. 11); integrated urban wastewater management
plans (its Art. 5).

## Scope of the model

Modelled: the population equivalent (Arts. 2(6) and 4(4)); primary, secondary and appropriate
treatment (Art. 2(7) to (9)); deadlines for collecting systems (Art. 3), secondary treatment
(Art. 4), more stringent treatment in sensitive areas (Art. 5) and appropriate treatment
(Art. 7), with the Mayotte derogations of Directive 2013/64/EU; less sensitive areas (Art. 6)
and the Art. 8(5) exception; the Art. 8 longer period; the required treatment level once all
deadlines have passed; Annex I B Tables 1 and 2, the sampling frequency of Annex I D.3, the
conformity rules of Annex I D.4 and D.5 and Table 3; the scope of the Annex I B conditions in
authorisations (Art. 12(3)); industrial waste water (Arts. 11 and 13, Annex I C, Annex III);
sludge (Art. 14); the dates of Arts. 5(1), 6(1), 13(2), 13(3), 17 and 19;
the four-year reviews and seven-year catch-up periods of Arts. 5(6), 5(7), 6(4) and 6(5); the
six-month information period of Art. 15(4).

Not modelled: the qualitative content of Arts. 9 (cross-border pollution), 10 (design), 12(1),
(2) and (4) (reuse and disposal of treated water), 15(1) to (3)
(monitoring), 16 (reports) and 18 (committee), and Annex II beyond its use as an input.

## Assumptions

* Sizes are whole p.e. Art. 4(4) uses the maximum average weekly load; `peOfWeeklyLoads`
  divides by 60 g and rounds down.
* Size boundaries: "between 2 000 and 15 000" and "between 10 000 and 15 000" include both
  ends; "between 2 000 and 10 000" (Arts. 4(1) and 6(2)) is read as 2 000 to 9 999, so that
  10 000 p.e. falls in the class "10 000 p.e. or more" of Arts. 7 and 12(3) and Annex I D.3.
  Annex I Table 1 and Table 2 use their own words ("more than 10 000", "more than 100 000"),
  followed literally.
* An obligation "by" a date is due on that date itself (`due`).
* Table 1 gives a range of 70 to 90 % for the BOD5 reduction and Table 2 a range of 70 to 80 %
  for nitrogen. The figure within the range is a national choice (`Table1Choice`,
  `Table2Choice`); the Directive's floor is the lower end.
* Table 1, footnote 3 ("optional") is attached only to the general total suspended solids
  values, so the Art. 4(2) high-mountain values for suspended solids are read as mandatory.
  Under Art. 4(2) the BOD5 reduction is 40 % and the 25 mg/l concentration remains an
  alternative.
* Percentage reductions are computed on loads (Table 1, footnote 1); an influent load of zero
  does not show any reduction. For Table 2 (annual means, Annex I D.4(c)) the reduction is the
  load-weighted annual reduction.
* Annex I D.5: samples taken in unusual situations are removed from the series before Table 3
  is applied. Table 3 starts at 4 samples: with fewer, no failure is allowed. Above 365 samples
  the last row (25) is kept.
* Art. 6(2) and Art. 8(5): less sensitive areas are marine (Annex II B), so the Art. 8(5)
  extension above 150 000 p.e. is read as concerning coastal waters.
* Art. 5(5): a discharge into the relevant catchment area of a sensitive area which contributes
  to its pollution is recorded as `Area.sensitive`.
* The Mayotte first indents of Arts. 3(1a), 4(1a) and 5(2a) are read as covering all
  agglomerations above the stated size, which together are to cover 70 % of the load.
* Mayotte: for coastal discharges from 2 001 to 9 999 p.e. both Art. 4(1a) (secondary treatment
  above 2 000 p.e.) and Art. 7 (appropriate treatment below 10 000 p.e. for coastal waters)
  apply, both by 31 December 2027. `requiredTreatment` reads Art. 4(1a) as prevailing, being the
  more demanding obligation; `mayotte_not_monotone` depends on that reading. A fresh-water or
  estuary discharge of exactly 2 000 p.e. in Mayotte falls under neither Art. 4(1a) ("more
  than 2 000") nor Art. 7 ("less than 2 000"): `requiredTreatment` returns appropriate treatment
  and no deadline is set.
* Mayotte second indents (31 December 2027) fall after the repeal date of 1 August 2027, and
  Art. 32(2) of the recast continues only the first indents, so those deadlines do not mature
  under Directive 91/271/EEC; they are kept here as enacted.

No judgment of the Court of Justice is relied on.
-/

namespace EuLaw.Environment.UrbanWasteWater

open EuLaw.Time

/-! ## Definitions (Art. 2) -/

/-- Art. 2(6): one population equivalent is a BOD5 load of 60 g of oxygen per day. -/
def gramsBodPerPe : Nat := 60

/-- Art. 4(4): the load in p.e. is the maximum average weekly load entering the plant during the
    year (unusual situations such as heavy rain are excluded beforehand), in g BOD5 per day,
    divided by the Art. 2(6) figure and rounded down. -/
def peOfWeeklyLoads (weeklyAveragesGPerDay : List Nat) : Nat :=
  weeklyAveragesGPerDay.foldr max 0 / gramsBodPerPe

/-- Art. 2(12) and (13) and Arts. 4(1), 6(2) and 7: the type of receiving water. -/
inductive Water where
  | freshwater | estuary | coastal
  deriving DecidableEq, Repr

/-- Arts. 5 and 6 and Annex II: the status of the receiving area. -/
inductive Area where
  | normal | sensitive | lessSensitive
  deriving DecidableEq, Repr

/-- Arts. 3(1a), 4(1a), 5(2a), 7 and 17(1) to (2), as inserted by Directive 2013/64/EU:
    Mayotte has its own deadlines. -/
inductive Territory where
  | general | mayotte
  deriving DecidableEq, Repr

/-- Art. 2(7) to (9), Arts. 4 to 7: treatment levels, from the least to the most demanding.
    `highMountain` is the less stringent treatment of Art. 4(2). -/
inductive Treatment where
  | appropriate | primary | highMountain | secondary | moreStringent
  deriving DecidableEq, Repr

/-- Arts. 4 to 7: the order of the treatment levels. Appropriate treatment (Art. 2(9)) has no
    fixed values, so it is placed lowest. -/
def Treatment.rank : Treatment → Nat
  | .appropriate => 0
  | .primary => 1
  | .highMountain => 2
  | .secondary => 3
  | .moreStringent => 4

/-! ## Deadlines (Arts. 3 to 7) -/

/-- Arts. 3 to 7, 11, 13 and 14 (assumption stated in the module docstring): an obligation "by" a
    date is due on that day. -/
def due (deadline : Option Date) (d : Date) : Bool :=
  match deadline with
  | some dl => decide (dl.toDays ≤ d.toDays)
  | none => false

/-- Helper for the monotonicity results on Arts. 3 to 5: deadline `a` is no later than `b`.
    `none` means no obligation, which is later than any date. -/
def atLeastAsEarly : Option Date → Option Date → Bool
  | some a, some b => decide (a.toDays ≤ b.toDays)
  | some _, none => true
  | none, some _ => false
  | none, none => true

/-- Art. 3(1): collecting systems by 31 December 2000 above 15 000 p.e., by 31 December 2005
    from 2 000 to 15 000 p.e., and by 31 December 1998 above 10 000 p.e. where the waste water
    is discharged into a sensitive area (Art. 5). Art. 3(1a): in Mayotte, by 31 December 2020
    above 10 000 p.e. and by 31 December 2027 above 2 000 p.e. -/
def collectingDeadline (t : Territory) (pe : Nat) (sensitive : Bool) : Option Date :=
  match t with
  | .general =>
    if sensitive = true ∧ 10000 < pe then some ⟨1998, 12, 31⟩
    else if 15000 < pe then some ⟨2000, 12, 31⟩
    else if 2000 ≤ pe then some ⟨2005, 12, 31⟩
    else none
  | .mayotte =>
    if 10000 < pe then some ⟨2020, 12, 31⟩
    else if 2000 < pe then some ⟨2027, 12, 31⟩
    else none

/-- Art. 4(1): secondary or equivalent treatment by 31 December 2000 above 15 000 p.e., by
    31 December 2005 from 10 000 to 15 000 p.e. and, for discharges to fresh water and
    estuaries, from 2 000 to 10 000 p.e. Art. 4(1a): in Mayotte, by 31 December 2020 above
    15 000 p.e. and by 31 December 2027 above 2 000 p.e. -/
def secondaryDeadline (t : Territory) (pe : Nat) (w : Water) : Option Date :=
  match t with
  | .general =>
    if 15000 < pe then some ⟨2000, 12, 31⟩
    else if 10000 ≤ pe then some ⟨2005, 12, 31⟩
    else if 2000 ≤ pe ∧ w ≠ .coastal then some ⟨2005, 12, 31⟩
    else none
  | .mayotte =>
    if 15000 < pe then some ⟨2020, 12, 31⟩
    else if 2000 < pe then some ⟨2027, 12, 31⟩
    else none

/-- Art. 4(1): outside Mayotte, secondary treatment is required from 10 000 p.e. for every
    water and from 2 000 p.e. for fresh water and estuaries. -/
theorem secondaryDeadline_general_isSome (pe : Nat) (w : Water) :
    (secondaryDeadline .general pe w).isSome = true ↔
      (10000 ≤ pe ∨ (2000 ≤ pe ∧ w ≠ .coastal)) := by
  cases w <;> simp only [secondaryDeadline] <;>
    repeat' (first | split | (simp_all; done) | omega | (simp_all; omega))

/-- Art. 5(2): more stringent treatment before discharge into sensitive areas by 31 December 1998
    above 10 000 p.e. Art. 5(2a): in Mayotte, by 31 December 2020. -/
def moreStringentDeadline (t : Territory) (pe : Nat) (sensitive : Bool) : Option Date :=
  if sensitive = true ∧ 10000 < pe then
    some (match t with
      | .general => ⟨1998, 12, 31⟩
      | .mayotte => ⟨2020, 12, 31⟩)
  else none

/-- Art. 7: appropriate treatment (Art. 2(9)) by 31 December 2005 for discharges to fresh water
    and estuaries below 2 000 p.e. and to coastal waters below 10 000 p.e. Art. 7, second
    paragraph: in Mayotte, by 31 December 2027. -/
def appropriateDeadline (t : Territory) (pe : Nat) (w : Water) : Option Date :=
  if (w = .coastal ∧ pe < 10000) ∨ (w ≠ .coastal ∧ pe < 2000) then
    some (match t with
      | .general => ⟨2005, 12, 31⟩
      | .mayotte => ⟨2027, 12, 31⟩)
  else none

/-- Art. 8(1) to (3): a longer period for complying with Art. 4, granted on a special request for
    technical reasons, may not extend beyond 31 December 2005. -/
def art8ExtendedDeadline (requested : Date) : Date :=
  if requested.toDays ≤ (⟨2005, 12, 31⟩ : Date).toDays then requested else ⟨2005, 12, 31⟩

/-- Art. 8(3): the longer period never ends after 31 December 2005. -/
theorem art8ExtendedDeadline_le (requested : Date) :
    (art8ExtendedDeadline requested).toDays ≤ (⟨2005, 12, 31⟩ : Date).toDays := by
  unfold art8ExtendedDeadline
  split
  · assumption
  · exact Nat.le_refl _

/-! ## Required treatment once the deadlines have passed (Arts. 4 to 8) -/

/-- Arts. 4 to 8: the facts about a discharge of urban waste water entering collecting systems.
    `highMountain`: Art. 4(2), waters over 1 500 m where biological treatment is difficult and
    detailed studies show no adverse effect. `areaWideNutrientReduction`: Art. 5(4), the overall
    load entering all plants of the sensitive area is reduced by at least 75 % for total
    phosphorus and for total nitrogen. `art6Conditions`: Art. 6(2), at least primary treatment
    and comprehensive studies showing no adverse effect. `art85Conditions`: Art. 8(5), more
    advanced treatment shown to bring no environmental benefit, documentation submitted. -/
structure Discharge where
  pe : Nat
  water : Water
  area : Area := .normal
  highMountain : Bool := false
  areaWideNutrientReduction : Bool := false
  art6Conditions : Bool := false
  art85Conditions : Bool := false
  deriving Repr

/-- Art. 6(2): discharges to coastal waters from 10 000 to 150 000 p.e. and to estuaries from
    2 000 to 10 000 p.e.; Art. 8(5): also coastal discharges above 150 000 p.e. in exceptional
    circumstances. -/
def art6Eligible (w : Water) (pe : Nat) (art85 : Bool) : Bool :=
  (w = .coastal ∧ 10000 ≤ pe ∧ (pe ≤ 150000 ∨ art85 = true)) ∨
  (w = .estuary ∧ 2000 ≤ pe ∧ pe < 10000)

/-- Art. 5(2) and (4): more stringent treatment is required for a discharge into a sensitive
    area from more than 10 000 p.e., unless the area-wide 75 % reduction is shown. -/
def moreStringentApplies (d : Discharge) : Bool :=
  d.area == .sensitive && decide (10000 < d.pe) && !d.areaWideNutrientReduction

/-- Art. 6(2) and Art. 8(5): primary treatment is allowed in a less sensitive area for an
    eligible discharge meeting the conditions. -/
def primaryAllowed (d : Discharge) : Bool :=
  d.area == .lessSensitive && d.art6Conditions && art6Eligible d.water d.pe d.art85Conditions

/-- Arts. 4 to 8: the treatment required once all deadlines have passed. Art. 5(2) and (4) come
    first; Art. 6(2) (with Art. 8(5)) allows primary treatment in less sensitive areas; Art. 4(1)
    and (2) require secondary treatment, or the less stringent high-mountain treatment;
    otherwise Art. 7 requires appropriate treatment. -/
def requiredTreatment (t : Territory) (d : Discharge) : Treatment :=
  if moreStringentApplies d then .moreStringent
  else if primaryAllowed d then .primary
  else if (secondaryDeadline t d.pe d.water).isSome then
    (if d.highMountain then .highMountain else .secondary)
  else .appropriate

/-! ## Annex I B: Tables 1 and 2 -/

/-- Annex I B and D, Art. 2(7): one measured value of a parameter in a sample. Concentration in
    micrograms per litre; influent and effluent loads in any common unit (Table 1, footnote 1:
    the reduction is in relation to the load of the influent). -/
structure Measurement where
  concUgL : Nat
  influentLoad : Nat
  effluentLoad : Nat
  deriving Repr

/-- Annex I B, Tables 1 and 2, footnote 1: the load reduction is at least `minBp` basis points. An
    influent load of zero shows no reduction (assumption). -/
def meetsReduction (m : Measurement) (minBp : Nat) : Bool :=
  decide (0 < m.influentLoad) &&
    decide (minBp * m.influentLoad ≤ (m.influentLoad - m.effluentLoad) * 10000)

/-- Annex I B, Tables 1 and 2: "the values for concentration or for the percentage of reduction
    shall apply". `maxConcUgL = none` when only a reduction is set (Art. 2(7)). -/
structure Requirement where
  maxConcUgL : Option Nat
  minReductionBp : Nat
  deriving DecidableEq, Repr

/-- Annex I B, Table 1 and Table 2: a sample meets a requirement by its concentration or by its
    percentage of reduction. -/
def Requirement.meets (r : Requirement) (m : Measurement) : Bool :=
  (match r.maxConcUgL with
    | some c => decide (m.concUgL ≤ c)
    | none => false) || meetsReduction m r.minReductionBp

/-- Annex I B, Table 1: meeting the concentration value suffices. -/
theorem Requirement.meets_of_conc (r : Requirement) (m : Measurement) (c : Nat)
    (hc : r.maxConcUgL = some c) (h : m.concUgL ≤ c) : r.meets m = true := by
  simp [Requirement.meets, hc, h]

/-- Annex I B, Table 1: meeting the percentage of reduction suffices. -/
theorem Requirement.meets_of_reduction (r : Requirement) (m : Measurement)
    (h : meetsReduction m r.minReductionBp = true) : r.meets m = true := by
  simp [Requirement.meets, h]

/-- Annex I B, Table 1: a sample meets a requirement exactly when it meets the concentration
    value or the percentage of reduction. -/
theorem Requirement.meets_iff (r : Requirement) (m : Measurement) :
    r.meets m = true ↔
      ((∃ c, r.maxConcUgL = some c ∧ m.concUgL ≤ c) ∨
        meetsReduction m r.minReductionBp = true) := by
  unfold Requirement.meets
  cases hc : r.maxConcUgL <;> simp

/-- Helper for Annex I B: requirement `r` is at least as strict as `s` (lower or equal
    concentration, higher or equal reduction). -/
def Requirement.atLeastAsStrict (r s : Requirement) : Bool :=
  decide (s.minReductionBp ≤ r.minReductionBp) &&
    match r.maxConcUgL, s.maxConcUgL with
    | none, _ => true
    | some _, none => false
    | some a, some b => decide (a ≤ b)

/-- Helper for Annex I B: the reduction test is monotone in the required percentage. -/
theorem meetsReduction_mono (m : Measurement) {a b : Nat} (hab : a ≤ b)
    (h : meetsReduction m b = true) : meetsReduction m a = true := by
  simp only [meetsReduction, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, Nat.le_trans (Nat.mul_le_mul_right _ hab) h.2⟩

/-- Annex I B: a sample meeting a stricter requirement meets the laxer one. -/
theorem Requirement.meets_of_atLeastAsStrict {r s : Requirement} (m : Measurement)
    (hrs : r.atLeastAsStrict s = true) (h : r.meets m = true) : s.meets m = true := by
  unfold Requirement.atLeastAsStrict at hrs
  unfold Requirement.meets at h ⊢
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hrs
  obtain ⟨hred, hconc⟩ := hrs
  simp only [Bool.or_eq_true] at h ⊢
  rcases h with h | h
  · left
    cases hr : r.maxConcUgL with
    | none => simp [hr] at h
    | some a =>
      cases hs : s.maxConcUgL with
      | none => simp [hr, hs] at hconc
      | some b =>
        simp [hr, hs] at hconc h ⊢
        omega
  · right
    exact meetsReduction_mono m hred h

/-- Helper for Annex I B: `a` is at least as strict as `b`, where `none` means no requirement. -/
def optAtLeastAsStrict : Option Requirement → Option Requirement → Bool
  | some r, some s => r.atLeastAsStrict s
  | _, none => true
  | none, some _ => false

/-- Annex I B, Table 1: the parameters. -/
inductive Parameter where
  | bod5 | cod | tss
  deriving DecidableEq, Repr

/-- Annex I B, Table 1: national choices left by the Table. `bodMinReductionBp` is the BOD5
    reduction within the range 70 to 90 %; `tssApplied` whether the optional total suspended
    solids requirement (footnote 3) is applied. -/
structure Table1Choice where
  bodMinReductionBp : Nat := 7000
  tssApplied : Bool := true
  deriving Repr

/-- Annex I B, Table 1: the BOD5 reduction must lie in the range 70 to 90 %. -/
def Table1Choice.Valid (c : Table1Choice) : Prop :=
  7000 ≤ c.bodMinReductionBp ∧ c.bodMinReductionBp ≤ 9000

/-- Annex I B, Table 1, for discharges subject to Arts. 4 and 5: BOD5 25 mg/l or 70 to 90 %
    reduction (40 % under Art. 4(2)); COD 125 mg/l or 75 %; total suspended solids (optional)
    35 mg/l or 90 %; under Art. 4(2), 35 mg/l or 90 % above 10 000 p.e. and 60 mg/l or 70 % from
    2 000 to 10 000 p.e. -/
def table1 (c : Table1Choice) (highMountain : Bool) (pe : Nat) : Parameter → Option Requirement
  | .bod5 => some ⟨some 25000, if highMountain then 4000 else c.bodMinReductionBp⟩
  | .cod => some ⟨some 125000, 7500⟩
  | .tss =>
    if highMountain then
      (if 10000 < pe then some ⟨some 35000, 9000⟩ else some ⟨some 60000, 7000⟩)
    else if c.tssApplied then some ⟨some 35000, 9000⟩
    else none

/-- Art. 2(7): primary treatment reduces BOD5 by at least 20 % and total suspended solids by at
    least 50 %; there is no concentration value. -/
def primaryRequirement : Parameter → Option Requirement
  | .bod5 => some ⟨none, 2000⟩
  | .cod => none
  | .tss => some ⟨none, 5000⟩

/-- Annex I B, Table 2: the nutrients. -/
inductive Nutrient where
  | phosphorus | nitrogen
  deriving DecidableEq, Repr

/-- Annex I B, Table 2: "one or both parameters may be applied depending on the local situation";
    the nitrogen reduction lies in the range 70 to 80 %. -/
structure Table2Choice where
  phosphorusApplied : Bool := true
  nitrogenApplied : Bool := true
  nitrogenMinReductionBp : Nat := 7000
  deriving Repr

/-- Annex I B, Table 2: the nitrogen reduction must lie in the range 70 to 80 %. -/
def Table2Choice.Valid (c : Table2Choice) : Prop :=
  7000 ≤ c.nitrogenMinReductionBp ∧ c.nitrogenMinReductionBp ≤ 8000

/-- Annex I B, Table 2 (Directive 98/15/EC), discharges to sensitive areas subject to
    eutrophication (Annex II A(a)): total phosphorus 2 mg/l (10 000 to 100 000 p.e.) or 1 mg/l
    (more than 100 000 p.e.), or 80 % reduction; total nitrogen 15 mg/l or 10 mg/l, or 70 to
    80 % reduction. Concentrations are annual means (footnote 3). -/
def table2 (c : Table2Choice) (pe : Nat) : Nutrient → Option Requirement
  | .phosphorus =>
    if c.phosphorusApplied then some ⟨some (if 100000 < pe then 1000 else 2000), 8000⟩ else none
  | .nitrogen =>
    if c.nitrogenApplied then
      some ⟨some (if 100000 < pe then 10000 else 15000), c.nitrogenMinReductionBp⟩
    else none

/-! ## Sampling and conformity (Annex I D) -/

/-- Annex I D.3: minimum annual number of samples. From 2 000 to 9 999 p.e.: 12 in the first
    year, then 4 if the first year complied, back to 12 in the year after a year in which one of
    the four samples failed (`reducedRegime` is true when 4 samples suffice). From 10 000 to
    49 999 p.e.: 12. From 50 000 p.e.: 24. Below 2 000 p.e. Annex I D sets no number. -/
def minAnnualSamples (pe : Nat) (reducedRegime : Bool) : Nat :=
  if 50000 ≤ pe then 24
  else if 10000 ≤ pe then 12
  else if 2000 ≤ pe then (if reducedRegime then 4 else 12)
  else 0

/-- Annex I D.3: whether a plant of 2 000 to 9 999 p.e. may take only 4 samples this year: not in
    the first year, only if the first year complied, and not after a year in which a sample
    failed. -/
def reducedRegime (firstYear firstYearComplied previousYearSampleFailed : Bool) : Bool :=
  !firstYear && firstYearComplied && !previousYearSampleFailed

/-- Helper for Annex I D.4(a), Table 3: the upper ends of the rows "4-7", "8-16", ...,
    "335-350"; the last row is "351-365". -/
def table3UpperEnds : List Nat :=
  [7, 16, 28, 40, 53, 67, 81, 95, 110, 125, 140, 155, 171, 187, 203, 219, 235, 251, 268, 284,
    300, 317, 334, 350]

/-- Helper for Annex I D.4(a): the number of list entries strictly below `n`. -/
def countBelow : List Nat → Nat → Nat
  | [], _ => 0
  | b :: bs, n => (if b < n then 1 else 0) + countBelow bs n

/-- Annex I D.4(a), Table 3: the maximum permitted number of samples which fail to conform, for
    a series of `n` samples taken in a year. -/
def maxFailing (n : Nat) : Nat :=
  if n < 4 then 0 else 1 + countBelow table3UpperEnds n

/-- Helper for Annex I D.4(a): `countBelow` is monotone. -/
theorem countBelow_mono (l : List Nat) {m n : Nat} (h : m ≤ n) :
    countBelow l m ≤ countBelow l n := by
  induction l with
  | nil => simp [countBelow]
  | cons b bs ih =>
    simp only [countBelow]
    by_cases h1 : b < m
    · have h2 : b < n := Nat.lt_of_lt_of_le h1 h
      simp [h1, h2]; omega
    · by_cases h2 : b < n <;> simp [h1, h2] <;> omega

/-- Annex I D.4(a), Table 3: more samples never allow fewer failures. -/
theorem maxFailing_mono {m n : Nat} (h : m ≤ n) : maxFailing m ≤ maxFailing n := by
  unfold maxFailing
  have := countBelow_mono table3UpperEnds h
  split <;> split <;> omega

/-- Annex I D.4(b): the deviation from the concentration value allowed for failing samples taken
    under normal operating conditions: 100 %, or 150 % for total suspended solids. -/
def maxDeviationPct : Parameter → Nat
  | .tss => 150
  | _ => 100

/-- Annex I D.4(b): a failing sample's concentration does not exceed the parametric value by
    more than the allowed percentage. Without a concentration value there is no such limit. -/
def withinDeviation (r : Requirement) (devPct : Nat) (m : Measurement) : Bool :=
  match r.maxConcUgL with
  | some c => decide (m.concUgL * 100 ≤ c * (100 + devPct))
  | none => true

/-- Annex I D.2, D.4 and D.5: one 24-hour sample. `unusualSituation`: an extreme value due to an
    unusual situation such as heavy rain (D.5); `normalOperation`: taken under normal operating
    conditions (D.4(b)). -/
structure Sample where
  measurement : Measurement
  normalOperation : Bool := true
  unusualSituation : Bool := false
  deriving Repr

/-- Annex I D.5: samples from unusual situations are not taken into consideration. -/
def counted (samples : List Sample) : List Sample :=
  samples.filter (fun s => !s.unusualSituation)

/-- Annex I D.4(a): the counted samples failing a requirement. -/
def failing (r : Requirement) (samples : List Sample) : List Sample :=
  (counted samples).filter (fun s => !r.meets s.measurement)

/-- Annex I D.4(a) and (b), D.5: the treated waste water conforms for one parameter of Table 1
    or of Art. 2(7) if the failing samples are within Table 3 and, for those taken under normal
    operating conditions, within the deviation limit. -/
def conforms (r : Requirement) (devPct : Nat) (samples : List Sample) : Bool :=
  decide ((failing r samples).length ≤ maxFailing (counted samples).length) &&
    (failing r samples).all (fun s => !s.normalOperation || withinDeviation r devPct s.measurement)

/-- Annex I D.4(a): a series in which every counted sample meets the requirement conforms. -/
theorem conforms_of_all_meet (r : Requirement) (devPct : Nat) (samples : List Sample)
    (h : ∀ s ∈ counted samples, r.meets s.measurement = true) :
    conforms r devPct samples = true := by
  have hf : failing r samples = [] := by
    unfold failing
    rw [List.filter_eq_nil_iff]
    intro s hs
    simp [h s hs]
  simp [conforms, hf]

/-- Annex I D.4(c): for Table 2 the annual mean conforms: the mean concentration is within the
    value, or the load-weighted annual reduction reaches the percentage (assumption). -/
def annualMeanConforms (r : Requirement) (ms : List Measurement) : Bool :=
  !ms.isEmpty &&
    ((match r.maxConcUgL with
      | some c => decide ((ms.map (·.concUgL)).sum ≤ c * ms.length)
      | none => false) ||
     meetsReduction ⟨0, (ms.map (·.influentLoad)).sum, (ms.map (·.effluentLoad)).sum⟩
       r.minReductionBp)

/-- Annex I B, Table 2, footnote 3: nitrogen may instead be checked on daily averages, if the
    same level of protection is proved under Annex I D.1: no sample may exceed 20 mg/l when the
    effluent temperature in the biological reactor is 12 degrees C or more. Each pair is the
    concentration in micrograms per litre and whether the temperature condition holds. -/
def nitrogenDailyConforms (equivalenceProved : Bool) (samples : List (Nat × Bool)) : Bool :=
  equivalenceProved && samples.all (fun s => !s.2 || decide (s.1 ≤ 20000))

/-! ## Industrial waste water (Arts. 11 and 13, Annex I C, Annex III) -/

/-- Art. 11(1): the date before which industrial discharges into collecting systems must be
    subject to prior regulations or specific authorisations: 31 December 1993. -/
def art11Deadline : Date := ⟨1993, 12, 31⟩

/-- Annex I C: pre-treatment of industrial waste water entering collecting systems must protect
    staff health, avoid damage to the systems, not impede plant operation and sludge treatment,
    avoid adverse effects of the plant discharges and allow safe sludge disposal. -/
structure AnnexICPretreatment where
  protectsStaffHealth : Bool
  noDamageToSystems : Bool
  operationNotImpeded : Bool
  dischargesNotAdverse : Bool
  sludgeSafelyDisposable : Bool
  deriving Repr

/-- Annex I C: all five aims are met. -/
def AnnexICPretreatment.ok (p : AnnexICPretreatment) : Bool :=
  p.protectsStaffHealth && p.noDamageToSystems && p.operationNotImpeded &&
    p.dischargesNotAdverse && p.sludgeSafelyDisposable

/-- Art. 11(1) and (2): from 31 December 1993 an industrial discharge into collecting systems or
    plants must be subject to prior regulations or specific authorisation which satisfy Annex I C.
    The periodic review of Art. 11(3) is not modelled. -/
def art11Compliant (d : Date) (authorised : Bool) (p : AnnexICPretreatment) : Bool :=
  !due (some art11Deadline) d || (authorised && p.ok)

/-- Annex III: the industrial sectors of Art. 13. -/
inductive AnnexIIISector where
  | milkProcessing | fruitAndVegetableProducts | softDrinks | potatoProcessing | meat
  | breweries | alcoholAndAlcoholicBeverages | animalFeedFromPlantProducts
  | gelatineAndGlue | maltHouses | fishProcessing
  deriving DecidableEq, Repr

/-- Art. 13(1): biodegradable industrial waste water from an Annex III plant of 4 000 p.e. or
    more which does not enter an urban plant before discharge. -/
def art13Applies (sector : Option AnnexIIISector) (biodegradable entersUrbanPlant : Bool)
    (pe : Nat) : Bool :=
  sector.isSome && biodegradable && !entersUrbanPlant && decide (4000 ≤ pe)

/-- Art. 13(1): the conditions apply by 31 December 2000. -/
def art13Deadline : Date := ⟨2000, 12, 31⟩

/-- Art. 13(2): sector requirements set by 31 December 1993; Art. 13(3): Commission comparison
    by 31 December 1994. -/
def art13RequirementsDeadline : Date := ⟨1993, 12, 31⟩

/-- Art. 13(3): the date of the Commission's comparison of national requirements. -/
def art13ComparisonDeadline : Date := ⟨1994, 12, 31⟩

/-- Art. 13(1): from 31 December 2000 such a discharge must respect the conditions of prior
    regulations or specific authorisation. -/
def art13Compliant (d : Date) (sector : Option AnnexIIISector)
    (biodegradable entersUrbanPlant : Bool) (pe : Nat) (conditionsRespected : Bool) : Bool :=
  !art13Applies sector biodegradable entersUrbanPlant pe || !due (some art13Deadline) d ||
    conditionsRespected

/-! ## Disposal of treated waste water (Art. 12) -/

/-- Art. 12(3): prior regulations or specific authorisations of discharges from plants must
    contain conditions satisfying Annex I B for agglomerations of 2 000 to 10 000 p.e.
    discharging to fresh water and estuaries, and of 10 000 p.e. or more for all discharges. -/
def art12ConditionsRequired (pe : Nat) (w : Water) : Bool :=
  decide (10000 ≤ pe ∨ (2000 ≤ pe ∧ w ≠ .coastal))

/-- Art. 12(3) and Art. 4(1): outside Mayotte, the Annex I B conditions are required exactly where
    secondary treatment is required. -/
theorem art12_matches_art4 (pe : Nat) (w : Water) :
    art12ConditionsRequired pe w = (secondaryDeadline .general pe w).isSome := by
  have := secondaryDeadline_general_isSome pe w
  cases h : (secondaryDeadline .general pe w).isSome <;> simp_all [art12ConditionsRequired]

/-! ## Sludge (Art. 14) -/

/-- Art. 14(2) and (3): sludge disposal subject to rules, registration or authorisation, and
    disposal to surface waters phased out, by 31 December 1998. -/
def sludgeDeadline : Date := ⟨1998, 12, 31⟩

/-- Art. 14(3) and (4): disposal of sludge to surface waters (dumping from ships, pipelines or
    other means) is lawful only before 31 December 1998 and, until then, only if its toxic,
    persistent or bioaccumulable content is licensed and progressively reduced. -/
def sludgeToSurfaceWatersLawful (d : Date) (licensedAndReduced : Bool) : Bool :=
  !due (some sludgeDeadline) d && licensedAndReduced

/-- Art. 14(3): from 31 December 1998 no disposal of sludge to surface waters is lawful. -/
theorem sludge_banned (d : Date) (b : Bool) (h : sludgeDeadline.toDays ≤ d.toDays) :
    sludgeToSurfaceWatersLawful d b = false := by
  simp [sludgeToSurfaceWatersLawful, due, h]

/-! ## Other dates (Arts. 5, 6, 15, 17 and 19) -/

/-- Art. 19(1): transposition by 30 June 1993. -/
def transpositionDeadline : Date := ⟨1993, 6, 30⟩

/-- Arts. 5(1) and 6(1): sensitive areas identified (and less sensitive areas optionally
    identified) by 31 December 1993. -/
def areaIdentificationDeadline : Date := ⟨1993, 12, 31⟩

/-- Art. 17(1): implementation programme by 31 December 1993; in Mayotte by 30 June 2014. -/
def programmeDeadline : Territory → Date
  | .general => ⟨1993, 12, 31⟩
  | .mayotte => ⟨2014, 6, 30⟩

/-- Art. 17(2): information on the programme to the Commission by 30 June 1994; for Mayotte by
    31 December 2014. -/
def programmeInfoDeadline : Territory → Date
  | .general => ⟨1994, 6, 30⟩
  | .mayotte => ⟨2014, 12, 31⟩

/-- Arts. 5(6) and 6(4): the identification of sensitive and less sensitive areas is reviewed at
    intervals of no more than four years (Regulation 1182/71, Art. 3). -/
def nextAreaReviewDue (hol : List Date) (lastReview : Date) : Date :=
  Reg1182_71.periodEndDate hol lastReview (.years 4)

/-- Arts. 5(7) and 6(5): an area newly identified as sensitive, or no longer identified as less
    sensitive, must meet the requirements within seven years (Regulation 1182/71, Art. 3). -/
def reclassificationDeadline (hol : List Date) (identified : Date) : Date :=
  Reg1182_71.periodEndDate hol identified (.years 7)

/-- Art. 15(4): monitoring information made available to the Commission within six months of
    receipt of a request (Regulation 1182/71, Art. 3). -/
def monitoringInfoDeadline (hol : List Date) (requestReceived : Date) : Date :=
  Reg1182_71.periodEndDate hol requestReceived (.months 6)

/-! ## Governing act: repeal by Directive 2024/3019 -/

/-- Directive 2024/3019, Art. 34: published on 12 December 2024, in force on the twentieth day
    following publication. -/
def recastEntryIntoForce : Date := (⟨2024, 12, 12⟩ : Date).addDays 20

/-- Directive 2024/3019, Art. 32(1): Directive 91/271/EEC is repealed with effect from
    1 August 2027. -/
def repealDate : Date := ⟨2027, 8, 1⟩

/-- Directive 2024/3019, Art. 32(1): the act governing urban waste water on a given date. -/
inductive Governing where
  | dir91_271 | dir2024_3019
  deriving DecidableEq, Repr

/-- Directive 2024/3019, Art. 32(1): Directive 91/271/EEC governs before 1 August 2027, the
    recast from that day. -/
def governing (d : Date) : Governing :=
  if d.toDays < repealDate.toDays then .dir91_271 else .dir2024_3019

/-- Directive 2024/3019, Art. 32(1): before the repeal date the old Directive governs. -/
theorem governing_before (d : Date) (h : d.toDays < repealDate.toDays) :
    governing d = .dir91_271 := by
  simp [governing, h]

/-- Directive 2024/3019, Art. 32(1): from the repeal date the recast governs. -/
theorem governing_after (d : Date) (h : repealDate.toDays ≤ d.toDays) :
    governing d = .dir2024_3019 := by
  simp [governing, Nat.not_lt.mpr h]

/-- Directive 2024/3019, Art. 32(1): the switch happens between 31 July and 1 August 2027. -/
theorem governing_switch :
    governing ⟨2027, 7, 31⟩ = .dir91_271 ∧ governing ⟨2027, 8, 1⟩ = .dir2024_3019 := by
  decide

/-- Directive 2024/3019, Art. 32(1): once the recast governs, it governs on every later date. -/
theorem governing_no_revival {d e : Date} (hde : d.toDays ≤ e.toDays)
    (h : governing d = .dir2024_3019) : governing e = .dir2024_3019 := by
  unfold governing at h ⊢
  split at h
  · cases h
  · rename_i hn
    have : ¬ e.toDays < repealDate.toDays := by omega
    simp [this]

/-- Directive 2024/3019, Art. 32(2) to (7): provisions of Directive 91/271/EEC that continue to
    apply after the repeal. `art5Until` carries the end date of Art. 32(3): 31 December 2033,
    2036 or 2039 for plants of 150 000 p.e. and above, and 31 December 2033, 2036, 2039, 2045 or
    2053 for agglomerations of 10 000 p.e. and above, according to the stage of the recast's
    Art. 7(1) or (3) obligations. -/
inductive Continuation where
  /-- Art. 32(2): the Mayotte first indents of Arts. 3(1a) and 4(1a), until 30 December 2030. -/
  | mayotteFirstIndents
  /-- Art. 32(3): Art. 5 for plants or agglomerations not yet bound by the recast's Art. 7. -/
  | art5Until (endDate : Date)
  /-- Art. 32(4): Art. 7 for coastal agglomerations of 2 000 to 10 000 p.e. applying appropriate
      treatment on 1 January 2025, until 30 December 2037. -/
  | art7Coastal
  /-- Art. 32(5): Art. 6 for discharges into less sensitive areas applying less stringent
      treatment on 1 January 2025, until 30 December 2037. -/
  | art6LessSensitive
  /-- Art. 32(6): Art. 15(4), until 31 December 2028. -/
  | art15_4
  /-- Art. 32(7): Art. 17, until 1 January 2028. -/
  | art17
  deriving DecidableEq, Repr

/-- Directive 2024/3019, Art. 32(3): the permitted end dates of the continued Art. 5. -/
def art5ContinuationEnds : List Date :=
  [⟨2033, 12, 31⟩, ⟨2036, 12, 31⟩, ⟨2039, 12, 31⟩, ⟨2045, 12, 31⟩, ⟨2053, 12, 31⟩]

/-- Directive 2024/3019, Art. 32(2) to (7): the last day on which the continued provision
    applies. -/
def Continuation.lastDay : Continuation → Date
  | .mayotteFirstIndents => ⟨2030, 12, 30⟩
  | .art5Until e => e
  | .art7Coastal => ⟨2037, 12, 30⟩
  | .art6LessSensitive => ⟨2037, 12, 30⟩
  | .art15_4 => ⟨2028, 12, 31⟩
  | .art17 => ⟨2028, 1, 1⟩

/-- Directive 2024/3019, Art. 32(2) to (7): an `art5Until` continuation must use one of the
    dates of Art. 32(3). -/
def Continuation.Valid : Continuation → Bool
  | .art5Until e => art5ContinuationEnds.contains e
  | _ => true

/-- Directive 2024/3019, Art. 32: whether a provision of Directive 91/271/EEC applies on date
    `d`: always before the repeal, and afterwards only under a continuation, up to its last
    day. -/
def oldProvisionApplies (d : Date) (c : Option Continuation) : Bool :=
  decide (d.toDays < repealDate.toDays) ||
    match c with
    | some k => k.Valid && decide (d.toDays ≤ k.lastDay.toDays)
    | none => false

/-- Directive 2024/3019, Art. 32(1): without a continuation, a provision of Directive 91/271/EEC
    applies exactly when Directive 91/271/EEC governs. -/
theorem oldProvisionApplies_none (d : Date) :
    oldProvisionApplies d none = (governing d == .dir91_271) := by
  unfold oldProvisionApplies governing
  by_cases h : d.toDays < repealDate.toDays <;> simp [h]

/-- Directive 2024/3019, Art. 32: a continued provision never revives: if it applies on `e` it
    applied on every earlier date. -/
theorem oldProvisionApplies_antitone {d e : Date} (c : Option Continuation)
    (hde : d.toDays ≤ e.toDays) (h : oldProvisionApplies e c = true) :
    oldProvisionApplies d c = true := by
  unfold oldProvisionApplies at h ⊢
  simp only [Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  rcases h with h | h
  · left; omega
  · right
    cases c with
    | none => simp at h
    | some k =>
      simp only [Bool.and_eq_true, decide_eq_true_eq] at h ⊢
      exact ⟨h.1, Nat.le_trans hde h.2⟩

/-! ## Monotonicity in the size of the agglomeration -/

/-- Art. 3(1) and (1a): a larger agglomeration never has a later collecting-system deadline. -/
theorem collectingDeadline_mono (t : Territory) (s : Bool) {a b : Nat} (h : a ≤ b) :
    atLeastAsEarly (collectingDeadline t b s) (collectingDeadline t a s) = true := by
  cases t <;> cases s <;> simp only [collectingDeadline] <;>
    repeat' (first | split | (simp_all [atLeastAsEarly]; done) | omega | decide |
      (simp_all; omega))

/-- Art. 4(1) and (1a): a larger agglomeration never has a later secondary-treatment deadline. -/
theorem secondaryDeadline_mono (t : Territory) (w : Water) {a b : Nat} (h : a ≤ b) :
    atLeastAsEarly (secondaryDeadline t b w) (secondaryDeadline t a w) = true := by
  cases t <;> cases w <;> simp only [secondaryDeadline] <;>
    repeat' (first | split | (simp_all [atLeastAsEarly]; done) | omega | decide |
      (simp_all; omega))

/-- Art. 5(2) and (2a): a larger agglomeration never has a later deadline for more stringent
    treatment. -/
theorem moreStringentDeadline_mono (t : Territory) (s : Bool) {a b : Nat} (h : a ≤ b) :
    atLeastAsEarly (moreStringentDeadline t b s) (moreStringentDeadline t a s) = true := by
  cases t <;> cases s <;> simp only [moreStringentDeadline] <;>
    repeat' (first | split | (simp_all [atLeastAsEarly]; done) | omega | decide |
      (simp_all; omega))

/-- Arts. 4 to 8: outside Mayotte, more p.e. never relaxes the required treatment, other facts
    unchanged. In Mayotte this fails: see `mayotte_not_monotone`. -/
theorem requiredTreatment_mono (d : Discharge) {pe : Nat} (h : d.pe ≤ pe) :
    (requiredTreatment .general d).rank ≤
      (requiredTreatment .general { d with pe := pe }).rank := by
  obtain ⟨a, w, ar, hm, aw, c6, c85⟩ := d
  simp only at h
  have hS : moreStringentApplies ⟨a, w, ar, hm, aw, c6, c85⟩ = true →
      moreStringentApplies ⟨pe, w, ar, hm, aw, c6, c85⟩ = true := by
    simp only [moreStringentApplies, Bool.and_eq_true, decide_eq_true_eq]
    intro ⟨⟨h1, h2⟩, h3⟩; exact ⟨⟨h1, by omega⟩, h3⟩
  have hQ : (secondaryDeadline .general a w).isSome = true →
      (secondaryDeadline .general pe w).isSome = true := by
    rw [secondaryDeadline_general_isSome, secondaryDeadline_general_isSome]
    intro hq
    rcases hq with hq | ⟨h1, h2⟩
    · exact Or.inl (by omega)
    · exact Or.inr ⟨by omega, h2⟩
  have hLQ : primaryAllowed ⟨a, w, ar, hm, aw, c6, c85⟩ = true →
      primaryAllowed ⟨pe, w, ar, hm, aw, c6, c85⟩ = false →
      (secondaryDeadline .general pe w).isSome = true := by
    rw [secondaryDeadline_general_isSome]
    cases w <;> cases c85 <;> cases ar <;> cases c6 <;>
      simp [primaryAllowed, art6Eligible] <;> intros <;> omega
  have hQL : primaryAllowed ⟨a, w, ar, hm, aw, c6, c85⟩ = false →
      primaryAllowed ⟨pe, w, ar, hm, aw, c6, c85⟩ = true →
      (secondaryDeadline .general a w).isSome = false := by
    intro h1 h2
    cases hq : (secondaryDeadline .general a w).isSome
    · rfl
    · exfalso
      have hq' := (secondaryDeadline_general_isSome a w).mp hq
      cases w <;> cases c85 <;> cases ar <;> cases c6 <;>
        simp [primaryAllowed, art6Eligible] at h1 h2 hq' <;> omega
  unfold requiredTreatment
  simp only
  revert hS hQ hLQ hQL
  cases moreStringentApplies ⟨a, w, ar, hm, aw, c6, c85⟩ <;>
    cases moreStringentApplies ⟨pe, w, ar, hm, aw, c6, c85⟩ <;>
    cases primaryAllowed ⟨a, w, ar, hm, aw, c6, c85⟩ <;>
    cases primaryAllowed ⟨pe, w, ar, hm, aw, c6, c85⟩ <;>
    cases (secondaryDeadline .general a w).isSome <;>
    cases (secondaryDeadline .general pe w).isSome <;>
    cases hm <;> simp [Treatment.rank]

/-- Annex I B, Table 1: more p.e. never relaxes a Table 1 requirement. -/
theorem table1_mono (c : Table1Choice) (hm : Bool) (p : Parameter) {a b : Nat} (h : a ≤ b) :
    optAtLeastAsStrict (table1 c hm b p) (table1 c hm a p) = true := by
  cases p <;> cases hm <;> simp only [table1] <;>
    repeat' (first | split |
      (simp_all [optAtLeastAsStrict, Requirement.atLeastAsStrict]; done) | omega |
      (simp_all; omega))

/-- Annex I B, Table 2: more p.e. never relaxes a Table 2 requirement. -/
theorem table2_mono (c : Table2Choice) (n : Nutrient) {a b : Nat} (h : a ≤ b) :
    optAtLeastAsStrict (table2 c b n) (table2 c a n) = true := by
  cases n <;> simp only [table2] <;>
    repeat' (first | split |
      (simp_all [optAtLeastAsStrict, Requirement.atLeastAsStrict]; done) | omega |
      (simp_all; omega))

/-- Annex I D.3: more p.e. never lowers the minimum number of samples. -/
theorem minAnnualSamples_mono (r : Bool) {a b : Nat} (h : a ≤ b) :
    minAnnualSamples a r ≤ minAnnualSamples b r := by
  unfold minAnnualSamples
  repeat' (first | split | omega)

/-! ## Counterexamples and witnesses -/

/-- Arts. 4(1a) and 6(2): in Mayotte monotonicity fails. A coastal discharge of 5 000 p.e. into a
    less sensitive area needs secondary treatment (Art. 4(1a) covers every water above
    2 000 p.e.), while one of 10 000 p.e. may receive primary treatment under Art. 6(2). This
    depends on reading Art. 4(1a) as prevailing over Art. 7 (module Assumptions); if Art. 7
    governed, 5 000 p.e. would need appropriate treatment and the pair would be monotone. -/
theorem mayotte_not_monotone :
    requiredTreatment .mayotte ⟨5000, .coastal, .lessSensitive, false, false, true, false⟩ =
        .secondary ∧
      requiredTreatment .mayotte ⟨10000, .coastal, .lessSensitive, false, false, true, false⟩ =
        .primary := by
  decide

/-- Annex I D.4(a), Table 3: the permitted failure rate is not monotone in the number of samples.
    7 samples allow 1 failure (one seventh); 8 samples allow 2 (one quarter). -/
theorem failureRate_not_antitone :
    maxFailing 7 * 8 < maxFailing 8 * 7 := by decide

/-- Annex I B, Table 1: meeting the concentration does not imply meeting the reduction. A COD of
    100 mg/l from an influent load reduced by only 50 % complies through its concentration. -/
theorem conc_without_reduction :
    let m : Measurement := ⟨100000, 200, 100⟩
    (table1 {} false 20000 .cod).map (·.meets m) = some true ∧
      meetsReduction m 7500 = false := by
  decide

/-- Art. 6(2): a less sensitive area designation can relax the required treatment: the same
    coastal discharge of 50 000 p.e. needs only primary treatment there. -/
theorem lessSensitive_relaxes :
    requiredTreatment .general ⟨50000, .coastal, .lessSensitive, false, false, true, false⟩ =
        .primary ∧
      requiredTreatment .general ⟨50000, .coastal, .normal, false, false, true, false⟩ =
        .secondary := by
  decide

/-- Arts. 3 to 5, non-vacuity witness for `requiredTreatment_mono` and
    `collectingDeadline_mono`: the required treatment strictly rises with size for a fresh-water
    discharge into a sensitive area, and the collecting deadline moves from 2005 to 1998. -/
theorem size_witness :
    requiredTreatment .general ⟨1500, .freshwater, .sensitive, false, false, false, false⟩ =
        .appropriate ∧
      requiredTreatment .general ⟨5000, .freshwater, .sensitive, false, false, false, false⟩ =
        .secondary ∧
      requiredTreatment .general ⟨20000, .freshwater, .sensitive, false, false, false, false⟩ =
        .moreStringent ∧
      collectingDeadline .general 5000 true = some ⟨2005, 12, 31⟩ ∧
      collectingDeadline .general 20000 true = some ⟨1998, 12, 31⟩ := by
  decide

/-- Annex I B, Table 1, non-vacuity witness for `Requirement.meets_iff`: a sample may comply by
    reduction only. -/
theorem reduction_only_witness :
    let m : Measurement := ⟨40000, 10000, 1500⟩
    (table1 {} false 20000 .bod5).map (·.meets m) = some true ∧ ¬ (m.concUgL ≤ 25000) := by
  decide

/-- Art. 20 of 31991L0271: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art20Addressees : List String := ["Member States"]

end EuLaw.Environment.UrbanWasteWater
