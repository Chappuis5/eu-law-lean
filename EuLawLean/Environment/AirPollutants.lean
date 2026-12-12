import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2004/107/EC relating to arsenic, cadmium, mercury, nickel and polycyclic aromatic
  hydrocarbons in ambient air (the fourth daughter directive), and its repeal by the recast
  Directive (EU) 2024/2881

Source: consolidated version 02004L0107-20150918 (CELLAR,
<http://publications.europa.eu/resource/celex/02004L0107-20150918>), ELI
<http://data.europa.eu/eli/dir/2004/107/oj>, OJ L 23, 26.1.2005, p. 3. The consolidation includes
both amending acts recorded by CELLAR: Regulation (EC) No 219/2009 (M1, regulatory procedure
with scrutiny: Arts. 4(9), 4(15), 5(4) and 6(3) and Annex V Section V, as marked in the
consolidation) and Commission Directive (EU) 2015/1480 (M2: Annex IV Section I and Annex V
Sections I to IV). No later amending act is recorded.

Repeal: Directive (EU) 2024/2881 of 23 October 2024 on ambient air quality and cleaner air for
Europe (recast), OJ L, 2024/2881, 20.11.2024, ELI <http://data.europa.eu/eli/dir/2024/2881/oj>,
checked against the English and French texts on 12 December 2026; its corrigendum of
22 October 2025 concerns the Spanish title. Its Art. 31(1) repeals Directives 2004/107/EC and 2008/50/EC "with effect from
12 December 2026", without prejudice to the transposition time limits of Annex XI Part B
(15 February 2007 for 2004/107/EC); Art. 31(2) reads references to the repealed Directives as
references to the recast, by the correlation table of Annex XII. The recast enters into force on
the twentieth day following publication (Art. 32), so on 10 December 2024, and must be transposed
by 11 December 2026 (Art. 30(1)). Directive 2004/107/EC therefore applies for the last time on
11 December 2026.

Note on continuity (not modelled): Annex I of the recast keeps the same four figures (6,0, 5,0,
20 and 1,0 ng/m3) as target values "to be attained by 11 December 2026" (Table 3) and turns them
into limit values "to be attained by 1 January 2030" (Table 1); its Annex II replaces the pair of
upper and lower assessment thresholds by a single assessment threshold per pollutant.

Checked figures and rules:
* Art. 1: target values only for arsenic, cadmium, nickel and benzo(a)pyrene (1(a)); mercury and
  the other polycyclic aromatic hydrocarbons are only assessed and monitored (1(c)).
* Art. 2(a), (c) to (f) and (h): target value, upper and lower assessment thresholds, fixed
  measurements, total content in the PM10 fraction, polycyclic aromatic hydrocarbons (at least two
  fused aromatic rings of carbon and hydrogen only).
* Art. 3(1) and Annex I: target values 6 ng/m3 (arsenic), 5 ng/m3 (cadmium), 20 ng/m3 (nickel),
  1 ng/m3 (benzo(a)pyrene), for the total content in the PM10 fraction averaged over a calendar
  year, as from 31 December 2012, by all necessary measures not entailing disproportionate costs.
* Art. 3(2) and (3): the list of zones below the target values and the list of zones where they
  are exceeded, with the areas of exceedance, the sources and, for IPPC installations, BAT.
* Art. 4(2) to (5): measurement mandatory above the upper assessment threshold and between the two
  thresholds; a combination of measurements (indicative ones included) and modelling between the
  thresholds; modelling or objective estimation alone below the lower threshold; measurements at
  fixed sites.
* Art. 4(6) and Annex II Section I: upper and lower assessment thresholds of 60 % and 40 % of the
  target value for arsenic (3,6 and 2,4 ng/m3), cadmium (3 and 2 ng/m3) and benzo(a)pyrene (0,6 and
  0,4 ng/m3), 70 % and 50 % for nickel (14 and 10 ng/m3); classification reviewed at least every
  five years, earlier on a significant change.
* Annex II Section II: a threshold is deemed exceeded if exceeded in at least three of the previous
  five calendar years; with fewer than five years of data, campaigns, inventories and modelling.
* Art. 4(7) and Annex III Section IV(a): minimum number of sampling points for diffuse sources by
  population band, for zones where fixed measurement is the sole source of information.
* Art. 4(8): the six other polycyclic aromatic hydrocarbons to monitor at least.
* Art. 4(9): one background sampling point every 100 000 km2, at least one station per Member
  State.
* Art. 4(12) and Annex IV (as amended by Directive 2015/1480): data quality objectives
  (uncertainty, data capture, time coverage and its reduced floor), objective estimation
  uncertainty at most 100 %.
* Art. 5(1): report of exceedances (points (a) to (e)) for each calendar year by 30 September of
  the following year.
* Art. 7(1)-(2): routine public information including assessment against the target and health
  and environmental effects; causes and spatial extent are specific to actual exceedances.
* Art. 8(1): Commission report by 31 December 2010.
* Art. 10(1): transposition by 15 February 2007.
* Art. 11: entry into force on the twentieth day following publication (26 January 2005), so on
  15 February 2005.

Not modelled: the objectives of Art. 1(b) and (d), Art. 4(10), (11), (13) to (15), the detailed
arrangements of Art. 5(4), the committee (Art. 6), the content of the Commission report (Art. 8(2)
and (3)), penalties (Art. 9), Art. 12, Annex III Sections I to III and IV(b) (siting) and Annex V
(reference methods).

For reporting, the Commission's draft implementing decision D119448/01 of November 2026
under recast Art. 23(5) is not applied as law here.
<https://ec.europa.eu/transparency/comitology-register/screen/documents/119448/1/consult>.

Assumptions:
* Concentrations are natural numbers in pg/m3 (1 ng/m3 = 1000 pg/m3), so that every figure of
  Annexes I and II is exact.
* "Exceed" is strict: a level equal to a threshold or target value does not exceed it. A zone is
  classified by Annex II Section II: above the upper threshold if that threshold is deemed
  exceeded, below the lower threshold if the lower one is not deemed exceeded, otherwise between
  them. A zone whose level equals the lower threshold is thus in the lowest band.
* Annual means are given most recent first; when five years are available, only the five most
  recent count. With fewer than five years, the result of the Annex II Section II second
  subparagraph methods is an estimated level, an input.
* Art. 4(2) "measurement" between the thresholds is met by fixed or indicative measurements
  (Art. 4(3)); above the upper threshold fixed measurements are required (Art. 4(5)).
  Supplementary techniques are allowed in every band once that minimum is present.
* Annex III Section IV(a): bands in thousands of inhabitants with integer bounds, the population
  rounded down to whole thousands; zones below the lower threshold need no fixed sampling point.
* Art. 4(9): "one every 100 000 km2" is read as one per started 100 000 km2 (rounded up), with a
  minimum of one; common stations agreed between Member States are not modelled.
* Art. 3(1): a calendar year is assessed on its last day, so 2012 is the first year compared with
  the target values, and 2025 the last whose year ends while the Directive applies.
* Art. 5(1): "the calendar year following 15 February 2007" is read as 2008. The report for 2026,
  falls due after the repeal if independently owed under this Directive. That legacy basis for
  the split year is left open. For years wholly after repeal, the applicable reporting regime
  is Art. 23 of the recast; see also its Art. 31(2) and Annex XII.
* Art. 5(1) and Art. 8(1) fixed calendar dates are not moved by Regulation 1182/71 (they are not
  periods).
-/

namespace EuLaw.Environment.AirPollutants

open EuLaw.Time

/-! ## Pollutants and target values (Art. 1, Art. 3(1), Annex I) -/

/-- The four pollutants for which Art. 1(a) and Annex I set a target value. Each is the total
content of the element or compound in the PM10 fraction (Art. 2(f)). -/
inductive Pollutant where
  | arsenic
  | cadmium
  | nickel
  | benzoAPyrene
  deriving DecidableEq, Repr

/-- The four pollutants of Annex I. -/
def Pollutant.all : List Pollutant := [.arsenic, .cadmium, .nickel, .benzoAPyrene]

/-- The substances assessed under Art. 1(c) and Art. 4(9): the four Annex I pollutants, total
gaseous mercury (Art. 2(i)) and the other polycyclic aromatic hydrocarbons of Art. 4(8). -/
inductive Substance where
  | targeted (p : Pollutant)
  | mercury
  | otherPAH
  deriving DecidableEq, Repr

/-- Annex I: target value in pg/m3, for the total content in the PM10 fraction averaged over a
calendar year (6, 5, 20 and 1 ng/m3). -/
def targetValue : Pollutant → Nat
  | .arsenic => 6000
  | .cadmium => 5000
  | .nickel => 20000
  | .benzoAPyrene => 1000

/-- Art. 1(a) and Annex I: the target value of a substance, if any. -/
def Substance.targetValue? : Substance → Option Nat
  | .targeted p => some (targetValue p)
  | .mercury => none
  | .otherPAH => none

/-- Art. 1(a) and (c): mercury is assessed and monitored but has no target value. -/
theorem mercury_no_target : Substance.mercury.targetValue? = none := rfl

/-- Art. 1(a): every Annex I pollutant has a positive target value. -/
theorem targetValue_pos (p : Pollutant) : 0 < targetValue p := by
  cases p <;> decide

/-- Art. 2(h): a polycyclic aromatic hydrocarbon is an organic compound of at least two fused
aromatic rings made entirely from carbon and hydrogen. -/
def isPAH (fusedAromaticRings : Nat) (onlyCarbonAndHydrogen : Bool) : Bool :=
  decide (2 ≤ fusedAromaticRings) && onlyCarbonAndHydrogen

/-! ## Assessment thresholds (Art. 2(c) and (d), Art. 4(6), Annex II Section I) -/

/-- Annex II Section I: upper assessment threshold in percent of the target value. -/
def upperPercent : Pollutant → Nat
  | .nickel => 70
  | _ => 60

/-- Annex II Section I: lower assessment threshold in percent of the target value. -/
def lowerPercent : Pollutant → Nat
  | .nickel => 50
  | _ => 40

/-- Art. 2(c) and Annex II Section I: upper assessment threshold in pg/m3. -/
def upperThreshold (p : Pollutant) : Nat := targetValue p * upperPercent p / 100

/-- Art. 2(d) and Annex II Section I: lower assessment threshold in pg/m3. -/
def lowerThreshold (p : Pollutant) : Nat := targetValue p * lowerPercent p / 100

/-- Annex II Section I: the bracketed upper thresholds, 3,6, 3, 14 and 0,6 ng/m3. -/
theorem upperThreshold_figures :
    upperThreshold .arsenic = 3600 ∧ upperThreshold .cadmium = 3000 ∧
    upperThreshold .nickel = 14000 ∧ upperThreshold .benzoAPyrene = 600 := by decide

/-- Annex II Section I: the bracketed lower thresholds, 2,4, 2, 10 and 0,4 ng/m3. -/
theorem lowerThreshold_figures :
    lowerThreshold .arsenic = 2400 ∧ lowerThreshold .cadmium = 2000 ∧
    lowerThreshold .nickel = 10000 ∧ lowerThreshold .benzoAPyrene = 400 := by decide

/-- Annex II Section I: in pg/m3 the percentages divide exactly (no rounding). -/
theorem thresholds_exact (p : Pollutant) :
    upperThreshold p * 100 = targetValue p * upperPercent p ∧
    lowerThreshold p * 100 = targetValue p * lowerPercent p := by
  cases p <;> decide

/-- Annex II Section I: the lower threshold is below the upper threshold. -/
theorem lower_lt_upper (p : Pollutant) : lowerThreshold p < upperThreshold p := by
  cases p <;> decide

/-- Annex II Section I: the upper threshold is below the target value. -/
theorem upper_lt_target (p : Pollutant) : upperThreshold p < targetValue p := by
  cases p <;> decide

/-- Annex II Section I: the full ordering, 0 < lower < upper < target value. -/
theorem threshold_order (p : Pollutant) :
    0 < lowerThreshold p ∧ lowerThreshold p < upperThreshold p ∧
    upperThreshold p < targetValue p := by
  cases p <;> decide

/-! ## Classification of a zone (Annex II Section II) -/

/-- Helper for Annex II Section II: the number of years whose annual mean exceeds `thr`. -/
def yearsAbove (thr : Nat) : List Nat → Nat
  | [] => 0
  | m :: ms => (if thr < m then 1 else 0) + yearsAbove thr ms

/-- Helper for Annex II Section II: a higher threshold is exceeded in no more years. -/
theorem yearsAbove_anti {a b : Nat} (h : a ≤ b) (l : List Nat) :
    yearsAbove b l ≤ yearsAbove a l := by
  induction l with
  | nil => simp [yearsAbove]
  | cons m ms ih =>
    simp only [yearsAbove]
    split <;> split <;> omega

/-- Annex II Section II: the evidence for classifying a zone for one pollutant. -/
structure Evidence where
  /-- Annual means of the previous calendar years in pg/m3, most recent first. -/
  annualMeans : List Nat
  /-- Where fewer than five years of data are available, the level established by short
  measurement campaigns combined with emission inventories and modelling (second subparagraph). -/
  estimate : Nat
  deriving DecidableEq, Repr

/-- Annex II Section II: a threshold is deemed exceeded if it was exceeded in at least three of the
previous five calendar years; with fewer than five years of data, if the estimate exceeds it. -/
def deemedExceeded (e : Evidence) (thr : Nat) : Bool :=
  if 5 ≤ e.annualMeans.length then decide (3 ≤ yearsAbove thr (e.annualMeans.take 5))
  else decide (thr < e.estimate)

/-- Annex II Section II: if a threshold is deemed exceeded, so is every lower one. -/
theorem deemedExceeded_mono (e : Evidence) {a b : Nat} (h : a ≤ b)
    (hb : deemedExceeded e b = true) : deemedExceeded e a = true := by
  unfold deemedExceeded at *
  split
  · rename_i h5
    simp only [h5, ↓reduceIte, decide_eq_true_eq] at hb
    have := yearsAbove_anti h (e.annualMeans.take 5)
    simp only [decide_eq_true_eq]
    omega
  · rename_i h5
    simp only [h5, ↓reduceIte, decide_eq_true_eq] at hb
    simp only [decide_eq_true_eq]
    omega

/-- Art. 4(2) to (4): the three bands of a zone relative to the assessment thresholds. -/
inductive Band where
  | belowLower
  | between
  | aboveUpper
  deriving DecidableEq, Repr

/-- Art. 4(2) to (4): rank of a band (0 lowest). -/
def Band.rank : Band → Nat
  | .belowLower => 0
  | .between => 1
  | .aboveUpper => 2

/-- Art. 4(6) and Annex II Section II: classification of a zone or agglomeration for a pollutant. -/
def classify (p : Pollutant) (e : Evidence) : Band :=
  if deemedExceeded e (upperThreshold p) then .aboveUpper
  else if deemedExceeded e (lowerThreshold p) then .between
  else .belowLower

/-- Art. 4(2) to (4): the band of a single level, without the five-year rule. -/
def bandOfLevel (p : Pollutant) (level : Nat) : Band :=
  if upperThreshold p < level then .aboveUpper
  else if lowerThreshold p < level then .between
  else .belowLower

/-- Annex II Section II: a zone above the upper threshold has also exceeded the lower one. -/
theorem aboveUpper_exceeds_lower (p : Pollutant) (e : Evidence)
    (h : classify p e = .aboveUpper) : deemedExceeded e (lowerThreshold p) = true := by
  unfold classify at h
  split at h
  · rename_i hu
    exact deemedExceeded_mono e (Nat.le_of_lt (lower_lt_upper p)) hu
  · split at h <;> simp at h

/-- Helper for Annex II Section II: five equal years. -/
def constantEvidence (level : Nat) : Evidence := ⟨[level, level, level, level, level], level⟩

/-- Annex II Section II: with the same level in each of five years, the classification is the
band of that level. -/
theorem classify_constant (p : Pollutant) (level : Nat) :
    classify p (constantEvidence level) = bandOfLevel p level := by
  have hlu := lower_lt_upper p
  unfold classify bandOfLevel deemedExceeded constantEvidence
  simp only [List.length, List.take, yearsAbove]
  by_cases h1 : upperThreshold p < level <;> by_cases h2 : lowerThreshold p < level <;>
    simp [h1, h2] <;> omega

/-- Annex II Section II, counterexample: the latest year does not determine the band. Three older
exceedances keep a zone above the upper threshold although the last two years are below the
lower one, and a single extreme year leaves a zone in the lowest band. -/
theorem latest_year_not_decisive :
    classify .arsenic ⟨[100, 100, 5000, 5000, 5000], 0⟩ = .aboveUpper ∧
    bandOfLevel .arsenic 100 = .belowLower ∧
    classify .arsenic ⟨[50000, 0, 0, 0, 0], 0⟩ = .belowLower := by decide

/-! ## Assessment regime (Art. 4(2) to (5)) -/

/-- Art. 2(e), Art. 4(2) to (5) and Annex IV: the techniques used to assess a zone. -/
structure Methods where
  /-- Fixed measurements, continuous or by random sampling (Art. 2(e), Art. 4(5)). -/
  fixed : Bool
  /-- Indicative measurements (Art. 4(3), Annex IV Section I). -/
  indicative : Bool
  /-- Modelling techniques (Art. 4(2) to (4)). -/
  modelling : Bool
  /-- Objective estimation techniques (Art. 4(4), Annex IV Section III). -/
  objectiveEstimation : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2) to (5): whether a set of techniques is a permitted assessment for a band. Above the
upper threshold fixed measurements are mandatory; between the thresholds measurement is mandatory
but may be indicative and combined with modelling; below the lower threshold modelling or
objective estimation alone suffice. -/
def permitted : Band → Methods → Bool
  | .aboveUpper, m => m.fixed
  | .between, m => m.fixed || m.indicative
  | .belowLower, m => m.fixed || m.indicative || m.modelling || m.objectiveEstimation

/-- Art. 4(4): modelling alone. -/
def modellingOnly : Methods := ⟨false, false, true, false⟩

/-- Art. 4(3): indicative measurements combined with modelling. -/
def indicativeAndModelling : Methods := ⟨false, true, true, false⟩

/-- Art. 4(2)(b) and 4(5): fixed measurements supplemented by modelling. -/
def fixedAndModelling : Methods := ⟨true, false, true, false⟩

/-- Art. 4(2) to (4): the regime only relaxes as the band falls: what is permitted in a higher band
is permitted in every lower one. -/
theorem permitted_mono {b₁ b₂ : Band} (h : b₁.rank ≤ b₂.rank) (m : Methods)
    (hm : permitted b₂ m = true) : permitted b₁ m = true := by
  cases m with
  | mk f i mo o =>
    cases b₁ <;> cases b₂ <;> cases f <;> cases i <;> cases mo <;> cases o <;>
      simp_all [permitted, Band.rank]

/-- Art. 4(4): modelling alone is permitted exactly below the lower threshold. -/
theorem modellingOnly_iff (b : Band) : permitted b modellingOnly = true ↔ b = .belowLower := by
  cases b <;> decide

/-- Art. 4(3): indicative measurements with modelling are permitted exactly outside the top band. -/
theorem indicativeAndModelling_iff (b : Band) :
    permitted b indicativeAndModelling = true ↔ b ≠ .aboveUpper := by
  cases b <;> decide

/-- Art. 4(2) and (5): fixed measurements supplemented by modelling are permitted in every band. -/
theorem fixedAndModelling_always (b : Band) : permitted b fixedAndModelling = true := by
  cases b <;> decide

/-- Art. 4(2): above the lower threshold some measurement is mandatory. -/
theorem measurement_mandatory (b : Band) (hb : b ≠ .belowLower) (m : Methods)
    (h : permitted b m = true) : m.fixed = true ∨ m.indicative = true := by
  cases b <;> simp_all [permitted]

/-- Art. 4: whether a set of techniques is a permitted assessment of a zone, from its evidence. -/
def assessmentPermitted (p : Pollutant) (e : Evidence) (m : Methods) : Bool :=
  permitted (classify p e) m

/-! ## Review of the classification (Art. 4(6)) -/

/-- Art. 4(6): latest date of the next review, five years after the last classification. -/
def reviewDue (lastClassification : Date) : Date := lastClassification.addMonths 60

/-- Art. 4(6): a review is required when five years have passed or, earlier, on a significant
change in relevant activities. -/
def reviewRequired (lastClassification today : Date) (significantChange : Bool) : Bool :=
  significantChange || decide (reviewDue lastClassification ≤ today)

/-- Art. 4(6): a significant change always triggers a review. -/
theorem review_on_change (l t : Date) : reviewRequired l t true = true := rfl

/-! ## Sampling points (Art. 4(7) to (9), Annex III Section IV) -/

/-- Annex III Section IV(a): the two columns of the table. -/
inductive Group where
  | metals
  | bap
  deriving DecidableEq, Repr

/-- Annex III Section IV(a): arsenic, cadmium and nickel share a column; benzo(a)pyrene has its
own. -/
def Pollutant.group : Pollutant → Group
  | .benzoAPyrene => .bap
  | _ => .metals

/-- Annex III Section IV(a): population band index from the population in thousands (0-749,
750-1 999, 2 000-3 749, 3 750-4 749, 4 750-5 999, 6 000 or more). -/
def popBand (thousands : Nat) : Nat :=
  if thousands < 750 then 0
  else if thousands < 2000 then 1
  else if thousands < 3750 then 2
  else if thousands < 4750 then 3
  else if thousands < 6000 then 4
  else 5

/-- Helper for Annex III Section IV(a): the band index grows with the population. -/
theorem popBand_mono {a b : Nat} (h : a ≤ b) : popBand a ≤ popBand b := by
  unfold popBand
  repeat (first | omega | split)

/-- Helper for Annex III Section IV(a): at most six bands. -/
theorem popBand_le (t : Nat) : popBand t ≤ 5 := by
  unfold popBand
  repeat (first | omega | split)

/-- Annex III Section IV(a): the table row for a band, a column group and a band index. -/
def table : Band → Group → Nat → Nat
  | .aboveUpper, .metals, i => [1, 2, 2, 3, 4, 5].getD i 5
  | .aboveUpper, .bap, i => [1, 2, 3, 4, 5, 5].getD i 5
  | .between, _, i => [1, 1, 1, 2, 2, 2].getD i 2
  | .belowLower, _, _ => 0

/-- Art. 4(7) and Annex III Section IV(a): minimum number of sampling points for fixed measurement
of a pollutant from diffuse sources, in a zone of `population` inhabitants where fixed measurement
is the sole source of information. Above the upper threshold at least one is an urban-background
station and, for benzo(a)pyrene, one a traffic-oriented station if this does not increase the
number (footnote 1). -/
def minSamplingPoints (b : Band) (p : Pollutant) (population : Nat) : Nat :=
  table b p.group (popBand (population / 1000))

/-- Helper for Annex III Section IV(a): each column grows down the table. -/
theorem table_mono (b : Band) (g : Group) :
    ∀ j, j < 6 → ∀ i, i < j + 1 → table b g i ≤ table b g j := by
  cases b <;> cases g <;> decide

/-- Annex III Section IV(a): a larger population never needs fewer sampling points. -/
theorem minSamplingPoints_mono (b : Band) (p : Pollutant) {x y : Nat} (h : x ≤ y) :
    minSamplingPoints b p x ≤ minSamplingPoints b p y := by
  unfold minSamplingPoints
  have h1 : popBand (x / 1000) ≤ popBand (y / 1000) := popBand_mono (Nat.div_le_div_right h)
  have h2 := popBand_le (y / 1000)
  exact table_mono b p.group _ (by omega) _ (by omega)

/-- Annex III Section IV(a): a zone above the upper threshold never needs fewer points than one
between the thresholds, and one between them at least one point. -/
theorem minSamplingPoints_band (p : Pollutant) (pop : Nat) :
    minSamplingPoints .between p pop ≤ minSamplingPoints .aboveUpper p pop ∧
    1 ≤ minSamplingPoints .between p pop := by
  unfold minSamplingPoints
  have h := popBand_le (pop / 1000)
  generalize popBand (pop / 1000) = i at *
  cases p <;> simp only [Pollutant.group] <;>
    (rcases (show i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 by omega) with
      h | h | h | h | h | h <;> subst h <;> decide)

/-- Art. 4(8): the other polycyclic aromatic hydrocarbons to be monitored at least, co-located
with benzo(a)pyrene sampling sites. -/
def otherPAHs : List String :=
  ["benzo(a)anthracene", "benzo(b)fluoranthene", "benzo(j)fluoranthene", "benzo(k)fluoranthene",
   "indeno(1,2,3-cd)pyrene", "dibenz(a,h)anthracene"]

/-- Art. 4(8): six compounds. -/
theorem otherPAHs_length : otherPAHs.length = 6 := rfl

/-- Art. 4(9): minimum number of background sampling points for indicative measurement, one every
100 000 km2 (read as one per started 100 000 km2) and at least one per Member State. -/
def backgroundPoints (areaKm2 : Nat) : Nat := max 1 ((areaKm2 + 99999) / 100000)

/-- Art. 4(9): every Member State sets up at least one background station. -/
theorem backgroundPoints_pos (a : Nat) : 1 ≤ backgroundPoints a := by
  unfold backgroundPoints; omega

/-- Art. 4(9): a larger territory never needs fewer background points. -/
theorem backgroundPoints_mono {a b : Nat} (h : a ≤ b) : backgroundPoints a ≤ backgroundPoints b := by
  unfold backgroundPoints
  have : (a + 99999) / 100000 ≤ (b + 99999) / 100000 := Nat.div_le_div_right (by omega)
  omega

/-! ## Data quality objectives (Art. 4(12), Annex IV as amended by Directive 2015/1480) -/

/-- Annex IV Section I: the four columns of the data quality table. -/
inductive DQOColumn where
  | bap
  | metals
  | otherPAHAndMercury
  | deposition
  deriving DecidableEq, Repr

/-- Annex IV Section I: maximum uncertainty of fixed and indicative measurements, in percent. -/
def measurementUncertaintyPct : DQOColumn → Nat
  | .bap => 50
  | .metals => 40
  | .otherPAHAndMercury => 50
  | .deposition => 70

/-- Annex IV Section I: maximum uncertainty of modelling, 60 % in every column. -/
def modellingUncertaintyPct (_ : DQOColumn) : Nat := 60

/-- Annex IV Section III: maximum uncertainty of objective estimation techniques. -/
def objectiveEstimationUncertaintyPct : Nat := 100

/-- Annex IV Section I: minimum data capture, 90 % in every column. -/
def minDataCapturePct (_ : DQOColumn) : Nat := 90

/-- Annex IV Section I: minimum time coverage of fixed measurements (set only for benzo(a)pyrene
and the metals). -/
def minTimeCoverageFixedPct : DQOColumn → Option Nat
  | .bap => some 33
  | .metals => some 50
  | _ => none

/-- Annex IV Section I: minimum time coverage of indicative measurements. -/
def minTimeCoverageIndicativePct : DQOColumn → Nat
  | .deposition => 33
  | _ => 14

/-- Annex IV Section I, last subparagraph: a lower time coverage is allowed, but not lower than
14 % for fixed and 6 % for indicative measurements, if the 95 % expanded uncertainty of the annual
mean is shown to be met. -/
def timeCoverageOk (c : DQOColumn) (fixed : Bool) (coveragePct : Nat)
    (uncertaintyShown : Bool) : Bool :=
  let floor := if fixed then 14 else 6
  let normal := if fixed then (minTimeCoverageFixedPct c).getD 0 else minTimeCoverageIndicativePct c
  decide (normal ≤ coveragePct) || (uncertaintyShown && decide (floor ≤ coveragePct))

/-- Annex IV Section I: modelling may be less precise than measurement, except for deposition. -/
theorem modelling_less_precise (c : DQOColumn) (hc : c ≠ .deposition) :
    measurementUncertaintyPct c < modellingUncertaintyPct c := by
  cases c <;> simp_all [measurementUncertaintyPct, modellingUncertaintyPct]

/-! ## Target values and lists of zones (Art. 3) -/

/-- Art. 3(1): the target values apply as from 31 December 2012. -/
def targetValuesApplyFrom : Date := ⟨2012, 12, 31⟩

/-- Art. 3(1) and (3): an annual mean in pg/m3 exceeds the target value (strictly). -/
def exceedsTarget (p : Pollutant) (annualMean : Nat) : Bool := decide (targetValue p < annualMean)

/-- Art. 3(2) and (3): the two lists of zones and agglomerations. -/
inductive ZoneList where
  /-- Art. 3(2): levels below the target value, to be maintained. -/
  | belowTarget
  /-- Art. 3(3): target value exceeded. -/
  | exceedance
  deriving DecidableEq, Repr

/-- Art. 3(2) and (3): the list on which a zone goes for a pollutant. -/
def zoneList (p : Pollutant) (annualMean : Nat) : ZoneList :=
  if exceedsTarget p annualMean then .exceedance else .belowTarget

/-- Art. 3(3): measures in a zone of exceedance. -/
structure Art3Measures where
  /-- Art. 3(3) second subparagraph: areas of exceedance and contributing sources specified. -/
  areasAndSourcesSpecified : Bool
  /-- Art. 3(1) and (3): all necessary measures not entailing disproportionate costs, directed at
  the predominant emission sources. -/
  allNecessaryMeasures : Bool
  /-- Art. 3(3): BAT applied by the installations covered by Directive 96/61/EC. -/
  batApplied : Bool
  deriving DecidableEq, Repr

/-- Art. 3(3): the measures meet the duty. -/
def Art3Measures.sufficient (m : Art3Measures) : Bool :=
  m.areasAndSourcesSpecified && m.allNecessaryMeasures && m.batApplied

/-! ## Dates, repeal and regime (Arts. 10 and 11; Directive 2024/2881, Arts. 30 to 32) -/

/-- Art. 11: publication in OJ L 23 of 26 January 2005. -/
def published : Date := ⟨2005, 1, 26⟩

/-- Art. 11: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 11: the Directive entered into force on 15 February 2005. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2005, 2, 15⟩ := by decide

/-- Art. 10(1): transposition deadline, 15 February 2007 (Annex XI Part B of Directive
2024/2881 gives the same date). -/
def transpositionDeadline : Date := ⟨2007, 2, 15⟩

/-- Art. 8(1): the Commission report is due by 31 December 2010. -/
def commissionReportDeadline : Date := ⟨2010, 12, 31⟩

/-- Directive 2024/2881, Art. 31(1): repeal of Directive 2004/107/EC with effect from
12 December 2026. -/
def repealDate : Date := ⟨2026, 12, 12⟩

/-- Directive 2024/2881, Art. 31(1): the last day on which this Directive applies. -/
def lastDayOfApplication : Date := ⟨2026, 12, 11⟩

/-- Directive 2024/2881, Art. 32: publication of the recast on 20 November 2024. -/
def recastPublished : Date := ⟨2024, 11, 20⟩

/-- Directive 2024/2881, Art. 32: the recast enters into force on the twentieth day following
publication. -/
def recastEntryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce recastPublished none

/-- Directive 2024/2881, Art. 30(1): the recast must be transposed by 11 December 2026. -/
def recastTranspositionDeadline : Date := ⟨2026, 12, 11⟩

/-- Directive 2024/2881, Arts. 30 to 32: the recast entered into force on 10 December 2024, its
transposition deadline is the last day of this Directive, and the repeal takes effect the next day. -/
theorem recast_dates :
    recastEntryIntoForce = ⟨2024, 12, 10⟩ ∧ recastTranspositionDeadline = lastDayOfApplication ∧
    lastDayOfApplication.addDays 1 = repealDate ∧ recastEntryIntoForce < repealDate := by decide

/-- Art. 11 and Directive 2024/2881, Art. 31: the rules governing arsenic, cadmium, nickel and
benzo(a)pyrene in ambient air on a date. -/
inductive Regime where
  /-- Before Art. 11 entry into force. -/
  | notYetInForce
  /-- Directive 2004/107/EC. -/
  | dir2004_107
  /-- Directive 2024/2881, Art. 31: repeal and references read as references to the recast. -/
  | recast2024_2881
  deriving DecidableEq, Repr

/-- Art. 11 and Directive 2024/2881, Art. 31(1): the regime on a date. -/
def regime (d : Date) : Regime :=
  if d < entryIntoForce then .notYetInForce
  else if d < repealDate then .dir2004_107
  else .recast2024_2881

/-- Art. 11 and Directive 2024/2881, Art. 31(1): whether this Directive applies on a date. -/
def applies (d : Date) : Bool := decide (entryIntoForce ≤ d) && decide (d < repealDate)

/-- Art. 11 and Directive 2024/2881, Art. 31(1): `applies` agrees with `regime`. -/
theorem applies_iff (d : Date) : applies d = true ↔ regime d = .dir2004_107 := by
  have h1 : entryIntoForce.toDays < repealDate.toDays := by decide
  unfold applies regime
  show (decide (entryIntoForce.toDays ≤ d.toDays) && decide (d.toDays < repealDate.toDays)) = true
    ↔ (if d.toDays < entryIntoForce.toDays then Regime.notYetInForce
       else if d.toDays < repealDate.toDays then .dir2004_107 else .recast2024_2881) = .dir2004_107
  by_cases ha : d.toDays < entryIntoForce.toDays <;> by_cases hb : d.toDays < repealDate.toDays <;>
    simp [ha, hb] <;> omega

/-- Directive 2024/2881, Art. 31(1): from 12 December 2026 the recast governs. -/
theorem regime_after_repeal (d : Date) (h : repealDate ≤ d) : regime d = .recast2024_2881 := by
  have h1 : entryIntoForce.toDays < repealDate.toDays := by decide
  have h2 : repealDate.toDays ≤ d.toDays := h
  have ha : ¬ d < entryIntoForce := by show ¬ d.toDays < entryIntoForce.toDays; omega
  have hb : ¬ d < repealDate := by show ¬ d.toDays < repealDate.toDays; omega
  unfold regime
  simp only [ha, hb, ↓reduceIte]

/-- Arts. 3(1), 8(1), 10(1) and 11, Directive 2024/2881, Art. 31(1): the dates are in order, from
entry into force to transposition, the Commission report, the target values and the repeal. -/
theorem dates_in_order :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < commissionReportDeadline ∧
    commissionReportDeadline < targetValuesApplyFrom ∧ targetValuesApplyFrom < repealDate := by
  decide

/-- Directive 2024/2881, Art. 31(1): the Directive still applies on its last day. -/
theorem applies_lastDay : applies lastDayOfApplication = true ∧ applies repealDate = false := by
  decide

/-! ## Obligations (Arts. 3, 5 and 7) -/

/-- Art. 3(1): the calendar year `year` (assessed on its last day) is subject to the target values
while the Directive applies. -/
def yearSubject (year : Nat) : Bool :=
  let d : Date := ⟨year, 12, 31⟩
  decide (targetValuesApplyFrom ≤ d) && applies d

/-- Art. 3(1) and (3): a target value is an obligation of means. A Member State is in breach for a
year only if the year is subject to the target values, the annual mean exceeds the target value
and the measures of Art. 3(3) are not sufficient. -/
def art3Breach (year : Nat) (p : Pollutant) (annualMean : Nat) (m : Art3Measures) : Bool :=
  yearSubject year && exceedsTarget p annualMean && !m.sufficient

/-- Art. 3(1): no breach without an exceedance. -/
theorem no_breach_within_target (y : Nat) (p : Pollutant) (x : Nat) (m : Art3Measures)
    (h : x ≤ targetValue p) : art3Breach y p x m = false := by
  unfold art3Breach exceedsTarget
  have : decide (targetValue p < x) = false := by simp; omega
  simp [this]

/-- Art. 3(1) and (3): no breach where the measures are sufficient, whatever the level. -/
theorem no_breach_with_measures (y : Nat) (p : Pollutant) (x : Nat) (m : Art3Measures)
    (h : m.sufficient = true) : art3Breach y p x m = false := by
  unfold art3Breach; simp [h]

/-- Art. 5(1): items (a) to (e) of the report on zones where a target value is exceeded. -/
structure ExceedanceReport where
  /-- Art. 5(1)(a). -/
  zones : Bool
  /-- Art. 5(1)(b). -/
  areas : Bool
  /-- Art. 5(1)(c). -/
  concentrations : Bool
  /-- Art. 5(1)(d). -/
  reasonsAndSources : Bool
  /-- Art. 5(1)(e). -/
  populationExposed : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1): the report contains points (a) to (e). -/
def ExceedanceReport.complete (r : ExceedanceReport) : Bool :=
  r.zones && r.areas && r.concentrations && r.reasonsAndSources && r.populationExposed

/-- Art. 5(1): first calendar year to report, the year following 15 February 2007. -/
def firstReportedYear : Nat := 2008

/-- Art. 5(1): the report for a calendar year is due by 30 September of the following year. -/
def reportDeadline (year : Nat) : Date := ⟨year + 1, 9, 30⟩

/-- Art. 5(1) and Directive 2024/2881 Arts. 23, 30 and 31. The reporting year determines the
legal basis. For 2026, the collection year straddles the repeal while the following September
deadline falls under the recast. The transitional result leaves open only whether a separate
legacy return for that year is owed. It does not imply a gap in reporting. -/
inductive ReportBasis where
  | beforeFirstYear | article5 | transitionYear | recastArticle23
  deriving DecidableEq, Repr

/-- Art. 5(1) and recast Art. 31(1)-(2), Annex XII. References to old Art. 5(1) and (4)
correspond to Art. 23 of the recast. The latter requires annual compliance information within
nine months after year-end (Art. 23(2)); it also provides for other transmissions under
Art. 23(1),(3)-(5). Its data content and implementing procedures are outside this module.
Implementing Decision 2011/850/EU, Art. 12(1)-(2), already provided for full-year attainment
reporting. Its nine-month timetable does not settle whether a separate Art. 5 return survives
for the split year. <https://eur-lex.europa.eu/eli/dec_impl/2011/850/oj/eng>. -/
def reportBasis (year : Nat) : ReportBasis :=
  if year < firstReportedYear then .beforeFirstYear
  else if year < repealDate.year then .article5
  else if year = repealDate.year then .transitionYear
  else .recastArticle23

/-- Art. 5(1): is the annual return owed under the old Directive? An indeterminate legacy
obligation in 2026 is distinct from a definite negative for a wholly post-repeal year.
Use `reportBasis` for the successor regime. -/
def reportOwed (year : Nat) : Option Bool :=
  match reportBasis year with
  | .article5 => some true
  | .transitionYear => none
  | .beforeFirstYear | .recastArticle23 => some false

/-- Art. 5(1) and recast Art. 31(1): every year wholly following the repeal belongs to the
successor regime and carries no independent reporting duty under Art. 5. -/
theorem no_legacy_report_after_repeal (year : Nat) (after : repealDate.year < year) :
    reportBasis year = .recastArticle23 ∧ reportOwed year = some false := by
  have start : firstReportedYear < repealDate.year := by decide
  have h₁ : ¬year < firstReportedYear := by omega
  have h₂ : ¬year < repealDate.year := by omega
  have h₃ : year ≠ repealDate.year := by omega
  simp [reportOwed, reportBasis, h₁, h₂, h₃]

/-- Art. 5(1): the deadline falls after the end of the reported year. -/
theorem reportDeadline_after_year (y : Nat) :
    (⟨y, 12, 31⟩ : Date).key < (reportDeadline y).key := by
  simp only [Date.key, reportDeadline]; omega

/-- Art. 5(1) and Directive 2024/2881, Art. 31(1): the report for 2025 is due while the Directive
applies; the one for 2026 is due after the repeal. -/
theorem last_report_before_repeal :
    applies (reportDeadline 2025) = true ∧ applies (reportDeadline 2026) = false := by decide

/-- Art. 7(1) and (2): content of the information made available to the public. -/
structure PublicInfo where
  mkDetails ::
  /-- Art. 7(1): concentrations of the substances, the other PAHs of Art. 4(8) included. -/
  concentrations : Bool
  /-- Art. 7(1): deposition rates. -/
  depositionRates : Bool
  /-- Art. 7(2), first two sentences: any annual exceedance, its reasons and the affected area. -/
  exceedanceDetails : Bool
  /-- Art. 7(2), second subparagraph: any measures actually taken under Art. 3 are communicated
  to the organisations of Art. 7(1). This finding is satisfied if there were no such measures. -/
  measuresToOrganisations : Bool
  /-- Art. 7(2), third sentence: a short assessment of the levels in relation to the target. -/
  assessmentAgainstTarget : Bool
  /-- Art. 7(2), third sentence: appropriate information on health effects and environmental
  impact, whether or not a target was exceeded. -/
  healthAndEnvironmentEffects : Bool
  deriving DecidableEq, Repr

/-- Art. 7(2). Read an older four-field record whose third field affirmed the whole bundle
of exceedance particulars, target-value assessment and effects information. A negative bundle
alone does not demonstrate that the general information was supplied. New observations can
state the six findings separately using a record literal or `mkDetails`. -/
def PublicInfo.mk (concentrations depositionRates combinedDetails measuresToOrganisations : Bool) : PublicInfo :=
  ⟨concentrations, depositionRates, combinedDetails, measuresToOrganisations, combinedDetails, combinedDetails⟩

/-- Art. 7(1)-(2), content of the communication. The English third sentence of Art. 7(2)
and the French `Elles fournissent également` refer back to the information given to the public.
We require the short assessment and effects information independently of exceedance. The
first two sentences require particulars of an actual exceedance only when one occurred.
Accessibility and dissemination channels in Art. 7(1),(3) are outside this content check.
<https://eur-lex.europa.eu/eli/dir/2004/107/2015-09-18/fra>. -/
def PublicInfo.compliant (i : PublicInfo) (anyExceedance : Bool) : Bool :=
  i.concentrations && i.depositionRates && i.measuresToOrganisations &&
    i.assessmentAgainstTarget && i.healthAndEnvironmentEffects && (!anyExceedance || i.exceedanceDetails)

/-- Art. 7(2): even a compliant bulletin reporting no exceedance contains both the assessment
against the target and information on effects. -/
theorem PublicInfo.compliant_includes_assessment_and_effects (i : PublicInfo) (exceeded : Bool)
    (h : i.compliant exceeded = true) :
    i.assessmentAgainstTarget = true ∧ i.healthAndEnvironmentEffects = true := by
  simp only [PublicInfo.compliant, Bool.and_eq_true] at h
  exact ⟨h.1.1.2, h.1.2⟩

/-- Art. 12 of 32004L0107: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art12Addressees : List String := ["Member States"]

end EuLaw.Environment.AirPollutants
