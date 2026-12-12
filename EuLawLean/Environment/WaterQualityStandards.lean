import EuLawLean.Environment.WaterFramework
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2008/105/EC on environmental quality standards in the field of water policy

Source: consolidated version 02008L0105-20260510 (CELLAR,
<http://publications.europa.eu/resource/celex/02008L0105-20260510>), ELI
<http://data.europa.eu/eli/dir/2008/105/oj>, OJ L 348, 24.12.2008, p. 84. The consolidation
includes both amending acts recorded by CELLAR: Directive 2013/39/EU (OJ L 226, 24.8.2013, p. 1,
marker M1) and Directive (EU) 2026/805 of 30 March 2026 (OJ L, 2026/805, 20.4.2026, marker M2),
which is the revision of the priority substances lists. Directive 2026/805 entered into force on
10 May 2026, the date of the consolidated version: it is fully included. It replaced Part A of
Annex I (now entries 1 to 70, with six former priority substances moved to Part C of Annex II),
added Art. 3(1a)(iii) and (iv), Art. 3(1b), Arts. 8 and 8a(3) to (5), Art. 8d (river basin
specific pollutants), rewrote Art. 8b (watch list prepared with ECHA) and Art. 5 (Industrial
Emissions Portal under Regulation (EU) 2024/1244). The Annex I table was read cell by cell in the
XHTML of the consolidated version.

Annex I, Part A is transcribed for 22 rows (`Substance`), with entry number, CAS number, the four
water columns, the biota or sediment column and the three flags. Concentrations are natural
numbers of femtograms (10^-15 g): per litre for water, per kilogram for biota (wet weight) and
sediment (dry weight). `ug m k` is m × 10^-k micrograms, so every figure of the table is exact.

Checked figures and rules:
* Art. 2: matrix = water, sediment or biota.
* Art. 3(1a): entries 2, 5, 15, 20, 22, 23, 28 revised from 22 December 2015 (good status by
  22 December 2021); entries 34 to 45 from 22 December 2018 (good status by 22 December 2027,
  supplementary monitoring and preliminary programme by 22 December 2018, final programme by
  22 December 2021, operational by 22 December 2024); entries 5, 9, 13, 15, 17, 21, 23, 24, 28,
  30, 34, 37, 41, 43 revised from 22 December 2027 (good status by 22 December 2033); entries
  46 to 70 from 22 December 2027 (good status by 22 December 2039, supplementary monitoring by
  22 December 2027, preliminary programme by 22 December 2030, final programme in the 2033 plan).
  For (iii) and (iv), Art. 4(4) extensions are limited to one further plan update unless natural
  conditions prevent it.
* Art. 3(1b): Union and national river basin specific pollutant EQS take effect from the beginning
  of the following plan period.
* Art. 3(2) and Annex I footnote 6: a biota or sediment EQS replaces the water EQS; Art. 3(3a):
  the MAC-EQS is still applied where an acute risk is identified; Art. 3(3b): a mean below a limit
  of quantification above the EQS is not considered; Art. 3(4): annual monitoring in sediment or
  biota unless justified.
* Annex I, Part A: the 22 rows of `Substance`; footnote 9: cadmium hardness classes 1 (< 40 mg
  CaCO3/l), 2 (40 to < 50), 3 (50 to < 100), 4 (100 to < 200), 5 (>= 200); footnotes 24 and 25:
  glyphosate inland EQS depend on drinking water abstraction; footnote 35 row: PFOS is covered by
  group 65 (sum of 25 PFAS in PFOA equivalents).
* Annex I, Part B: AA-EQS = arithmetic mean at each representative monitoring point (point 1);
  MAC-EQS = every measured concentration (point 2); metals (cadmium, lead, mercury, nickel)
  measured dissolved, natural background may be taken into account (point 3).
* Art. 4: mixing zones adjacent to discharge points, restricted to the proximity and
  proportionate; exceedances inside do not count if the rest of the body complies.
* Art. 5: inventory per river basin district of priority substances and river basin specific
  pollutants, except emissions reported yearly to the Industrial Emissions Portal; updated with
  the reviews of Art. 5(2) of Directive 2000/60/EC, reference year the year before; other
  emissions reported at least every six years.
* Art. 6: the three cumulative conditions of the transboundary pollution defence.
* Art. 8a(3) to (5): effect-based estrogen monitoring over two years from 1 January 2030, at least
  four times a year; implementing act by 1 December 2027; Commission report within 18 months.
* Art. 8b: at most 10 entries; microplastics and antimicrobial resistance indicators; ECHA
  reports by 1 February 2028 and every three years; updates by 1 May 2028 and every three years;
  24-month monitoring starting within six months; the station formula of Art. 8b(3); at least two
  samples a year in water and one in sediment or biota.
* Art. 8d: Member States inform the Commission of their pollutants by 22 December 2027; Union EQS
  of Annex II, Part C take precedence; compliance is needed for good chemical status.
* Annex II, Part C: the six harmonised river basin specific pollutant EQS.
* Art. 9a: delegation for six years from 10 May 2026, report nine months before the end, tacit
  extension unless opposed three months before, objection period two months plus two.
* Arts. 12 to 14: repeal of the old directives from 22 December 2012, transposition by
  13 July 2010, entry into force on the 20th day after publication (13 January 2009).

Differences from the figures given with the task: in the consolidated text the biota EQS for
mercury (entry 21) is 11 µg/kg, not 20 (20 was the value set by Directive 2013/39/EU, replaced by
Directive 2026/805 with effect from 22 December 2027 under Art. 3(1a)(iii)); PFOS (entry 35) no
longer has EQS of its own and is covered by group 65.

Not modelled: the remaining rows of Annex I, Part A (including the PAH sub-rows other than
benzo(a)pyrene and silver, whose saltwater AA-EQS is given only for 10 and 30 per mille salinity);
Art. 3(3) choice of another matrix or taxon (an input); Art. 3(5), (5a), (8a) reporting and
guidelines; Art. 3(6) trend analysis beyond the guideline interval; Art. 7 and 7a Commission
reports; Art. 8(1) and (2) review duties; Art. 8a(1) maps; Art. 8c; Art. 9 committee; Art. 11;
Annex II, Part B derivation procedure; Annex III.

Pending proposals were not checked against their text; none is modelled.

Assumptions:
* For entries listed both in Art. 3(1a)(i) and (iii) (5, 15, 23 and 28) the consolidated values
  are those of the 2027 revision; the 2015 values are no longer in the text.
* EQS taking effect "originally" (entries in none of the Art. 3(1a) lists) apply from the
  transposition deadline of Art. 13(1) with good status due by the Art. 4(1) deadline of
  Directive 2000/60/EC (22 December 2015).
* The "≤ 0,08" and "≤ 0,45" of cadmium class 1 are read as the value 0,08 and 0,45 (the upper
  bound); the EQS is then non-decreasing in hardness but not strictly increasing.
* Water hardness is a natural number of mg CaCO3/l; as the class limits are integers, rounding
  down does not change the class.
* Sub-rows (benzo(a)pyrene within entry 28) carry the flags of their group row.
* A biota or sediment EQS is compared with the arithmetic mean of the measurements in that matrix,
  as for the AA-EQS (Annex I, Part B, point 1 speaks only of water).
* Natural background (Annex I, Part B, point 3(a)) is taken into account by adding it to the
  water EQS of the four metals; 0 when the Member State does not use the option.
* A monitoring point without measurements does not fail. A mean reported below a limit of
  quantification at or below the EQS complies (the mean is then below the EQS).
* Art. 3(1b): the plan periods begin on the plan deadlines of Art. 13 of Directive 2000/60/EC
  (22 December 2009, 2015, ...); an EQS set on such a date takes effect at the next one.
* Art. 8b(3): "rounded to the nearest integer" rounds halves up.
* Periods counted from an event (Arts. 8a(5), 8b(3), 9a(5)) follow Regulation 1182/71.
-/

namespace EuLaw.Environment.WaterQualityStandards

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Environment.WaterFramework

/-! ## Units and table cells -/

/-- Annex I, Part A, columns (6) to (10): `ug m k` is m × 10^-k micrograms expressed in
    femtograms (10^-15 g), so that every EQS of the table is a natural number (`k ≤ 9`). -/
def ug (m k : Nat) : Nat := m * 10 ^ (9 - k)

/-- Art. 2(1): a matrix is a compartment of the aquatic environment. -/
inductive Matrix where
  | water | sediment | biota
  deriving DecidableEq, Repr

/-- Annex I, Part A, footnote 4: inland surface waters (rivers, lakes and related artificial or
    heavily modified bodies) and other surface waters (transitional and coastal). -/
inductive WaterCategory where
  | inland | other
  deriving DecidableEq, Repr

/-- Annex I, Part A, columns (6) to (9): content of a water EQS cell. -/
inductive Limit where
  /-- A figure, in femtograms per litre. -/
  | value (fg : Nat)
  /-- "not applicable" (footnote 5: the AA-EQS protects against short-term peaks). -/
  | notApplicable
  /-- "not derived". -/
  | notDerived
  /-- "Covered by substance group" (entry 35, PFOS, covered by group 65). -/
  | coveredByGroup (entry : Nat)
  /-- Empty cell. -/
  | blank
  deriving DecidableEq, Repr

/-- Helper for Annex I, Part B: the figure of a cell, if any. -/
def Limit.bound? : Limit → Option Nat
  | .value v => some v
  | _ => none

/-- Annex I, Part A, footnote 6: the biota taxon of a biota EQS (fish unless otherwise
    indicated; crustaceans and molluscs for entries 15, 28 and 51; fish, crustaceans and molluscs
    for entry 37). -/
inductive Taxon where
  | fish | crustaceansMolluscs | fishCrustaceansMolluscs
  deriving DecidableEq, Repr

/-- Annex I, Part A, column (10): a biota EQS (µg/kg wet weight) or a sediment EQS (µg/kg dry
    weight, footnote 18), or none. -/
inductive MatrixEQS where
  | biota (fg : Nat) (taxon : Taxon)
  | sediment (fg : Nat)
  | noMatrix
  deriving DecidableEq, Repr

/-! ## Cadmium hardness classes (Annex I, Part A, footnote 9) -/

/-- Annex I, Part A, footnote 9: the five water hardness classes for cadmium. -/
inductive HardnessClass where
  | c1 | c2 | c3 | c4 | c5
  deriving DecidableEq, Repr

/-- Annex I, Part A, footnote 9: the number of the class. -/
def HardnessClass.rank : HardnessClass → Nat
  | .c1 => 1 | .c2 => 2 | .c3 => 3 | .c4 => 4 | .c5 => 5

/-- Annex I, Part A, footnote 9: the class of a hardness in mg CaCO3/l (Class 1: < 40,
    Class 2: 40 to < 50, Class 3: 50 to < 100, Class 4: 100 to < 200, Class 5: >= 200). -/
def hardnessClass (mgCaCO3 : Nat) : HardnessClass :=
  if mgCaCO3 < 40 then .c1
  else if mgCaCO3 < 50 then .c2
  else if mgCaCO3 < 100 then .c3
  else if mgCaCO3 < 200 then .c4
  else .c5

/-- Annex I, Part A, entry 6, column (6): cadmium AA-EQS in inland surface waters by class
    (≤ 0,08; 0,08; 0,09; 0,15; 0,25 µg/l). -/
def cadmiumAAInland : HardnessClass → Nat
  | .c1 => ug 8 2 | .c2 => ug 8 2 | .c3 => ug 9 2 | .c4 => ug 15 2 | .c5 => ug 25 2

/-- Annex I, Part A, entry 6, columns (8) and (9): cadmium MAC-EQS in inland and other surface
    waters by class (≤ 0,45; 0,45; 0,6; 0,9; 1,5 µg/l). -/
def cadmiumMAC : HardnessClass → Nat
  | .c1 => ug 45 2 | .c2 => ug 45 2 | .c3 => ug 6 1 | .c4 => ug 9 1 | .c5 => ug 15 1

/-! ## Annex I, Part A: the transcribed rows -/

/-- Annex I, Part A: the rows transcribed (22 of the table). -/
inductive Substance where
  | anthracene | benzene | brominatedDiphenylethers | cadmium | fluoranthene
  | hexachlorobenzene | lead | mercury | naphthalene | nickel | pahs | benzoAPyrene
  | tributyltin | pfos | dioxins | heptachlor | ethinylestradiol | bisphenolA | diclofenac
  | glyphosate | pfas | pesticidesSum
  deriving DecidableEq, Repr

/-- Annex I, Part A: every transcribed row. -/
def Substance.all : List Substance :=
  [.anthracene, .benzene, .brominatedDiphenylethers, .cadmium, .fluoranthene,
   .hexachlorobenzene, .lead, .mercury, .naphthalene, .nickel, .pahs, .benzoAPyrene,
   .tributyltin, .pfos, .dioxins, .heptachlor, .ethinylestradiol, .bisphenolA, .diclofenac,
   .glyphosate, .pfas, .pesticidesSum]

/-- Annex I, Part A, column (1): the entry number (benzo(a)pyrene is a sub-row of entry 28). -/
def Substance.entry : Substance → Nat
  | .anthracene => 2 | .benzene => 4 | .brominatedDiphenylethers => 5 | .cadmium => 6
  | .fluoranthene => 15 | .hexachlorobenzene => 16 | .lead => 20 | .mercury => 21
  | .naphthalene => 22 | .nickel => 23 | .pahs => 28 | .benzoAPyrene => 28
  | .tributyltin => 30 | .pfos => 35 | .dioxins => 37 | .heptachlor => 44
  | .ethinylestradiol => 46 | .bisphenolA => 51 | .diclofenac => 56 | .glyphosate => 60
  | .pfas => 65 | .pesticidesSum => 70

/-- Annex I, Part A, column (4): CAS numbers ("not applicable" or a footnote reference gives the
    empty list). -/
def Substance.cas : Substance → List String
  | .anthracene => ["120-12-7"] | .benzene => ["71-43-2"] | .brominatedDiphenylethers => []
  | .cadmium => ["7440-43-9"] | .fluoranthene => ["206-44-0"]
  | .hexachlorobenzene => ["118-74-1"] | .lead => ["7439-92-1"] | .mercury => ["7439-97-6"]
  | .naphthalene => ["91-20-3"] | .nickel => ["7440-02-0"] | .pahs => []
  | .benzoAPyrene => ["50-32-8"] | .tributyltin => ["36643-28-4"] | .pfos => ["1763-23-1"]
  | .dioxins => [] | .heptachlor => ["76-44-8", "1024-57-3"] | .ethinylestradiol => ["57-63-6"]
  | .bisphenolA => ["80-05-7"] | .diclofenac => ["15307-86-5", "15307-79-6"]
  | .glyphosate => ["1071-83-6"] | .pfas => [] | .pesticidesSum => []

/-- Annex I, Part B, point 3, second subparagraph: cadmium, lead, mercury and nickel are the
    "metals". -/
def Substance.isMetal : Substance → Bool
  | .cadmium | .lead | .mercury | .nickel => true
  | _ => false

/-- Annex I, Part A, column (11): identified as a priority hazardous substance. -/
def Substance.priorityHazardous : Substance → Bool
  | .anthracene | .brominatedDiphenylethers | .cadmium | .fluoranthene | .hexachlorobenzene
  | .lead | .mercury | .pahs | .benzoAPyrene | .tributyltin | .dioxins | .heptachlor
  | .bisphenolA | .pfas => true
  | _ => false

/-- Annex I, Part A, column (12): identified as a ubiquitous PBT substance. -/
def Substance.ubiquitousPBT : Substance → Bool
  | .brominatedDiphenylethers | .fluoranthene | .mercury | .pahs | .benzoAPyrene | .tributyltin
  | .dioxins | .heptachlor | .pfas => true
  | _ => false

/-- Annex I, Part A, column (13): identified as tending to accumulate in sediment or biota
    (the substances subject to the trend analysis of Art. 3(6)). -/
def Substance.accumulates : Substance → Bool
  | .anthracene | .brominatedDiphenylethers | .cadmium | .fluoranthene | .hexachlorobenzene
  | .lead | .mercury | .pahs | .benzoAPyrene | .tributyltin | .dioxins | .heptachlor
  | .diclofenac | .pfas => true
  | _ => false

/-- Annex I, Part A, footnote 9 and footnotes 24 and 25: the facts of a site that select a value
    in a row. -/
structure Site where
  category : WaterCategory
  /-- Water hardness, mg CaCO3/l (cadmium). -/
  hardness : Nat
  /-- Freshwater used for the abstraction and preparation of drinking water (glyphosate). -/
  drinkingWaterAbstraction : Bool
  deriving DecidableEq, Repr

/-- Annex I, Part A, columns (6) and (7): the AA-EQS (µg/l, as femtograms per litre). -/
def aaEQS (s : Substance) (site : Site) : Limit :=
  match s, site.category with
  | .anthracene, _ => .value (ug 1 1)
  | .benzene, .inland => .value (ug 10 0)
  | .benzene, .other => .value (ug 8 0)
  | .brominatedDiphenylethers, _ => .blank
  | .cadmium, .inland => .value (cadmiumAAInland (hardnessClass site.hardness))
  | .cadmium, .other => .value (ug 2 1)
  | .fluoranthene, _ => .value (ug 762 6)
  | .hexachlorobenzene, _ => .blank
  | .lead, .inland => .value (ug 12 1)
  | .lead, .other => .value (ug 13 1)
  | .mercury, _ => .blank
  | .naphthalene, _ => .value (ug 2 0)
  | .nickel, .inland => .value (ug 2 0)
  | .nickel, .other => .value (ug 31 1)
  | .pahs, _ => .notApplicable
  | .benzoAPyrene, _ => .blank
  | .tributyltin, _ => .value (ug 2 4)
  | .pfos, _ => .coveredByGroup 65
  | .dioxins, _ => .blank
  | .heptachlor, _ => .value (ug 17 8)
  | .ethinylestradiol, .inland => .value (ug 17 6)
  | .ethinylestradiol, .other => .value (ug 16 7)
  | .bisphenolA, _ => .value (ug 17 5)
  | .diclofenac, .inland => .value (ug 4 2)
  | .diclofenac, .other => .value (ug 4 3)
  | .glyphosate, .inland => .value (if site.drinkingWaterAbstraction then ug 1 1 else ug 867 1)
  | .glyphosate, .other => .value (ug 867 2)
  | .pfas, _ => .value (ug 44 4)
  | .pesticidesSum, .inland => .value (ug 2 1)
  | .pesticidesSum, .other => .blank

/-- Annex I, Part A, columns (8) and (9): the MAC-EQS (µg/l, as femtograms per litre). -/
def macEQS (s : Substance) (site : Site) : Limit :=
  match s, site.category with
  | .anthracene, _ => .value (ug 1 1)
  | .benzene, _ => .value (ug 50 0)
  | .brominatedDiphenylethers, .inland => .value (ug 14 2)
  | .brominatedDiphenylethers, .other => .value (ug 14 3)
  | .cadmium, _ => .value (cadmiumMAC (hardnessClass site.hardness))
  | .fluoranthene, .inland => .value (ug 12 2)
  | .fluoranthene, .other => .value (ug 12 3)
  | .hexachlorobenzene, .inland => .value (ug 5 1)
  | .hexachlorobenzene, .other => .value (ug 5 2)
  | .lead, _ => .value (ug 14 0)
  | .mercury, _ => .value (ug 7 2)
  | .naphthalene, _ => .value (ug 130 0)
  | .nickel, _ => .value (ug 82 1)
  | .pahs, _ => .notApplicable
  | .benzoAPyrene, .inland => .value (ug 5 1)
  | .benzoAPyrene, .other => .value (ug 5 2)
  | .tributyltin, _ => .value (ug 15 4)
  | .pfos, _ => .coveredByGroup 65
  | .dioxins, _ => .notApplicable
  | .heptachlor, .inland => .value (ug 3 4)
  | .heptachlor, .other => .value (ug 3 5)
  | .ethinylestradiol, _ => .notDerived
  | .bisphenolA, .inland => .value (ug 130 0)
  | .bisphenolA, .other => .value (ug 51 0)
  | .diclofenac, .inland => .value (ug 250 0)
  | .diclofenac, .other => .value (ug 25 0)
  | .glyphosate, .inland =>
      if site.drinkingWaterAbstraction then .notApplicable else .value (ug 3986 1)
  | .glyphosate, .other => .value (ug 3986 2)
  | .pfas, _ => .notApplicable
  | .pesticidesSum, _ => .blank

/-- Annex I, Part A, column (10) and footnote 6: the biota or sediment EQS. For hexachlorobenzene
    "fw fish" applies in inland waters and "sw fish" in other surface waters. -/
def matrixEQS (s : Substance) (c : WaterCategory) : MatrixEQS :=
  match s, c with
  | .brominatedDiphenylethers, _ => .biota (ug 28 5) .fish
  | .fluoranthene, _ => .biota (ug 61 1) .crustaceansMolluscs
  | .hexachlorobenzene, .inland => .biota (ug 8 0) .fish
  | .hexachlorobenzene, .other => .biota (ug 1 0) .fish
  | .mercury, _ => .biota (ug 11 0) .fish
  | .pahs, _ => .biota (ug 6 1) .crustaceansMolluscs
  | .benzoAPyrene, _ => .biota (ug 6 1) .crustaceansMolluscs
  | .tributyltin, _ => .sediment (ug 16 1)
  | .dioxins, _ => .biota (ug 35 6) .fishCrustaceansMolluscs
  | .heptachlor, _ => .biota (ug 13 3) .fish
  | .bisphenolA, _ => .biota (ug 25 3) .crustaceansMolluscs
  | .pfas, _ => .biota (ug 77 3) .fish
  | _, _ => .noMatrix

/-- Annex I, Part A: the table has at least the 15 rows required for this module. -/
theorem substances_count : Substance.all.length = 22 := by decide

/-- Annex I, Part A, footnote 6 and row 35: PFOS has no EQS of its own; it counts within
    group 65. -/
theorem pfos_covered (site : Site) :
    aaEQS .pfos site = .coveredByGroup 65 ∧ macEQS .pfos site = .coveredByGroup 65 ∧
      matrixEQS .pfos site.category = .noMatrix := by
  cases site with | mk c h d => cases c <;> exact ⟨rfl, rfl, rfl⟩

/-! ## Cadmium: the EQS rises with hardness -/

/-- Annex I, Part A, footnote 9: a harder water never falls in a lower class. -/
theorem hardnessClass_mono {h₁ h₂ : Nat} (h : h₁ ≤ h₂) :
    (hardnessClass h₁).rank ≤ (hardnessClass h₂).rank := by
  unfold hardnessClass
  by_cases a1 : h₁ < 40 <;> by_cases a2 : h₁ < 50 <;> by_cases a3 : h₁ < 100 <;>
    by_cases a4 : h₁ < 200 <;> by_cases b1 : h₂ < 40 <;> by_cases b2 : h₂ < 50 <;>
    by_cases b3 : h₂ < 100 <;> by_cases b4 : h₂ < 200 <;>
    simp [a1, a2, a3, a4, b1, b2, b3, b4, HardnessClass.rank] <;> omega

/-- Annex I, Part A, entry 6: the cadmium AA-EQS (inland) and MAC-EQS are non-decreasing in the
    hardness class. -/
theorem cadmium_class_mono {c₁ c₂ : HardnessClass} (h : c₁.rank ≤ c₂.rank) :
    cadmiumAAInland c₁ ≤ cadmiumAAInland c₂ ∧ cadmiumMAC c₁ ≤ cadmiumMAC c₂ := by
  cases c₁ <;> cases c₂ <;> simp [HardnessClass.rank] at h <;> decide

/-- Annex I, Part A, entry 6 with footnote 9: the cadmium EQS in inland waters rises with water
    hardness. -/
theorem cadmium_rises_with_hardness {h₁ h₂ : Nat} (h : h₁ ≤ h₂) :
    cadmiumAAInland (hardnessClass h₁) ≤ cadmiumAAInland (hardnessClass h₂) ∧
      cadmiumMAC (hardnessClass h₁) ≤ cadmiumMAC (hardnessClass h₂) :=
  cadmium_class_mono (hardnessClass_mono h)

/-- Annex I, Part A, entry 6: from Class 2 on, each class has a strictly higher EQS. -/
theorem cadmium_strict_from_class2 :
    cadmiumAAInland .c2 < cadmiumAAInland .c3 ∧ cadmiumAAInland .c3 < cadmiumAAInland .c4 ∧
      cadmiumAAInland .c4 < cadmiumAAInland .c5 ∧ cadmiumMAC .c2 < cadmiumMAC .c3 ∧
      cadmiumMAC .c3 < cadmiumMAC .c4 ∧ cadmiumMAC .c4 < cadmiumMAC .c5 := by decide

/-- Annex I, Part A, entry 6 (counterexample to strict monotonicity): Classes 1 and 2 have the
    same value, 0,08 µg/l (AA) and 0,45 µg/l (MAC). -/
theorem cadmium_class1_eq_class2 :
    cadmiumAAInland .c1 = cadmiumAAInland .c2 ∧ cadmiumMAC .c1 = cadmiumMAC .c2 := ⟨rfl, rfl⟩

/-- Annex I, Part A, entry 6, column (7): in other surface waters the cadmium AA-EQS is 0,2 µg/l
    whatever the hardness. -/
theorem cadmium_other_constant (h : Nat) (d : Bool) :
    aaEQS .cadmium ⟨.other, h, d⟩ = .value (ug 2 1) := rfl

/-! ## Application of the EQS (Art. 3(2), (3a), (3b) and Annex I, Part B) -/

/-- Art. 3(2) and Annex I, Part B: a standard to be applied at a monitoring point. -/
inductive Standard where
  | aa (fg : Nat)
  | mac (fg : Nat)
  | biota (fg : Nat) (taxon : Taxon)
  | sediment (fg : Nat)
  deriving DecidableEq, Repr

/-- Helper for Art. 3(2): the water AA-EQS as a list of standards. -/
def aaStandards (s : Substance) (site : Site) : List Standard :=
  match (aaEQS s site).bound? with
  | some v => [.aa v]
  | none => []

/-- Helper for Art. 3(2) and (3a): the water MAC-EQS as a list of standards. -/
def macStandards (s : Substance) (site : Site) : List Standard :=
  match (macEQS s site).bound? with
  | some v => [.mac v]
  | none => []

/-- Art. 3(2), Art. 3(3a) and Annex I, footnote 6: where a biota or sediment EQS is laid down, it
    is applied instead of the water EQS, plus the MAC-EQS where a risk from acute exposure has been
    identified; otherwise the water AA-EQS and MAC-EQS apply. -/
def standards (s : Substance) (site : Site) (acuteRisk : Bool) : List Standard :=
  match matrixEQS s site.category with
  | .biota v t => .biota v t :: (if acuteRisk then macStandards s site else [])
  | .sediment v => .sediment v :: (if acuteRisk then macStandards s site else [])
  | .noMatrix => aaStandards s site ++ macStandards s site

/-- Art. 3(2): mercury is assessed in biota (11 µg/kg in fish), not against a water AA-EQS. -/
theorem mercury_in_biota (site : Site) :
    standards .mercury site false = [.biota (ug 11 0) .fish] := rfl

/-- Art. 3(3a): where an acute risk is identified, the mercury MAC-EQS (0,07 µg/l) is also
    applied. -/
theorem mercury_acute (site : Site) :
    standards .mercury site true = [.biota (ug 11 0) .fish, .mac (ug 7 2)] := by
  cases site with | mk c h d => cases c <;> rfl

/-- Art. 3(2) with footnote 27: for the PFAS group the biota EQS (0,077 µg/kg PFOA equivalents)
    is the one applied. -/
theorem pfas_in_biota (site : Site) :
    standards .pfas site false = [.biota (ug 77 3) .fish] := by
  cases site with | mk c h d => cases c <;> rfl

/-- Annex I, Part B, point 1: the arithmetic mean of the measured concentrations does not exceed
    the standard (stated without division: sum ≤ standard × number of measurements). -/
def meetsMean (eqs : Nat) (xs : List Nat) : Bool := decide (xs.sum ≤ eqs * xs.length)

/-- Annex I, Part B, point 2: no measured concentration exceeds the MAC-EQS. -/
def meetsMax (eqs : Nat) (xs : List Nat) : Bool := xs.all (· ≤ eqs)

/-- Art. 3(3b) and Annex I, Part B: the result of one standard at one monitoring point. -/
inductive Outcome where
  | complies | exceeds
  /-- Art. 3(3b): not considered for the overall chemical status. -/
  | notConsidered
  deriving DecidableEq, Repr

/-- Art. 3(3b): only an exceedance counts against good chemical status. -/
def Outcome.fails : Outcome → Bool
  | .exceeds => true
  | _ => false

/-- Annex I, Part B: the measurements of one substance at one monitoring point over a year. -/
structure Observation where
  /-- Concentrations measured in water at different times of the year (fg/l). -/
  water : List Nat := []
  /-- Art. 3(3b): the calculated mean in water is reported as below this limit of quantification. -/
  waterMeanBelowLoq : Option Nat := none
  /-- Concentrations measured in biota or sediment (fg/kg). -/
  matrix : List Nat := []
  /-- Art. 3(3b): the calculated mean in biota or sediment is reported as below this limit of
      quantification. -/
  matrixMeanBelowLoq : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 3(3b) and Annex I, Part B, point 1: a mean-based assessment. A mean below a limit of
    quantification above the EQS is not considered. -/
def meanOutcome (eqs : Nat) (belowLoq : Option Nat) (xs : List Nat) : Outcome :=
  match belowLoq with
  | some loq => if eqs < loq then .notConsidered else .complies
  | none => if meetsMean eqs xs then .complies else .exceeds

/-- Annex I, Part B, points 1 to 3: the outcome of a standard; `bg` is the natural background
    taken into account for metals (point 3(a)), 0 otherwise. -/
def Standard.outcome (bg : Nat) (o : Observation) : Standard → Outcome
  | .aa v => meanOutcome (v + bg) o.waterMeanBelowLoq o.water
  | .mac v => if meetsMax (v + bg) o.water then .complies else .exceeds
  | .biota v _ => meanOutcome v o.matrixMeanBelowLoq o.matrix
  | .sediment v => meanOutcome v o.matrixMeanBelowLoq o.matrix

/-- Art. 3(3b): a mean reported below the limit of quantification never makes the body fail. -/
theorem belowLoq_never_fails (eqs loq : Nat) (xs : List Nat) :
    (meanOutcome eqs (some loq) xs).fails = false := by
  unfold meanOutcome
  by_cases h : eqs < loq <;> simp [h, Outcome.fails]

/-- Helper for Annex I, Part B: `xs` is pointwise at most `ys` (same length). -/
inductive PointwiseLe : List Nat → List Nat → Prop
  /-- Two empty series. -/
  | nil : PointwiseLe [] []
  /-- A lower first measurement followed by pointwise lower measurements. -/
  | cons {x y : Nat} {xs ys : List Nat} : x ≤ y → PointwiseLe xs ys → PointwiseLe (x :: xs) (y :: ys)

/-- Helper for Annex I, Part B: pointwise lower measurements have a lower sum, and as many. -/
theorem sum_le_of_forall2 : ∀ {xs ys : List Nat}, PointwiseLe xs ys →
    xs.sum ≤ ys.sum ∧ xs.length = ys.length
  | [], [], .nil => by simp
  | _ :: _, _ :: _, .cons h t => by
      have ih := sum_le_of_forall2 t
      simp only [List.sum_cons, List.length_cons]
      omega

/-- Annex I, Part B, point 1 (monotonicity): if higher measurements comply with the AA-EQS, lower
    ones do too. -/
theorem meetsMean_antitone {eqs : Nat} {xs ys : List Nat} (h : PointwiseLe xs ys)
    (hy : meetsMean eqs ys = true) : meetsMean eqs xs = true := by
  have ⟨hs, hl⟩ := sum_le_of_forall2 h
  simp only [meetsMean, decide_eq_true_eq] at hy ⊢
  rw [hl]
  omega

/-- Annex I, Part B, point 1 (monotonicity): compliance with a standard is kept under a higher
    standard. -/
theorem meetsMean_mono_eqs {v w : Nat} (xs : List Nat) (hvw : v ≤ w)
    (h : meetsMean v xs = true) : meetsMean w xs = true := by
  simp only [meetsMean, decide_eq_true_eq] at h ⊢
  exact Nat.le_trans h (Nat.mul_le_mul_right _ hvw)

/-- Annex I, Part B, point 2 (monotonicity): if higher measurements comply with the MAC-EQS, lower
    ones do too. -/
theorem meetsMax_antitone {eqs : Nat} : ∀ {xs ys : List Nat}, PointwiseLe xs ys →
    meetsMax eqs ys = true → meetsMax eqs xs = true
  | [], [], .nil, _ => rfl
  | _ :: _, _ :: _, .cons h t, hy => by
      simp only [meetsMax, List.all_cons, Bool.and_eq_true, decide_eq_true_eq] at hy ⊢
      exact ⟨Nat.le_trans h hy.1, meetsMax_antitone t hy.2⟩

/-- Annex I, Part B, points 1 and 2 (counterexample): the annual mean may comply while one sample
    exceeds the MAC; the two standards are independent. -/
theorem mean_ok_max_fails : meetsMean 10 [1, 1, 25] = true ∧ meetsMax 20 [1, 1, 25] = false := by
  decide

/-- Annex I, Part B, point 3(a) (monotonicity): taking natural background into account never
    turns a compliant mean into an exceedance. -/
theorem background_helps (v bg : Nat) (xs : List Nat) (h : meetsMean v xs = true) :
    meetsMean (v + bg) xs = true :=
  meetsMean_mono_eqs xs (Nat.le_add_right v bg) h

/-! ## Mixing zones (Art. 4) and chemical status -/

/-- Art. 4(1) and (3): a mixing zone adjacent to a point of discharge. -/
structure MixingZone where
  /-- Art. 4(1): the Member State designated the zone. -/
  designated : Bool
  /-- Art. 4(3)(a): restricted to the proximity of the point of discharge. -/
  restrictedToProximity : Bool
  /-- Art. 4(3)(b): proportionate to the concentrations at the discharge point and the
      emission conditions of the permits, applying best available techniques. -/
  proportionate : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1) and (3): a mixing zone whose exceedances may be disregarded. -/
def MixingZone.valid (z : MixingZone) : Bool :=
  z.designated && z.restrictedToProximity && z.proportionate

/-- Art. 4(1): no mixing zone designated. -/
def noZone : MixingZone := ⟨false, false, false⟩

/-- Art. 4(2): the plan of a Member State that designates mixing zones describes the
    methodologies used (a) and the measures to reduce their extent (b). -/
def planDescribesZones (designates methodology reductionMeasures : Bool) : Bool :=
  !designates || (methodology && reductionMeasures)

/-- Annex I, Part B: a representative monitoring point of the water body. -/
structure MonitoringPoint where
  /-- Art. 4(1): the point lies within the mixing zone. -/
  inMixingZone : Bool
  /-- Measurements for each substance. -/
  obs : Substance → Observation

/-- Arts. 3 and 4, Annex I and Art. 8d(3): the facts for the chemical status of a body of surface
    water. -/
structure Assessment where
  site : Site
  /-- The priority substances whose EQS apply (Art. 3(1a) dates are checked separately). -/
  substances : List Substance
  /-- Art. 3(3a): a risk from acute exposure has been identified for the substance. -/
  acuteRisk : Substance → Bool
  /-- Annex I, Part B, point 3(a): natural background for metals (0 if not used). -/
  metalBackground : Nat
  zone : MixingZone
  points : List MonitoringPoint
  /-- Art. 8d(3): compliance with the applicable river basin specific pollutant EQS. -/
  rbspCompliant : Bool

/-- Annex I, Part B, point 3(a): the background used for a substance. -/
def Assessment.background (a : Assessment) (s : Substance) : Nat :=
  if s.isMetal then a.metalBackground else 0

/-- Art. 3 and Annex I: the substance fails at a point when one of its standards is exceeded. -/
def Assessment.substanceFails (a : Assessment) (s : Substance) (o : Observation) : Bool :=
  (standards s a.site (a.acuteRisk s)).any (fun st => (st.outcome (a.background s) o).fails)

/-- Annex I, Part B: a monitoring point fails when any assessed substance fails there. -/
def Assessment.pointFails (a : Assessment) (p : MonitoringPoint) : Bool :=
  a.substances.any (fun s => a.substanceFails s (p.obs s))

/-- Art. 4(1): the points taken into account; those within a valid mixing zone are left out. -/
def consideredPoints (z : MixingZone) (ps : List MonitoringPoint) : List MonitoringPoint :=
  if z.valid then ps.filter (fun p => !p.inMixingZone) else ps

/-- Art. 1, Art. 3(1), Art. 4(1) and Art. 8d(3), with Annex V 1.4.3 of Directive 2000/60/EC
    (`WaterFramework.ChemicalStatus`): good chemical status when no considered point fails and
    the river basin specific pollutant EQS are met. -/
def Assessment.chemicalStatus (a : Assessment) : ChemicalStatus :=
  if (consideredPoints a.zone a.points).any a.pointFails || !a.rbspCompliant then
    .failingToAchieveGood
  else .good

/-- Art. 4(1) (monotonicity): designating a mixing zone never turns good chemical status into
    failure. -/
theorem mixingZone_never_worsens (a : Assessment)
    (h : ({ a with zone := noZone } : Assessment).chemicalStatus = .good) :
    a.chemicalStatus = .good := by
  have e : ({ a with zone := noZone } : Assessment).chemicalStatus =
      if (a.points.any a.pointFails || !a.rbspCompliant) then .failingToAchieveGood
      else .good := rfl
  rw [e] at h
  have hsub : (consideredPoints a.zone a.points).any a.pointFails = true →
      a.points.any a.pointFails = true := by
    intro hf
    unfold consideredPoints at hf
    split at hf
    · simp only [List.any_eq_true, List.mem_filter] at hf ⊢
      obtain ⟨x, hx, hfx⟩ := hf
      exact ⟨x, hx.1, hfx⟩
    · exact hf
  unfold Assessment.chemicalStatus
  cases h1 : a.points.any a.pointFails <;> cases h2 : a.rbspCompliant <;>
    cases h3 : (consideredPoints a.zone a.points).any a.pointFails <;> simp_all

/-- Art. 4(1) and Annex I, Part B (one out, all out): a failing point outside the mixing zone
    makes the chemical status fail. -/
theorem failing_point_fails_body (a : Assessment) (p : MonitoringPoint) (hp : p ∈ a.points)
    (hout : p.inMixingZone = false) (hf : a.pointFails p = true) :
    a.chemicalStatus = .failingToAchieveGood := by
  have hany : (consideredPoints a.zone a.points).any a.pointFails = true := by
    unfold consideredPoints
    by_cases hv : a.zone.valid
    · simp only [hv, ite_true, List.any_eq_true, List.mem_filter]
      exact ⟨p, ⟨hp, by simp [hout]⟩, hf⟩
    · simp only [hv]
      exact List.any_eq_true.mpr ⟨p, hp, hf⟩
  simp [Assessment.chemicalStatus, hany]

/-- Art. 8d(3): failing a river basin specific pollutant EQS prevents good chemical status. -/
theorem rbsp_needed (a : Assessment) (h : a.rbspCompliant = false) :
    a.chemicalStatus = .failingToAchieveGood := by
  simp [Assessment.chemicalStatus, h]

/-- Art. 2(18) of Directive 2000/60/EC (reused): a body whose chemical status fails cannot have
    good surface water status. -/
theorem failing_blocks_good_status (a : Assessment) (b : SurfaceWaterBody)
    (hb : b.chemical = a.chemicalStatus) (ha : a.chemicalStatus = .failingToAchieveGood) :
    b.goodSurfaceWaterStatus = false := by
  simp [SurfaceWaterBody.goodSurfaceWaterStatus, hb, ha]

/-! ## Time limits of Art. 3(1a), (1b) and (8b) -/

/-- Art. 13(1): transposition by 13 July 2010. -/
def transpositionDeadline : Date := ⟨2010, 7, 13⟩

/-- Art. 14: published in OJ L 348 of 24 December 2008. -/
def publication : Date := ⟨2008, 12, 24⟩

/-- Art. 14: entry into force on the 20th day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication (some .twentiethDay)

/-- Art. 14 with Art. 3(1a): the Directive entered into force on 13 January 2009, the date of
    the "version in force" referred to in Art. 3(1a). -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2009, 1, 13⟩ := by decide

/-- Art. 12(1): the old directives are repealed with effect from 22 December 2012. -/
def repealDate : Date := ⟨2012, 12, 22⟩

/-- Art. 3(1a): the time regime of an entry of Annex I, Part A. -/
inductive Regime where
  /-- Not listed in Art. 3(1a): EQS applying since the original Directive. -/
  | original
  /-- Art. 3(1a)(i): revised EQS from 22 December 2015. -/
  | revised2015
  /-- Art. 3(1a)(ii): newly identified substances from 22 December 2018. -/
  | new2018
  /-- Art. 3(1a)(iii): revised EQS from 22 December 2027. -/
  | revised2027
  /-- Art. 3(1a)(iv): newly identified substances from 22 December 2027. -/
  | new2027
  deriving DecidableEq, Repr

/-- Art. 3(1a): the regime of an entry number. The later revision (iii) prevails for entries
    listed in both (i) and (iii). -/
def regime (n : Nat) : Regime :=
  if n ∈ [5, 9, 13, 15, 17, 21, 23, 24, 28, 30, 34, 37, 41, 43] then .revised2027
  else if 46 ≤ n ∧ n ≤ 70 then .new2027
  else if 34 ≤ n ∧ n ≤ 45 then .new2018
  else if n ∈ [2, 5, 15, 20, 22, 23, 28] then .revised2015
  else .original

/-- Art. 3(1a) and (8b): the EQS take effect on this date. `noGuidelines` is Art. 3(8b): no
    technical guidelines adopted by 22 December 2014 for a substance of point (i). -/
def effectiveFrom (r : Regime) (noGuidelines : Bool) : Date :=
  match r with
  | .original => transpositionDeadline
  | .revised2015 => if noGuidelines then ⟨2018, 12, 22⟩ else ⟨2015, 12, 22⟩
  | .new2018 => ⟨2018, 12, 22⟩
  | .revised2027 => ⟨2027, 12, 22⟩
  | .new2027 => ⟨2027, 12, 22⟩

/-- Art. 3(1a) and (8b), with Art. 4(1) of Directive 2000/60/EC for the original EQS: good
    surface water chemical status is due by this date. -/
def goodStatusBy (r : Regime) (noGuidelines : Bool) : Date :=
  match r with
  | .original => objectiveDeadline .general
  | .revised2015 => if noGuidelines then ⟨2027, 12, 22⟩ else ⟨2021, 12, 22⟩
  | .new2018 => ⟨2027, 12, 22⟩
  | .revised2027 => ⟨2033, 12, 22⟩
  | .new2027 => ⟨2039, 12, 22⟩

/-- Art. 3(1a) (deadlines in order): every regime takes effect before its good-status date. -/
theorem effective_before_goal (r : Regime) (g : Bool) : effectiveFrom r g < goodStatusBy r g := by
  cases r <;> cases g <;> decide

/-- Art. 3(1a) with Art. 13(7) of Directive 2000/60/EC: the good-status dates of (i) to (iv) are
    plan deadlines (2021, 2027, 2033, 2039). -/
theorem goals_are_plan_deadlines :
    goodStatusBy .revised2015 false = planDeadline .general 2 ∧
      goodStatusBy .new2018 false = planDeadline .general 3 ∧
      goodStatusBy .revised2027 false = planDeadline .general 4 ∧
      goodStatusBy .new2027 false = planDeadline .general 5 := by decide

/-- Art. 3(1a)(ii): supplementary monitoring programme and preliminary programme of measures by
    22 December 2018, final programme by 22 December 2021, operational by 22 December 2024. -/
def new2018Milestones : List Date := [⟨2018, 12, 22⟩, ⟨2021, 12, 22⟩, ⟨2024, 12, 22⟩]

/-- Art. 3(1a)(iv): supplementary monitoring by 22 December 2027, preliminary programme by
    22 December 2030, final programme in the 2033 plan (Art. 13(7) of Directive 2000/60/EC). -/
def new2027Milestones : List Date := [⟨2027, 12, 22⟩, ⟨2030, 12, 22⟩, planDeadline .general 4]

/-- Art. 3(1a)(ii) and (iv) (deadlines in order): each milestone precedes the next and the last
    precedes the good-status date. -/
theorem milestones_ordered :
    (new2018Milestones ++ [goodStatusBy .new2018 false]).Pairwise (· < ·) ∧
      (new2027Milestones ++ [goodStatusBy .new2027 false]).Pairwise (· < ·) := by decide

/-- Art. 3(1a), last subparagraph, and Art. 3(1b), second subparagraph: the latest date an Art. 4(4)
    extension of Directive 2000/60/EC can reach for regimes (iii) and (iv): one further plan
    update (six years); `none` where no such limit is set (regimes (i), (ii) and the original
    EQS) or where natural conditions prevent achievement. -/
def maxExtendedGoal (r : Regime) (naturalConditions : Bool) : Option Date :=
  if naturalConditions then none else
  match r with
  | .revised2027 => some (planDeadline .general 5)
  | .new2027 => some (planDeadline .general 6)
  | _ => none

/-- Art. 3(1a), last subparagraph: one further update brings 2033 to 2039 and 2039 to 2045. -/
theorem maxExtendedGoal_values :
    maxExtendedGoal .revised2027 false = some ⟨2039, 12, 22⟩ ∧
      maxExtendedGoal .new2027 false = some ⟨2045, 12, 22⟩ := by decide

/-- Art. 3(1b): Union or national river basin specific pollutant EQS set on `set` take effect at
    the beginning of the following plan period (`none` beyond the 200 periods searched). -/
def rbspEffective (set : Date) : Option Date :=
  ((List.range 200).map (planDeadline .general)).find? (fun d => decide (set < d))

/-- Art. 3(1b): the EQS takes effect strictly after it is set. -/
theorem rbspEffective_after (set d : Date) (h : rbspEffective set = some d) : set < d := by
  unfold rbspEffective at h
  have := List.find?_some h
  simpa using this

/-- Art. 8d(1), second subparagraph: Member States inform the Commission of their river basin
    specific pollutants and EQS by 22 December 2027. -/
def rbspListDeadline : Date := ⟨2027, 12, 22⟩

/-- Art. 8d(2): Union EQS listed in Annex II, Part C take precedence over national EQS. -/
def rbspStandard (union national : Option Nat) : Option Nat :=
  match union with
  | some u => some u
  | none => national

/-- Art. 8d(2): a Union EQS always prevails over a national one. -/
theorem union_prevails (u : Nat) (n : Option Nat) : rbspStandard (some u) n = some u := rfl

/-- Annex II, Part C: a harmonised river basin specific pollutant EQS (inland and other surface
    waters carry the same values for all six entries). -/
structure HarmonisedRBSP where
  entry : Nat
  name : String
  cas : String
  /-- AA-EQS, fg/l. -/
  aa : Nat
  /-- MAC-EQS, fg/l; `none` = "not applicable". -/
  mac : Option Nat
  deriving DecidableEq, Repr

/-- Annex II, Part C: the six former priority substances (footnote 7). -/
def partC : List HarmonisedRBSP :=
  [⟨1, "Alachlor", "15972-60-8", ug 3 1, some (ug 7 1)⟩,
   ⟨2, "Carbon tetrachloride", "56-23-5", ug 12 0, none⟩,
   ⟨3, "Chlorfenvinphos", "470-90-6", ug 1 1, some (ug 3 1)⟩,
   ⟨4, "Simazine", "122-34-9", ug 1 0, some (ug 4 0)⟩,
   ⟨5, "Trichlorobenzenes", "12002-48-1", ug 4 1, none⟩,
   ⟨6, "Atrazine", "1912-24-9", ug 6 1, some (ug 2 0)⟩]

/-- Annex I, Part A, footnote 5 and Annex II, Part C: wherever both are set, the MAC-EQS is above
    the AA-EQS. -/
theorem partC_mac_above_aa : partC.all (fun r => match r.mac with
    | some m => decide (r.aa < m) | none => true) = true := by decide

/-! ## Monitoring frequency (Arts. 3(4), 3(6) and 8a(2)) -/

/-- Art. 3(4): substances with a sediment or biota EQS are monitored in that matrix at least once
    a year, unless technical knowledge and expert judgment justify another interval. -/
def matrixIntervalOk (intervalYears : Nat) (justified : Bool) : Bool :=
  decide (intervalYears ≤ 1) || justified

/-- Arts. 3(6) and 8a(2): the guideline interval of trend monitoring and of reduced monitoring of
    ubiquitous PBTs, three years. -/
def guidelineIntervalYears : Nat := 3

/-- Art. 8a(2): a ubiquitous PBT may be monitored less intensively if the monitoring is
    representative and a statistically robust baseline is available. -/
def reducedMonitoringAllowed (s : Substance) (representative robustBaseline : Bool) : Bool :=
  s.ubiquitousPBT && representative && robustBaseline

/-- Art. 8a(2): mercury qualifies for reduced monitoring, cadmium does not. -/
theorem reducedMonitoring_examples :
    reducedMonitoringAllowed .mercury true true = true ∧
      reducedMonitoringAllowed .cadmium true true = false := by decide

/-! ## Inventory of emissions (Art. 5) and transboundary pollution (Art. 6) -/

/-- Art. 5(1): an emission, discharge or loss of a priority substance or river basin specific
    pollutant in a river basin district. -/
structure Emission where
  /-- Second subparagraph: reported yearly by electronic means to the Industrial Emissions Portal
      (Regulation (EU) 2024/1244, Art. 7). -/
  reportedYearlyToPortal : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1): the emission must be in the Member State's inventory. -/
def inInventory (e : Emission) : Bool := !e.reportedYearlyToPortal

/-- Art. 5(2), first and second subparagraphs, with Art. 5(2) of Directive 2000/60/EC
    (`characterisationReview`): the reference year of the `k`-th inventory update is the year
    before the review year (2012, 2018, 2024, ...). -/
def inventoryReferenceYear (k : Nat) : Nat := (characterisationReview k).year - 1

/-- Art. 5(2), first and second subparagraphs: the reference year is 2012 + 6k. -/
theorem inventoryReferenceYear_eq (k : Nat) : inventoryReferenceYear k = 2012 + 6 * k := by
  simp only [inventoryReferenceYear, characterisationReview, yearsAfterEntry,
    WaterFramework.entryIntoForce]
  omega

/-- Art. 5(2), third subparagraph: point source emissions outside Regulation 2024/1244 or below
    its thresholds, and diffuse emissions, are reported at least every six years. -/
def portalReportingIntervalOk (years : Nat) : Bool := decide (years ≤ 6)

/-- Art. 6(1): a Member State is not in breach for an EQS exceedance if (a) the source is outside
    its jurisdiction, (b) it could not take effective measures as a result, and (c) it applied the
    coordination mechanisms of Art. 3 of Directive 2000/60/EC. -/
def transboundaryDefence (outsideSource unableToAct coordinated : Bool) : Bool :=
  outsideSource && unableToAct && coordinated

/-- Art. 6(1): the conditions are cumulative. -/
theorem transboundary_needs_all (a b c : Bool) (h : transboundaryDefence a b c = true) :
    a = true ∧ b = true ∧ c = true := by
  cases a <;> cases b <;> cases c <;> simp_all [transboundaryDefence]

/-! ## Watch list (Art. 8b) -/

/-- Art. 8b(1), second subparagraph: at most 10 substances, groups or indicators at any time. -/
def watchListMax : Nat := 10

/-- Art. 8b(1) and (2): the size of a watch list is lawful. -/
def watchListSizeOk (n : Nat) : Bool := decide (n ≤ watchListMax)

/-- Art. 8b(1c): ECHA's summary report by 1 February 2028 and every three years thereafter. -/
def echaReport (k : Nat) : Date := ⟨2028 + 3 * k, 2, 1⟩

/-- Art. 8b(2): the Commission updates the watch list by 1 May 2028 and every three years
    thereafter. -/
def watchListUpdate (k : Nat) : Date := ⟨2028 + 3 * k, 5, 1⟩

/-- Art. 8b(1c) and (2) (deadlines in order): in the first cycles ECHA's report precedes the
    update of the list. -/
theorem echa_before_update : (List.range 5).all (fun k => decide (echaReport k < watchListUpdate k)) = true := by
  decide

/-- Art. 8b(3), first subparagraph: monitoring begins within six months of inclusion
    (Regulation 1182/71). -/
def monitoringStartBy (hol : List Date) (included : Date) : Date :=
  periodEndDate hol included (.months 6)

/-- Art. 8b(3), first subparagraph: the monitoring period lasts 24 months from its start. -/
def monitoringEnd (hol : List Date) (start : Date) : Date :=
  periodEndDate hol start (.months 24)

/-- Art. 8b(3), second subparagraph: rounding to the nearest integer (halves up). -/
def roundDiv (a b : Nat) : Nat := (2 * a + b) / (2 * b)

/-- Art. 8b(3), second subparagraph: minimum number of monitoring stations: one, plus one above
    one million inhabitants, plus area in km2 / 60 000, plus population / 5 million. -/
def minStations (areaKm2 population : Nat) : Nat :=
  1 + (if population > 1000000 then 1 else 0) + roundDiv areaKm2 60000 +
    roundDiv population 5000000

/-- Helper for Art. 8b(3): rounding is monotone. -/
theorem roundDiv_mono {a a' : Nat} (b : Nat) (h : a ≤ a') : roundDiv a b ≤ roundDiv a' b :=
  Nat.div_le_div_right (by omega)

/-- Art. 8b(3) (monotonicity): a larger or more populous Member State never needs fewer
    stations. -/
theorem minStations_mono {a a' p p' : Nat} (ha : a ≤ a') (hp : p ≤ p') :
    minStations a p ≤ minStations a' p' := by
  unfold minStations
  have h1 := roundDiv_mono 60000 ha
  have h2 := roundDiv_mono 5000000 hp
  by_cases c : p > 1000000 <;> by_cases c' : p' > 1000000 <;> simp only [c, c', ite_true,
    ite_false] <;> omega

/-- Art. 8b(3): every Member State has at least one station. -/
theorem minStations_pos (a p : Nat) : 1 ≤ minStations a p := by
  unfold minStations; omega

/-- Art. 8b(3), third subparagraph: minimum monitoring frequency per year, twice in water, once
    in sediment or biota. -/
def minSamplesPerYear : Matrix → Nat
  | .water => 2
  | .sediment => 1
  | .biota => 1

/-- Art. 8b(1) and (2): the kind of a watch list entry. -/
inductive WatchKind where
  | substance | microplastics | antimicrobialResistance
  deriving DecidableEq, Repr

/-- Art. 8b(2), second and fourth subparagraphs: an entry may stay for a further period where
    additional monitoring data are needed; microplastics and resistance indicators only if a
    harmonised risk methodology shows the first period's data are insufficient. -/
def mayStay (k : WatchKind) (additionalDataNeeded harmonisedMethodShowsInsufficient : Bool) :
    Bool :=
  match k with
  | .substance => additionalDataNeeded
  | _ => additionalDataNeeded && harmonisedMethodShowsInsufficient

/-- Art. 8b(2), fourth subparagraph: without a harmonised methodology, microplastics leave the
    list after the first period. -/
theorem microplastics_leave (d : Bool) : mayStay .microplastics d false = false := by
  cases d <;> rfl

/-! ## Estrogens (Art. 8a(3) to (5)) and delegation (Art. 9a) -/

/-- Art. 8a(3): effect-based monitoring of estrogenic substances over two years from
    1 January 2030 (last day 31 December 2031). -/
def estrogenPeriod : Date × Date := (⟨2030, 1, 1⟩, ⟨2031, 12, 31⟩)

/-- Art. 8a(3): sampling and analysis at least four times each year. -/
def estrogenMinSamplesPerYear : Nat := 4

/-- Art. 8a(3): the number of sites is at least the Art. 8b(3) number of stations. -/
def estrogenSitesOk (sites areaKm2 population : Nat) : Bool :=
  decide (minStations areaKm2 population ≤ sites)

/-- Art. 8a(4): technical specifications adopted by 1 December 2027. -/
def estrogenSpecsDeadline : Date := ⟨2027, 12, 1⟩

/-- Art. 8a(5): the Commission's comparison report within 18 months of the data being
    reported (Regulation 1182/71). -/
def estrogenReportDeadline (hol : List Date) (reported : Date) : Date :=
  periodEndDate hol reported (.months 18)

/-- Art. 8a(3) and (4) (deadlines in order): the specifications precede the monitoring period. -/
theorem estrogen_specs_first : estrogenSpecsDeadline < estrogenPeriod.1 := by decide

/-- Art. 9a(2): the delegation runs for six years from 10 May 2026. -/
def delegationStart : Date := ⟨2026, 5, 10⟩

/-- Art. 9a(2): end of the first six-year period. -/
def delegationEnd : Date := ⟨2032, 5, 10⟩

/-- Art. 9a(2): the Commission's report at the latest nine months before the end. -/
def delegationReportBy : Date := ⟨2031, 8, 10⟩

/-- Art. 9a(2): Parliament or Council oppose tacit extension at the latest three months before
    the end. -/
def oppositionBy : Date := ⟨2032, 2, 10⟩

/-- Art. 9a(2) (consistency with the calendar): six years, nine months and three months computed
    with `Date.addMonths`. -/
theorem delegation_dates :
    delegationStart.addMonths 72 = delegationEnd ∧
      delegationReportBy.addMonths 9 = delegationEnd ∧ oppositionBy.addMonths 3 = delegationEnd := by
  decide

/-- Art. 9a(5): end of the objection period of a delegated act: two months from notification,
    four if extended (Regulation 1182/71). -/
def objectionEnd (hol : List Date) (notified : Date) (extended : Bool) : Date :=
  periodEndDate hol notified (.months (if extended then 4 else 2))

/-- Art. 9a(5) (monotonicity): a later notification never ends the objection period earlier. -/
theorem objectionEnd_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) (e : Bool) : objectionEnd hol a e ≤ objectionEnd hol b e := by
  show (Date.ofDays _).toDays ≤ (Date.ofDays _).toDays
  rw [(Date.ofDays_spec _).2, (Date.ofDays_spec _).2]
  exact periodEnd_mono ha hb h hol _

/-- Art. 15 of 32008L0105: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art15Addressees : List String := ["Member States"]

end EuLaw.Environment.WaterQualityStandards
