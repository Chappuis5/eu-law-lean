import EuLawLean.Time.Reg1182_71
import EuLawLean.Chemicals.CLP

/-!
# Directive 75/324/EEC: aerosol dispensers

Council Directive 75/324/EEC of 20 May 1975 on the approximation of the laws of the Member States
relating to aerosol dispensers, OJ L 147, 9.6.1975, p. 40, ELI
<http://data.europa.eu/eli/dir/1975/324/oj>, CELEX 31975L0324.

Version used: the consolidated text 01975L0324-20180212, retrieved from CELLAR on 11 December
2026. It includes Commission Directive 94/1/EC (M1), Council Regulation (EC) No 807/2003 (M2),
Commission Directive 2008/47/EC (M3, flammability classification of point 1.9 and the final test
methods of point 6.1.4), Regulation (EC) No 219/2009 (M4, regulatory procedure with scrutiny in
Arts. 5 and 7), Commission Directive 2013/10/EU (M5, labelling aligned with Regulation (EC)
No 1272/2008: Art. 8(1), point 2.2) and Commission Directive (EU) 2016/2037 (M6, the table of
point 3.1.2 with 15 bar for non-flammable compressed gases), plus the Greek (A1) and the Spanish
and Portuguese (A2) Acts of Accession. CELLAR records no amending act after M6, so the
consolidated text is current. A "Commission Directive (EU) 2023/1504" amending the Directive is
not recorded by CELLAR and was not read; nothing in this module relies on it.

Pending proposals were not checked against their text; none is modelled.

## Modelled

* Scope (Art. 1) and the definition of aerosol dispenser (Art. 2), with the capacity limits of
  Annex points 3.1, 4.1.1, 4.2.1, 5.1 and 5.2.
* The "3" (inverted epsilon) symbol (Art. 3), free movement (Art. 4), confusing markings
  (Art. 9), the safeguard clause (Art. 10(1), (2)) and transposition (Art. 11(1)).
* Labelling (Art. 8(1), (1a), (2)) with the hazard label of Annex point 2.2, reusing the CLP
  signal words of `EuLaw.Chemicals.CLP`.
* Annex: flammable contents (point 1.8), the flammability classification (points 1.9, 1.9.1,
  1.9.2), the liquid phase (point 2.3), metal dispensers (points 3.1, 3.1.1, 3.1.2), glass
  dispensers (points 4.1 to 4.2.3), plastic dispensers (points 5.1, 5.2), the hydraulic,
  bursting and final tests (points 6.1.1 to 6.1.4.3) and the Member State sampling test on
  unfilled containers (point 6.2.1).

Not modelled: the Commission's adaptation powers and the committee (Arts. 5 to 7, 10(3)),
communication of national law (Art. 11(2)), the hazard analysis duty of Annex point 2 (beyond a
Boolean), the construction requirements of point 2.1, the calculation of the chemical heat of
combustion (point 1.10, taken as an input) and the step-by-step test protocols of point 6.3 (only
their results are inputs).

## Checked figures and rules

* Art. 1: excluded are dispensers with a maximum capacity "of less than 50 ml" (so 50 ml is
  within scope) and those above the Annex limits.
* Art. 8(1): the particulars may be put on an attached label only for a maximum capacity of
  150 ml or less; Art. 8(1a): "X % by mass of the contents are flammable".
* Annex point 1.8: flammable liquid, flashpoint not more than 93 °C.
* Annex point 1.9: extremely flammable at 85 % or more flammable components and at least
  30 kJ/g; non-flammable at 1 % or less and less than 20 kJ/g; point 1.9.1: ignition distance
  15 cm and 75 cm, enclosed space test 300 s/m3 or 300 g/m3; point 1.9.2: foam flame 20 cm for
  2 s, or 4 cm for 7 s (extremely flammable), 4 cm for 2 s (flammable).
* Annex point 2.2: Aerosols Category 3, 2 and 1 of Table 2.3.1 of Annex I to Regulation (EC)
  No 1272/2008 with "Warning", "Warning" and "Danger"; P102 for consumer products.
* Annex point 2.3: liquid phase at 50 °C at most 90 % of the net capacity.
* Annex point 3.1: metal, total capacity at most 1 000 ml; point 3.1.1: test pressure at least
  10 bar below 6,7 bar at 50 °C, otherwise 50 % above the pressure at 50 °C; point 3.1.2:
  12 bar (gases with a flammable range), 13,2 bar (non-flammable liquefied), 15 bar
  (non-flammable compressed or dissolved) at 50 °C.
* Annex point 4.1: protected glass, at most 220 ml; test pressure 12 bar (compressed or
  dissolved) or 10 bar (liquefied); filling 9 bar (compressed) and 8 bar (dissolved) at 50 °C;
  liquefied gas at 20 °C: 3,5/2,8/2,5 bar (50 to 80 ml), 3,2/2,5/2,2 bar (over 80 to 160 ml),
  2,8/2,1/1,8 bar (over 160 to 220 ml) at 20/50/80 % by weight.
* Annex point 4.2: unprotected glass, liquefied or dissolved gases only, at most 150 ml; test
  pressure 12 bar; dissolved 8 bar at 50 °C; liquefied at 20 °C: 1,5/1,5/1,25 bar (50 to 70 ml),
  1,5/1,5/1 bar (over 70 to 150 ml).
* Annex points 5.1, 5.2: splintering plastic as unprotected glass, non-splintering plastic as
  protected glass.
* Annex point 6.1.2: bursting pressure at least 20 % above the test pressure (metal).
* Annex point 6.1.4: hot water bath, other hot methods, cold methods; the alternatives need the
  approval of a competent authority (point 6.1.4.3).
* Annex point 6.2.1: five containers from a batch of 2 500; on a failure ten more; any failure
  in the second sample makes the batch unsuitable.
* Art. 10(2): the Commission consults within six weeks.
* Art. 11(1): 18 months from notification. Case 163/78 Commission v Italy (operative part
  read): Italy failed to fulfil its obligations by not adopting the measures within the
  prescribed period; the grounds (para. 2) state that the period expired on 21 November 1976.
* Case C-88/23 Parfümerie Akzente (operative part read): the labelling requirements imposed by
  the Member State of destination, such as those adopted under Art. 8(2), are outside the
  coordinated field of Directive 2000/31/EC.

## Assumptions

* Pressures are in millibar, capacities in millilitres, percentages in basis points, heats of
  combustion in J/g, flame heights in millimetres and flame durations in tenths of a second.
* Art. 1 "maximum capacity" is read as the "total capacity" of Annex point 1.4.
* Point 3.1.2, first row ("liquefied gas or mixture of gases having a flammable range"), is read
  as covering every propellant with a flammable range, so that no metal dispenser is left
  without a limit; the 15 bar row is then limited to non-flammable compressed or dissolved gases.
* Point 3.1.1(b) "50 % higher" and point 6.1.2 "at least 20 % higher" are read as minimums.
* Points 4.1.4 and 4.2.3 ("shall not be required to withstand ... more than") are read as
  maximum filling pressures. The capacity bands "< 80 to 160 ml" are read as "over 80 up to
  160 ml". Percentages of liquefied gas between the columns are interpolated linearly, and
  outside 20 to 80 % extrapolated linearly from the nearest segment (rounding of the linear term
  down; the result is never below 0).
* Point 1.9(c): an aerosol not submitted to the test procedure required for it (ignition
  distance, enclosed space or foam test) is "extremely flammable". Ignition distances are those
  recorded under point 6.3.1 (multiples of 15 cm); a recorded distance under 15 cm counts as an
  ignition at the shortest distance.
* Point 6.1.4.2 ("should be applied") is a recommendation, not a condition of conformity.
* Art. 4 does not protect dispensers outside the scope of Art. 1; Art. 10(2) runs from the day
  the Commission is informed, computed under Regulation (EEC, Euratom) No 1182/71.
-/

namespace EuLaw.InternalMarket.AerosolDispensers

open EuLaw.Time

/-! ## Scope and definitions (Arts. 1 and 2) -/

/-- Art. 2 and Annex points 3 to 5: material of the container. Plastic is split according to
    whether it may splinter on bursting (points 5.1 and 5.2). -/
inductive Material where
  | metal
  | glassProtected
  | glassUnprotected
  | plasticSplintering
  | plasticNonSplintering
  deriving DecidableEq, Repr

/-- Annex points 3, 4.1, 4.2: the three technical regimes. -/
inductive Regime where
  | metal
  | protectedGlass
  | unprotectedGlass
  deriving DecidableEq, Repr

/-- Annex points 5.1 and 5.2: plastic that may splinter is treated as unprotected glass,
    plastic that cannot splinter as glass with a protective coating. -/
def regime : Material → Regime
  | .metal => .metal
  | .glassProtected | .plasticNonSplintering => .protectedGlass
  | .glassUnprotected | .plasticSplintering => .unprotectedGlass

/-- Annex points 3.1, 4.1.1, 4.2.1: maximum total capacity in ml. -/
def maxCapacityMl : Regime → Nat
  | .metal => 1000
  | .protectedGlass => 220
  | .unprotectedGlass => 150

/-- Art. 1: dispensers with a maximum capacity of less than 50 ml are excluded. -/
def minCapacityMl : Nat := 50

/-- Art. 2: the elements of the definition of an aerosol dispenser. -/
structure Container where
  /-- Metal, glass or plastic. -/
  material : Material
  /-- Total capacity in ml (Annex point 1.4). -/
  capacityMl : Nat
  /-- Non-reusable container. -/
  nonReusable : Bool := true
  /-- Contains a gas compressed, liquefied or dissolved under pressure. -/
  gasUnderPressure : Bool := true
  /-- Fitted with a release device. -/
  releaseDevice : Bool := true
  deriving Repr

/-- Art. 2: whether the container is an aerosol dispenser. -/
def isAerosolDispenser (c : Container) : Bool :=
  c.nonReusable && c.gasUnderPressure && c.releaseDevice

/-- Art. 1: outcome of the scope test. -/
inductive Scope where
  | notAerosolDispenser
  | belowMinimum
  | aboveMaximum
  | covered
  deriving DecidableEq, Repr

/-- Art. 1: scope of the Directive. -/
def scope (c : Container) : Scope :=
  if !isAerosolDispenser c then .notAerosolDispenser
  else if c.capacityMl < minCapacityMl then .belowMinimum
  else if maxCapacityMl (regime c.material) < c.capacityMl then .aboveMaximum
  else .covered

/-- Art. 1: a dispenser is covered exactly when it is an aerosol dispenser with a capacity from
    50 ml up to the Annex limit for its material. -/
theorem scope_covered_iff (c : Container) :
    scope c = .covered ↔ isAerosolDispenser c = true ∧ 50 ≤ c.capacityMl ∧
      c.capacityMl ≤ maxCapacityMl (regime c.material) := by
  unfold scope minCapacityMl
  cases h1 : isAerosolDispenser c
  · simp
  · by_cases h2 : c.capacityMl < 50 <;>
      by_cases h3 : maxCapacityMl (regime c.material) < c.capacityMl <;>
      simp [h2, h3] <;> omega

/-- Art. 1: a 50 ml dispenser is within scope (only "less than 50 ml" is excluded). -/
theorem fifty_ml_covered (m : Material) : scope { material := m, capacityMl := 50 } = .covered := by
  cases m <;> decide

/-- Annex points 3.1, 4.1.1, 4.2.1: no dispenser within scope exceeds 1 000 ml. -/
theorem covered_capacity_le (c : Container) (h : scope c = .covered) : c.capacityMl ≤ 1000 := by
  have := ((scope_covered_iff c).1 h).2.2
  have hm : maxCapacityMl (regime c.material) ≤ 1000 := by
    cases regime c.material <;> decide
  omega

/-! ## Flammable contents and classification (Annex points 1.8 and 1.9) -/

/-- Annex point 1.8: a component of the contents. -/
inductive Component where
  /-- A liquid, with its flashpoint in °C. -/
  | liquid (flashpointC : Int)
  /-- A gas, with whether it has a flammable range with air at 20 °C and 1,013 bar. -/
  | gas (flammableRange : Bool)
  /-- A solid, with whether it is readily combustible or may cause fire through friction. -/
  | solid (readilyCombustible : Bool)
  /-- A pyrophoric, self-heating or water-reactive substance or mixture. -/
  | pyrophoricOrReactive
  deriving DecidableEq, Repr

/-- Annex point 1.8(a) to (c): whether a component is flammable. -/
def Component.flammable : Component → Bool
  | .liquid fp => decide (fp ≤ 93)
  | .gas r => r
  | .solid r => r
  | .pyrophoricOrReactive => false

/-- Annex point 1.8, last subparagraph: pyrophoric, self-heating or water-reactive substances
    shall never be components of aerosol contents. -/
def componentsPermitted (l : List Component) : Bool :=
  l.all fun c => c != .pyrophoricOrReactive

/-- Annex point 1.8: the contents are flammable if any component is flammable. -/
def containsFlammable (l : List Component) : Bool :=
  l.any Component.flammable

/-- Annex point 1.9: the three flammability classes. -/
inductive Flammability where
  | nonFlammable
  | flammable
  | extremelyFlammable
  deriving DecidableEq, Repr

/-- Helper for Annex point 1.9: severity rank (0 to 2). -/
def Flammability.rank : Flammability → Nat
  | .nonFlammable => 0
  | .flammable => 1
  | .extremelyFlammable => 2

/-- Annex points 1.9.1 and 1.9.2: spray or foam aerosol. -/
inductive Form where
  | spray
  | foam
  deriving DecidableEq, Repr

/-- Annex point 6.3.1: result of the ignition distance test. -/
inductive IgnitionResult where
  | noIgnition
  /-- The ignition distance in cm (point 6.3.1.3.2(p)). -/
  | ignitionAt (cm : Nat)
  deriving DecidableEq, Repr

/-- Annex point 6.3.2: result of the enclosed space ignition test. -/
inductive EnclosedResult where
  | noIgnition
  /-- Time equivalent in s/m3 and deflagration density in g/m3 (points 6.3.2.4.2, 6.3.2.4.3). -/
  | ignition (teq ddef : Nat)
  deriving DecidableEq, Repr

/-- Annex point 6.3.3: result of the foam flammability test (flame height in mm, duration in
    tenths of a second; no ignition is height 0). -/
structure FoamResult where
  /-- Maximum flame height in mm. -/
  heightMm : Nat
  /-- Flame duration in tenths of a second. -/
  durationDs : Nat
  deriving DecidableEq, Repr

/-- Annex point 1.9: the data on which the classification relies. `none` means the test was not
    performed. -/
structure FlammabilityData where
  /-- Mass content of flammable components, in basis points. -/
  flammableBp : Nat
  /-- Chemical heat of combustion in J/g (point 1.10). -/
  heatJPerG : Nat
  /-- Spray or foam. -/
  form : Form := .spray
  /-- Ignition distance test (point 6.3.1). -/
  ignition : Option IgnitionResult := none
  /-- Enclosed space ignition test (point 6.3.2). -/
  enclosed : Option EnclosedResult := none
  /-- Foam flammability test (point 6.3.3). -/
  foam : Option FoamResult := none
  deriving Repr

/-- Annex point 1.9.1(a)(iii): classification from the enclosed space test; not performed means
    "extremely flammable" (point 1.9(c)). -/
def classifyEnclosed : Option EnclosedResult → Flammability
  | none => .extremelyFlammable
  | some .noIgnition => .nonFlammable
  | some (.ignition teq ddef) => if teq ≤ 300 ∨ ddef ≤ 300 then .flammable else .nonFlammable

/-- Annex point 1.9.1: spray aerosols, from the chemical heat of combustion (J/g) and the
    ignition distance test. -/
def classifySpray (heat : Nat) (ign : Option IgnitionResult) (enc : Option EnclosedResult) :
    Flammability :=
  match ign with
  | none => .extremelyFlammable
  | some (.ignitionAt d) => if 75 ≤ d then .extremelyFlammable else .flammable
  | some .noIgnition => if heat < 20000 then classifyEnclosed enc else .flammable

/-- Annex point 1.9.2: foam aerosols, from the flame height (mm) and duration (tenths of s). -/
def classifyFoam (hMm dDs : Nat) : Flammability :=
  if (200 ≤ hMm ∧ 20 ≤ dDs) ∨ (40 ≤ hMm ∧ 70 ≤ dDs) then .extremelyFlammable
  else if 40 ≤ hMm ∧ 20 ≤ dDs then .flammable
  else .nonFlammable

/-- Annex point 1.9: classification of an aerosol. -/
def classify (f : FlammabilityData) : Flammability :=
  if 8500 ≤ f.flammableBp ∧ 30000 ≤ f.heatJPerG then .extremelyFlammable
  else if f.flammableBp ≤ 100 ∧ f.heatJPerG < 20000 then .nonFlammable
  else match f.form with
    | .spray => classifySpray f.heatJPerG f.ignition f.enclosed
    | .foam => match f.foam with
      | none => .extremelyFlammable
      | some r => classifyFoam r.heightMm r.durationDs

/-- Annex point 1.9(a): 85 % or more flammable components and at least 30 kJ/g is always
    "extremely flammable", whatever the test results. -/
theorem classify_high (f : FlammabilityData) (h1 : 8500 ≤ f.flammableBp)
    (h2 : 30000 ≤ f.heatJPerG) : classify f = .extremelyFlammable := by
  unfold classify
  simp only [h1, h2, and_self, ↓reduceIte]

/-- Annex point 1.9(b): 1 % or less flammable components and less than 20 kJ/g is always
    "non-flammable". -/
theorem classify_low (f : FlammabilityData) (h1 : f.flammableBp ≤ 100)
    (h2 : f.heatJPerG < 20000) : classify f = .nonFlammable := by
  have h3 : ¬ 8500 ≤ f.flammableBp := by omega
  unfold classify
  simp only [h3, false_and, h1, h2, and_self, ↓reduceIte]

/-- Annex point 1.9.1(b): a spray with a heat of combustion of 20 kJ/g or more is never
    "non-flammable". -/
theorem spray_high_heat_not_nonFlammable (f : FlammabilityData) (hs : f.form = .spray)
    (h : 20000 ≤ f.heatJPerG) : classify f ≠ .nonFlammable := by
  have h3 : ¬ f.heatJPerG < 20000 := by omega
  unfold classify
  simp only [h3, and_false, ↓reduceIte, hs, classifySpray]
  split
  · intro h'; cases h'
  · split
    · intro h'; cases h'
    · split <;> intro h' <;> cases h'
    · intro h'; cases h'

/-- Annex point 1.9.1: for sprays, a longer ignition distance never lowers the class. -/
theorem spray_distance_mono (heat : Nat) (enc : Option EnclosedResult) {d d' : Nat}
    (h : d ≤ d') :
    (classifySpray heat (some (.ignitionAt d)) enc).rank ≤
      (classifySpray heat (some (.ignitionAt d')) enc).rank := by
  simp only [classifySpray]
  by_cases h1 : 75 ≤ d
  · have h2 : 75 ≤ d' := by omega
    simp only [h1, h2, ↓reduceIte, Nat.le_refl]
  · by_cases h2 : 75 ≤ d' <;> simp [h1, h2, Flammability.rank]

/-- Annex point 1.9.1(a), counterexample: the class is not monotone in the test outcome. With
    no enclosed space test, a spray that never ignites is "extremely flammable" (point 1.9(c))
    while one igniting at 15 cm is only "flammable". -/
theorem spray_not_monotone :
    classifySpray 10000 (some .noIgnition) none = .extremelyFlammable ∧
      classifySpray 10000 (some (.ignitionAt 15)) none = .flammable := by
  decide

/-- Annex point 1.9.2: a higher or longer flame never lowers the class of a foam. -/
theorem foam_mono {h h' d d' : Nat} (hh : h ≤ h') (hd : d ≤ d') :
    (classifyFoam h d).rank ≤ (classifyFoam h' d').rank := by
  unfold classifyFoam
  repeat' split
  all_goals simp only [Flammability.rank]
  all_goals omega

/-! ## Labelling (Art. 8 and Annex point 2.2) -/

/-- Annex point 2.2(a) to (d): the hazard label elements required by the Directive. -/
structure HazardLabel where
  /-- Signal word of Regulation (EC) No 1272/2008. -/
  signal : EuLaw.Chemicals.CLP.SignalWord
  /-- Aerosols category of Table 2.3.1 of Annex I to Regulation (EC) No 1272/2008. -/
  aerosolCategory : Nat
  /-- Precautionary statement P102 (consumer products, point 2.2(d)). -/
  p102 : Bool
  deriving DecidableEq, Repr

/-- Annex point 2.2(a) to (d): label elements by class, for a consumer product or not. -/
def hazardLabel (f : Flammability) (consumer : Bool) : HazardLabel :=
  match f with
  | .nonFlammable => ⟨.warning, 3, consumer⟩
  | .flammable => ⟨.warning, 2, consumer⟩
  | .extremelyFlammable => ⟨.danger, 1, consumer⟩

/-- Annex point 2.2(c): "Danger" appears exactly for extremely flammable aerosols. -/
theorem danger_iff (f : Flammability) (c : Bool) :
    (hazardLabel f c).signal = .danger ↔ f = .extremelyFlammable := by
  cases f <;> cases c <;> decide

/-- Art. 8(1a): the percentage statement is required when the contents include flammable
    components but the aerosol is classified "non-flammable". -/
def percentStatementRequired (flammableComponents : Bool) (f : Flammability) : Bool :=
  flammableComponents && f == .nonFlammable

/-- Art. 8(1a): the wording of the statement. -/
def percentStatement (pct : Nat) : String :=
  s!"{pct} % by mass of the contents are flammable"

/-- Art. 8(1) and (1a): the particulars on the dispenser or its label. -/
structure Marking where
  /-- Art. 8(1)(a): name and address or trade mark of the person responsible for marketing. -/
  responsiblePerson : Bool := true
  /-- Art. 8(1)(b): the "3" (inverted epsilon) symbol. -/
  epsilon : Bool := true
  /-- Art. 8(1)(c): code markings identifying the filling batch. -/
  batchCode : Bool := true
  /-- Art. 8(1)(d): the details of Annex point 2.2. -/
  annexDetails : Bool := true
  /-- Art. 8(1)(e): net contents by weight. -/
  netWeight : Bool := true
  /-- Art. 8(1)(e): net contents by volume. -/
  netVolume : Bool := true
  /-- The particulars are on a label attached to the dispenser rather than on it. -/
  onAttachedLabel : Bool := false
  /-- Art. 8(1a): the percentage of flammable contents is stated. -/
  percentStated : Bool := false
  deriving Repr

/-- Art. 8(1), (1a): whether the marking complies, for a dispenser of the given maximum
    capacity and class whose contents may include flammable components. -/
def markingOk (capacityMl : Nat) (f : Flammability) (flammableComponents : Bool) (m : Marking) :
    Bool :=
  m.responsiblePerson && m.epsilon && m.batchCode && m.annexDetails && m.netWeight &&
    m.netVolume && (!m.onAttachedLabel || decide (capacityMl ≤ 150)) &&
    (!percentStatementRequired flammableComponents f || m.percentStated)

/-- Art. 8(1): an attached label is not allowed above 150 ml. -/
theorem attached_label_small_only (cap : Nat) (f : Flammability) (fc : Bool) (m : Marking)
    (h : markingOk cap f fc m = true) (hl : m.onAttachedLabel = true) : cap ≤ 150 := by
  simp only [markingOk, Bool.and_eq_true, hl, Bool.not_true, Bool.false_or,
    decide_eq_true_eq] at h
  exact h.1.2

/-- Art. 8(2): a Member State may require the wording of the label in its national
    language(s); the grounds of C-88/23 (para. 43) read it as covering the entire label. -/
def languageOk (nationalLanguageRequired labelInNationalLanguage : Bool) : Bool :=
  !nationalLanguageRequired || labelInNationalLanguage

/-! ## Pressure, capacity and test requirements (Annex points 2.3 to 6.1) -/

/-- Annex points 3.1.2, 4.1, 4.2: the state of the propellant. -/
inductive GasKind where
  | compressed
  | liquefied
  | dissolved
  deriving DecidableEq, Repr

/-- Annex point 3.1.2: maximum pressure at 50 °C in a metal dispenser, in millibar. -/
def metalMaxPressure50 (g : GasKind) (flammableRange : Bool) : Nat :=
  if flammableRange then 12000
  else match g with
    | .liquefied => 13200
    | .compressed | .dissolved => 15000

/-- Annex point 3.1.2: a propellant with a flammable range never gets a higher limit. -/
theorem metal_flammable_le (g : GasKind) :
    metalMaxPressure50 g true ≤ metalMaxPressure50 g false := by
  cases g <;> decide

/-- Annex point 3.1.1: whether the test pressure of a metal container is sufficient for a
    filling pressure `p50` at 50 °C (both in millibar). -/
def metalTestOk (p50 test : Nat) : Bool :=
  if p50 < 6700 then decide (10000 ≤ test) else decide (3 * p50 ≤ 2 * test)

/-- Annex point 3.1.1: a container tested for a filling pressure also qualifies for any lower
    one (6,7 bar times 1,5 exceeds 10 bar). -/
theorem metalTestOk_mono {p q test : Nat} (h : metalTestOk p test = true) (hq : q ≤ p) :
    metalTestOk q test = true := by
  unfold metalTestOk at *
  by_cases hp : p < 6700
  · have hq' : q < 6700 := by omega
    simp only [hp, hq', ↓reduceIte] at h ⊢
    exact h
  · simp only [hp, ↓reduceIte, decide_eq_true_eq] at h
    by_cases hq' : q < 6700
    · simp only [hq', ↓reduceIte, decide_eq_true_eq]; omega
    · simp only [hq', ↓reduceIte, decide_eq_true_eq]; omega

/-- Annex point 3.1.1, counterexample to a smooth rule: a 10 bar container suits 6,69 bar but
    not 6,7 bar at 50 °C. -/
theorem metalTest_threshold : metalTestOk 6690 10000 = true ∧ metalTestOk 6700 10000 = false := by
  decide

/-- Annex point 6.1.2: bursting pressure at least 20 % above the test pressure. -/
def burstOk (test burst : Nat) : Bool := decide (6 * test ≤ 5 * burst)

/-- Helper for Annex points 4.1.4(c) and 4.2.3(b): `diff * k / 3000`, the linear term over a
    30-point column interval. -/
def seg (diff k : Nat) : Nat := diff * k / 3000

/-- Helper for Annex points 4.1.4(c) and 4.2.3(b): `seg` grows with its second argument. -/
theorem seg_mono (diff : Nat) {k k' : Nat} (h : k ≤ k') : seg diff k ≤ seg diff k' :=
  Nat.div_le_div_right (Nat.mul_le_mul_left diff h)

/-- Helper for Annex points 4.1.4(c) and 4.2.3(b): within one interval the linear term is at
    most the difference. -/
theorem seg_le (diff : Nat) {k : Nat} (h : k ≤ 3000) : seg diff k ≤ diff := by
  have := seg_mono diff h
  unfold seg at *
  rwa [Nat.mul_div_cancel _ (by decide : 0 < 3000)] at this

/-- Annex points 4.1.4(c) and 4.2.3(b): limit for `g` basis points of liquefied gas from the
    columns at 20, 50 and 80 %, interpolated and extrapolated linearly. -/
def interp (v20 v50 v80 g : Nat) : Nat :=
  if g ≤ 2000 then v20 + seg (v20 - v50) (2000 - g)
  else if g ≤ 5000 then v20 - seg (v20 - v50) (g - 2000)
  else v50 - seg (v50 - v80) (g - 5000)

/-- Annex points 4.1.4(c) and 4.2.3(b): more liquefied gas never raises the limit. -/
theorem interp_antitone {v20 v50 v80 g g' : Nat} (h1 : v50 ≤ v20) (hg : g ≤ g') :
    interp v20 v50 v80 g' ≤ interp v20 v50 v80 g := by
  unfold interp
  by_cases a2 : g ≤ 2000
  · by_cases b2 : g' ≤ 2000
    · have := seg_mono (v20 - v50) (show 2000 - g' ≤ 2000 - g by omega)
      simp only [a2, b2, ↓reduceIte]
      omega
    · by_cases b1 : g' ≤ 5000
      · simp only [a2, b2, b1, ↓reduceIte]; omega
      · simp only [a2, b2, b1, ↓reduceIte]; omega
  · have b2 : ¬ g' ≤ 2000 := by omega
    by_cases a1 : g ≤ 5000
    · have hb := seg_le (v20 - v50) (show g - 2000 ≤ 3000 by omega)
      by_cases b1 : g' ≤ 5000
      · have := seg_mono (v20 - v50) (show g - 2000 ≤ g' - 2000 by omega)
        simp only [a2, a1, b2, b1, ↓reduceIte]
        omega
      · simp only [a2, a1, b2, b1, ↓reduceIte]; omega
    · have b1 : ¬ g' ≤ 5000 := by omega
      have := seg_mono (v50 - v80) (show g - 5000 ≤ g' - 5000 by omega)
      simp only [a2, a1, b2, b1, ↓reduceIte]
      omega

/-- Annex points 4.1.4(c) and 4.2.3(b): the row of pressures at 20 °C (millibar) at 20, 50
    and 80 % liquefied gas for a given total capacity. Metal containers have no such table
    (point 3.1.2 applies); their row is unused. -/
def liquefiedRow : Regime → Nat → Nat × Nat × Nat
  | .metal, _ => (0, 0, 0)
  | .protectedGlass, c =>
    if c ≤ 80 then (3500, 2800, 2500)
    else if c ≤ 160 then (3200, 2500, 2200)
    else (2800, 2100, 1800)
  | .unprotectedGlass, c =>
    if c ≤ 70 then (1500, 1500, 1250) else (1500, 1500, 1000)

/-- Annex points 4.1.4(c) and 4.2.3(b): in every row the 50 % value does not exceed the 20 %
    value. -/
theorem liquefiedRow_mid_le (r : Regime) (c : Nat) :
    (liquefiedRow r c).2.1 ≤ (liquefiedRow r c).1 := by
  cases r
  · simp only [liquefiedRow]; decide
  · simp only [liquefiedRow]
    by_cases h1 : c ≤ 80
    · simp only [h1, ↓reduceIte]; decide
    · by_cases h2 : c ≤ 160 <;> simp only [h1, h2, ↓reduceIte] <;> decide
  · simp only [liquefiedRow]
    by_cases h1 : c ≤ 70 <;> simp only [h1, ↓reduceIte] <;> decide

/-- Annex points 4.1.4(c) and 4.2.3(b): maximum pressure at 20 °C (millibar) for a glass or
    plastic dispenser of capacity `c` ml with `g` basis points of liquefied gas. -/
def liquefiedLimit20 (r : Regime) (c g : Nat) : Nat :=
  interp (liquefiedRow r c).1 (liquefiedRow r c).2.1 (liquefiedRow r c).2.2 g

/-- Annex points 4.1.4(c) and 4.2.3(b): more liquefied gas never raises the limit. -/
theorem liquefiedLimit20_antitone (r : Regime) (c : Nat) {g g' : Nat} (h : g ≤ g') :
    liquefiedLimit20 r c g' ≤ liquefiedLimit20 r c g :=
  interp_antitone (liquefiedRow_mid_le r c) h

/-- Annex points 3.1.2, 4.1, 4.1.4, 4.2, 4.2.3: filling pressure requirements, with the
    pressures `p50` at 50 °C and `p20` at 20 °C in millibar. -/
def fillingOkCore (r : Regime) (gas : GasKind) (flammableRange : Bool) (cap g p50 p20 : Nat) :
    Bool :=
  match r with
  | .metal => decide (p50 ≤ metalMaxPressure50 gas flammableRange)
  | .protectedGlass =>
    match gas with
    | .compressed => decide (p50 ≤ 9000)
    | .dissolved => decide (p50 ≤ 8000)
    | .liquefied => decide (p20 ≤ liquefiedLimit20 .protectedGlass cap g)
  | .unprotectedGlass =>
    match gas with
    | .compressed => false
    | .dissolved => decide (p50 ≤ 8000)
    | .liquefied => decide (p20 ≤ liquefiedLimit20 .unprotectedGlass cap g)

/-- Annex points 3.1.2, 4.1.4, 4.2.3: lower filling pressures stay compliant. -/
theorem fillingOkCore_mono {r : Regime} {gas : GasKind} {fl : Bool} {cap g p50 p20 q50 q20 : Nat}
    (h : fillingOkCore r gas fl cap g p50 p20 = true) (h50 : q50 ≤ p50) (h20 : q20 ≤ p20) :
    fillingOkCore r gas fl cap g q50 q20 = true := by
  cases r <;> cases gas <;> simp only [fillingOkCore, decide_eq_true_eq] at h ⊢ <;> omega

/-- Annex points 3.1.1, 4.1.3, 4.2.2, 6.1.1, 6.1.2: container test pressure (and bursting
    pressure for metal), in millibar. -/
def containerTestOkCore (r : Regime) (gas : GasKind) (p50 test burst : Nat) : Bool :=
  match r with
  | .metal => metalTestOk p50 test && burstOk test burst
  | .protectedGlass =>
    match gas with
    | .liquefied => decide (10000 ≤ test)
    | .compressed | .dissolved => decide (12000 ≤ test)
  | .unprotectedGlass => decide (12000 ≤ test)

/-- Annex point 3.1.1: a lower pressure at 50 °C never makes the container test fail. -/
theorem containerTestOkCore_mono {r : Regime} {gas : GasKind} {p q test burst : Nat}
    (h : containerTestOkCore r gas p test burst = true) (hq : q ≤ p) :
    containerTestOkCore r gas q test burst = true := by
  cases r
  · simp only [containerTestOkCore, Bool.and_eq_true] at h ⊢
    exact ⟨metalTestOk_mono h.1 hq, h.2⟩
  · exact h
  · exact h

/-- Annex points 2.3 to 5: the technical data of a filled dispenser. Pressures in millibar. -/
structure Dispenser where
  /-- Container material. -/
  material : Material
  /-- Total capacity in ml (point 1.4). -/
  capacityMl : Nat
  /-- State of the propellant. -/
  gas : GasKind
  /-- Whether the propellant has a flammable range with air (point 3.1.2). -/
  flammableRange : Bool
  /-- Liquefied gas in the total mixture, basis points by weight (points 4.1.4(c), 4.2.3(b)). -/
  liquefiedGasBp : Nat := 0
  /-- Internal pressure at 50 °C. -/
  pressure50 : Nat
  /-- Internal pressure at 20 °C. -/
  pressure20 : Nat
  /-- Test pressure of the container (point 1.2). -/
  testPressure : Nat
  /-- Bursting pressure of the container (point 1.3). -/
  burstPressure : Nat
  /-- Net capacity in ml (point 1.5). -/
  netCapacityMl : Nat
  /-- Volume of the liquid phase at 50 °C in ml (point 1.6). -/
  liquidPhase50Ml : Nat
  deriving Repr

/-- Art. 1, Annex points 3.1, 4.1.1, 4.2.1: capacity within the limits. -/
def Dispenser.capacityOk (d : Dispenser) : Bool :=
  decide (50 ≤ d.capacityMl) && decide (d.capacityMl ≤ maxCapacityMl (regime d.material))

/-- Annex point 2.3: liquid phase at 50 °C at most 90 % of the net capacity. -/
def Dispenser.liquidOk (d : Dispenser) : Bool :=
  decide (10 * d.liquidPhase50Ml ≤ 9 * d.netCapacityMl)

/-- Annex points 3.1.2, 4.1.4, 4.2, 4.2.3: filling requirements. -/
def Dispenser.fillingOk (d : Dispenser) : Bool :=
  fillingOkCore (regime d.material) d.gas d.flammableRange d.capacityMl d.liquefiedGasBp
    d.pressure50 d.pressure20

/-- Annex points 3.1.1, 4.1.3, 4.2.2, 6.1.1, 6.1.2: container tests. -/
def Dispenser.testOk (d : Dispenser) : Bool :=
  containerTestOkCore (regime d.material) d.gas d.pressure50 d.testPressure d.burstPressure

/-- Annex points 2.3 to 6.1.2: the quantitative requirements of the Annex. -/
def Dispenser.annexCompliant (d : Dispenser) : Bool :=
  d.capacityOk && d.fillingOk && d.testOk && d.liquidOk

/-- Helper for Annex points 3 to 5: the same dispenser filled at other pressures. -/
def Dispenser.withPressures (d : Dispenser) (q50 q20 : Nat) : Dispenser :=
  { d with pressure50 := q50, pressure20 := q20 }

/-- Annex points 3 to 5: compliance is preserved when the dispenser is filled at a lower
    pressure, at 50 °C and at 20 °C. -/
theorem annexCompliant_lower_pressure (d : Dispenser) {q50 q20 : Nat}
    (h : d.annexCompliant = true) (h50 : q50 ≤ d.pressure50) (h20 : q20 ≤ d.pressure20) :
    (d.withPressures q50 q20).annexCompliant = true := by
  simp only [Dispenser.annexCompliant, Bool.and_eq_true] at h ⊢
  obtain ⟨⟨⟨hc, hf⟩, ht⟩, hl⟩ := h
  exact ⟨⟨⟨hc, fillingOkCore_mono hf h50 h20⟩, containerTestOkCore_mono ht h50⟩, hl⟩

/-- Annex point 4.2: unprotected glass and splintering plastic may not contain compressed gas. -/
theorem unprotected_no_compressed (d : Dispenser) (hr : regime d.material = .unprotectedGlass)
    (hg : d.gas = .compressed) : d.fillingOk = false := by
  simp only [Dispenser.fillingOk, hr, hg, fillingOkCore]

/-- Non-vacuity: a 400 ml metal can with a flammable liquefied propellant at 8 bar (50 °C),
    test pressure 12 bar and bursting pressure 14,4 bar complies with the Annex. -/
def exampleCan : Dispenser :=
  { material := .metal, capacityMl := 400, gas := .liquefied, flammableRange := true,
    pressure50 := 8000, pressure20 := 3500, testPressure := 12000, burstPressure := 14400,
    netCapacityMl := 400, liquidPhase50Ml := 300 }

/-- Non-vacuity witness for Annex points 2.3 to 6.1.2. -/
theorem exampleCan_compliant : exampleCan.annexCompliant = true := by decide

/-! ## Final inspection and Member State tests (Annex points 6.1.4 and 6.2) -/

/-- Annex point 6.1.4.1: the final test methods. -/
inductive FinalTestMethod where
  | hotWaterBath
  | otherHot
  | cold
  deriving DecidableEq, Repr

/-- Annex points 6.1.4.1 and 6.1.4.3: a final test set up by the person responsible for
    marketing. -/
structure FinalTest where
  /-- The method. -/
  method : FinalTestMethod
  /-- Point 6.1.4.1(a)(i), (b): the internal pressure reaches that of a uniform 50 °C. -/
  reaches50C : Bool := true
  /-- Point 6.1.4.1(b): distortions and leaks detected with the precision of the bath. -/
  samePrecision : Bool := false
  /-- Point 6.1.4.1(c): in accordance with the alternative to the hot water bath of the
      dangerous goods rules referred to. -/
  dangerousGoodsAlternative : Bool := false
  /-- Point 6.1.4.3(a), (b): approved by a competent authority on application. -/
  approved : Bool := false
  /-- Point 6.1.4.3(c), (d): approval and technical file kept available, in an official
      language. -/
  fileKept : Bool := false
  deriving Repr

/-- Annex points 6.1.4.1 and 6.1.4.3: whether the final test method is acceptable. -/
def finalTestOk (t : FinalTest) : Bool :=
  match t.method with
  | .hotWaterBath => t.reaches50C
  | .otherHot => t.reaches50C && t.samePrecision && t.approved && t.fileKept
  | .cold => t.dangerousGoodsAlternative && t.approved && t.fileKept

/-- Annex point 6.1.4.3(a): every alternative to the hot water bath needs approval. -/
theorem alternative_needs_approval (t : FinalTest) (hm : t.method ≠ .hotWaterBath)
    (h : finalTestOk t = true) : t.approved = true := by
  unfold finalTestOk at h
  cases hmt : t.method
  · exact absurd hmt hm
  · rw [hmt] at h
    simp only [Bool.and_eq_true] at h
    exact h.1.2
  · rw [hmt] at h
    simp only [Bool.and_eq_true] at h
    exact h.1.2

/-- Annex point 6.1.4.2: the recommended method when the contents change their pressure
    characteristics after filling and before first use. -/
def recommendedMethod (transformsAfterFilling : Bool) : Option FinalTestMethod :=
  if transformsAfterFilling then some .cold else none

/-- Annex point 6.1.4.1(a)(ii): a dispenser showing visible permanent distortion or a leak is
    rejected. -/
def rejectedAfterBath (permanentDistortion leak : Bool) : Bool :=
  permanentDistortion || leak

/-- Annex point 6.2.1: verdict of the Member State test on unfilled containers. -/
inductive BatchVerdict where
  | suitable
  | secondSampleNeeded
  | unsuitable
  deriving DecidableEq, Repr

/-- Annex point 6.2.1: size of the homogeneous batch. -/
def batchSize : Nat := 2500

/-- Annex point 6.2.1: five containers first, then ten more. -/
def firstSample : Nat := 5

/-- Annex point 6.2.1: the second sample. -/
def secondSample : Nat := 10

/-- Annex point 6.2.1: verdict from the failures in the first sample and, if drawn, the
    second. -/
def unfilledBatchVerdict (firstFailures : Nat) (secondFailures : Option Nat) : BatchVerdict :=
  if firstFailures = 0 then .suitable
  else match secondFailures with
    | none => .secondSampleNeeded
    | some 0 => .suitable
    | some _ => .unsuitable

/-- Annex point 6.2.1: a batch is never declared unsuitable on the first sample alone. -/
theorem no_unsuitable_without_second (n : Nat) : unfilledBatchVerdict n none ≠ .unsuitable := by
  unfold unfilledBatchVerdict
  split <;> intro h <;> cases h

/-- Annex point 6.2.2: a batch that fails the water bath test on filled dispensers is
    unsuitable for use. -/
def filledBatchSuitable (anyBurstOrRupture : Bool) : Bool := !anyBurstOrRupture

/-! ## Symbol, free movement and safeguard (Arts. 3, 4, 9, 10, 11) -/

/-- Art. 3: the person responsible for marketing must affix the "3" (inverted epsilon) to the
    dispensers within scope. -/
def mustAffixEpsilon (s : Scope) : Bool := s == .covered

/-- Art. 3: the symbol is proof of conformity, so affixing it to a non-compliant dispenser is
    not lawful. -/
def epsilonLawful (affixed compliant : Bool) : Bool := !affixed || compliant

/-- Art. 9: Member States must prevent markings that might be confused with the symbol. -/
def otherMarkingPermitted (confusableWithEpsilon : Bool) : Bool := !confusableWithEpsilon

/-- Arts. 4, 8(2) and 10(1): a national measure against a dispenser. -/
inductive Measure where
  /-- A refusal, prohibition or restriction for reasons related to the requirements of the
      Directive (Art. 4). -/
  | requirementsGround
  /-- A national language condition for the label (Art. 8(2)). -/
  | languageCondition (labelInNationalLanguage : Bool)
  /-- A provisional prohibition or special conditions under Art. 10(1). -/
  | safeguard (substantiveJustification informedWithGrounds : Bool)
  deriving DecidableEq, Repr

/-- Arts. 4, 8(2), 10(1): whether the measure is permitted against a dispenser with scope `s`
    that complies (`compliant`) with the Directive and its Annex. -/
def measurePermitted (s : Scope) (compliant : Bool) : Measure → Bool
  | .requirementsGround => s != .covered || !compliant
  | .languageCondition l => !l
  | .safeguard j i => j && i

/-- Art. 4: a compliant dispenser within scope cannot be refused on grounds related to the
    requirements of the Directive. -/
theorem free_movement : measurePermitted .covered true .requirementsGround = false := by decide

/-- Art. 10(1): a safeguard measure is possible even against a compliant dispenser, if it is
    substantively justified and notified with its grounds. -/
theorem safeguard_against_compliant :
    measurePermitted .covered true (.safeguard true true) = true := by decide

/-- Art. 10(2): day by which the Commission consults the Member States concerned, six weeks
    from the day it is informed. -/
def consultationDeadline (hol : List Date) (informed : Date) : Nat :=
  Reg1182_71.periodEnd hol informed (.weeks 6)

/-- Art. 10(2): the consultation period lasts at least 42 days. -/
theorem consultation_after_six_weeks (hol : List Date) (informed : Date) :
    informed.toDays + 42 ≤ consultationDeadline hol informed := by
  have := Reg1182_71.lastDay_le_periodEnd hol informed (.weeks 6)
  simp only [Reg1182_71.Period.lastDay] at this
  unfold consultationDeadline
  omega

/-- Art. 11(1): transposition within 18 months of notification. -/
def transpositionDeadline (notified : Date) : Date := notified.addMonths 18

/-- Art. 11(1), consistency check: the deadline of 21 November 1976 stated in Case 163/78
    (grounds, para. 2) is what Art. 11(1) gives for a notification on 21 May 1975; the
    notification date itself is not stated in the texts read. -/
theorem transposition_1976 : transpositionDeadline ⟨1975, 5, 21⟩ = ⟨1976, 11, 21⟩ := by decide

/-- Art. 12 of 31975L0324: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art12Addressees : List String := ["Member States"]

end EuLaw.InternalMarket.AerosolDispensers
